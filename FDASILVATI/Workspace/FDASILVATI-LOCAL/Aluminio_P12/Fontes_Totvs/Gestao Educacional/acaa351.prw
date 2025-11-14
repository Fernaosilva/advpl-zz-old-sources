#INCLUDE "acaa351.ch" 
#INCLUDE "PROTHEUS.ch"
#include "ap5mail.ch"
#Include "Fileio.ch"
#Include "ACADEF.ch"

Static oNoMarked  	:= LoadBitmap( GetResources(),'LBNO')
Static oMarked	  	:= LoadBitmap( GetResources(),'LBOK')
Static nTamCODCUR 	:= TamSx3("JAH_CODIGO")[1]
Static nTamRA     	:= TamSx3("JA2_NUMRA")[1]
Static lMSSQL     	:= "MSSQL"$Upper(TCGetDB())
Static lMYSQL     	:= "MYSQL"$Upper(TCGetDB())
Static oBranco		:= LoadBitmap( GetResources(), "BR_BRANCO" )
Static lNaoCic		:= JAH->( FieldPos("JAH_MANCIC") ) > 0                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC351Wiz ³ Autor ³ Denis D. Almeida      ³ Data ³ 06/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento de Promoção de Alunos.          			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivos ³ Essa rotina gera matricula (JBE e JC7) automaticamente para³±±
±±³          ³ os alunos que ja estao cursando e que foram aprovados na   ³±±
±±³          ³ serie. Se houver mais dependencias que o maximo permitido  ³±±
±±³          ³ gera-se a matricula para a mesma serie, mas somente para as³±±
±±³          ³ disciplinas em dependencias.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC351Wiz()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Wilker Valad³01/08/06³ xxxx ³ Alteracoes de tela e adequacao de log    ³±±
±±³            ³        ³      ³ unico para inconsistencias de promocao   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                       
Function AC351Wiz()  
Local lRet 			:= .T.
Local cDescFil		:= Space(TamSx3("JAF_DESC")[1])
Local cAlunFil		:= Space(TamSx3("JA2_NOME")[1])

Private cGrupoFil	:= Space(TamSx3("JAH_GRUPO")[1])
Private cCursoFil	:= Space(TamSx3("JAF_COD")[1])
Private cUnidFil	:= Space(TamSx3("JAH_UNIDAD")[1])
Private cTurnoFil	:= Space(TamSx3("JAH_TURNO")[1])
Private cAnoFil		:= GetNewPar( "MV_ACANOCR", Space(TamSx3("JAR_ANOLET")[1]) )  //Parametro que controla o Ano Letivo corrente 
Private cPeriodFil	:= GetNewPar( "MV_ACPERCR", Space(TamSx3("JAR_PERIOD")[1]))  //Parametro que controla o Periodo do Ano corrente
Private cPerLetFil	:= Space(TamSx3("JBK_PERLET")[1])
Private cTurmaFil	:= Space(TamSx3("JBK_TURMA")[1])

Private aNaoCic		:= {}

aAdd(aNaoCic,PadR(STR0048,200)+"1") //Sim
aAdd(aNaoCic,PadR(STR0049,200)+"2") //Nao

Private cNaoCic		:= ""
Private cRegDesc	:= ""
Private cGrpDesc	:= "" 
Private cCurDesc	:= ""
Private cDescUnid	:= ""
Private cDescTurno	:= "" 

Private aCursos     := {}
Private aLsCV060    := {}
Private oListOpcA
Private aListOutGrd := {}
Private cRegime   	:= Space(3) 
Private oWizard
Private oGrp1,oDescReg,oTpProm,oRegime,oRAFimFil,oRAIniFil,oSay1,oAlunFil,oCursoFil,oSay4,oUnidFil,oSay5,oTurnoFil,oDescFil,oSay2,oSay3,oAnoFil,oPeriodFil,oSay6,oPerLetFil,oSay0,oGrupoFil,oSay8,oTurmaFil,oChkAll,oArqLog
Private oStatus1
Private cDescReg  	:= Space(35)
Private lStatus1  	:= .F.  
Private aAlunos   	:= {}
Private lChk        := .F.
Private cArqLog     := "AC351WIZ"+Space(10)

Private lCombo		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua chamada de rotina que monta a tela de Wizard relativa³
//³a Geração de Pré-Matricula ou Matrícula Automatica.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC351MontW(@cGrupoFil,@cCursoFil,@cDescFil,@cUnidFil,@cTurnoFil,@cAnoFil,@cPeriodFil,@cPerLetFil,@cTurmaFil,@cAlunFil, cNaoCic)

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACMontWiz ºAutor  ³Denis D. Almeida    º Data ³  06/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta interface com Wizard para rotinas distintas           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC351MontW(cGrupoFil,cCursoFil,cDescFil,cUnidFil,cTurnoFil,cAnoFil,cPeriodFil,cPerLetFil,cTurmaFil,cAlunFil, cNaoCic)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de variáveis Locais do Sistema³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nX            := 0
Local nOpc			:= 3
Local aGrupos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FC"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_GRUPO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aTurnos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "F5"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_TURNO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aUnidades		:= aSort( ACToArray( "JA3" /*cAlias*/, 1/*nIndex*/,     /*cChave sem filial*/, {|| PadR(JA3->JA3_DESLOC,200)+JA3->JA3_CODLOC }/*bRet*/, .T./*lBranco*/, {|| JA3->JA3_TIPO == "1" }/*bFiltro*/) )
Local aRegime       := aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FI"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAF_REGIME")[1])}/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aCurPad       := {}
Local oBranco		:= LoadBitmap( GetResources(), "BR_BRANCO" )
Local oVerde 		:= LoadBitmap( GetResources(), "BR_VERDE" )
Local cAlias		:= GetNextAlias()
Local cNumRA        := ""
Local cAbertura     := ""
Local nLeftObj		:= 0

Private nOpca 		:= 2 
Private oMark  
Private cMark    	:= GetMark() 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de variáveis Default do sistema³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Mensagem de Abertura do Wizard
cAbertura := STR0003 //"O assistente irá auxiliá-lo no processo de geração de Matrícula Automatica ou geração de Pré-Matrícula, conforme especificações geridas pelo sistema."
cAbertura += STR0004 //" Na tela seguinte (botão <Avançar>), efetue os filtros necessários para posterior seleção, conforme parâmetros disponíveis na tela."
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega Cursos Disponíveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//AC060GRCUR( cNumRA, .T., 3 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a chamada de rotina que faz a montagem de cabeçalho  ³
//³padronizado para rotinas de geração de Matrícula automática ³
//³e Geração de Pré-Matrícula.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard := APWizard():New( STR0005,"",STR0006,cAbertura, {|| .T.},{|| .T.},,,, ) //"Assistente - Rotinas de Promoção"###"Rotinas de Promoção"
//Montagem do Segundo Painel

oWizard:NewPanel( STR0007, STR0008, {|| .T.}/*<bBack>*/, {|| CursorWait(),AC351Alun(@aLsCV060, @cGrupoFil, @cCursoFil, @cAnoFil, @cPeriodFil, @cUnidFil, @cTurnoFil, @cPerLetFil, @cTurmaFil, @cAlunFil, cNaoCic),CursorArrow(),.T. }/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) //"Seleção de Curso Vigente - Filtros"###"Filtre os cursos disponíveis, e clique em <Avançar>"

oGrp1 := TGROUP():Create(oWizard:oMPanel[2])
oGrp1:cName := "oGrp1"
oGrp1:cCaption := STR0009 //"Filtros"
oGrp1:nLeft := 0
oGrp1:nTop := 0
oGrp1:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
oGrp1:nHeight := 155
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

if lCombo
	TSay():New( 10, 087, {|| STR0011 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Regime"
	TSay():New( 31, 007, {|| STR0012 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Grupo"
	TSay():New( 31, 087, {|| STR0016 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 25/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Unidade"
	TSay():New( 31, 218, {|| STR0017 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Turno"
	TSay():New( 52, 007, {|| STR0013 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 25/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Curso"
	TSay():New( 52, 218, {|| STR0018 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Per.Letivo"
	TSay():New( 52, 248, {|| STR0019 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Turma"
else
	TSay():New( 10, 110/2, {|| STR0011 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Regime"
	TSay():New( 10, 293/2, {|| STR0012 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Grupo"
	TSay():New( 52, 014/2, {|| STR0013 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 25/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Curso"
	TSay():New( 52, 396/2, {|| STR0018 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Per.Letivo"
	TSay():New( 52, 458/2, {|| STR0019 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Turma"
	TSay():New( 31, 014/2, {|| STR0016 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 25/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Unidade"
	TSay():New( 31, 301/2, {|| STR0017 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Turno"
	
	if lNaoCic
		TSay():New( 52, 510/2, {|| STR0050 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //Nao ciclico
	endif
	
	TSay():New( 10, 173/2, {|| STR0014 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //Descricao
	TSay():New( 10, 357/2, {|| STR0014 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //Descricao
	TSay():New( 52, 083/2, {|| STR0014 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //Descricao
	TSay():New( 31, 080/2, {|| STR0014 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //Descricao
	TSay():New( 31, 362/2, {|| STR0014 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //Descricao
endif

TSay():New( 10, 007, {|| STR0015 } , oWizard:oMPanel[2],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Ano/Período"
   
oAnoFil := TGET():Create(oWizard:oMPanel[2])
oAnoFil:cName := "oAnoFil"
oAnoFil:nLeft := 14
oAnoFil:nTop := 35
oAnoFil:nWidth := 32
oAnoFil:nHeight := 21
oAnoFil:lShowHint := .F.
oAnoFil:lReadOnly := .F.
oAnoFil:Align := 0
oAnoFil:cVariable := "cAnoFil"
oAnoFil:bSetGet := {|u| If(PCount()>0,cAnoFil:=u,cAnoFil) }
oAnoFil:lVisibleControl := .T.
oAnoFil:lPassword := .F.
oAnoFil:lHasButton := .F.
oAnoFil:bWhen := {|| .T. }
oAnoFil:bValid := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3 , cNaoCic) }

oPeriodFil := TGET():Create(oWizard:oMPanel[2])
oPeriodFil:cName := "oPeriodFil"
oPeriodFil:nLeft := 55
oPeriodFil:nTop := 35
oPeriodFil:nWidth := 20
oPeriodFil:nHeight := 21
oPeriodFil:lShowHint := .F.
oPeriodFil:lReadOnly := .F.
oPeriodFil:Align := 0
oPeriodFil:cVariable := "cPeriodFil"
oPeriodFil:bSetGet := {|u| If(PCount()>0,cPeriodFil:=u,cPeriodFil) }
oPeriodFil:lVisibleControl := .T.
oPeriodFil:lPassword := .F.
oPeriodFil:lHasButton := .F. 
oPeriodFil:bWhen := {|| .T. }
oPeriodFil:bValid := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic )}

if lCombo
	oRegime := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oRegime:cName := "oRegime"
	oRegime:nLeft := 174
	oRegime:nTop := 35
	oRegime:nWidth := 250
	oRegime:nHeight := 21
	oRegime:lShowHint := .F.
	oRegime:lReadOnly := .F.
	oRegime:Align := 0
	oRegime:cVariable := "cRegime"
	oRegime:bSetGet := {|u| If(PCount()>0,cRegime:=u,cRegime) }
	oRegime:lVisibleControl := .T.
	oRegime:aItems := aRegime
	oRegime:nAt := 0
	oRegime:bChange := {|| oGrupoFil:bWhen:={||.T.}, AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	
	oGrupoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oGrupoFil:cName := "oGrupoFil"
	oGrupoFil:nLeft := 14
	oGrupoFil:nTop := 77
	oGrupoFil:nWidth := 150
	oGrupoFil:nHeight := 21
	oGrupoFil:lShowHint := .F.
	oGrupoFil:lReadOnly := .F.
	oGrupoFil:Align := 0
	oGrupoFil:cVariable := "cGrupoFil"
	oGrupoFil:bSetGet := {|u| If(PCount()>0,cGrupoFil:=u,cGrupoFil) }
	oGrupoFil:lVisibleControl := .T.
	oGrupoFil:aItems := aGrupos
	oGrupoFil:nAt := 0
	oGrupoFil:bWhen := {|| .F. }
	oGrupoFil:bChange := {|| aCurPad := AC351Cursos( cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, aCurPad ), oCursoFil:aItems := aClone( aCurPad ), oCursoFil:Refresh(), AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ),,oCursoFil:bWhen:={||.T.} }
	
	oUnidFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oUnidFil:cName := "oUnidFil"
	oUnidFil:nLeft := 174
	oUnidFil:nTop := 77
	oUnidFil:nWidth := 250
	oUnidFil:nHeight := 21
	oUnidFil:lShowHint := .F.
	oUnidFil:lReadOnly := .F.
	oUnidFil:Align := 0
	oUnidFil:cVariable := "cUnidFil"
	oUnidFil:bSetGet := {|u| If(PCount()>0,cUnidFil:=u,cUnidFil) }
	oUnidFil:lVisibleControl := .T.
	oUnidFil:aItems := aUnidades
	oUnidFil:nAt := 0 
	oUnidFil:bWhen := {|| .T. }
	oUnidFil:bChange := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	
	oTurnoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oTurnoFil:cName := "oTurnoFil"
	oTurnoFil:nLeft := 435
	oTurnoFil:nTop := 77
	oTurnoFil:nWidth := 130
	oTurnoFil:nHeight := 21
	oTurnoFil:lShowHint := .F.
	oTurnoFil:lReadOnly := .F.
	oTurnoFil:Align := 0
	oTurnoFil:cVariable := "cTurnoFil"
	oTurnoFil:bSetGet := {|u| If(PCount()>0,cTurnoFil:=u,cTurnoFil) }
	oTurnoFil:lVisibleControl := .T.
	oTurnoFil:aItems := aTurnos
	oTurnoFil:nAt := 0   
	oTurnoFil:bWhen := {|| .T. }
	oTurnoFil:bChange := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	
	oCursoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oCursoFil:cName := "oCursoFil"
	oCursoFil:nLeft := 14
	oCursoFil:nTop := 118
	oCursoFil:nWidth := 410
	oCursoFil:nHeight := 21
	oCursoFil:lShowHint := .F.
	oCursoFil:lReadOnly := .F.
	oCursoFil:Align := 0
	oCursoFil:cVariable := "cCursoFil"
	oCursoFil:bSetGet := {|u| If(PCount()>0,cCursoFil:=u,cCursoFil) }
	oCursoFil:lVisibleControl := .T.
	oCursoFil:aItems := aCurPad
	oCursoFil:nAt := 0                
	oCursoFil:bValid := {|| oAnoFil:SetFocus(), oAnoFil:bWhen:={||.T.} }
	oCursoFil:bChange := {|| ,oGrupoFil:bWhen:={||.T.},oUnidFil:bWhen:={||.T.},oTurnoFil:bWhen:={||.T.},oPerLetFil:bWhen:={||.T.},oTurmaFil:bWhen:={||.T.}, AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	
	oPerLetFil := TGET():Create(oWizard:oMPanel[2])
	oPerLetFil:cName := "oPerLetFil"
	oPerLetFil:nLeft := 435
	oPerLetFil:nTop := 118
	oPerLetFil:nWidth := 50
	oPerLetFil:nHeight := 21
	oPerLetFil:lShowHint := .F.
	oPerLetFil:lReadOnly := .F.
	oPerLetFil:Align := 0
	oPerLetFil:cVariable := "cPerLetFil"
	oPerLetFil:bSetGet := {|u| If(PCount()>0,cPerLetFil:=u,cPerLetFil) }
	oPerLetFil:lVisibleControl := .T.
	oPerLetFil:lPassword := .F.
	oPerLetFil:lHasButton := .F.
	oPerLetFil:bWhen := {|| .T. }
	oPerLetFil:bValid := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	
	oTurmaFil := TGET():Create(oWizard:oMPanel[2])
	oTurmaFil:cName := "oTurmaFil"
	oTurmaFil:nLeft := 495 
	oTurmaFil:nTop := 118
	oTurmaFil:nWidth := 60
	oTurmaFil:nHeight := 21
	oTurmaFil:lShowHint := .F.
	oTurmaFil:lReadOnly := .F.
	oTurmaFil:Align := 0
	oTurmaFil:cVariable := "cTurmaFil"
	oTurmaFil:bSetGet := {|u| If(PCount()>0,cTurmaFil:=u,cTurmaFil) }
	oTurmaFil:lVisibleControl := .T.
	oTurmaFil:lPassword := .F.
	oTurmaFil:lHasButton := .F. 
	oTurmaFil:bWhen := {|| .T. }
	oTurmaFil:bValid := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }

else
  	    /***************************************************************************************************/
	oRegime := TGET():Create(oWizard:oMPanel[2])
	oRegime:cName := "oRegime"
    oRegime:cF3 := "FI"
	oRegime:nLeft := 110
	oRegime:nTop := 35
	oRegime:nWidth := 48
	oRegime:nHeight := 21
	oRegime:lShowHint := .F.
	oRegime:lReadOnly := .F.
	oRegime:Align := 0
	oRegime:cVariable := "cRegime"
	oRegime:bSetGet := {|u| If(PCount()>0,cRegime:=u,cRegime) }
	oRegime:lVisibleControl := .T.
//	oRegime:bChange := {|| oGrupoFil:bWhen:={||.T.}, AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3 ) }
	oRegime:bValid := {|| Eval( {|| cRegDesc := if(Empty(cRegime),"", Tabela("FI",cRegime,.F.)),.T.}) .and. (Empty(cRegime) .or. ExistCpo("SX5", "FI" +cRegime)) .and. AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic) }    

	oRegDesc := TGET():Create(oWizard:oMPanel[2])
	oRegDesc:cName := "oRegDesc"
	oRegDesc:nLeft := 173
	oRegDesc:nTop := 35
	oRegDesc:nWidth := 100
	oRegDesc:nHeight := 21
	oRegDesc:lShowHint := .F.
	oRegDesc:lReadOnly := .F.
	oRegDesc:Align := 0
	oRegDesc:cVariable := "cRegDesc"
	oRegDesc:bSetGet := {|u| If(PCount()>0,cRegDesc:=u,cRegDesc) }
	oRegDesc:lVisibleControl := .T.
    oRegDesc:bWhen := {|| .F. }

   	oGrupoFil := TGET():Create(oWizard:oMPanel[2])
	oGrupoFil:cName := "oGrupoFil"
	oGrupoFil:nLeft := 293
	oGrupoFil:nTop := 35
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
	oGrupoFil:bValid  := {|| (Empty(cGrupoFil) .or. ExistCpo("SX5","FC"+cGrupoFil)) .and. Eval({|| cGrpDesc := if( Empty(cGrupoFil),"", Tabela("FC",cGrupoFil,.F.)),.T.}) .and. AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }

	oGrpDesc := TGET():Create(oWizard:oMPanel[2])
	oGrpDesc:cName := "oGrpDesc"
	oGrpDesc:nLeft := 357
	oGrpDesc:nTop := 35
	oGrpDesc:nWidth := 207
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

//************************************************unidades
	oUnidFil := TGET():Create(oWizard:oMPanel[2])
	oUnidFil:cName := "oUnidFil"
	oUnidFil:cF3 := "JA3"
	oUnidFil:nLeft := 14
	oUnidFil:nTop := 77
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
	oUnidFil:bValid := {|| (Empty(cUnidFil) .or. ExistCpo("JA3",cUnidFil)) .and. Eval( {|| cDescUnid := if( Empty(cUnidFil), "", Posicione("JA3",1,xFilial("JA3")+cUnidFil, "JA3_DESLOC") ) , .T.} ) .and. AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic )}

	oDescUnid := TGET():Create(oWizard:oMPanel[2])
	oDescUnid:cName := "oDescUnid"
	oDescUnid:nLeft := 80
	oDescUnid:nTop := 77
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

	//turno
	oTurnoFil := TGET():Create(oWizard:oMPanel[2])
	oTurnoFil:cName := "oTurnoFil"
    oTurnoFil:cF3 := "F5"
	oTurnoFil:nLeft := 301
	oTurnoFil:nTop := 77
	oTurnoFil:nWidth := 49
	oTurnoFil:nHeight := 21
	oTurnoFil:lShowHint := .F.
	oTurnoFil:lReadOnly := .F.
	oTurnoFil:Align := 0
	oTurnoFil:cVariable := "cTurnoFil"
	oTurnoFil:bSetGet := {|u| If(PCount()>0,cTurnoFil:=u,cTurnoFil) }
	oTurnoFil:lVisibleControl := .T.
	oTurnoFil:bWhen := {|| !Empty(cGrupoFil) }
	oTurnoFil:bValid := {|| (Empty(cTurnoFil) .or. ExistCpo("SX5","F5"+cTurnoFil)) .and. Eval({|| cDescTurno := if(Empty(cTurnoFil),"", Tabela("F5",cTurnoFil,.F.)),.T.}) .and. AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }	
	
	oDescTurno := TGET():Create(oWizard:oMPanel[2])
	oDescTurno:cName := "oDescTurno"
	oDescTurno:nLeft := 362
	oDescTurno:nTop := 77
	oDescTurno:nWidth := 204
	oDescTurno:nHeight := 21
	oDescTurno:lShowHint := .F.
	oDescTurno:lReadOnly := .F.
	oDescTurno:Align := 0
	oDescTurno:cVariable := "cDescTurno"
	oDescTurno:bSetGet := {|u| If(PCount()>0,cDescTurno:=u,cDescTurno) }
	oDescTurno:lVisibleControl := .T.
	oDescTurno:bWhen := {|| .F. }

/********************************************** curso padrao **********************************/
    oCursoFil := TGET():Create(oWizard:oMPanel[2])
	oCursoFil:cF3 := "JAF"
	oCursoFil:cName := "oCursoFil"
	oCursoFil:nLeft := 14
	oCursoFil:nTop := 119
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
//CursoFil:bWhen := {|| !Empty(cGrupoFil) }
	oCursoFil:bValid := {|| (Empty(cCursoFil) .or. ExistCpo("JAF",cCursoFil,1)) .and. Eval( {|| cCurDesc := if( Empty(cCursoFil), "", Posicione("JAF",1,xFilial("JAF")+cCursoFil,"JAF_DESC") ) , .T.} ) .and. AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	
	oCurDesc := TGET():Create(oWizard:oMPanel[2])
	oCurDesc:cName := "oCurDesc"
	oCurDesc:nLeft := 83
	oCurDesc:nTop := 119
	oCurDesc:nWidth := 300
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
	
	oPerLetFil := TGET():Create(oWizard:oMPanel[2])
	oPerLetFil:cName := "oPerLetFil"
	oPerLetFil:nLeft := 396
	oPerLetFil:nTop := 119
	oPerLetFil:nWidth := 50
	oPerLetFil:nHeight := 21
	oPerLetFil:lShowHint := .F.
	oPerLetFil:lReadOnly := .F.
	oPerLetFil:Align := 0
	oPerLetFil:cVariable := "cPerLetFil"
	oPerLetFil:bSetGet := {|u| If(PCount()>0,cPerLetFil:=u,cPerLetFil) }
	oPerLetFil:lVisibleControl := .T.
	oPerLetFil:lPassword := .F.
	oPerLetFil:lHasButton := .F.
	oPerLetFil:bWhen := {|| .T. }
	oPerLetFil:bValid := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	
	oTurmaFil := TGET():Create(oWizard:oMPanel[2])
	oTurmaFil:cName := "oTurmaFil"
	oTurmaFil:nLeft := 458
	oTurmaFil:nTop := 119
	oTurmaFil:nWidth := 45
	oTurmaFil:nHeight := 21
	oTurmaFil:lShowHint := .F.
	oTurmaFil:lReadOnly := .F.
	oTurmaFil:Align := 0
	oTurmaFil:cVariable := "cTurmaFil"
	oTurmaFil:bSetGet := {|u| If(PCount()>0,cTurmaFil:=u,cTurmaFil) }
	oTurmaFil:lVisibleControl := .T.
	oTurmaFil:lPassword := .F.
	oTurmaFil:lHasButton := .F. 
	oTurmaFil:bWhen := {|| .T. }
	oTurmaFil:bValid := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	
	if lNaoCic
		oNaoCic := TCOMBOBOX():Create(oWizard:oMPanel[2])
		oNaoCic:cName := "oNaoCic"
		oNaoCic:nLeft := 510
		oNaoCic:nTop := 119
		oNaoCic:nWidth := 55
		oNaoCic:nHeight := 21
		oNaoCic:lShowHint := .F.
		oNaoCic:lReadOnly := .F.
		oNaoCic:Align := 0
		oNaoCic:cVariable := "cNaoCic"
		oNaoCic:bSetGet := {|u| If(PCount()>0,cNaoCic:=u,cNaoCic) }
		oNaoCic:lVisibleControl := .T.
		oNaoCic:aItems := aNaoCic
		oNaoCic:nAt := 2             
		oNaoCic:bChange := {|| AC351FilCr(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, , , .F., cNumra, 3, cNaoCic ) }
	endif
endif

oChkAll := TCHECKBOX():Create(oWizard:oMPanel[2])
oChkAll:cName := "oChkAll"
oChkAll:cCaption := STR0051 //Marcar todos
oChkAll:nLeft := 05
oChkAll:nTop := 155
oChkAll:nWidth := 300
oChkAll:nHeight := 17
oChkAll:lShowHint := .T.
oChkAll:lReadOnly := .F.
oChkAll:cVariable := "lChk"
oChkAll:bSetGet := {|u| If(PCount()>0,lChk:=u,lChk) }	
oChkAll:Align := 0
oChkAll:lVisibleControl := .T.
oChkAll:bChange := {|| Ac351MkAll(@oListOpcA, lChk), oListOpcA:Refresh() }

@ 78,60	SAY STR0052 SIZE  250,07 OF oWizard:oMPanel[2] PIXEL COLOR CLR_BLUE //O filtro será executado após as informações de ano, periodo, grupo, unidade e turno

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a ListBox com as opcoes de curso.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 90,00 LISTBOX oListOpcA Fields HEADER "",STR0013,STR0014,STR0020,STR0021,STR0014,STR0017,STR0014,STR0019,STR0022,STR0016,STR0014 SIZE 280,45 OF oWizard:oMPanel[2] PIXEL	//"Curso"###"Descrição"###"Período Letivo"###"Habilitação"###"Descrição"###"Turno"###"Descrição"###"Turma"###"Ano"###"Unidade"###"Descrição" //"Curso"###"Descrição"###"Período Letivo"###"Habilitacao"###"Descrição"###"Turno"###"Descrição"###"Turma"###"Ano"###"Unidade"###"Descrição"
               
if !Empty(aCursos)
	aCursos := aSort( aCursos,,, {|x,y| x[2] < y[2]} )
	if Len(aLsCV060) > 0
		if Empty(aLsCV060[1,2])
			aLsCV060 := {}
			aLsCV060 := AClone(aCursos)
		endif
	endif
endif

if Len(aLsCV060) == 0
	aAdd( aLsCV060, { .F., "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", 0 } )
endif

oListOpcA:SetArray(aLsCV060)  
oListOpcA:bLine := { || {  	if( aLsCV060[oListOpcA:nAt, 1], oMarked, oNoMarked),;	// Status
							aLsCV060[oListOpcA:nAt,02],; 	// Codigo do Curso
							aLsCV060[oListOpcA:nAt,03],; 	// Descricao
							aLsCV060[oListOpcA:nAt,04],; 	// Periodo Letivo
							aLsCV060[oListOpcA:nAt,17],; 	// Habilitacao
							aLsCV060[oListOpcA:nAt,18],; 	// Descricao
							aLsCV060[oListOpcA:nAt,05],; 	// Turno
							aLsCV060[oListOpcA:nAt,06],; 	// Descricao
							aLsCV060[oListOpcA:nAt,07],; 	// Turma
							aLsCV060[oListOpcA:nAt,14],;	// Ano Letivo
							aLsCV060[oListOpcA:nAt,10],;	// Codigo da Unidade
							aLsCV060[oListOpcA:nAt,11] }}   // Descricao da Unidade
oListOpcA:blDblClick := { || aLsCV060[oListOpcA:nAt,1] := !aLsCV060[oListOpcA:nAt,1], oListOpcA:Refresh() }                      

//Montagem do Terceiro Painel
oWizard:NewPanel( STR0023, STR0024, {|| CursorWait(), ACDesMall(oMark,aAlunos),nOpca:=1, CursorArrow(), .T.}/*<bBack>*/, {|| CursorWait(),  AC351Prom(aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, cAlunFil, @aAlunos, cRegime),CursorArrow(),.T.}/*<bNext>*/, {|| .T. }/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) 
//Montagem do Quarto Painel
oWizard:NewPanel( STR0027, STR0053, {|| nOpca:=1,.T.}/*<bBack>*/, {||.T.}/*<bNext>*/, {|| .T. }/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) //"Promoção Automática" 
TSay():New( 010, 007, {|| STR0028 }	, oWizard:oMPanel[4],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 300/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Processamento de informações finalizado, favor em caso de inconsistências retorne e refaça a consulta."
oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )
    
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC351Alun ºAutor  ³Denis D. Almeida    º Data ³  07/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua filtros relativos a parametros passados na função    º±±
±±º          ³Alunos que encontram-se Matriculados no Curso Vigente       º±±
±±º          ³ou em outras Grades Curriculares       					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC351Alun(aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil,cAlunFil, cNaoCic)
Local nI        := 0
Local cIn       := "" // armazena as informacoes dos cursos vigentes que irao fazer parte da pesquisa
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de variaveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRet      := .T.
Local cQuery    := ""
Local cArqTrbAl := CriaTrab(,.F.)
Local aAlunosOut:= {}
Local nCont     := 1
Local nPos,nInd := 0
Local lOutCur   := .F.
Local cCodCur   := ""
Local cArqTRB   := ""
Local cInd1TRB  := ""  
Local aCpos     := {}
Local cRAIniFil := Space(Tamsx3("JA2_NUMRA")[1])
Local cRAFimFil := Space(Tamsx3("JA2_NUMRA")[1])    
Local aAuxCur   := {}

// Cria arquivo de Trabalho para a tabela JBY
Local aCampoTRB :=	{ { "TRB_OK"  , "C", 2, 0 },;
					{ "TRB_NUMRA" , "C", Tamsx3("JA2_NUMRA")[1], 0 },;
					{ "TRB_NOME"  , "C", Tamsx3("JA2_NOME")[1], 0 },;
					{ "TRB_CODCUR", "C", Tamsx3("JBE_CODCUR")[1], 0 },;
					{ "TRB_DESCRI", "C", Tamsx3("JAH_DESC")[1], 0 },;
					{ "TRB_PERLET", "C", Tamsx3("JBE_PERLET")[1], 0 },;
					{ "TRB_HABILI", "C", Tamsx3("JBE_HABILI")[1], 0 },; 
					{ "TRB_HABDES", "C", Tamsx3("JDK_DESC")[1], 0 },;
					{ "TRB_TURMA" , "C", Tamsx3("JBE_TURMA")[1], 0 },;
					{ "TRB_OUTCUR", "C", Tamsx3("JC7_OUTCUR")[1], 0 },;  
					{ "TRB_OUTDES", "C", Tamsx3("JAH_DESC")[1], 0 },;
					{ "TRB_OUTPER", "C", Tamsx3("JC7_OUTPER")[1], 0 },;
					{ "TRB_OUTHAB", "C", Tamsx3("JC7_OUTHAB")[1], 0 },; 
					{ "TRB_OUTHDE", "C", Tamsx3("JDK_DESC")[1], 0 },;
					{ "TRB_OUTTUR", "C", Tamsx3("JC7_OUTTUR")[1], 0 } }

Default cNaoCic := ""

cNaoCic := if(!Empty(cNaoCic),Substr(cNaoCic,201),"")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Arquivo de Trabalho que tera as datas de realizacao de prova.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  

if Select("TRB") > 0
	TRB->( dbCloseArea() )         
	dbselectarea("JA2")
endif
cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice 1 do Arquivo de Trabalho com as datas de prova para o candidato ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cInd1TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd1TRB,"TRB_NUMRA+TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA",,,STR0029)  //"Gerando arquivo de trabalho..."
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre os indices do Arquivo de Trabalho.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbSetIndex(cInd1TRB + OrdBagExt())
CursorWait()

aAlunos := {}

if !Empty(cRegime)
	cRegime := if(lCombo, Substr(cRegime,201), cRegime)
endif                                                                               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Separar os cursos que nao foram selecionados pelo usuario   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for nI := 1 to len( aLsCV060 )                                 
    if aLsCV060[nI][1] 
        cIn += "'" + aLsCV060[nI][2] + aLsCV060[nI][4] + aLsCV060[nI][17] + aLsCV060[nI][7] + "'," // codcur+perlet+habilit+turma
    endif
next nI
cIn := Substr(cIn,1,len(cIn)-1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Colocar em ordem de codigo de curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
aAuxCur  := AClone( aLsCV060 )
aLsCV060 := aSort( aLsCV060,,, {|x,y| x[2] < y[2]} )

if Len(aLsCV060) > 0 .and. !Empty(cIn)
	//Curso no range selecionado
	if Len(aLsCV060) > 1
		cCursoIni := aLsCV060[nCont,2]
		cCursoFim := aLsCV060[Len(aLsCV060),2]
	else
		cCursoIni := aLsCV060[nCont,2]
		cCursoFim := cCursoIni
	endif                           
	
//Seleção de Alunos / Curso Vigente
	cQuery := " select "
	cQuery += " 	jbe.jbe_numra, "
	cQuery += "  	ja2.ja2_nome,	 "
	cQuery += " 	jbe.jbe_codcur, "
	cQuery += " 	jah.jah_desc, "
	cQuery += " 	jbe.jbe_perlet, "
	cQuery += " 	jbe.jbe_habili, "
	cQuery += " 	jbe.jbe_turma "
	cQuery += "    from "+RetSqlName("JBE")+" jbe, "
	cQuery += " 	"+RetSqlName("JA2")+" ja2, "
	cQuery += " 	"+RetSqlName("JAH")+" jah, "
	cQuery += " 	"+RetSqlName("JAF")+" jaf, "
	cQuery += " 	"+RetSqlName("JAR")+" jar, "
	if !Empty(cNaoCic) .and. cNaoCic == "1"
		cQuery += " 	"+RetSqlName("SE1")+" se1, "
	endif
	cQuery += " 	"+RetSqlName("JBK")+" jbk	 "
	cQuery += "   where jbe.jbe_filial='"+xFilial("JBE")+"' "
	cQuery += "    and  jbe.d_e_l_e_t_<>'*'	 "
	cQuery += "    and  jah.jah_filial='"+xFilial("JAH")+"' "
	cQuery += "    and  jah.d_e_l_e_t_<>'*' "
	cQuery += "    and  jaf.jaf_filial='"+xFilial("JAF")+"' "
	cQuery += "    and  jaf.d_e_l_e_t_<>'*' "
	cQuery += "    and  jar.jar_filial='"+xFilial("JAR")+"' "
	cQuery += "    and  jar.d_e_l_e_t_<>'*' "
	cQuery += "    and  ja2.ja2_filial='"+xFilial("JA2")+"' "
	cQuery += "    and  ja2.d_e_l_e_t_<>'*'	 "
	cQuery += "    and  jbk.jbk_filial='"+xFilial("JBK")+"' "
	cQuery += "    and  jbk.d_e_l_e_t_<>'*'	 "
	cQuery += "    and  jbe.jbe_codcur = jah.jah_codigo "
	cQuery += "    and  jah.jah_curso  = jaf.jaf_cod "
	cQuery += "    and  jbe.jbe_numra  = ja2.ja2_numra "
	cQuery += "    and  jbe.jbe_codcur = jar.jar_codcur "
	cQuery += "    and  jbe.jbe_perlet = jar.jar_perlet "
	cQuery += "    and  jbe.jbe_codcur = jbk.jbk_codcur "
	cQuery += "    and  jbe.jbe_perlet = jbk.jbk_perlet "
	cQuery += "    and  jbe.jbe_turma  = jbk.jbk_turma "
	cQuery += "    and  jbe.jbe_habili = jbk.jbk_habili  "
	cQuery += "    and  jbe.jbe_codcur between '"+cCursoIni+"' and '"+cCursoFim+"' "  
    
	// caso o curso seja nao ciclico somente trará os alunos que tenham pago o título
    if !Empty(cNaoCic) .and. cNaoCic == "1"
    	cQuery += " and se1.d_e_l_e_t_ = ' ' "
    	cQuery += " and se1.e1_filial = '"+xFilial("SE1")+"' "
    	cQuery += " and se1.e1_numra  = jbe.jbe_numra "
    	cQuery += " and se1.e1_nrdoc  = jbe.jbe_codcur "
    	cQuery += " and se1.e1_saldo = 0 "
    endif
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica quais sao os cursos que devem sair da pesquisa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !Empty(cIn)   
		if lMSSQL
		   cQuery +=" 	and jbe.jbe_codcur + jbe.jbe_perlet + jbe.jbe_habili + jbe.jbe_turma in ( " + cIn + " ) "
		elseif lMySQL
		   cQuery +=" 	and Concat( jbe.jbe_codcur, jbe.jbe_perlet, jbe.jbe_habili, jbe.jbe_turma ) in ( " + cIn + " ) "
		else
		   cQuery +=" 	and jbe.jbe_codcur||jbe.jbe_perlet||jbe.jbe_habili||jbe.jbe_turma in ( " + cIn + " ) "
		endif
	endif                                                                              
	
	if !empty(cPerLetFil) 
		cQuery += "    and  jbe.jbe_perlet in ('"+cPerLetFil+"') "
	endif                 
	if !empty(cTurmaFil) 
		cQuery += "    and  jbe.jbe_turma in ('"+cTurmaFil+"') "
	endif                                
	if !empty(cPeriodFil) 
		cQuery += "    and  jar.jar_period in ('"+cPeriodFil+"') "
	endif 
	if !empty(cAnoFil) 
		cQuery += "    and  jar.jar_anolet in ('"+cAnoFil+"') "
	endif
	if !empty(cRegime) 
		cQuery += "    and  jaf.jaf_regime in ('"+cRegime+"') "
	endif	
	cQuery += "    and  jbe.jbe_ativo in ('1') "
	cQuery += "    and  jbe.jbe_situac in ('2')	 "
	cQuery += " group by "
	cQuery += " 	jbe.jbe_numra, "
	cQuery += " 	ja2.ja2_nome, "
	cQuery += " 	jbe.jbe_codcur, "
	cQuery += " 	jah.jah_desc, "
	cQuery += " 	jbe.jbe_perlet, "
	cQuery += " 	jbe.jbe_habili, "
	cQuery += " 	jbe.jbe_turma	 "
	cQuery += " order by "
	cQuery += " 	jbe.jbe_codcur "

	cQuery := ChangeQuery(cQuery)
	if Select("cArqTrbAl") > 0
		(cArqTrbAl)->( dbCloseArea() )
	endif
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrbAl, .F., .F. )
	//Verifica se Existem alunos de outras turmas
	JC7->( dbSetOrder(6) )
	//Verifica Alunos existentes para o range de Cursos Vigente selecionados na tela anterior Wizard
	(cArqTrbAl)->( dbGoTop() )
	while (cArqTrbAl)->( !eof() )
		lOutCur := .F.
		//Cursos diferentes retorna o valor do lStop para verificar Alunos de outras Turmas
		if cCodCur <> (cArqTrbAl)->JBE_CODCUR
			//Verifica se Existem alunos de outras turmas
			if JC7->( dbSeek( xFilial("JC7")+(cArqTrbAl)->JBE_CODCUR+(cArqTrbAl)->JBE_PERLET+(cArqTrbAl)->JBE_HABILI+(cArqTrbAl)->JBE_TURMA ) )
				while JC7->( !eof() .and. xFilial("JC7")+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR == xFilial("JC7")+(cArqTrbAl)->JBE_CODCUR+(cArqTrbAl)->JBE_PERLET+(cArqTrbAl)->JBE_HABILI+(cArqTrbAl)->JBE_TURMA )					
				    nPos := Ascan( aAlunosOut, {|x| x[1]+x[3]+x[5]+x[6]+x[7]+x[8]+x[9]+x[10]+x[11] ==;
				    							 JC7->JC7_NUMRA+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA+;
				   	 							 JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB+JC7->JC7_OUTTUR } )
					if !nPos > 0
						aAdd( aAlunosOut, { JC7->JC7_NUMRA,;
						Posicione("JA2",1,xFilial("JA2")+JC7->JC7_NUMRA,"JA2_NOME"),;
						JC7->JC7_CODCUR,;
						Posicione("JAH",1,xFilial("JAH")+JC7->JC7_CODCUR,"JAH_DESC"),;
						JC7->JC7_PERLET,;
						JC7->JC7_HABILI,;
						JC7->JC7_TURMA,;
						JC7->JC7_OUTCUR,;
						JC7->JC7_OUTPER,;
						JC7->JC7_OUTHAB,;
						JC7->JC7_OUTTUR,;
						"2" } )
						nPos := 1
					endif
					JC7->( dbSkip() )
				end
				if !nPos > 0
					lOutCur := .T.
				endif
			endif
			cCodCur := (cArqTrbAl)->JBE_CODCUR
		else
			lOutCur := .F.
			cCodCur := (cArqTrbAl)->JBE_CODCUR
		endif
		//Alunos que não cursam em outras Grades - Curso Ativo - Original
		if !lOutCur
			nPos := Ascan( aAlunos, {|x| x[1]+x[3]+x[5]+x[6]+x[7] == (cArqTrbAl)->JBE_NUMRA+(cArqTrbAl)->JBE_CODCUR+(cArqTrbAl)->JBE_PERLET+(cArqTrbAl)->JBE_HABILI+(cArqTrbAl)->JBE_TURMA } )
			if !nPos > 0
				aAdd( aAlunos, { (cArqTrbAl)->JBE_NUMRA,;
				(cArqTrbAl)->JA2_NOME,;
				(cArqTrbAl)->JBE_CODCUR,;
				(cArqTrbAl)->JAH_DESC,;
				(cArqTrbAl)->JBE_PERLET,;
				(cArqTrbAl)->JBE_HABILI,;
				(cArqTrbAl)->JBE_TURMA,;
				"",;
				"",;
				"",;
				"",;
				"1" } )
			endif
		endif
		(cArqTrbAl)->( dbSkip() )
	end
endif

For nInd := 1 to Len(aAlunos)  
	RecLock("TRB",.T.)
	TRB->TRB_OK 	:= "  "
	TRB->TRB_NUMRA  := aAlunos[nInd,1]
	TRB->TRB_NOME 	:= aAlunos[nInd,2]
	TRB->TRB_CODCUR := aAlunos[nInd,3]
	TRB->TRB_DESCRI := aAlunos[nInd,4]
	TRB->TRB_PERLET := aAlunos[nInd,5]
	TRB->TRB_HABILI := aAlunos[nInd,6]
	TRB->TRB_HABDES := iif(!Empty(aAlunos[nInd,6]),Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,6],"JDK_DESC"),"")
	TRB->TRB_TURMA 	:= aAlunos[nInd,7]
	TRB->TRB_OUTCUR := aAlunos[nInd,8]
	TRB->TRB_OUTDES := iif(!Empty(aAlunos[nInd,8]),Posicione("JAH",1,xFilial("JAH")+aAlunos[nInd,8],"JAH_DESC"),"")
	TRB->TRB_OUTPER := aAlunos[nInd,9]
	TRB->TRB_OUTHAB := aAlunos[nInd,10]
	TRB->TRB_OUTHDE := iif(!Empty(aAlunos[nInd,10]),Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,10],"JDK_DESC"),"")
	TRB->TRB_OUTTUR := aAlunos[nInd,11]
	TRB->( MsUnlock() )
Next nInd 

aAdd( aCpos, { "TRB_OK"  , , " ", "" } )
aAdd( aCpos, { "TRB_NUMRA" , , STR0030, "@!" } ) //"Numra"
aAdd( aCpos, { "TRB_NOME"  , , STR0031, "@!" } ) //"Nome"
aAdd( aCpos, { "TRB_CODCUR", , STR0013, "@!" } ) //"Curso"
aAdd( aCpos, { "TRB_DESCRI", , STR0032, "@!" } ) //"Descricao"
aAdd( aCpos, { "TRB_PERLET", , STR0033, "@!" } ) //"Perlet"
aAdd( aCpos, { "TRB_HABILI", , STR0021, "@!" } )   //"Habilitacao"
aAdd( aCpos, { "TRB_HABDES", , STR0032, "@!" } ) //"Descricao"
aAdd( aCpos, { "TRB_TURMA" , , STR0019, "@!" } ) //"Turma"
aAdd( aCpos, { "TRB_OUTCUR", , STR0034, "@!" } )    //"OutCurso"
aAdd( aCpos, { "TRB_OUTDES", , STR0032, "@!" } ) //"Descricao"
aAdd( aCpos, { "TRB_OUTPER", , STR0035, "@!" } ) //"OutPerlet"
aAdd( aCpos, { "TRB_OUTHAB", , STR0036, "@!" } ) //"OutHabili"
aAdd( aCpos, { "TRB_OUTHDE", , STR0032, "@!" } ) //"Descricao"
aAdd( aCpos, { "TRB_OUTTUR", , STR0037, "@!" } ) //"OutTurma"

TRB->( dbGoTop() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Mark Browse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Seleção de Todas opções ticadas no checkbox
oStatus1 := TCHECKBOX():Create(oWizard:oMPanel[3])
oStatus1:cName := "oStatus1"
oStatus1:cCaption := STR0038  //"Marcar Todas"
oStatus1:nLeft := 14
oStatus1:nTop := 18
oStatus1:nWidth := 150
oStatus1:nHeight := 17
oStatus1:lShowHint := .F.
oStatus1:lReadOnly := .F.
oStatus1:Align := 0
oStatus1:cVariable := "lStatus1"
oStatus1:bSetGet := {|u| If(PCount()>0,lStatus1:=u,lStatus1) }
oStatus1:lVisibleControl := .T.
oStatus1:bChange := {|| AC351MAll(@oMark,cMark,lStatus1,aAlunos),oMark:oBrowse:Refresh() }

TSay():New( 010, 110, {|| STR0039 }	, oWizard:oMPanel[3],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 45/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Nome do Aluno"
TSay():New( 108, 007, {|| STR0040 }	, oWizard:oMPanel[3],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 45/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"RA Inicial"
TSay():New( 108, 110, {|| STR0041 }	, oWizard:oMPanel[3],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 45/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"RA Final"
TSay():New( 125, 007, {|| "Nome Log" }	, oWizard:oMPanel[3],,,,  , /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 45/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"RA Final"

//Filtragem de Alunos por Nome
oAlunFil := TGET():Create(oWizard:oMPanel[3])
oAlunFil:cName := "oAlunFil"
oAlunFil:nLeft := 300
oAlunFil:nTop := 18
oAlunFil:nWidth := 200
oAlunFil:nHeight := 21
oAlunFil:lShowHint := .F.
oAlunFil:lReadOnly := .F.
oAlunFil:Align := 0
oAlunFil:cVariable := "cAlunFil"
oAlunFil:bSetGet := {|u| If(PCount()>0,cAlunFil:=u,cAlunFil) }
oAlunFil:lVisibleControl := .T.
oAlunFil:lPassword := .F.
oAlunFil:lHasButton := .F. 
oAlunFil:bWhen := {|| .T. }
oAlunFil:bValid := {|| AC351FilAl(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, @cAlunFil, @aAlunos, @cRAIniFil, @cRAFimFil,.F.),oMark:oBrowse:Refresh(.T.) }
//Range de RA's
oRAIniFil := TGET():Create(oWizard:oMPanel[3])
oRAIniFil:cName := "oRAIniFil"
oRAIniFil:nLeft := 80
oRAIniFil:nTop := 215
oRAIniFil:nWidth := 120
oRAIniFil:nHeight := 21
oRAIniFil:lShowHint := .F.
oRAIniFil:lReadOnly := .F.
oRAIniFil:Align := 0
oRAIniFil:cVariable := "cRAIniFil"
oRAIniFil:bSetGet := {|u| If(PCount()>0,cRAIniFil:=u,cRAIniFil) }
oRAIniFil:lVisibleControl := .T.
oRAIniFil:lPassword := .F.
oRAIniFil:lHasButton := .F. 
oRAIniFil:bWhen := {|| .T. }
oRAIniFil:cF3 := "JA2"
//Range de RA's
oRAFimFil := TGET():Create(oWizard:oMPanel[3])
oRAFimFil:cName := "oRAFimFil"
oRAFimFil:nLeft := 300
oRAFimFil:nTop := 215
oRAFimFil:nWidth := 120
oRAFimFil:nHeight := 21
oRAFimFil:lShowHint := .F.
oRAFimFil:lReadOnly := .F.
oRAFimFil:Align := 0
oRAFimFil:cVariable := "cRAFimFil"
oRAFimFil:bSetGet := {|u| If(PCount()>0,cRAFimFil:=u,cRAFimFil) }
oRAFimFil:lVisibleControl := .T.
oRAFimFil:lPassword := .F.
oRAFimFil:lHasButton := .F. 
oRAFimFil:bWhen := {|| .T. }
oRAFimFil:cF3 := "JA2"

//Nome do Arquivo do Log
oArqLog := TGET():Create(oWizard:oMPanel[3])
oArqLog:cName := "oArqLog"
oArqLog:nLeft := 80
oArqLog:nTop := 245
oArqLog:nWidth := 120
oArqLog:nHeight := 21
oArqLog:lShowHint := .F.
oArqLog:lReadOnly := .F.
oArqLog:Align := 0
oArqLog:cVariable := "cArqLog"
oArqLog:bSetGet := {|u| If(PCount()>0,cArqLog:=u,cArqLog) }
oArqLog:lVisibleControl := .T.
oArqLog:lPassword := .F.
oArqLog:lHasButton := .F. 
oArqLog:bWhen := {|| .T. }
oArqLog:bValid := {|| AC351ValLog(cArqLog) }

@ 109,213 BUTTON STR0042 SIZE 30,09 ACTION (AC351FilAl(@aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, @cAlunFil, @aAlunos, @cRAIniFil, @cRAFimFil,.T.),oMark:oBrowse:Refresh(.T.)) OF oWizard:oMPanel[3] PIXEL  //"Atualizar"

if nOpca == 2
	oMark := MsSelect():New( "TRB", "TRB_OK",, aCpos,, @cMark, { 020, 001, 105, 285 } ,,, oWizard:oMPanel[3] )
	oMark:bAval := {|| AC351kAlu( @oMark,cMark ), oMark:oBrowse:Refresh() }
	oMark:oBrowse:lHasMark    := .T.
	oMark:oBrowse:lCanAllMark := .F.	
endif
oMark:oBrowse:nFreeze     := 1                             
oMark:oBrowse:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recuperar o array original³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLsCV060 := {}
aLsCV060 := AClone( aAuxCur )

CursorArrow()
FErase( cArqTRB+GetDBExtension() )
FErase( cInd1TRB+OrdBagExt())  

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   AC351kAlu ºAutor  ³Denis D. Almeida    º Data ³ 07/07/06    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca ou desmarca Tabelas selecionadas na MarkBrowse    	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                  		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC351kAlu( oMark,cMarca )

local lMarca 	:= Iif( TRB->TRB_OK <> cMarca, .T., .F.)
local nRecno 	:= TRB->( Recno() )
CursorWait()
if TRB->( ! EoF() ) 
	TRB->( dbGoTop() )
	TRB->( dbGoTo(nRecno) )
	RecLock( "TRB", .F. )
	TRB->TRB_OK := iif( lMarca, cMarca, "  " )
	TRB->( MsUnlock() )
	oMark:oBrowse:Refresh(.T.)
endif
CursorArrow()
Return (.T.) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC351MAll ºAutor  ³Denis D. Almeida    º Data ³  07/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marcacao completa da MarkBrowse                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC351MAll(oMark,cMarca,lStatus1,aAlunos)

local lMarca
local nRecno
local n := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua marcação de todos Alunos do arquivo de Trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()
TRB->( dbGoTop() )
TRB->( dbSetOrder(1) )
for n := 1 to Len(aAlunos)
	TRB->( dbSeek( aAlunos[n,1]+aAlunos[n,3]+aAlunos[n,5]+aAlunos[n,6]+aAlunos[n,7] ) )
	lMarca := Iif( TRB->TRB_OK <> cMarca, .T., .F.)
	nRecno := TRB->( Recno() )
	if lStatus1
		if TRB->( ! EoF() )
			TRB->( dbGoTo(nRecno) )
			RecLock( "TRB", .F. )
			if TRB->TRB_OK == "  "
				TRB->TRB_OK := cMarca
			endif
			TRB->( MsUnlock() )
		endif
	else
		if TRB->( ! EoF() )
			TRB->( dbGoTo(nRecno) )
			RecLock( "TRB", .F. )
			TRB->TRB_OK := "  "
			TRB->( MsUnlock() )
		endif
	endif
next n
TRB->( dbGoTop() )
CursorArrow()
Return (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC351FilAlºAutor  ³Denis D. Almeida    º Data ³  07/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtragem de Alunos no MarkBrowse                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC351FilAl(aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, cAlunFil, aAlunos, cRAIniFil, cRAFimFil,lRAFil)

Local lRet  := .T.
Local nInd  := 0
Local nPos  := 0
Local nRecno:= 0 

Default lRAFil := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se string indicada no campo Get (Nome), está contida       ³
//³em alguma ocorrência, trazendo o Aluno(s), filtrado automaticamente.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
CursorWait()
TRB->( dbGoTop() )
TRB->( dbSetOrder(1) )
//Verificando se filtro foi efetuado pelos campos GET de RA inicial e Final
if !lRAFil 	
	cRAIniFil:=Space(Tamsx3("JA2_NUMRA")[1])
	oRAIniFil:Refresh()            
	cRAFimFil:=Space(Tamsx3("JA2_NUMRA")[1])
	oRAFimFil:Refresh()
	For nInd := 1 to len(aAlunos)
		if !Empty(Alltrim(cAlunFil))
			if !TRB->( dbSeek( aAlunos[nInd,1]+aAlunos[nInd,3]+aAlunos[nInd,5]+aAlunos[nInd,6]+aAlunos[nInd,7] ) )
				RecLock("TRB",.T.)
				TRB->TRB_OK 	:= "  "
				TRB->TRB_NUMRA  := aAlunos[nInd,1]
				TRB->TRB_NOME 	:= aAlunos[nInd,2]
				TRB->TRB_CODCUR := aAlunos[nInd,3]
				TRB->TRB_DESCRI := aAlunos[nInd,4]
				TRB->TRB_PERLET := aAlunos[nInd,5]
				TRB->TRB_HABILI := aAlunos[nInd,6]
				TRB->TRB_HABDES := Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,6],"JDK_DESC")
				TRB->TRB_TURMA 	:= aAlunos[nInd,7]
				TRB->TRB_OUTCUR := aAlunos[nInd,8]
				TRB->TRB_OUTDES := Posicione("JAH",1,xFilial("JAH")+aAlunos[nInd,8],"JAH_DESC")
				TRB->TRB_OUTPER := aAlunos[nInd,9]
				TRB->TRB_OUTHAB := aAlunos[nInd,10]
				TRB->TRB_OUTHDE := iif(!Empty(aAlunos[nInd,10]),Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,10],"JDK_DESC"),"")
				TRB->TRB_OUTTUR := aAlunos[nInd,11]
				TRB->( MsUnlock() )
			endif
			nPos := At(Alltrim(Upper(cAlunFil)),aAlunos[nInd,2])
			if !nPos > 0
				TRB->( dbSeek( aAlunos[nInd,1]+aAlunos[nInd,3]+aAlunos[nInd,5]+aAlunos[nInd,6]+aAlunos[nInd,7] ) )
				nRecno := TRB->( Recno() )
				if TRB->( ! EoF() )
					TRB->( dbGoTo(nRecno) )
					RecLock( "TRB", .F. )
					TRB->( dbDelete() )
					TRB->( MsUnlock() )
				endif
			endif
		else
			if !TRB->( dbSeek( aAlunos[nInd,1]+aAlunos[nInd,3]+aAlunos[nInd,5]+aAlunos[nInd,6]+aAlunos[nInd,7] ) )
				RecLock("TRB",.T.)
				TRB->TRB_OK 	:= "  "
				TRB->TRB_NUMRA  := aAlunos[nInd,1]
				TRB->TRB_NOME 	:= aAlunos[nInd,2]
				TRB->TRB_CODCUR := aAlunos[nInd,3]
				TRB->TRB_DESCRI := aAlunos[nInd,4]
				TRB->TRB_PERLET := aAlunos[nInd,5]
				TRB->TRB_HABILI := aAlunos[nInd,6]
				TRB->TRB_HABDES := Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,6],"JDK_DESC")
				TRB->TRB_TURMA 	:= aAlunos[nInd,7]
				TRB->TRB_OUTCUR := aAlunos[nInd,8]
				TRB->TRB_OUTDES := Posicione("JAH",1,xFilial("JAH")+aAlunos[nInd,8],"JAH_DESC")
				TRB->TRB_OUTPER := aAlunos[nInd,9]
				TRB->TRB_OUTHAB := aAlunos[nInd,10]
				TRB->TRB_OUTHDE := iif(!Empty(aAlunos[nInd,10]),Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,10],"JDK_DESC"),"")
				TRB->TRB_OUTTUR := aAlunos[nInd,11]
				TRB->( MsUnlock() )
			endif
		endif
	Next nInd
else
	cAlunFil:=Space(Tamsx3("JA2_NOME")[1])
	oAlunFil:Refresh()            
	For nInd := 1 to len(aAlunos)
		if !Empty(cRAIniFil) .or. !Empty(cRAFimFil)
			if !( aAlunos[nInd,1] >= cRAIniFil .and. aAlunos[nInd,1] <= cRAFimFil )
				TRB->( dbSeek( aAlunos[nInd,1]+aAlunos[nInd,3]+aAlunos[nInd,5]+aAlunos[nInd,6]+aAlunos[nInd,7] ) )
				nRecno := TRB->( Recno() )
				if TRB->( ! EoF() )
					TRB->( dbGoTo(nRecno) )
					RecLock( "TRB", .F. )
					TRB->( dbDelete() )
					TRB->( MsUnlock() )
				endif
			else
				if !TRB->( dbSeek( aAlunos[nInd,1]+aAlunos[nInd,3]+aAlunos[nInd,5]+aAlunos[nInd,6]+aAlunos[nInd,7] ) )
					RecLock("TRB",.T.)
					TRB->TRB_OK 	:= "  "
					TRB->TRB_NUMRA  := aAlunos[nInd,1]
					TRB->TRB_NOME 	:= aAlunos[nInd,2]
					TRB->TRB_CODCUR := aAlunos[nInd,3]
					TRB->TRB_DESCRI := aAlunos[nInd,4]
					TRB->TRB_PERLET := aAlunos[nInd,5]
					TRB->TRB_HABILI := aAlunos[nInd,6]
					TRB->TRB_HABDES := Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,6],"JDK_DESC")
					TRB->TRB_TURMA 	:= aAlunos[nInd,7]
					TRB->TRB_OUTCUR := aAlunos[nInd,8]
					TRB->TRB_OUTDES := Posicione("JAH",1,xFilial("JAH")+aAlunos[nInd,8],"JAH_DESC")
					TRB->TRB_OUTPER := aAlunos[nInd,9]
					TRB->TRB_OUTHAB := aAlunos[nInd,10]
					TRB->TRB_OUTHDE := iif(!Empty(aAlunos[nInd,10]),Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,10],"JDK_DESC"),"")
					TRB->TRB_OUTTUR := aAlunos[nInd,11]
					TRB->( MsUnlock() )
				endif
			endif
		else
			TRB->( dbSeek( aAlunos[nInd,1]+aAlunos[nInd,3]+aAlunos[nInd,5]+aAlunos[nInd,6]+aAlunos[nInd,7] ) )
			nRecno := TRB->( Recno() )
			if TRB->( ! EoF() )
				TRB->( dbGoTo(nRecno) )
				RecLock( "TRB", .F. )
				TRB->( dbDelete() )
				TRB->( MsUnlock() )
			endif
			if !TRB->( dbSeek( aAlunos[nInd,1]+aAlunos[nInd,3]+aAlunos[nInd,5]+aAlunos[nInd,6]+aAlunos[nInd,7] ) )
				RecLock("TRB",.T.)
				TRB->TRB_OK 	:= "  "
				TRB->TRB_NUMRA  := aAlunos[nInd,1]
				TRB->TRB_NOME 	:= aAlunos[nInd,2]
				TRB->TRB_CODCUR := aAlunos[nInd,3]
				TRB->TRB_DESCRI := aAlunos[nInd,4]
				TRB->TRB_PERLET := aAlunos[nInd,5]
				TRB->TRB_HABILI := aAlunos[nInd,6]
				TRB->TRB_HABDES := Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,6],"JDK_DESC")
				TRB->TRB_TURMA 	:= aAlunos[nInd,7]
				TRB->TRB_OUTCUR := aAlunos[nInd,8]
				TRB->TRB_OUTDES := Posicione("JAH",1,xFilial("JAH")+aAlunos[nInd,8],"JAH_DESC")
				TRB->TRB_OUTPER := aAlunos[nInd,9]
				TRB->TRB_OUTHAB := aAlunos[nInd,10]
				TRB->TRB_OUTHDE := iif(!Empty(aAlunos[nInd,10]),Posicione("JDK",1,xFilial("JDK")+aAlunos[nInd,10],"JDK_DESC"),"")
				TRB->TRB_OUTTUR := aAlunos[nInd,11]
				TRB->( MsUnlock() )
			endif
		endif
	Next nInd
endif
TRB->( dbGoTop() )
CursorArrow()

Return lRet 
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC351Prom ºAutor  ³Denis D. Almeida    º Data ³  09/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua chamada de rotina de Promoção conforme parâmetros    º±±
±±º          ³passados durante filtros efetuados pelo usuario             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                         º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºFernando A³11/07/07³8.11  ³-125312- Criação do PE para utilizar quando º±±
±±º          ³        ³      ³cada período letivo tiver habilitações      º±±
±±º          ³        ³      ³diferentes.                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC351Prom(aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, cAlunFil, aAlunos, cRegime)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRet 		   := .F.
Local n    		   := 1
Local cBxNumRA     := ""
Local nInd         := 0
Local nPos         := 0
Local aAlunosSel   := {}

Local cPrxPerlet   := ""
Local cPrxHabili   := ""
Local lFimCurso    := .F.
Local aAlunPRE     := {} // guarda os alunos que serao afetados pela pre-matricula
Local aAlunAUT     := {} // guarda os alunos que serao afetados pela matricula automatica

Local cNumra       := ""
Local cNome        := ""
Local cCodCur      := ""
Local cPerlet      := ""
Local cHabili      := ""
Local cTurma       := ""
Local cAnterior    := ""       
Local nTamMsg      := 0 

Private cAlias	   := if( Empty( Alias() ), "JA2", Alias() )
Private cPerLetAnt := ""
Private cHabiliAnt := ""
Private nOpc       := 0
Private lPerg      := .F.
Private aSays      := {}
Private aButtons   := {}
Private lOk        
Private aMsgs      := {} // armazena as mensagens geradas pelos processos batchs
Private aTimeProc  := {}

aAdd( aTimeProc, { dtoc(Date()), Time()})

//Pega somente os Alunos ticados durante seleção no checkbox

CursorWait()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os alunos que foram selecionados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->( dbGoTop() )
TRB->( dbSetOrder(1) )
for nInd := 1 to len(aAlunos)
	TRB->( dbSeek( aAlunos[nInd,1]+aAlunos[nInd,3]+aAlunos[nInd,5]+aAlunos[nInd,6]+aAlunos[nInd,7] ) )
	nRecno := TRB->( Recno() )
	if TRB->( ! EoF() )
		TRB->( dbGoTo(nRecno) )
		if TRB->TRB_OK <> "  "
			Aadd( aAlunosSel, { aAlunos[nInd,1], nInd } ) // numero do ra / indice do array
		endif
	endif
next nInd

aAlunosSel := aSort( aAlunosSel,,,{|x,y| x[1] < y[1]} )

if Len(aAlunosSel) > 0
	nOpc := 1
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Separa os alunos que serao afetados pela pre-matricula e matricula automatica³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nInd := 0
for nInd := 1 to len(aAlunosSel)

     cNumra  := aAlunos[ aAlunosSel[nInd][2] , 01 ]
     cNome   := aAlunos[ aAlunosSel[nInd][2] , 02 ]
     cCodCur := aAlunos[ aAlunosSel[nInd][2] , 03 ]
     cPerlet := aAlunos[ aAlunosSel[nInd][2] , 05 ]
     cHabili := aAlunos[ aAlunosSel[nInd][2] , 06 ]
     cTurma  := aAlunos[ aAlunosSel[nInd][2] , 07 ]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicionar no curso vigente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAH->( dbsetorder(1) )
	JAH->( dbseek( xFilial("JAH")+  cCodCur ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o proximo Periodo Letivo.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lNaoCic .and. JAH->JAH_MANCIC == "1"
		cPrxPerlet := A351GetPer(cCodCur, cAnoFil, cPeriodFil)		
	else
		cPrxPerlet := Soma1(cPerlet)
		cPrxHabili := cHabili
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pesquisa a Habilitacao do proximo periodo letivo      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAR->( dbSetOrder(1) )
	if JAR->( dbSeek(xFilial("JAR") +  cCodCur + cPrxPerlet ) )
		cPrxHabili := JAR->JAR_HABILI
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o proximo Periodo Letivo no Arquivo JAR (Curso Vigente x Periodo ³
	//³ Letivo).                                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAR->( dbSetOrder(1) )
	If JAR->( dbSeek(xFilial("JAR") +  cCodCur + cPrxPerlet + cPrxHabili ) )
		lFimCurso := .F.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se eh curso de grade livre  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lFimCurso := ( JAH->JAH_TIPO <> '005' )
	EndIf    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de Entrada criado por Fernando Amorim em 11/Julho/2007      ³
	//³ Retorna a habilitação do próximo período letivo, pode ser usado   ³
	//³ quando cada período letivo tiver habilitações diferentes.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 If ExistBlock("Ac351Hab")
	 	cPrxHabili := ExecBlock("Ac351Hab", .F., .F.,{cCodCur, cPerlet, cPrxPerLet, cNumRa})
	 Endif
	
	if lFimCurso   // #1NUMRA #2NOME #3CODCUR #4DESCR #5PERLET #6HABILI #7TURMA
		AADD(  aAlunAUT, { cNumRa,  cCodCur, cPerlet, cHabili, cTurma } )
	else // armazena os alunos da pre-matricula
		AADD(  aAlunPRE, { cNumRa,  cCodCur, cPerlet, cHabili, cTurma } )
	endif
	
	if Posicione( "JAF", 1, xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO, "JAF_PROCUR" ) == "1"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³O encerramento é feito para todos os alunos do array aAlunosSel, sintaxe : ACAA820( cNumra, cCodCur, cPerlet, cHabili, cTurma, .T. )³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 		ACAA820( cNumra, cCodCur, cPerlet, cHabili, cTurma, .F., @aMsgs )
 	EndIf	
 	
next nInd
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Final do Procedimento de Separacao de Alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Iniciar processo de forma automatica Pre-Matricula / Geracao Automatica³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Matrícula Automática³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if len(aAlunAUT) > 0         
		mv_par01 := cRegime
		mv_par02 := cAnoFil
		mv_par03 := cPeriodFil
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dispara o Processamento.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Processa( {|| ACA350Proc(,,, .F., @aMsgs, aAlunAUT ) }, STR0001,,.T. ) //Matrócula Automática
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pré Matricula       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if len(aAlunPRE) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa as variaveis e as perguntas.                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		mv_par01 := cRegime
		if Empty(cAnoFil)
			mv_par02 := Alltrim(Str(Year(dDatabase)))
		else
			mv_par02 := cAnoFil
		endif
		if Empty(cAnoFil)
			mv_par03 := "01"
		else
			mv_par03 := cPeriodFil
		endif               
		if !Empty(cUnidFil)
			mv_par06 := if(lCombo, substr(cUnidFil,201), cUnidFil)
			mv_par07 := if(lCombo, substr(cUnidFil,201), cUnidFil)
		else
			mv_par06 := ""
			mv_par07 := "zzzzzz"
		endif                                                     
		mv_par10	:= 1 // promover conforme grade 1 - sim		
		mv_par11    := cTurmaFil
		mv_par12    := cTurmaFil		
		cNomeArq := "Ac480Log"
		Processa( {|| AC480Grava( .F., @aMsgs, aAlunPRE) }, STR0002,,.T. ) //"Pré-Matrícula"
  	endif

	// armazena a data e hora no final do processamento
	aAdd(aTimeProc, {dtoc(Date()), Time()} )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra o arquivo de Log.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !Empty( aMsgs )
		if MsgYesNo(STR0044) //Visualiza o arquivo de log ?
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Eliminar duplicidades de informações, caso a mensagem foi gerada em pontos diferentes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nInd := 0                 
			cAnterior := ""
			aMsgs := aSort( aMsgs,,, {|x,y| x[1]+x[2] < y[1]+y[2]} ) // ordem : RA + texto do log
			nTamMsg := len(aMsgs)
			for nInd := 1 to nTamMsg
			    if nInd > nTamMsg
			       Exit
			    endif
			
			    if cAnterior == aMsgs[nInd][1]+aMsgs[nInd][2]
			       aDel(aMsgs, nInd)
				   aSize(aMsgs,len(aMsgs)-1)
				   nTamMsg := len(aMsgs)    
			    endif                   
			    if nTamMsg >= nInd
				    cAnterior := aMsgs[nInd][1]+aMsgs[nInd][2]
			    endif
			next nInd
		   
			AC351LogIm()
		   // GeraRel( aMsgs, cArqLog )
		   aMsgs := {}
		endif
	endIf
else
	Aviso(STR0046,STR0047,{"OK"}) //"Aviso"###"Os Alunos devem obrigatóriamente ser selecionados para a continuidade do processo de Formação !"
	lRet := .T.
endif

CursorArrow()
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACDesMall ºAutor  ³Denis D. Almeida    º Data ³  09/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Sempre desmarca os registros selecionados no momento em que º±±
±±º          ³o usuário retorna para efetuar novos filtros                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDesMall(oMark,aAlunos)   

local nRecno     
local n := 0 

lStatus1 := .F.
oStatus1:Refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua marcação de todos Alunos do arquivo de Trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
CursorWait()
TRB->( dbGoTop() )
TRB->( dbSetOrder(1) )
for n := 1 to Len(aAlunos)
	TRB->( dbSeek( aAlunos[n,1]+aAlunos[n,3]+aAlunos[n,5]+aAlunos[n,6]+aAlunos[n,7] ) )	
	nRecno := TRB->( Recno() )
	if TRB->( ! EoF() )
		TRB->( dbGoTo(nRecno) )
		RecLock( "TRB", .F. )
		TRB->TRB_OK := "  "
		TRB->( MsUnlock() )		
	endif
next n
TRB->( dbGoTop() )
CursorArrow()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC351FilCrºAutor  ³Denis Dias          º Data ³  21/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua filtros relacionados ao Curso Padrão na rotina de   º±±
±±º          ³ Alocação Alunos                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC351FilCr(aLsCV060, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil, cCursVFil, lVincTur, lMatricula, cNumra, nOpc, cNaoCic  )
Local nCont 

//Curso Vigente que também servirá de filtro no caso do mesmo já existir na Análise de Grade
Default cCursVFil   := ""
Default lVincTur    := .f.
Default lMatricula  := .F.
Default cNumra      := ""
Default nOpc        := 0
Default cNaoCic		:= ""

Static cUltFil
                   
CursorWait()

if lCombo
	cGrupoFil	:= Subs( cGrupoFil	, 201 )
	cUnidFil	:= Subs( cUnidFil	, 201 )
	cTurnoFil	:= Subs( cTurnoFil	, 201 )
	cCursoFil	:= Subs( cCursoFil	, 201 )
endif

if !Empty(cNaoCic)
	cNaoCic := if(!Empty(cNaoCic), Substr(cNaoCic,201), "" )
endif

if !Empty(cGrupoFil) .and. !Empty(cAnoFil) .and. !Empty(cPeriodFil) .and. ;
	!Empty(cUnidFil) .and. !Empty(cTurnoFil)
	
	// Se filta se mudou alguma coisa nos parametros desde a ultima chamada
	if cUltFil # cGrupoFil+cCursoFil+cAnoFil+cPeriodFil+cUnidFil+cTurnoFil+cPerLetFil+cTurmaFil+cNaoCic
		cUltFil := cGrupoFil+cCursoFil+cAnoFil+cPeriodFil+cUnidFil+cTurnoFil+cPerLetFil+cTurmaFil+cNaoCic

		aLsCV060 := {}  
		aCursos  := AC060GRCUR(cNumRa,lMatricula,nOpc,,,cPerletFil, if(lVincTur, cTurmaFil, ""), cGrupoFil, cUnidFil, cTurnoFil, cCursoFil, cAnoFil, cPeriodFil, lVincTur, cNaoCic )
		aCursos  := ASort( aCursos,,, {|x,y| x[19] > y[19] } )
		
		for nCont := 1 to len( aCursos )
			if !lMatricula .OR. (lVincTur .and. aCursos[nCont,07] <> " ") .or. (!lVincTur .and. !aScan(aLsCV060,{|x| x[2]+x[4]+x[17] == aCursos[nCont,02]+aCursos[nCont,04]+aCursos[nCont,17]})>0)
				aAdd( aLsCV060, aClone( aCursos[nCont] ) )
			endif
		next nCont
		
		if Len( aLsCV060 ) == 0
			aAdd( aLsCV060, { .F., "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", 0 } )
		endif      

		aLsCV060  := ASort( aLsCV060,,, {|x,y| x[3]+x[4]+x[7] < y[3]+y[4]+y[7] } )		           

		if Len( aLsCV060 ) > 0
			oListOpcA:nAt := 1
			oListOpcA:SetArray(aLsCV060)
			oListOpcA:bLine := { || {	if( aLsCV060[oListOpcA:nAt, 1], oMarked, oNoMarked)  ,;	// Status
			aLsCV060[oListOpcA:nAt,02],; 	// Codigo do Curso
			aLsCV060[oListOpcA:nAt,03],; 	// Descricao
			aLsCV060[oListOpcA:nAt,04],; 	// Periodo Letivo
			aLsCV060[oListOpcA:nAt,17],; 	// Habilitacao
			aLsCV060[oListOpcA:nAt,18],; 	// Descricao
			aLsCV060[oListOpcA:nAt,05],; 	// Turno
			aLsCV060[oListOpcA:nAt,06],; 	// Descricao
			aLsCV060[oListOpcA:nAt,07],; 	// Turma
			aLsCV060[oListOpcA:nAt,14],;	// Ano Letivo
			aLsCV060[oListOpcA:nAt,10],;	// Codigo da Unidade
			aLsCV060[oListOpcA:nAt,11] }}   // Descricao da Unidade 
		endif
		oListOpcA:Refresh()
	endif
endif

CursorArrow()

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC351CursosºAutor  ³Wilker Valladares   º Data ³  27/07/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Componente para filtrar os cursos padroes conforme para-     º±±
±±º          ³metros informados na tela de geracao de boletos antecipados  º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 : Ano Letivo Atual                                    º±±
±±º          ³ ExpC2 : Período Letivo Atual                                º±±
±±º          ³ ExpC3 : Grupo de Cursos                                     º±±
±±º          ³ ExpC4 : Curso Padrão                                        º±±
±±º          ³ ExpC5 : Unidade                                             º±±
±±º          ³ ExpC6 : Turno                                               º±±
±±º          ³ ExpA1 : Cursos filtrados ( aCursos )                        º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa682()						                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC351Cursos( cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, aCursos )
Local   cQuery   := ""
Default aCursos  := {}

CursorWait()

cGrupoFil := iif( !Empty(cGrupoFil), Substr(cGrupoFil,201)	, "" )
cCursoFil := iif( !Empty(cGrupoFil), Substr(cCursoFil,201)	, "" )
cUnidFil  := iif( !Empty(cUnidFil),  Substr(cUnidFil ,201)	, "" )
cTurnoFil := iif( !Empty(cTurnoFil), Substr(cTurnoFil,201)	, "" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array com os cursos vigentes ativos do ano e periodo passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT JAF_COD, JAF_DESC "
cQuery += "  FROM " + RetSqlName("JAR") + " JAR, " 
cQuery +=  RetSqlName("JAH")+ " JAH, " 
cQuery +=  RetSqlName("JAF")+ " JAF, "
cQuery +=  RetSqlName("JA3")+ " JA3, "
cQuery +=  RetSqlName("SX5")+ " SX5  "
cQuery += " WHERE JAH_FILIAL = '" + xFilial("JAH") + "' AND JAH.D_E_L_E_T_ = ' '"
cQuery += "   AND JAF_FILIAL = '" + xFilial("JAF") + "' AND JAF.D_E_L_E_T_ = ' '"
cQuery += "   AND JA3_FILIAL = '" + xFilial("JA3") + "' AND JA3.D_E_L_E_T_ = ' '"
cQuery += "   AND X5_FILIAL  = '" + xFilial("SX5") + "' AND SX5.D_E_L_E_T_ = ' '"
cQuery += "   AND JAF_COD    = JAH_CURSO "
cQuery += "   AND JAF_VERSAO = JAH_VERSAO "
cQuery += "   AND JAH_CODIGO = JAR_CODCUR "
cQuery += "   AND JA3_CODLOC = JAH_UNIDAD "
cQuery += "   AND X5_TABELA  = 'F5' "
cQuery += "   AND X5_CHAVE   = JAH_TURNO "

if ! Empty( cGrupoFil )
	cQuery += "   AND JAH_GRUPO  = '" + cGrupoFil + "'"
endif

if ! Empty( cCursoFil )
	cQuery += "   AND JAH_CURSO  = '" + cCursoFil + "'"
endif

if ! Empty( cTurnoFil )
	cQuery += "   AND JAH_TURNO  = '" + cTurnoFil + "'"
endif

if ! Empty( cUnidFil )
	cQuery += "   AND JAH_UNIDAD = '" + cUnidFil + "'"
endif
cQuery += "  ORDER BY JAH_DESC "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYCUR", .F., .T.)
TCSetField( "QRYCUR", "VALOR", "N", 12, 2 )
                      
aCursos := {}
aAdd( aCursos, Space(200+nTamCODCUR) )                  
while QRYCUR->( !eof() )
	if aScan( aCursos, PadR(QRYCUR->JAF_DESC, 200)+QRYCUR->JAF_COD ) == 0
		aAdd( aCursos, PadR(QRYCUR->JAF_DESC, 200)+QRYCUR->JAF_COD )
	endif
	
	QRYCUR->( dbSkip() )
end

QRYCUR->( dbCloseArea() )
dbSelectArea("JA2")

aCursos := aSort( aCursos )
CursorArrow()
Return aCursos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac110MkAllºAutor  ³Wilker Valladares   º Data ³ 28/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marcas todos os Cursos Vigentes listados                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC110MkAll                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac351MkAll(oListOpcA, lChk)
Local nInd := 0

if Len(aLsCV060) > 0
	
	for nInd:=1 to Len(aLsCV060)
		aLsCV060[nInd][1] := lChk
	next nInd
    
    oListOpcA:SetArray(aLsCV060)  
	oListOpcA:bLine := { || {  	if( aLsCV060[oListOpcA:nAt, 1], oMarked, oNoMarked),;	// Status
							aLsCV060[oListOpcA:nAt,02],; 	// Codigo do Curso
							aLsCV060[oListOpcA:nAt,03],; 	// Descricao
							aLsCV060[oListOpcA:nAt,04],; 	// Periodo Letivo
							aLsCV060[oListOpcA:nAt,17],; 	// Habilitacao
							aLsCV060[oListOpcA:nAt,18],; 	// Descricao
							aLsCV060[oListOpcA:nAt,05],; 	// Turno
							aLsCV060[oListOpcA:nAt,06],; 	// Descricao
							aLsCV060[oListOpcA:nAt,07],; 	// Turma
							aLsCV060[oListOpcA:nAt,14],;	// Ano Letivo
							aLsCV060[oListOpcA:nAt,10],;	// Codigo da Unidade
							aLsCV060[oListOpcA:nAt,11] }} 
	 oListOpcA:Refresh()
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac351ValLGºAutor  ³Wilker Valladares   º Data ³ 31/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o nome do arquivo digitado. Nao deve conter barras   º±±
±±º          ³pontos e caracteres especiais                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC110MkAll                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  AC351ValLog(cArqLog)
Local lRet := .T.  
Local nInd := 0
Local aNotVal := {'/','\','~','!','@','#','$','%','^','&','*','(',')','_','-','+','=','|','?','<','>',',','.', ' '}

for nInd := 1 to len(aNotVal)
    if At( aNotVal[nInd],alltrim(cArqLog)) > 0
	    Aviso(STR0046,STR0054,{"OK"}) //"Aviso" //O nome do arquivo possui caracteres especiais não permitido
	   lRet := .F.
	   exit
    endif                                                                    
next nInd         
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraRel   ºAutor  ³Rafael Rodrigues    º Data ³ 26/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA351                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
/*
Static Function GeraRel( aMsgs, cLogFile )
Local cLinha     := ""
Local aInfoExc  := {}
Local aLogs     := Array( 1 )
Local nModOld   := nModulo
Local i
Local aLogTitle := { STR0055 + Chr(13) + Chr(10) + Chr(13) + Chr(10) } //Mensagens obtidas na promoção automática de alunos - WIZARD

Default cLogFile := "AC351WIZ"

aLogTitle[1] += PadR( STR0056, nTamRA ) //Numero RA
aLogTitle[1] +=STR0057 //Motivo

nModulo := 51
aMsgs := aSort( aMsgs,,,{|x,y| x[1] < y[1] } )

For i := 1 To Len(aMsgs)
          cLinha  := PadR( Alltrim( aMsgs[i,1] ), nTamRA ) + Space(2)
          cLinha  += alltrim( aMsgs[i,2] )
          aAdd( aInfoExc, cLinha )
Next i

aLogs[1]  := aClone( aInfoExc )
cLogFile  := fMakeLog( aLogs,  aLogTitle, , , Upper(alltrim(cLogFile)), STR0053, "G", "L", , .F.)   //Geracao Antecipada de titulos // Promoção Automática
nModulo := nModOld

Return
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC351LogImºAutor  ³Rodrigo Fazan       º Data ³ 12/Set/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para a impressao de log em formato de relatório.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Anhembi Morumbi                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function AC351LogIm()
Local cDesc1		:= STR0058 //Este programa tem como objetivo imprimir relatorio 
Local cDesc2        := STR0059 //de acordo com os parametros informados pelo usuario.
Local cDesc3        := STR0060 //Promoção de Aluno - Log
Local cPict         := ""
Local titulo       	:= STR0060 //Promoção de Aluno - Log
Local nLin         	:= 80
Local Cabec1       	:= ""
Local Cabec2       	:= PadR(STR0061,16)+STR0062 //Filtro / Valor Informado
Local imprime      	:= .T.
Local aOrd := {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "M"
Private nomeprog     := STR0063 //Promoção - Log de processamento
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt      	 := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACA351WIZ" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString 	 := "JBE" 

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo) //Processamento. RPTSTATUS monta janela com a regua de processamento.

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  12/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local i			:= 0 
Local nLen		:= Len(aMsgs)
Local nPrxFolha	:= 1
Local lImpMvs	:= .T.

SetRegua(nLen)

For i:= 1 to nLen

   If lAbortPrint
      @nLin,00 PSAY STR0064//*** CANCELADO PELO OPERADOR ***
      Exit
   Endif

	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
    	if nPrxFolha > 1
     		Cabec1 := PadR(STR0065,TamSx3("JA2_NUMRA")[1]) + Space(2) + STR0066 //RA do Aluno // Mensagem
      	else
	      	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      	endif
      	nPrxFolha++
      	nLin := 8
   	Endif

	if lImpMvs
		@ nLin,000 PSAY PadR(STR0022,16) + cAnoFil //Ano
		nLin++
		@ nLin,000 PSAY PadR(STR0067,16) + cPeriodFil //Periodo
		nLin++
		@ nLin,000 PSAY PadR(STR0011,16) + Alltrim(Substr(cRegime,1,200)) //Regime
		nLin++
		@ nLin,000 PSAY PadR(STR0012,16) + Alltrim(Substr(cGrupoFil,1,200)) //Grupo
		nLin++
		@ nLin,000 PSAY PadR(STR0016,16) + Alltrim(Substr(cUnidFil,1,200)) //Unidade
        nLin++
		@ nLin,000 PSAY PadR(STR0017,16) + Alltrim(Substr(cTurnoFil,1,200)) //Turno
		nLin++
		@ nLin,000 PSAY PadR(STR0013,16) + if(Empty(cCursoFil),STR0068,Alltrim(Substr(cCursoFil,1,200))) //Curso / Nao Informado
		nLin++
		@ nLin,000 PSAY PadR(STR0018,16) + if(Empty(cPerletFil),STR0068,cPerletFil) //Per. Letivo // Nao Informado
		nLin++
		@ nLin,000 PSAY PadR(STR0019,16) + if(Empty(cTurmaFil),STR0068, cTurmaFil) //Turma // Nao Informado
		nLin+=2
		@ nLin,000 PSAY STR0069+ aTimeProc[1,1] + STR0070+ aTimeProc[1,2] +STR0071 //Data / Hora / ' Processamento Iniciado
		nLin+= 2
		@ nLin,000 PSAY __PrtFatLine()
		nLin++
		@ nLin,000 PSAY PadR(STR0065,TamSx3("JA2_NUMRA")[1]) + Space(2) + STR0066 // Ra do Aluno / Mensagem
		nLin+=2
		@ nLin,000 PSAY __PrtThinLine()
		nLin++
		lImpMvs := .F.
	endif
	@ nLin,000 PSAY PadR(aMsgs[i,1], TamSx3("JA2_NUMRA")[1]) + Space(2) + alltrim(aMsgs[i,2])
	nLin++	
next i  

If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
   	if nPrxFolha > 1
   		Cabec1 := PadR(STR0065,TamSx3("JA2_NUMRA")[1]) + Space(2) + STR0066// Ra do Aluno / Mensagem
   	else
      	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   	endif
   	nPrxFolha++
   	nLin := 8
Endif

@ nLin,000 PSAY __PrtFatLine()
nLin++
@ nLin,000 PSAY STR0069+ aTimeProc[2,1] + STR0070+ aTimeProc[2,2] +STR0072 //Data / Hora / - Processamento Finalizado

SET DEVICE TO SCREEN //Finaliza a execucao do relatorio...

//Se impressao em disco, chama o gerenciador de impressao...
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A351GetPerºAutor  ³Rodrigo Fazan       º Data ³ 24/Set/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o proximo perlet configurado no curso vigente.      º±±
±±º          ³Utilizado para as promocao de cursos nao cíclicos.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A351GetPer( cCodCur, cAnolet, cPeriod )
Local cRet 		:= ""
//Local cQuery	:= "" 

Default cAnoLet := ""
Default cPeriod := ""

if !Empty( cAnoLet ) .and. !Empty( cPeriod )
    // obtem o proximo periodo
	cProxAno := cAnoLet
	cProxPer := strzero(val(cPeriod)+1, 2)
	
	JAR->( dbSetOrder(2) )
	if JAR->( dbSeek(xFilial("JAR")+cProxAno+cProxPer+cCodCur) )
		cRet := JAR->JAR_PERLET
	Else	
    	// obtem o proximo ano e periodo
		cProxAno := alltrim(str(Val(cAnoLet)+1))
		cProxPer := if(cPeriod == "01", strzero(val(cPeriod)+1, 2), "01" ) 	
	
		JAR->( dbSetOrder(2) )
		if JAR->( dbSeek(xFilial("JAR")+cProxAno+cProxPer+cCodCur) )
			cRet := JAR->JAR_PERLET
		endif

	endif
endif

/*cQuery := " select jar_codcur, jar_perlet, jar_data1, jar_data2, jar_anolet, jar_period "
cQuery += " from "+RetSqlName("JAR") +" jar "
cQuery += " where jar_filial = '"+xFilial("JAR")+"' "
cQuery += "   and d_e_l_e_t_ = ' ' "
cQuery += "   and jar_codcur = '"+cCodCur+"' "
cQuery += "   and jar_codcur+jar_anolet+jar_period not in " 
cQuery += "	( select jbe_codcur+jbe_anolet+jbe_period " 
cQuery += "     from "+RetSqlName("JBE")+" jbe "
cQuery += "    where jbe_filial = '"+xFilial("JBE")+"' " 
cQuery += "	   	 and jbe.d_e_l_e_t_ = ' ' "
cQuery += " 	 and jbe_codcur = jar_codcur) "
cQuery += " order by jar_data1+jar_data2 "

if Select("TRPRO") > 0
	TRPRO->( dbCloseArea() )
endif

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRPRO", .F., .F. )

TRPRO->( dbGotop() )
if TRPRO->( !eof() )
	cRet := TRPRO->JAR_PERLET
endif */

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA351   ºAutor  ³Rodrigo Fazan       º Data ³ 01/Dez/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para retornar o ultimo ano e  periodo  do ano cursadoº±±
±±º          ³pelo aluno								                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC351PerAn(cCodCur, cNumra)
Local cQuery   := "" 
Local aRet	   := {}
Local nCont	   := 0 

Default cNumra  := ""

// query retorna o ultimo anolet e period
cQuery := " SELECT MAX(JBE_ANOLET) ANOLET, MAX(JBE_PERIOD) PERIOD "
cQuery += "  FROM "+RetSqlName("JBE")+" JBE "
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'
cQuery += "   AND JBE.D_E_L_E_T_ = ' '
cQuery += "   AND JBE_CODCUR = '"+cCodCur+"' "
if !Empty( cNumra ) 
	cQuery += "   AND JBE_NUMRA  = '"+cNumra +"'
endif

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRA", .F., .F.)

TRA->( dbEval( {|| nCont++ } ) )  // conta a qtd de retorno da query

if nCont > 0 
	TRA->( dbGoTop() )   
	// armazena as informacoes para o retorno da func
	aadd( aRet, {TRA->ANOLET, TRA->PERIOD} )
endif

// fecha a area
TRA->( dbCloseArea() ) 
		
Return aRet
