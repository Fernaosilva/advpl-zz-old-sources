#INCLUDE "acaa501.ch" 
#INCLUDE "PROTHEUS.CH"                                                                                  
#INCLUDE "MSMGADD.CH"                                                                                         
#INCLUDE "TCBROWSE.CH"
#INCLUDE "SIGAWIN.CH"
#INCLUDE "ACADEF.CH"
                      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA501   ºAutor  ³Denis D. Almeida    º Data ³  23/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de interface relativa a Digitação de Histórico Livrº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA501()  

local aCores 	  	:={;
{ "JGL_STATUS == '1'", "BR_VERMELHO" },;		// Pendente
{ "JGL_STATUS == '2'", "BR_VERDE"    } }		// Processado
         
private nTamGrupo	:= TamSx3("JAH_GRUPO")[1]            
private nTamCurso	:= TamSx3("JAF_COD")[1]
private nTamCursoV	:= TamSx3("JAH_CODIGO")[1]
private nTamDesc		:= TamSx3("JAF_DESC")[1]
private nTamUnid		:= TamSx3("JAH_UNIDAD")[1]
private nTamTurno	:= TamSx3("JAH_TURNO")[1]
private nTamAno		:= TamSx3("JAR_ANOLET")[1]
private nTamPeriod	:= TamSx3("JAR_PERIOD")[1]
private nTamPerlet	:= TamSx3("JBK_PERLET")[1]
private nTamTurma	:= TamSx3("JBK_TURMA")[1]

private aMedFi		:= {}
private cCadastro 	:= OemToAnsi( STR0001 ) // //"Processar Lote"
private lAvaliac	:= getnewpar("MV_HISAVA",.F.)
private lGAvaAutom	:= .f.
private cTipomens 	:= "" 
private nQtdMax   	:= 0  
private aRotina     := MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta Dicionário de Dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
DbSelectArea("JGN")
AjustaSx()
//Montagem de Browse Inicial
ACmBrowse( 6, 1,22,75,"JGL",,,,,,aCores )

return .t.  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Aca501Lege³ Autor ³Denis D. Almeida    	³ Data ³ 06/11/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca501Lege()
// Digitacao de Historico ### Legenda
BrwLegenda( STR0013, STR0012, { { 'DISABLE', STR0014 },; //###### //###### //"Digitação de Histórico"###"Legenda"###"Pendente"
{ 'ENABLE' , STR0015 } } ) // // //"Processado"
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA501Man ºAutor  ³Denis D. Almeida    º Data ³  24/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem da Interface e compatibilização de itens relativos º±±
±±º          ³a filtros totais disponíveis na rotina de Digitação de Históº±±
±±º          ³rico														  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA501Man(cAlias, nReg, nOpc)                   

//Objetos utilizados na interface
local aButtons 		:= {}
local i				:= 0
local lLimpou       := .f.
local nValue        := 0
Local lPerLetJGL	:= JGL->(FieldPos("JGL_PERLET")) > 0

private oDlg,oGprFiltros,oPsNumero,oGetNumero,oSayCurso,oGetCurPd,oFolder1,oFolder
private oSayDesPd,oGetDesPd,oSayVigente,oGetVigent,oSayDesVi,oGetVig,oSayVersao
private oSayNumra,oGetNumra,oSayNome,oGetNomeA,oSayTurno,oGetTurno,oComSitFn,oBtnSair,oBtnProc
private oSayDeTu,oGetDesTu,oSayUnid,oGetUnid,oSayDesUn,oGetDUn,oSaySitFn,oGetVersao         
//Variáveis utilizadas pelos respectivos objetos
private cGetCurPd 	:= Space(tamsx3("jah_curso")[1])
private cGetCurDe 	:= Space(tamsx3("jah_desc")[1])
private cGetDesPd 	:= Space(tamsx3("jaf_desc")[1])
private cGetVigent	:= Space(tamsx3("jah_codigo")[1])
private cGetVig 	:= Space(tamsx3("jah_desc")[1])
private cGetNumra 	:= Space(tamsx3("ja2_numra")[1])
private cGetNomeA 	:= Space(tamsx3("ja2_nome")[1])
private cGetTurno 	:= Space(tamsx3("jah_turno")[1])
private cGetDesTu 	:= Space(tamsx3("ja3_desloc")[1])
private cGetUnid 	:= Space(tamsx3("jah_unidad")[1])
private cGetDUn 	:= Space(tamsx3("ja3_desloc")[1]) 
private cGetVersao	:= Space(tamsx3("jah_versao")[1]) 
private cGetNumero	:= Space(tamsx3("jgl_num")[1]) 
private cComSitFn   := 4
private cNumraAnt	:= ""
private aSize	  	:= MsAdvSize(,.F.,430)
private aObjects  	:= {} 
private aPosObj   	:= {}
private aInfo       := {}
private aTitles     := {}
private aPages      := {}   
private nCont       := 0
private nUsado		:= 0
private nMeter      := 0
private oMeter      := Nil
private aSituac     := {}
private aSituac2    := {}
private cSituac     := ""
private aColsTmp    := {}
private aHeaderTmp  := {}
private aGetTmp     := {}
private nOpcA       := 0
private nAval       := 0    
private aHeaderAv   := {}
private aColsAv     := {}
private oGetAv 	    := Nil
private nOpc1       := nOpc
private aMediasFim  := {}  
private aGetAv2     := {}
private aAvaliacDg  := {}   
private cCursoAnt   := "" 
private aAtivids2   := {}
private ArrayAval   := {} 
private aAvalInc    := {}
private aPerlets  	:= {}
private cUltPer     := ""
private lModified   := .f.
private cArquivo    := ""
private oGetHab 
private cGetHab     := Space(tamsx3("jdk_desc")[1])
private aHabilit1   := {}
private aColsAnt    := {}
Private cPeriodCic  := ""
Private cAnoLetCic  := ""
Private lMatriculado:= .F.
Private lPreMatric  := .F.
Private lRaNew		:= .F.

If lPerLetJGL
	Private oSayPerLet, oGetPerLet
	Private cGetPerLet	:= Space(TamSx3("JGL_PERLET")[1]) 
EndIf

if jgl->jgl_status == "2" .and. (nOpc == 4 .or. nOpc == 5 .or. nOpc == 6 .or. nOpc == 7)//Processado 
	Aviso(STR0016,STR0017,{"OK"}) //### //### //"Aviso"###"Digitação de Histórico já Processada, não será possivel efetuar alterações."
	return
endif
AAdd( aObjects, {  50,  70, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects )  

//Montagem inicial da interface
oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := STR0018 // // //"Digitação de Histórico Livre"
oDlg:nLeft := 0
oDlg:nTop := -10
oDlg:nWidth := aSize[5]-9
oDlg:nHeight := aSize[6]+30
oDlg:lShowHint := .F.
oDlg:lCentered := .f.

if nOpc == 4 .or. nOpc == 2 .or. nOpc == 5
	cGetNumero := jgl->jgl_num            
else
	cGetNumero := GetSxeNum("JGL","JGL_NUM")        
endif

oGprFiltros := TGROUP():Create(oDlg)
oGprFiltros:cName := "oGprFiltros"
oGprFiltros:cCaption := STR0019 // // //"Alunos X Cursos "
oGprFiltros:nLeft := 2
oGprFiltros:nTop := 29
oGprFiltros:nWidth := 997
oGprFiltros:nHeight := aSize[6]//-269
oGprFiltros:lShowHint := .F.
oGprFiltros:lReadOnly := .F.
oGprFiltros:Align := 0
oGprFiltros:lVisibleControl := .T.
//Campos Say da tela
@ 023,006 SAY STR0020 Font TFont():New("Courier New",6,0) SIZE 100,15 OF oDlg PIXEL COLOR CLR_HBLUE 	//"Número"
@ 023,120 SAY STR0021 Font TFont():New("Courier New",6,0) SIZE 100,15 OF oDlg PIXEL COLOR CLR_HBLUE 	//"Numero RA"
@ 045,006 SAY STR0022 Font TFont():New("Courier New",6,0) SIZE 100,15 OF oDlg PIXEL COLOR CLR_HBLUE 	//"Cur. Padrao"
@ 055,006 SAY STR0027 Font TFont():New("Courier New",6,0) SIZE 100,15 OF oDlg PIXEL COLOR CLR_HBLUE 	//"Versao"
@ 065,006 SAY STR0023 Font TFont():New("Courier New",6,0) SIZE 100,15 OF oDlg PIXEL COLOR CLR_HBLUE 	//"Curso Vig"
@ 098,190 SAY STR0024 Font TFont():New("Courier New",6,0) SIZE 100,15 OF oDlg PIXEL COLOR CLR_HBLUE		//"Sit. Final" 
@ 098,006 SAY STR0106 Font TFont():New("Courier New",6,0) SIZE 100,15 OF oDlg PIXEL 					//"Habilitação"
If lPerLetJGL
	@ 055,120 SAY STR0107 Font TFont():New("Courier New",6,0) SIZE 100,15 OF oDlg PIXEL COLOR CLR_HBLUE	//"Per. Letivo"
EndIf

oGetNumero := TGET():Create(oDlg)
oGetNumero:cName := "oGetNumero"
oGetNumero:nLeft := 77
oGetNumero:nTop := oGprFiltros:nTop+16
oGetNumero:nWidth := 54
oGetNumero:nHeight := 19
oGetNumero:lShowHint := .F.
oGetNumero:lReadOnly := .F.
oGetNumero:Align := 0
oGetNumero:lVisibleControl := .T.
oGetNumero:lPassword := .F.
oGetNumero:lHasButton := .F. 
oGetNumero:cVariable := "cGetNumero"
oGetNumero:bSetGet := {|u| If(PCount()>0,cGetNumero:=u,cGetNumero) }
oGetNumero:Picture := PesqPict("JGL","JGL_NUM")
oGetNumero:bWhen := {|| .f.}

oGetNumra := TGET():Create(oDlg)
oGetNumra:cF3 := "J11"
oGetNumra:cName := "oGetNumra"
oGetNumra:nLeft := 335
oGetNumra:nTop := oGprFiltros:nTop+16
oGetNumra:nWidth := 139
oGetNumra:nHeight := 19
oGetNumra:lShowHint := .F.
oGetNumra:lReadOnly := .F.
oGetNumra:Align := 0
oGetNumra:lVisibleControl := .T.
oGetNumra:lPassword := .F.
oGetNumra:lHasButton := .F.  
oGetNumra:cVariable := "cGetNumra"
oGetNumra:bSetGet := {|u| If(PCount()>0,cGetNumra:=u,cGetNumra) }
oGetNumra:Picture := PesqPict("JA2","JA2_NUMRA")
oGetNumra:bValid := {|| ExistCpo("JA2",cGetNumra),aPerlets:={},Ac501GatGr(),Ac501MatAl()/*,oGetAv:oBrowse:Setfocus()*/ }
oGetNumra:bWhen := {|| nOpc != 2 .and. nOpc != 5 .and. nOpc != 4 .and. nOpc != 6}

oSayNome := TSAY():Create(oDlg)
oSayNome:cName := "oSayNome"
oSayNome:cCaption := STR0025 // // //"Nome"
oSayNome:nLeft := 12
oSayNome:nTop := oGprFiltros:nTop+38
oSayNome:nWidth := 65
oSayNome:nHeight := 17
oSayNome:lShowHint := .F.
oSayNome:lReadOnly := .F.
oSayNome:Align := 0
oSayNome:lVisibleControl := .T.
oSayNome:lWordWrap := .F.
oSayNome:lTransparent := .F.  

oGetNomeA := TGET():Create(oDlg)
oGetNomeA:cName := "oGetNomeA"
oGetNomeA:nLeft := 77
oGetNomeA:nTop := oGprFiltros:nTop+38
oGetNomeA:nWidth := 310
oGetNomeA:nHeight := 19
oGetNomeA:lShowHint := .F.
oGetNomeA:lReadOnly := .F.
oGetNomeA:Align := 0
oGetNomeA:lVisibleControl := .t.
oGetNomeA:lPassword := .F.
oGetNomeA:lHasButton := .F.   
oGetNomeA:cVariable := "cGetNomeA"
oGetNomeA:bSetGet := {|u| If(PCount()>0,cGetNomeA:=u,cGetNomeA) }
oGetNomeA:Picture := PesqPict("JA2","JA2_NOME")
oGetNomeA:bValid := {|| .t. } 
oGetNomeA:bWhen := {|| .f.}

oGetCurPd := TGET():Create(oDlg)
oGetCurPd:cF3 := IIf(SXB->(!dbSeek("JGL002")),"J20","JGL002")
oGetCurPd:cName := "oGetCurPd"
oGetCurPd:nLeft := 77
oGetCurPd:nTop := oGprFiltros:nTop+59
oGetCurPd:nWidth := 59
oGetCurPd:nHeight := 19
oGetCurPd:lShowHint := .F.
oGetCurPd:lReadOnly := .F.
oGetCurPd:Align := 0
oGetCurPd:lVisibleControl := .T.
oGetCurPd:lPassword := .F.
oGetCurPd:lHasButton := .F. 
oGetCurPd:cVariable := "cGetCurPd"
oGetCurPd:bSetGet := {|u| If(PCount()>0,cGetCurPd:=u,cGetCurPd) }
oGetCurPd:Picture := PesqPict("JGL","JGL_CURSO")
oGetCurPd:bValid := {|| m->jgl_curso := cGetCurPd,ExistCpo("JAF",cGetCurPd),aPerlets:={},Ac501Limp(),Ac501GatGr(),AcMontDisc(nOpc),AcAvaliacP(nOpc) }
oGetCurPd:bWhen := {|| nOpc != 2 .and. nOpc != 4  .and. nOpc != 5  .and. nOpc != 6 .and. !empty(cGetNumra)}

oSayDesPd := TSAY():Create(oDlg)
oSayDesPd:cName := "oSayDesPd"
oSayDesPd:cCaption := STR0026 // // //"Desc. Curso"
oSayDesPd:nLeft := oGetCurPd:nLeft+oGetCurPd:nWidth+104
oSayDesPd:nTop := oGprFiltros:nTop+59
oSayDesPd:nWidth := 65
oSayDesPd:nHeight := 13
oSayDesPd:lShowHint := .F.
oSayDesPd:lReadOnly := .F.
oSayDesPd:Align := 0
oSayDesPd:lVisibleControl := .T.
oSayDesPd:lWordWrap := .F.
oSayDesPd:lTransparent := .F.

oGetDesPd := TGET():Create(oDlg)
oGetDesPd:cName := "oGetDesPd"
oGetDesPd:nLeft := oSayDesPd:nLeft+oSayDesPd:nWidth+30
oGetDesPd:nTop := oGprFiltros:nTop+59
oGetDesPd:nWidth := 310
oGetDesPd:nHeight := 19
oGetDesPd:lShowHint := .F.
oGetDesPd:lReadOnly := .F.
oGetDesPd:Align := 0
oGetDesPd:lVisibleControl := .t.
oGetDesPd:lPassword := .F.
oGetDesPd:lHasButton := .F.
oGetDesPd:cVariable := "cGetDesPd"
oGetDesPd:bSetGet := {|u| If(PCount()>0,cGetDesPd:=u,cGetDesPd) }
oGetDesPd:Picture := PesqPict("JAH","JAH_DESC")
oGetDesPd:bValid := {|| .t. }
oGetDesPd:bWhen := {|| .f.}

oGetVersao := TGET():Create(oDlg)
oGetVersao:cName := "oGetVersao"
oGetVersao:nLeft := 77
oGetVersao:nTop := oGprFiltros:nTop+80
oGetVersao:nWidth := 53
oGetVersao:nHeight := 19
oGetVersao:lShowHint := .F.
oGetVersao:lReadOnly := .F.
oGetVersao:Align := 0
oGetVersao:lVisibleControl := .t.
oGetVersao:lPassword := .F.
oGetVersao:lHasButton := .F.
oGetVersao:cVariable := "cGetVersao"
oGetVersao:bSetGet := {|u| If(PCount()>0,cGetVersao:=u,cGetVersao) }
oGetVersao:Picture := PesqPict("JAH","JAH_VERSAO")
oGetVersao:bValid := {||aPerlets:={},Ac501Limp(),Ac501GatGr(),AcMontDisc(nOpc),AcAvaliacP(nOpc) }
oGetVersao:bWhen := {|| nOpc != 2 .and. nOpc != 4 .and. nOpc != 5  .and. nOpc != 6 .and. !empty(cGetNumra) }

If lPerLetJGL
	oGetPerlet := TGET():Create(oDlg)
	oGetPerlet:cName := "oGetPerLet"
	oGetPerlet:nLeft := 335
	oGetPerlet:nTop := oGprFiltros:nTop+80
	oGetPerlet:nWidth := 30
	oGetPerlet:nHeight := 19
	oGetPerlet:lShowHint := .F.
	oGetPerlet:lReadOnly := .F.
	oGetPerlet:Align := 0
	oGetPerlet:lVisibleControl := .t.
	oGetPerlet:lPassword := .F.
	oGetPerlet:lHasButton := .F.
	oGetPerlet:cVariable := "cGetPerLet"
	oGetPerlet:bSetGet := {|u| If(PCount()>0,cGetPerlet:=u,cGetPerLet) }
	oGetPerlet:Picture := PesqPict("JGL","JGL_PERLET")
	oGetPerlet:bValid := {|| IIf(lRaNew,!Empty(cGetPerLet),.T.) .And. A501ValPerL(@cGetPerLet) .And. AcMontDisc(nOpc)}
	oGetPerlet:bWhen  := {|| IIf(lMatriculado .Or. lPreMatric,.F.,.T.) .And. nOpc != 2 .and. nOpc != 4 .and. nOpc != 5  .and. nOpc != 6  .and. !empty(cGetPerlet) .And. oComSitFn:nAt <> 3 }
EndIf

oGetVigent := TGET():Create(oDlg)
oGetVigent:cF3 := "JGL001"
oGetVigent:cName := "oGetVigent"
oGetVigent:nLeft := 77
oGetVigent:nTop := oGprFiltros:nTop+101
oGetVigent:nWidth := 54
oGetVigent:nHeight := 19
oGetVigent:lShowHint := .F.
oGetVigent:lReadOnly := .F.
oGetVigent:Align := 0
oGetVigent:lVisibleControl := .T.
oGetVigent:lPassword := .F.
oGetVigent:lHasButton := .F. 
oGetVigent:cVariable := "cGetVigent"
oGetVigent:bSetGet := {|u| If(PCount()>0,cGetVigent:=u,cGetVigent) }
oGetVigent:Picture := PesqPict("JAH","JAH_CODIGO")
oGetVigent:bValid := {|| ExistCpo("JAH",cGetVigent),A501UniTur(),A501TrHabi(nOpc),Ac501GatGr(),AcAvaliacP(nOpc),AcMontDisc(nOpc) ,lLimpou:=A501PosJAR(),iif(lLimpou,"",Ac501MatAl(.f.)),A501FlGrad(cGetHab) }
oGetVigent:bWhen := {|| nOpc != 2 .and. nOpc != 4 .and. nOpc != 5  .and. nOpc != 6  .and. !empty(cGetNumra) .And. IIf(lMatriculado .Or. lPreMatric,.F.,.T.) }

oSayDesVi := TSAY():Create(oDlg)
oSayDesVi:cName := "oSayDesVi"
oSayDesVi:cCaption := STR0028 // // //"Descrição"
oSayDesVi:nLeft := 240
oSayDesVi:nTop := oGprFiltros:nTop+101
oSayDesVi:nWidth := 65
oSayDesVi:nHeight := 17
oSayDesVi:lShowHint := .F.
oSayDesVi:lReadOnly := .F.
oSayDesVi:Align := 0
oSayDesVi:lVisibleControl := .T.
oSayDesVi:lWordWrap := .F.
oSayDesVi:lTransparent := .F.

oGetVig := TGET():Create(oDlg)
oGetVig:cName := "oGetVig"
oGetVig:nLeft := 335
oGetVig:nTop := oGprFiltros:nTop+101
oGetVig:nWidth := 265
oGetVig:nHeight := 19
oGetVig:lShowHint := .F.
oGetVig:lReadOnly := .F.
oGetVig:Align := 0
oGetVig:lVisibleControl := .t.
oGetVig:lPassword := .F.
oGetVig:lHasButton := .F.  
oGetVig:cVariable := "cGetVig"
oGetVig:bSetGet := {|u| If(PCount()>0,cGetVig:=u,cGetVig) }
oGetVig:Picture := PesqPict("JAH","JAH_DESC")
oGetVig:bValid := {|| .t. }                                                                               
oGetVig:bWhen := {|| .f.}

oSayTurno := TSAY():Create(oDlg)
oSayTurno:cName := "oSayTurno"
oSayTurno:cCaption := STR0029 // // //"Turno"
oSayTurno:nLeft := 12
oSayTurno:nTop := oGprFiltros:nTop+122
oSayTurno:nWidth := 65
oSayTurno:nHeight := 17
oSayTurno:lShowHint := .F.
oSayTurno:lReadOnly := .F.
oSayTurno:Align := 0
oSayTurno:lVisibleControl := .T.
oSayTurno:lWordWrap := .F.
oSayTurno:lTransparent := .F.

oGetTurno := TGET():Create(oDlg)
oGetTurno:cName := "oGetTurno"
oGetTurno:nLeft := 77
oGetTurno:nTop := oGprFiltros:nTop+122
oGetTurno:nWidth := 54
oGetTurno:nHeight := 19
oGetTurno:lShowHint := .F.
oGetTurno:lReadOnly := .F.
oGetTurno:Align := 0
oGetTurno:lVisibleControl := .T.
oGetTurno:lPassword := .F.
oGetTurno:lHasButton := .F.
oGetTurno:cVariable := "cGetTurno"
oGetTurno:bSetGet := {|u| If(PCount()>0,cGetTurno:=u,cGetTurno) }
oGetTurno:Picture := PesqPict("JAH","JAH_TURNO")
oGetTurno:bValid := {|| .T. }
oGetTurno:bWhen := {|| .F. }

oSayDeTu := TSAY():Create(oDlg)
oSayDeTu:cName := "oSayDeTu"
oSayDeTu:cCaption := STR0028 // // //"Descrição"
oSayDeTu:nLeft := 240
oSayDeTu:nTop := oGprFiltros:nTop+122
oSayDeTu:nWidth := 65
oSayDeTu:nHeight := 17
oSayDeTu:lShowHint := .F.
oSayDeTu:lReadOnly := .F.
oSayDeTu:Align := 0
oSayDeTu:lVisibleControl := .T.
oSayDeTu:lWordWrap := .F.
oSayDeTu:lTransparent := .F.

oGetDesTu := TGET():Create(oDlg)
oGetDesTu:cName := "oGetDesTu"
oGetDesTu:nLeft := 335
oGetDesTu:nTop := oGprFiltros:nTop+122
oGetDesTu:nWidth := 185
oGetDesTu:nHeight := 19
oGetDesTu:lShowHint := .F.
oGetDesTu:lReadOnly := .F.
oGetDesTu:Align := 0
oGetDesTu:lVisibleControl := .t.
oGetDesTu:lPassword := .F.
oGetDesTu:lHasButton := .F.
oGetDesTu:cVariable := "cGetDesTu"
oGetDesTu:bSetGet := {|u| If(PCount()>0,cGetDesTu:=u,cGetDesTu) }
oGetDesTu:Picture := PesqPict("JA3","JA3_DESLOC")
oGetDesTu:bValid := {|| .t. }  
oGetDesTu:bWhen := {|| .f.}

oSayUnid := TSAY():Create(oDlg)
oSayUnid:cName := "oSayUnid"
oSayUnid:cCaption := STR0030 // // //"Unidade"
oSayUnid:nLeft := 12
oSayUnid:nTop := oGprFiltros:nTop+143
oSayUnid:nWidth := 65
oSayUnid:nHeight := 17
oSayUnid:lShowHint := .F.
oSayUnid:lReadOnly := .F.
oSayUnid:Align := 0
oSayUnid:lVisibleControl := .T.
oSayUnid:lWordWrap := .F.
oSayUnid:lTransparent := .F.

oGetUnid := TGET():Create(oDlg)
oGetUnid:cName := "oGetUnid"
oGetUnid:nLeft := 77
oGetUnid:nTop := oGprFiltros:nTop+143
oGetUnid:nWidth := 54
oGetUnid:nHeight := 19
oGetUnid:lShowHint := .F.
oGetUnid:lReadOnly := .F.
oGetUnid:Align := 0
oGetUnid:lVisibleControl := .T.
oGetUnid:lPassword := .F.
oGetUnid:lHasButton := .F. 
oGetUnid:cVariable := "cGetUnid"
oGetUnid:bSetGet := {|u| If(PCount()>0,cGetUnid:=u,cGetUnid) }
oGetUnid:Picture := PesqPict("JAH","JAH_UNIDAD")
oGetUnid:bValid := {|| .T. }  
oGetUnid:bWhen := {|| .F. }

oSayDesUn := TSAY():Create(oDlg)
oSayDesUn:cName := "oSayDesUn"
oSayDesUn:cCaption := STR0028 // // //"Descrição"
oSayDesUn:nLeft := 240
oSayDesUn:nTop := oGprFiltros:nTop+143
oSayDesUn:nWidth := 65
oSayDesUn:nHeight := 17
oSayDesUn:lShowHint := .F.
oSayDesUn:lReadOnly := .F.
oSayDesUn:Align := 0
oSayDesUn:lVisibleControl := .T.
oSayDesUn:lWordWrap := .F.
oSayDesUn:lTransparent := .F.

oGetDUn := TGET():Create(oDlg)
oGetDUn:cName := "oGetDUn"
oGetDUn:nLeft := 335
oGetDUn:nTop := oGprFiltros:nTop+143
oGetDUn:nWidth := 185
oGetDUn:nHeight := 19
oGetDUn:lShowHint := .F.     
oGetDUn:lReadOnly := .F.
oGetDUn:Align := 0
oGetDUn:lVisibleControl := .T.
oGetDUn:lPassword := .F.
oGetDUn:lHasButton := .F.   
oGetDUn:cVariable := "cGetDUn"
oGetDUn:bSetGet := {|u| If(PCount()>0,cGetDUn:=u,cGetDUn) }
oGetDUn:Picture := PesqPict("JA3","JA3_DESLOC")
oGetDUn:bValid := {|| .t. } 
oGetDUn:bWhen := {|| .f.} 

oGetHab := TCOMBOBOX():Create(oDlg)
oGetHab:cName := "oGetHab"
oGetHab:nLeft := 77
oGetHab:nTop := oGprFiltros:nTop+164
oGetHab:nWidth := 252
oGetHab:nHeight := 19
oGetHab:lShowHint := .F.
oGetHab:lReadOnly := .F.
oGetHab:Align := 0
oGetHab:lVisibleControl := .T.  
oGetHab:cVariable := "cGetHab"
oGetHab:bSetGet := {|u| If(PCount()>0, cGetHab:=u, cGetHab) }
oGetHab:bWhen := {|| .F.  }         
oGetHab:aItems := aHabilit1
oGetHab:bValid := {|| A501FlGrad(cGetHab),lLimpou:=A501PosJAR(),iif(lLimpou,"",Ac501MatAl(.f.)) }  
oGetHab:nAt := 1       

//Efetua filtros relacionados ao campo Situação
sx3->( dbsetorder(2) )
sx3->( dbseek("JBE_ATIVO ") ) 
cSituac := sx3->x3_cbox
aSituac := StrtokArr(cSituac,";")
aAdd( aSituac2, " " )
//Deletando situações JBE que não devem estar no combobox para seleção
for i := 1 to 3
	aDel(aSituac, 1)	
	aSize(aSituac,len(aSituac)-1)	
next i                           

for i := 1 to len(aSituac)
	aAdd( aSituac2, aSituac[i] )
	if alltrim(jgl->jgl_sitfim) == substr(aSituac[i],1,1) .and. nOpc != 3
		nValue := i		
	endif	  
next i 
oComSitFn := TCOMBOBOX():Create(oDlg)
oComSitFn:cName := "oComSitFn"
oComSitFn:nLeft := 439
oComSitFn:nTop := oGprFiltros:nTop+164
oComSitFn:nWidth := 163
oComSitFn:nHeight := 21
oComSitFn:lShowHint := .F.
oComSitFn:lReadOnly := .F.
oComSitFn:Align := 0
oComSitFn:lVisibleControl := .T.  
oComSitFn:cVariable := "cComSitFn"
oComSitFn:bSetGet := {|u| If(PCount()>0, cComSitFn:=u, cComSitFn) }
oComSitFn:bWhen :=   {|| IIf(lPerLetJGL,IIf(lRaNew,!Empty(cGetPerLet),.T.),.T.) .And. nOpc != 2 .and. nOpc != 4 .and. nOpc != 5 .and. nOpc != 6 .And. IIf(lMatriculado .Or. lPreMatric,.F.,.T.) }
oComSitFn:aItems := aSituac2   
oComSitFn:bValid := {|| A501SitFim(nOpc) }
oComSitFn:nAt := 1                                                                    
oComSitFn:nAt := nValue+1
oComSitFn:Refresh()    

If lPerLetJGL
	oGetPerlet:Refresh()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua o preenchimento automatico dos campos Get e combo³
//³disponíveis na interface conforme parâmetros informados ³
//³anteriormente.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Ac501Preen(nOpc)
if !oGetCurPd:lModified .or. oGetNumra:lModified .or. oGetVigent:lModified	
	//GetDados Principal de Disciplinas da Digitação de Historico
	AcMontDisc(nOpc) 
	//Avaliações
	AcAvaliacP(nOpc)
	//Habilitações
	A501FlGrad(cGetHab)
endif

oDlg:Activate(,,,.t.,,,{|| EnchoiceBar(oDlg,{|| lVal:=A501Valid() .and. Ac501TOk(),iif(lVal,(nOpcA:=1,oDlg:End()),nOpcA:=2)},{|| nOpcA:=2,oDlg:End()},, aButtons)},,)   

if ExistBlock ("AC501HIST").And.((nOpc==3).Or.(nOpc==4)) .And. (nOpcA==1)  
	ExecBlock ("AC501HIST", .F., .F.)
endif 
//Após confirmação de tela valida se objeto realmente existe
if nOpcA == 1 .And. nOpc1 != 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetuando a Gravação dos Dados gerais informados na tela ³
	//³de Digitação de Histórico.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa( {|| AC501Grava("JGL",jgl->(recno()),nOpc)},STR0031 )  // // //"Efetuando Gravação das informações..."
	ConfirmSX8()
else
	RollBackSX8()
endif
 
return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACalMedRedºAutor  ³Denis D. Almeida    º Data ³  25/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cálculo de Médias Reduzido para Adição de MédiaFinal On-lineº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACalMedRed( cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, cTipoAval, lWeb, nOpc, lForce, nNotaDig, nFaltasDg )

Local aAreaAnt    := GetArea()
Local aMedias     := {}   									// Array com as disciplinas e medias calculadas do aluno.
Local aDiscPai    := {}   									// Array com as disciplinas pai
Local aNroAulas   := {}   									// Array com numero de aulas por disciplina.
Local aSituacao   := {}
Local aTipoProva  := {}
Local aDiscExame  := {}
Local aAtivids    := {}
Local cSituacao   := ""
Local cFeriado    := AllTrim(GetMv("MV_ACFERIA"))    		// Na tabela F9 (Calendario) - codigo do feriado
Local cDiscPai    := ""
Local cChavePesq  := ""
Local cChaveComp  := ""
Local cPesqCurso  := ""
Local cPesqPerLet := ""
Local cPesqHabili := ""
Local cPesqTurma  := ""
Local lFaltaCur   := .F.
Local lConceito   := .F.
Local cEqvCon	  := ""
Local lExame      := .F.
Local nElem       := 0
Local nElemPai    := 0
Local nNota       := 0
Local nFaltas     := 0
Local nPeso       := 0
Local nFreq       := 0
Local nPercFreq   := 0
Local nMedia      := 0
Local nMediaAnt   := 0
Local nNroDisc    := 0
Local nInd        := 0
Local nA          := 0
Local nExame      := 0										// Nota do exame
Local cExame	  := ""										// Codigo da avaliacao Exame. utilizado quando MV_ACEXSUB = 3
Local nIndexJC7   := 0
Local nSubstitui  := 0
Local nAprovMedia := 0
Local nQtdExames  := 0
Local nB          := 0
Local nNotaCalc   := 99999  								// Indicar qual a menor nota para ser substituida pela nota da prova sub
Local nLenTProva  := 0										// Tamanho do vetor aTipoProva
Local nLenAtiv    := 0										// Tamanho do vetor aAtivids
Local nNotasAtv   := 0										// Notas das atividades
Local nPesosAtv   := 0										// Pesos das atividades
Local nPosAtiv    := 0										// Posicao no vetor aTipoProva correspondente a avaliacao com atividades
Local cCurAnt     := ""
Local cPerAnt     := ""
Local cHabAnt     := ""
Local cPerOri     := ""
Local cHabOri     := ""
Local cTurAnt     := ""
Local lAvisa	  := ExistBlock("AC290AVI")
Local lCalcMedia  := ExistBlock("A290CMED")
Local cTmpDis     := ""
Local cAvaEx      := ""
Local cAvaSub	  := ""										// Avaliacao que tera a nota da atividade substituida
Local cCodDis
Local cComparEx
Local cMVACEXSUB  := GetNewPar("MV_ACEXSUB","1")
Local bWhileJC7
Local lConsNC	  := JBQ->( FieldPos( "JBQ_CONSNC" ) # 0 )	// Indica se existe o campo "Considera Nao Compareceu ?" para avaliacao
Local lConsNCA    := JDA->( FieldPos( "JDA_CONSNC" ) # 0 )	// Indica se existe o campo "Considera Nao Compareceu ?" para atividade
Local nTotNota	  := 0
Local nTotAval	  := 0
Local lAC760VerAt := ExistBlock("AC760VerAt")
Local aSimul	  := {}
Local nSimul	  := 0
Local aMedSimul	  := {}
Local nFor1,nFor2 := 0										//Contadores de laço For
Local nMaiorPeso  := 0										//Verifica qual e o maior peso quando existirem notas repetidas
Local nPos		  := 0										//Posicao da nota que possui maior peso
Local lDiscip     := .F.
Local bChaveDis   := {|| .T.}
Local nMediaApr   := 0
Local lPool       := .F.
Local bChaveJBQ   := {|| .T. }
Local bChaveJDA   := {|| .T. }
Local cCurOriPool := ""
Local cPerOriPool := ""
Local cHabOriPool := ""
Local cTurOriPool := ""
Local lAprovado   := .F.
Local cChvFtPsq   := ""
Local cChvFtCmp   := ""
Local lTemFalta	  := .F.
Local lTodosApos  := .F.
Local cCursoOri	  := cCurso
Local cPerleOri	  := cPerLet
Local cHabilOri	  := cHabilitacao
Local cTurmaOri	  := cTurma
Local lExit		  := .F.
Local cArqTrb1	  := ""	// Nome para arquivo de trabalho usado em query
Local aArea       := {}
Local i 		  := 0 
Local nCurrent    := 0 
Local nSoma       := 0
Local nPosAvtmp   := 0
Local nBf         := 0
Local lPerLetJGL  := JGL->(FieldPos("JGL_PERLET")) > 0
Local nLinGetTmp  := 0  
Local lSubTurma   := JC7->( FieldPos("JC7_SUBTUR") ) > 0
Local lExaSub 	  := JDA->( FieldPos("JDA_EXASUB") ) > 0

Default lWeb   	  := .F.
Default lForce    := .F.
Default nNotaDig  := 0
Default nFaltasDg := 0

If !lWeb
	ProcRegua( Len(aAlunos) )
EndIf

jah->( dbsetorder(1) )
jar->( dbsetorder(1) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o curso do apontamento eh um curso de pool de disciplinas   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPool := ( jah->( dbseek( xfilial("JAH") + cCurso ) ) .And. jah->jah_tipo == "006" )
If lPool
	jc7->( dbsetorder(6) )
	jc7->( dbseek( xfilial("JC7") + cCurso + cPerLet + cHabilitacao + cTurma ) )
	cCurOriPool := jc7->jc7_codcur
	cPerOriPool := jc7->jc7_perlet
	cHabOriPool := jc7->jc7_habili
	cTurOriPool := jc7->jc7_turma
EndIf

If lPool
	jar->( dbseek( xfilial("JAR") + cCurOriPool + cPerOriPool + cHabOriPool ) )
Else
	jar->( dbseek( xfilial("JAR") + cCurso + cPerLet + cHabilitacao ) )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica se a reprovacao por falta eh por disciplina (.F.) ou pela ³
//³ carga horaria total do curso (.T.)								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFaltaCur := ( jar->jar_faltas == "2" )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o curso efetua apontamento por nota ou conceito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lConceito := ( jar->jar_criava == "2" )
cEqvCon	  := ( jar->jar_eqvcon )

if lCalcMedia .and. !lForce
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para calculo da media sem utilizar o calculo padrao do sistema. Se este ponto de entrada   ³
	//³ for utilizado, nele deve ser feita toda a regra de cálculo da media e a gravacao da media na base de dados, ³
	//³ para todos os alunos do curso, periodo letivo e turma.                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ExecBlock( "A290CMED", .F., .F. ,{ cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, cTipoAval, lWeb, nOpc, lFaltaCur } )
else
	For nA := 1 To Len(aAlunos)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o aluno tem apontamento de faltas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Atribui o codigo original, para garantir em caso de alteracoes pelo processo
		cCurso 			:= cCursoOri
		cPerLet			:= cPerleOri
		cHabilitacao	:= cHabilOri
		cTurma 			:= cTurmaOri
		aArea           := GetArea()
		lExit := .F.
		lTemFalta  := AcTemFalt(aAlunos[nA,1], cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina)
		lTodosApos := AC290CMA(aAlunos[nA,1], cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina)
		
		IncProc()
		aDiscExame := {}
		nQtdExames := 0
		nFaltas    := 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apura percentual de frequencia em aulas por carga horaria total do curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !lFaltaCur //Faltas por Disciplina		
			nFaltas += nFaltasDg		
			//Calcula o numero de aulas da disciplina.
			AcaNumAula(@aNroAulas, cFeriado, cCurso, cPerLet, cHabilitacao, cTurma,cDisciplina,,.T.,aAlunos[nA][1])
			nFreq     := aNroAulas[1][4] - nFaltas 
			nPercFreq := Iif(Empty(aNroAulas[1][4]), 100, (nFreq / aNroAulas[1][4]) * 100) 
			nElem := Ascan(aNroAulas, { |x| x[1] + x[3] + x[5] ==  cDisciplina+cPerLet+cPesqHabili })				
			If Empty(nElem)
				AcaNumAula(@aNroAulas, cFeriado, cCurso, cPerLet, cHabilitacao, cTurma,cDisciplina,,.T.,aAlunos[nA][1])
				nElem := Len(aNroAulas)
			EndIf				
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula a media da Disciplina.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCurAnt 	:= cCurso
		cPerAnt 	:= cPerlet
		cHabAnt 	:= cHabilitacao
		cPerOri 	:= cCurso
		cHabOri 	:= cHabilitacao
		cTurAnt 	:= cTurma
		nPosDiscip  := aScan(aHeaderAv, { |x| x[2] == "trb_discip" })
		nPosSitDis  := aScan( aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_SITDIS" } )
		
		for i := 1 to len(aColsAv) 
			if aColsAv[i,nPosDiscip] != cDisciplina
				loop
			endif
			nLine := aScan( aColsTmp[oFolder:noption], { |x| x[9] == aColsAv[i,nPosDiscip] } )
			if nLine > 0
				if aColsTmp[oFolder:noption][nLine,nPosSitDis] == "003" //Dispensado
					loop
				endif
				cPesqCurso  := cCurAnt
				cPesqPerLet := cPerAnt
				cPesqHabili := cHabAnt
				cPesqTurma  := cTurAnt
				cCodDis		:= aColsAv[n,nPosDiscip]
				//Pesquisando por Disciplina na tabela de Vigencias
				jas->( dbsetorder(2) )
				if jas->(dbseek(xfilial("JAS")+cPesqCurso+cPesqPerLet+cPesqHabili+cCodDis)) .and. ((jas->jas_tipnot == "1" .and. cTipoAval <> "4") .or. (jas->jas_tipnot <> "1" .And. cTipoAval == "4"))
					loop
				endif
				// Comeca o array de simulacoes com um item vazio, porque no calculo das simulacoes,
				// a primeira simulacao é sem substituir nota alguma. Isto também permite que o laco execute
				// o calculo uma vez quando nao estiver em uso a substituicao pelo resultado da media.
				aSimul := {""}
				aMedSimul := {}	// Este começa vazio mesmo.
				////////////////////////////////////////////////////////////////
				// Caso o curso trabalhe com substitutiva e o tipo de substituicao seja pela media final
				// prepara o array com as avaliações e atividades a simular.
				// Ignora também caso a avaliacao seja do tipo Nota Unica
				if jar->jar_exame == "3" .and. cMVACEXSUB == "3" .and. cTipoAval <> "4"
					// Verifica se exista apontamento de subs e só entra nas simulacoes
					// caso exista. Ja aproveita e define codava e nota da subs
					cQuery := "select JBS_CODAVA, JBS_NOTA, JBS_COMPAR "
					cQuery += "  from "+RetSQLName("JBQ")+" JBQ, "
					cQuery +=           RetSQLName("JBS")+" JBS "
					cQuery += " where JBQ.JBQ_FILIAL = '"+xFilial("JBQ")+"' "
					cQuery += "   and JBS.JBS_FILIAL = '"+xFilial("JBS")+"' "
					cQuery += "   and JBQ.JBQ_CODCUR = '"+cPesqCurso+"' "
					cQuery += "   and JBQ.JBQ_PERLET = '"+cPesqPerLet+"' "
					cQuery += "   and JBQ.JBQ_HABILI = '"+cPesqHabili+"' "
					cQuery += "   and JBS.JBS_CODCUR = '"+cPesqCurso+"' "
					cQuery += "   and JBS.JBS_PERLET = '"+cPesqPerLet+"' "
					cQuery += "   and JBS.JBS_HABILI = '"+cPesqHabili+"' "
					cQuery += "   and JBS.JBS_TURMA  = '"+cPesqTurma+"' "
					cQuery += "   and JBS.JBS_COMPAR = '1' "
					cQuery += "   and JBS.JBS_CODDIS = '"+cDisciplina+"' "
					cQuery += "   and JBS.JBS_CODCUR = JBQ_CODCUR "
					cQuery += "   and JBS.JBS_PERLET = JBQ_PERLET "
					cQuery += "   and JBS.JBS_CODAVA = JBQ_CODAVA "
					cQuery += "   and JBQ.JBQ_TIPO   = '2' "
					cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
					cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSUBS", .F., .F.)
					TCSetField( "QRYSUBS", "JBS_NOTA", "N", TamSX3("JBS_NOTA")[1], TamSX3("JBS_NOTA")[2] )
					if QRYSUBS->( !eof() )
						lExame		:= .T.
					endif
					QRYSUBS->( dbCloseArea() )
					dbSelectArea("JA2")
					
					if lExame
						if GetNewPar("MV_ACEXSS","2") == "1"
							aSimul := {}
						endif
						cQuery := "select JBQ.JBQ_CODAVA CODAVA, '  ' ATIVID "
						cQuery += "  from "+RetSQLName("JBQ")+" JBQ "
						cQuery += " where JBQ.JBQ_FILIAL = '"+xFilial("JBQ")+"' "
						cQuery += "   and JBQ.JBQ_CODCUR = '"+cPesqCurso+"' "
						cQuery += "   and JBQ.JBQ_PERLET = '"+cPesqPerLet+"' "
						cQuery += "   and JBQ.JBQ_HABILI = '"+cPesqHabili+"' "
						cQuery += "   and JBQ.JBQ_EXASUB = '1' "
						cQuery += "   and JBQ.JBQ_TIPO  <> '2' "
						cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
						cQuery += " union "
						cQuery += "select JDA.JDA_CODAVA CODAVA, JDA.JDA_ATIVID ATIVID "
						cQuery += "  from "+RetSQLName("JDA")+" JDA "
						cQuery += " where JDA.JDA_FILIAL = '"+xFilial("JDA")+"' "
						cQuery += "   and JDA.JDA_CODCUR = '"+cPesqCurso+"' "
						cQuery += "   and JDA.JDA_PERLET = '"+cPesqPerLet+"' "
						cQuery += "   and JDA.JDA_HABILI = '"+cPesqHabili+"' "
						cQuery += "   and JDA.JDA_TURMA  = '"+cPesqTurma+"' "
						cQuery += "   and JDA.JDA_CODDIS = '"+cDisciplina+"' "
						cQuery += "   and JDA.JDA_EXASUB = '1' "
						cQuery += "   and JDA.D_E_L_E_T_ = ' ' "
						cQuery := ChangeQuery( cQuery )
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSUBS", .F., .F.)
						
						while QRYSUBS->( !eof() )
							aAdd( aSimul, QRYSUBS->CODAVA+QRYSUBS->ATIVID )
							QRYSUBS->( dbSkip() )
						end
						QRYSUBS->( dbCloseArea() )
						dbSelectArea("JA2")
					endif
				endif
				
				for nSimul := 1 to len( aSimul )
					aTipoProva := {} //Conteudo: 1.JBQ_TIPO   2.JBS_COMPAR 3.JBQ_PESO 4.JBS_NOTA 5.JBS_DTCHAM  6.JBQ_EXASUB 7.JBQ_CODAVA 8.JBQ_ATIVID 9.F.(Se nota repetida .T.)
					aAtivids   := {} //Conteudo: 1.JDA_CODAVA 2.JDA_ATIVID 3.JDA_PESO 4.T.  	 5.NOTA		   6.F.(Se nota repetida .T.)
					lExame     := .F.
					nExame     := 0
					cComparEx  := "1"
					nPeso      := 0
					nSubstitui := 0
					nMedia     := 0
					nMediaAnt  := 0
					nFaltas    := 0	 					
					//Apurando Faltas onde o lancamento é por Curso e não Disciplina  
					if lFaltaCur
						for nBf := 1 to len(aGetTmp[oFolder:noption]:aCols)
							nFaltas += aGetTmp[oFolder:noption]:aCols[nBf,14] //Total de Faltas disponiveis no aCols Disciplinas
						next nBf			  
																		
						nElem := Ascan(aNroAulas, { |x| x[1] + x[3] + x[5] ==  cDisciplina+cPesqPerLet+cPesqHabili })				
						If Empty(nElem)
							AcaNumAula(@aNroAulas, cFeriado, cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma,,,.T.,aAlunos[nA][1])
							nElem := Len(aNroAulas)
						EndIf				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Soh calcula o percentual de frequencia se a apuracao de faltas for por disciplina ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !lFaltaCur .and. nElem > 0
							nFreq := aNroAulas[nElem][4] - nFaltas
							nPercFreq := Iif( Empty(aNroAulas[nElem][4]), 100, (nFreq / aNroAulas[nElem][4]) * 100)
						EndIf
					endif
					
					if cTipoAval == "4"  //Avaliacao Unica
						If !lConceito
							nMedia 	  := nNotaDig
							nMediaAnt := nMedia
						Else
							If ValType(nNotaDig) == "N"
								nMedia 	  := nNotaDig
								nMediaAnt := nMedia							
							ElseIf ValType(nNotaDig) == "C"
								nMedia 	  := Posicione("JDF",1,xFilial("JDF")+cEqvCon+nNotaDig,"JDF_NOTAPO")	//nNotaDig
								nMediaAnt := nMedia
							EndIf
						EndIf
					else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pesquisa o Arquivo JBQ (Curso Vigente x Avaliacoes).            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						jbq->( dbsetorder(3) )
						If lPool
							jbq->( dbseek( xfilial("JBQ")+cCurOriPool+cPerOriPool+cHabOriPool ) )
							bChaveJBQ := { || jbq->( jbq_filial+jbq_codcur+jbq_perlet+jbq_habili ) == xfilial("JBQ")+cCurOriPool+cPerOriPool+cHabOriPool }
						Else
							jbq->( dbseek(xfilial("JBQ")+cPesqCurso+cPerLet+cHabilitacao ))
							bChaveJBQ := { || jbq->( jbq_filial+jbq_codcur+jbq_perlet+jbq_habili ) == xfilial("JBQ")+cPesqCurso+cPerLet+cHabilitacao }
						EndIf
						nSoma := 0
						While jbq->( !eof() ) .and. eval( bChaveJBQ )
							nSoma++
							if ( jbq->jbq_tipo == "3" .and. aAlunos[nA][2] == "1" ) .or. (lConsNC .and. jbq->jbq_consnc == "2")
								jbq->(dbskip())
								loop
							endif
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Soma o peso das avaliacoes, exceto Nota Unica e Exame.          ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nPeso := nPeso + Iif(!jbq->jbq_tipo $ "24", jbq->jbq_peso, 0)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Armazena codigo da avaliacao de exame. ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							cAvaEx := Iif(jbq->jbq_tipo == "2", jbq->jbq_codava, cAvaEx)
							
							If !jbq->jbq_tipo $ "24"
								nPosAvtmp := aScan( aHeaderAv, { |x| alltrim(x[1]) == alltrim(jbq->jbq_desc) } )
								if nPosAvtmp > 0
									if nPosAvtmp != oGetAv:oBrowse:ColPos 
										If !lConceito
											nNotaDig2 := oGetAv:aCols[n][nPosAvtmp]
										Else
											nNotaDig2 := Posicione("JDF",1,xFilial("JDF")+cEqvCon+oGetAv:aCols[n][nPosAvtmp],"JDF_NOTAPO")
										EndIf
									else
										nNotaDig2 := IIf(ValType(nNotaDig) == "N",nNotaDig,Posicione("JDF",1,xFilial("JDF")+cEqvCon+oGetAv:aCols[n][3+nSoma],"JDF_NOTAPO"))
									endif
								endif
								Aadd(aTipoProva, { jbq->jbq_tipo,"1", jbq->jbq_peso, nNotaDig2, DtoS(dDatabase), jbq->jbq_exasub, jbq->jbq_codava, jbq->jbq_ativid, .f. })
								// Somente se for tipo "1" Exame, tipo "3" Substitutiva sera tratado logo abaixo
								If jar->jar_exame == "1"
									// Posicao do aTipProva que vai ser substituida pela nota do exame
									nSubstitui := Iif(Empty(nSubstitui) .And. jbq->jbq_exasub == "1", Len(aTipoProva), nSubstitui)
								EndIf
							EndIf
							If jbq->jbq_tipo == "2" 
								nPosAvtmp := aScan( aHeaderAv, { |x| alltrim(x[1]) == alltrim(jbq->jbq_desc) } )
								if nPosAvtmp > 0
									if nPosAvtmp != oGetAv:oBrowse:ColPos  
										If !lConceito
											nExame := oGetAv:aCols[n][nPosAvtmp]
										Else
											nExame := Posicione("JDF",1,xFilial("JDF")+cEqvCon+oGetAv:aCols[n][nPosAvtmp],"JDF_NOTAPO")
										EndIf
									else
										nExame := IIf(ValType(nNotaDig) == "N",nNotaDig,Posicione("JDF",1,xFilial("JDF")+cEqvCon+oGetAv:aCols[n][3+nSoma],"JDF_NOTAPO"))
									endif
								endif
								lExame 		:= .t.
								cComparEx 	:= "1"
							EndIf
							jbq->( dbskip() )
						end
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Guarda o tamanho do aTipoProva para usar abaixo ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nLenTProva := Len( aTipoProva )
						If !( cMVACEXSUB $ "23" )	// Substitui a menor nota antes de aplicar o peso
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Para os casos onde existirem notas de provas repetidas o sistema deverá³
							//³avaliar qual tem o maior peso para aplicar a substituição              ³
							//³lembrando que deve ser efetuada a verificacao se esta nota podera ser  |
							//³substituida                                                            |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nFor1 := 1 To nLenTProva
								If !aTipoProva[nFor1,9] .And. aTipoProva[nFor1,6] == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nFor1,7] )
									For nFor2 := nFor1+1 To nLenTProva
										If !aTipoProva[nFor2,9] .And. aTipoProva[nFor2,6] == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nFor2,7] ) .And. ;
											nFor1 <> nFor2 .And. aTipoProva[nFor1,4] == aTipoProva[nFor2,4]
											aTipoProva[nFor1,9] 	:= .T.
											aTipoProva[nFor2,9] 	:= .T.
										EndIf
									Next nFor2
								EndIf
							Next nFor1
						EndIf
						
						If lExame .And. jar->jar_exame == "3"
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Inicializa variavel para o calculo da nota que serah substituida ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nNotaCalc := 99999
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Verifica se existe pelo menos uma avaliação com atividades e se a disciplina tem atividades ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							jas->( dbsetorder(2) )
							If lPool
								jas->( dbseek( xfilial("JAS")+cCurOriPool+cPerOriPool+cHabOriPool+cCodDis ) )
							Else
								jas->( dbseek( xfilial("JAS")+cPesqCurso+cPesqPerLet+cPesqHabili+cCodDis ) )
							EndIf
							nPosAtiv := aScan( aTipoProva, { |x| x[8] == "1" } )
							
							if jas->jas_tipnot == "3" .And. nPosAtiv # 0
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Cria um vetor com as possiveis atividades a serem substituidas ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								jdc->( dbsetorder(1) )
								jda->( dbsetorder(1) )
								If lPool
									jda->( dbseek( xfilial("JDA") + cCurOriPool + cPerOriPool + cHabOriPool + cTurOriPool + cCodDis ) )
									bChaveJDA := { || jda->( jda_filial+jda_codcur+jda_perlet+jda_habili+jda_turma+jda_coddis ) == xfilial("JDA") + cCurOriPool + cPerOriPool + cHabOriPool + cTurOriPool + cCodDis }
								Else
									jda->( dbseek( xfilial("JDA") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis ) )
									bChaveJDA := { || jda->( jda_filial+jda_codcur+jda_perlet+jda_habili+jda_turma+jda_coddis ) == xfilial("JDA") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis }
								EndIf
								
								While jda->( ! eof() ) .And. Eval( bChaveJDA )
									If lSubTurma
										If jda->jda_subtur == jc7->jc7_subtur
											jdc->( dbseek( xfilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + jda->jda_codava + jda->jda_ativid + aAlunos[nA,1] ) )
											If ! (jdc->( found() ) .And. jdc->jdc_compar == "2" .And. (lConsNCA .And. jda->jda_consnc == "2") )
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³ Verifica se a nota da avaliacao de exame substitui a nota da atividade e se existe alguma ocorrencia   ³
												//³ para a avaliacao, disciplina e atividade. Caso exista nao inclui a atividade no vetor de substituicao. ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												jda->( aAdd( aAtivids, { jda_codava, jda_ativid, jda_peso, lExaSub .and. jda_exasub == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, jda_codava, jda_ativid ) , 0 , .F. } ) )
											EndIf
										EndIf
									Else
										jdc->( dbseek( xfilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + jda->jda_codava + jda->jda_ativid + aAlunos[nA,1] ) )
										If ! (jdc->( found() ) .and. jdc->jdc_compar == "2" .And. (lConsNCA .And. jda->jda_consnc == "2") )
											jda->( aAdd( aAtivids, { jda_codava, jda_ativid, jda_peso, lExaSub .and. jda_exasub == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, jda_codava, jda_ativid ) , 0 , .F. } ) )
										EndIf
									Endif
									jda->( dbskip() )
								EndDo
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Inicializa acumuladores das notas e pesos das atividades ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nNotasAtv := 0
								nPesosAtv := 0
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Verifica a nota de qual atividade deve ser substituida ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nLenAtiv := Len( aAtivids )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Efetuar a atualização da array com as notas das atividades             ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								For nFor1 := 1 To nLenAtiv
									If aAtivids[nFor1,4]
										If jdc->( dbseek( xfilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + aAtivids[nFor1,1] + aAtivids[nFor1,2] + aAlunos[nA,1] ) )
											aAtivids[nFor1,5] := jdc->jdc_nota
										EndIf
									EndIf
								Next nFor1
								
								If !( cMVACEXSUB $ "23" )	// Substitui a menor nota antes de aplicar o peso
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Para os casos onde existirem notas de ativ. repetidas o sistema deverá ³
									//³avaliar qual tem o maior peso para aplicar a substituição, para estes  |
									//³casos ja estamos avaliando se esta nota repetida pode ser substituida  ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									For nFor1 := 1 To nLenAtiv
										If aAtivids[nFor1,4]
											If !aAtivids[nFor1,6]
												For nFor2 := nFor1+1 To nLenAtiv
													If aAtivids[nFor2,4] .And. nFor1 <> nFor2 .And. aAtivids[nFor1,5] == aAtivids[nFor2,5]
														aAtivids[nFor1,6] 	:= .T.
														aAtivids[nFor2,6] 	:= .T.
													EndIf
												Next nFor2
											EndIf
										EndIf
									Next nFor1
								EndIf
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica os parametros para efetuar as substituicoes ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								For nB := 1 To nLenAtiv
									If aAtivids[nB,4]
										If !( cMVACEXSUB $ "23" )	// Substitui a menor nota antes de aplicar o peso
											If aAtivids[nB,5] < nNotaCalc .and. ( aAtivids[nB,5] < nExame .or. GetNewPar("MV_ACEXSS","2") == "1" )
												//Verifica se existe repetição desta nota
												If aAtivids[nB,6]
													nMaiorPeso 	:= aAtivids[nB,3]
													nPos  		:= nB
													//Quando encontradas notas repetidas ira procurar dentre elas qual possui o maior peso
													For nFor1 := 1 To nLenAtiv
														If aAtivids[nFor1,6] .And. aAtivids[nFor1,5] == aAtivids[nB,5] .And. aAtivids[nFor1,3] > nMaiorPeso
															nPos  		:= nFor1
															nMaiorPeso 	:= aAtivids[nFor1,3]
														EndIf
													Next nFor1
													cAvaSub    := aAtivids[nPos,1]
													nSubstitui := nPos
													nNotaCalc  := aAtivids[nPos,5]
												Else
													cAvaSub    := aAtivids[nB,1]
													nSubstitui := nB
													nNotaCalc  := aAtivids[nB,5]
												EndIf
											EndIf
											
										ElseIf cMVACEXSUB == "2"	// Substitui a menor nota depois de aplicar o peso
											If aAtivids[nB,5] * aAtivids[nB,3] < nNotaCalc .and. ( ( aAtivids[nB,5] * aAtivids[nB,3] ) < ( nExame * aAtivids[nB,3] ) .or. GetNewPar("MV_ACEXSS","2") == "1" )
												cAvaSub    := aAtivids[nB,1]
												nSubstitui := nB
												nNotaCalc  := aAtivids[nB,5] * aAtivids[nB,3]
											EndIf
											
										ElseIf cMVACEXSUB == "3"	// Substitui a menor nota depois de calcular a média final
											JDC->( dbSeek( xFilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + aAtivids[nB,1] + aAtivids[nB,2] + aAlunos[nA,1] ) )
											If aAtivids[nB,1]+aAtivids[nB,2] == aSimul[nSimul]
												cAvaSub    := aAtivids[nB,1]
												nSubstitui := nB
											Endif
										EndIf
									EndIf
								Next nB
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Se for necessario substituir alguma nota de avaliacao, recalcula a media da ³
								//³	atividade com a nota substitutiva, e substitui a nota da JBS no aTipoProva  ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								jda->( dbsetorder(1) )
								If lPool
									jda->( dbseek( xfilial("JDA") + cCurOriPool+ cPerOriPool + cHabOriPool + cTurOriPool + cCodDis + cAvaSub ) )
								Else
									jda->( dbseek( xfilial("JDA") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub ) )
								EndIf
								
								jdb->( dbsetorder(1) )
								jdb->( dbseek( xfilial("JDB") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub ) )
								If nSubstitui > 0
									nTotNota := 0
									nTotAval := 0
									For nB := 1 To nLenAtiv
										If aAtivids[nB,1] == cAvaSub
											If lPool
												jda->( dbseek( xfilial("JDA") + cCurOriPool+ cPerOriPool + cHabOriPool + cTurOriPool + cCodDis + cAvaSub + aAtivids[nB,2] ) )
											Else
												jda->( dbseek( xfilial("JDA") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub + aAtivids[nB,2] ) )
											EndIf
											jdb->( dbseek( xfilial("JDB") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub + aAtivids[nB,2] ) )
											jdc->( dbseek( xfilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub + aAtivids[nB,2] + aAlunos[nA,1] ) )
											If !lAC760VerAt .or. U_Ac760VerAt(aAtivids[nB,2], @nTotnota, @nTotaval, if( nB == nSubstitui, nExame, jdc->jdc_nota ))
												If nB == nSubstitui
													nNotasAtv += ( nExame * aAtivids[nB,3] )
												Else
													nNotasAtv += ( jdc->jdc_nota * aAtivids[nB,3] )
												EndIf
												nPesosAtv += aAtivids[nB,3]
											EndIf
										EndIf
									Next nB
									nNotaCalc := Iif(ExistBlock("AC760Calcm"), U_AC760Calcm(nNotasAtv, nPesosAtv, @nTotnota, @nTotaval), nNotasAtv / nPesosAtv)
									// Arredonda a nova nota da atividade
									If ExistBlock("ACAA760N")
										nNotaCalc := U_ACAA760N( nNotaCalc )
									EndIf
									nSubstitui		 := 0
									nB				 := aScan( aTipoProva, { |x| x[7] == cAvaSub } )
									aTipoProva[nB,4] := nNotaCalc
								EndIf
								nExame := 0
								lExame := .F.
							else
								If !( cMVACEXSUB $ "23" )	// Substitui a nota antes de aplicar o peso
									For nB := 1 To nLenTProva
										// Verifica campo exame igual a Sim (1) e se existe ocorrencia para o aluno na disciplina/avaliacao
										If aTipoProva[nB,6] == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nB,7] )
											// Substitui somente a menor nota quando MV_ACEXSS = "2" ou substitui a menor nota independente de quando o aluno
											// tirou no exame, quando MV_ACEXSS = "1"
											If aTipoProva[nB,4] < nNotaCalc .and. ( aTipoProva[nB,4] < nExame .or. GetNewPar("MV_ACEXSS","2") == "1" )
												//Verifica se existe repetição desta nota, neste momento a validação se esta pode ser alterada ja foi efetuada
												If aTipoProva[nB,9]
													nMaiorPeso 	:= aTipoProva[nB,3]
													nPos  		:= nB
													//Quando encontradas notas repetidas ira procurar dentre elas qual possui o maior peso
													For nFor1 := 1 To nLenTProva
														If aTipoProva[nFor1,9] .And. aTipoProva[nFor1,4] == aTipoProva[nB,4] .And. aTipoProva[nFor1,3] > nMaiorPeso
															nPos  		:= nFor1
															nMaiorPeso 	:= aTipoProva[nFor1,3]
														EndIf
													Next nFor1
													nSubstitui := nPos
													nNotaCalc  := aTipoProva[nPos,4]
												Else
													nSubstitui := nB
													nNotaCalc  := aTipoProva[nB,4]
												EndIf
											EndIf
										EndIf
									Next nB
								ElseIf cMVACEXSUB == "2"			// Substitui a menor nota depois de aplicar o peso
									For nB := 1 To nLenTProva
										// Verifica campo exame igual a Sim (1) e se existe ocorrencia para o aluno na disciplina/avaliacao
										If aTipoProva[nB,6] == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nB,7] )
											If aTipoProva[nB,4] * aTipoProva[nB,3] < nNotaCalc .and. ( ( aTipoProva[nB,4] * aTipoProva[nB,3] ) < ( nExame * aTipoProva[nB,3] ) .or. GetNewPar("MV_ACEXSS","2") == "1" )
												nSubstitui := nB
												nNotaCalc  := aTipoProva[nB,4] * aTipoProva[nB,3]
											EndIf
										EndIf
									Next nB
								ElseIf cMVACEXSUB == "3"	// Substitui a menor nota depois de calcular a média final
									For nB := 1 To nLenTProva
										if Alltrim(aTipoProva[nB,7]) == Alltrim(aSimul[nSimul])  .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nB,7] )
											nSubstitui := nB
											nNotaCalc  := aTipoProva[nB,4] * aTipoProva[nB,3]
										endif
									Next nB
								EndIf
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Se nao encontrou nota para substituir, nao considera o apontamento de substitutiva como nota de exame ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If nSubstitui == 0
									lExame := .F.
									nExame := 0
								EndIf
							endif    
						endif        
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Calcula a Media antes do exame.                                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nNota := 0
						For nB := 1 To nLenTProva
							nNota := nNota + (aTipoProva[nB][4] * aTipoProva[nB][3])
						Next nB
						nMediaAnt := nNota / nPeso
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe Criterio de Arredondamento.                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistBlock("ACAA290A")
							nMediaAnt := U_ACAA290A(nMediaAnt, cCurso, cPerLet, cHabilitacao, .T.) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media, e nao de nota.
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se o aluno não precisa do exame³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lPool
							nMediaApr := Posicione("JAR",1,xFilial("JAR") + cCurOriPool + cPerOriPool + cHabOriPool,"JAR_MEDAPR")
							lAprovado := ( AcaSitDis(cCurOriPool,cPerOriPool,cHabOriPool,nMediaAnt,nPercFreq,.T.,nMediaApr,lFaltaCur,cTipoAval)[1] $ '2' )
						Else
							nMediaApr := Posicione("JAR",1,xFilial("JAR") + cPesqCurso + cPesqPerLet + cPesqHabili,"JAR_MEDAPR")
							lAprovado := ( AcaSitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMediaAnt,nPercFreq,.T.,nMediaApr,lFaltaCur,cTipoAval)[1] $ '2' )
						EndIf
						
						If	lExame .And. JAR->JAR_EXAME == "1" .And. (lAprovado .Or. nExame == 0)
							nExame := 0
							lExame := .F.
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Calcula a Media se o aluno não foi aprovado sem exame.          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
						If Valtype(nExame) <> "N"
							nExame:= 0
						Endif
						if nSubstitui > 0
							nNota := 0
							For nB := 1 To nLenTProva
								nNota := nNota + ( If( nSubstitui == nB .And. lExame, nExame, aTipoProva[nB][4] ) * aTipoProva[nB][3] )
							Next nB
						endif
						nMedia := nNota / nPeso
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe Criterio de Arredondamento.                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistBlock("ACAA290A")
							nMedia := U_ACAA290A(nMedia, cCurso, cPerLet, cHabilitacao, .T.) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media, e nao de nota.
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe a nota do Exame.                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
						If Valtype(nExame) <> "N"
							nExame:= 0
						Endif
						If Empty(nSubstitui) .and. lExame .and. cComparEx <> "2"
							nMedia := (nMedia + nExame) / 2
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe Criterio de Arredondamento.                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					   	If ExistBlock("ACAA290A")
							nMedia := U_ACAA290A(nMedia, cCurso, cPerLet, cHabilitacao, .T.) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media, e nao de nota.
					  	EndIf
					endif 
					aAdd( aMedSimul, { nMedia, nMediaAnt } )
					Sleep(3)
					ProcessMessages() // atualiza a pintura da janela, processa mensagens do windows
					nCurrent:= Eval(oMeter:bSetGet) // pega valor corrente da régua
					nCurrent+=108/(len(aSimul)*2)// atualiza régua
					oMeter:Set(nCurrent)
				next nSimul
				
				If lExit
					Exit
				Endif
				// Media anterior sera sempre com a simulacao sem o apontamento do exame
				nMediaAnt := aMedSimul[1,2]
				// Ordena o array de simulacoes e pega a maior media final calculada
				aSort( aMedSimul,,, {|x,y| x[1] < y[1] } )
				nMedia    := aMedSimul[len(aMedSimul),1]
				nMedia	  := round( nMedia, tamSX3("JC7_MEDFIM")[2] )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica qual a media de aprovacao que sera usada.          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lExame .And. Empty(nSubstitui) .and. cComparEx <> "2"
					If lPool
						nAprovMedia := Posicione("JAR",1,xFilial("JAR") + cCurOriPool+ cPerOriPool + cHabOriPool,"JAR_MEDEXA")
					Else
						nAprovMedia := Posicione("JAR",1,xFilial("JAR") + cPesqCurso + cPesqPerLet + cPesqHabili,"JAR_MEDEXA")
					EndIf
				Else
					If lPool
						nAprovMedia := Posicione("JAR",1,xFilial("JAR") + cCurOriPool+ cPerOriPool + cHabOriPool,"JAR_MEDAPR")
					Else
						nAprovMedia := Posicione("JAR",1,xFilial("JAR") + cPesqCurso + cPesqPerLet + cPesqHabili,"JAR_MEDAPR")
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe uma disciplina pai.                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				jae->( dbsetorder(1) )
				jae->( dbseek(xfilial("JAE") + cCodDis) )
				If !Empty(jae->jae_dispai)
					nElemPai := Ascan(aDiscPai, { |x| x[1] + x[2] == jae->jae_dispai + cCodDis } )
					If Empty(nElemPai)
						Aadd(aDiscPai, { jae->jae_dispai, jc7->jc7_discip, 0, 0, 0, 1 } )
						nElemPai := Len(aDiscPai)
					EndIf
					aDiscPai[nElemPai][3] += nMedia
					aDiscPai[nElemPai][4] += nFaltas
					aDiscPai[nElemPai][5] += aNroAulas[nElem][4]
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Define a situacao do aluno.                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lExame
					If lPool
						aSituacao := A501SitDis(cCurOriPool,cPerOriPool,cHabOriPool,nMedia,nPercFreq,.T.,nAprovMedia,lFaltaCur,cTipoAval,,cCodDis)
					Else
						aSituacao := A501SitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMedia,nPercFreq,.T.,nAprovMedia,lFaltaCur,cTipoAval,,cCodDis)
					EndIf
					if nMedia > 0 .or. aSituacao[1] == "4"
						Aadd(aMedias, { cCodDis, posicione("jae",1,xfilial("JAE")+cCodDis,"jae_desc"), STR0032, nMedia, 0, aSituacao[1],aSituacao[2] } )   //     // //"Exame" //"Exame"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Array com medias das Avaliações lançadas On-line³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aAdd( aMediasFim, { aAlunos[nA,1],cPesqCurso,cPesqPerLet,cPesqHabili,aMedias } )
					Else
						Aadd(aMedias, { cCodDis, posicione("jae",1,xfilial("JAE")+cCodDis,"jae_desc"), STR0032, nMedia, 0, "","" } )   //Branco
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Array com medias das Avaliações lançadas On-line³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aAdd( aMediasFim, { aAlunos[nA,1],cPesqCurso,cPesqPerLet,cPesqHabili,aMedias } )
	
					endIf
				Else
					If lPool
						aSituacao := A501SitDis(cCurOriPool,cPerOriPool,cHabOriPool,nMedia,nPercFreq,.F.,,lFaltaCur,cTipoAval,,cCodDis)
					Else
						aSituacao := A501SitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMedia,nPercFreq,.F.,,lFaltaCur,cTipoAval,,cCodDis)
					EndIf
					if nMedia > 0 .or. aSituacao[1] == "4"
						Aadd(aMedias, { cCodDis, posicione("jae",1,xfilial("JAE")+cCodDis,"jae_desc"), STR0033, nMedia, nPercFreq, aSituacao[1],aSituacao[2] } )   // // //"Normal" //"Normal"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Array com medias das Avaliações lançadas On-line³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aAdd( aMediasFim, { aAlunos[nA,1],cPesqCurso,cPesqPerLet,cPesqHabili,aMedias } )
					Else
						Aadd(aMedias, { cCodDis, posicione("jae",1,xfilial("JAE")+cCodDis,"jae_desc"), STR0033, nMedia, nPercFreq, "","" } )   // "Branco"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Array com medias das Avaliações lançadas On-line³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aAdd( aMediasFim, { aAlunos[nA,1],cPesqCurso,cPesqPerLet,cPesqHabili,aMedias } )
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso Criterio de Avaliacao for por conceito grava media da tabela de equivalencia ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lConceito
					jdf->(dbsetorder(1))
					jdf->(dbseek(xfilial("JDF") + cEqvCon))
					While jdf->jdf_filial+jdf->jdf_codigo == xfilial("JDF")+cEqvCon .and. ! jdf->(eof())
						If (nMedia >= jdf->jdf_notini) .and. (nMedia <= jdf->jdf_notfin)
							nMedia := jdf->jdf_notapo
							Exit
						EndIf
						jdf->(dbskip())
					EndDo
				EndIf				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de Entrada para alteracoes na Media.                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  	If ExistBlock("AC290MED")
			   		U_AC290Med(aAlunos[nA][1], cCurso, cPerLet, cHabilitacao, cTurma, aAlunos[nA][2] <> "1", cTipoAval, cDisciplina)
			   	EndIf
				////////////////////////////////////////////////////////////////
			endif
		next i		
	Next nA
endif
nCurrent := 0
oMeter:Set(nCurrent)

RestArea(aAreaAnt)

return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx  ºAutor  ³Denis D. Almeida    º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o Dicionário de Dados                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx()  
Local cUsado := ""
// Adiciona o filtro tipo 5 02
if sxb->( !dbSeek("J11   502") ) 
	reclock("sxb",.t.)
	sxb->xb_alias	:= "J11"
	sxb->xb_tipo	:= "5"
	sxb->xb_seq		:= "02"
	sxb->xb_contem	:= 'JA2->JA2_NOME'
	sxb->( msunlock() )
endif  
// Altera a Descricao da Consulta Padrao J11
if SXB->(dbSeek("J11   201"))
 	RecLock('SXB',.F.)
 	SXB->XB_DESCRI := "Numero do RA"
 	SXB->XB_DESCSPA := "Numero de RA"
 	SXB->XB_DESCENG := "SR Number"
	SXB->(msUnlock())
endif

// Adiciona o filtro tipo 5 02
if sxb->( !dbSeek("JGL001502") ) 
	reclock("sxb",.t.)
	sxb->xb_alias	:= "JGL001"
	sxb->xb_tipo	:= "5"
	sxb->xb_seq		:= "02"
	sxb->xb_contem	:= 'JAH->JAH_DESC'
	sxb->( msunlock() )
endif
// Adiciona o filtro tipo 7 01
if sxb->( dbSeek("JGL001701") ) 
	reclock("sxb",.f.)
	sxb->( DbDelete() )
	sxb->( msunlock() )
endif


// Adiciona o filtro tipo 7 02
if sxb->( dbSeek("JGL001702") ) 
	reclock("sxb",.f.)
	sxb->( DbDelete() )
	sxb->( msunlock() )
endif  

// Adiciona o filtro tipo 6 01
if sxb->( !dbSeek("JGL001601") )
	reclock("sxb",.t.)
	sxb->xb_alias	:= "JGL001"
	sxb->xb_tipo	:= "6"
	sxb->xb_seq		:= "01"
	sxb->xb_contem	:= "JAH->JAH_CURSO == JAF->JAF_COD .AND. JAH->JAH_VERSAO == JAF->JAF_VERSAO .AND. Ac501FilSxb()"
	sxb->( msunlock() )
elseif  sxb->xb_contem != "JAH->JAH_CURSO == JAF->JAF_COD .AND. JAH->JAH_VERSAO == JAF->JAF_VERSAO .AND. Ac501FilSxb()"
	reclock("sxb",.f.)
	sxb->xb_contem	:= "JAH->JAH_CURSO == JAF->JAF_COD .AND. JAH->JAH_VERSAO == JAF->JAF_VERSAO .AND. Ac501FilSxb()"
	sxb->( msunlock() )
endif                   

// Adiciona o filtro de retorno Tipo: 5 - Seq: 03 - Consulta: J20
if sxb->(!dbSeek("J20   503")) 
	reclock("sxb",.t.)
	sxb->xb_alias	:= "J20"
	sxb->xb_tipo	:= "5"
	sxb->xb_seq		:= "03"
	sxb->xb_contem	:= 'JAF->JAF_VERSAO'
	sxb->( msunlock() )
endif

//Atualiza consulta especifica Dispensas
sx3->( dbsetorder(2) )
if sx3->( dbSeek("JGM_SITDIS") ) .and. alltrim(sx3->x3_valid) != 'GEExistCpo("SX5", "F3" + M->JGM_SITDIS) .And. Ac501Dispe()' 
	reclock("sx3",.f.)
	sx3->x3_valid := 'GEExistCpo("SX5", "F3" + M->JGM_SITDIS) .And. Ac501Dispe()'
	sx3->( msunlock() )
endif
//Atualiza consulta especifica Dispensas
sx3->( dbsetorder(2) )
if sx3->( dbSeek("JGM_SITUAC") ) .and. alltrim(sx3->x3_cbox) != '1=Cursando;2=Aprovado;3=Reprov.Nota;4=Reprov.Falta;5=Reprov.Exame;6=Exame;7=Trancado;8=Dispensado;9=Cancelado;A=A Cursar' 
	reclock("sx3",.f.)
	sx3->x3_relacao := ""
	sx3->x3_cbox := '1=Cursando;2=Aprovado;3=Reprov.Nota;4=Reprov.Falta;5=Reprov.Exame;6=Exame;7=Trancado;8=Dispensado;9=Cancelado;A=A Cursar'
	sx3->( msunlock() )
endif                             
//Atualiza consulta especifica Dispensas
sx3->( dbsetorder(2) )
if sx3->( dbSeek("JGM_TOTFAL") ) .and. alltrim(sx3->x3_valid) != 'M->JGM_TOTFAL >= 0 .AND. A501VlFal()' 
	reclock("sx3",.f.)
	sx3->x3_valid := 'M->JGM_TOTFAL >= 0 .AND. A501VlFal()'
	sx3->( msunlock() )
endif 
//Atualiza INIBRW
sx3->( dbsetorder(2) )
if sx3->( dbSeek("JGL_DCURSO") ) .and. alltrim(sx3->x3_inibrw) != 'POSICIONE("JAF",1,XFILIAL("JAF")+JGL->JGL_CURSO,"JAF_DESC")' 
	reclock("sx3",.f.)
	sx3->x3_inibrw := 'POSICIONE("JAF",1,XFILIAL("JAF")+JGL->JGL_CURSO,"JAF_DESC")'
	sx3->( msunlock() )
endif                                                       
//Atualiza INIBRW
sx3->( dbsetorder(2) )
if sx3->( dbSeek("JGL_DESCUR") ) .and. alltrim(sx3->x3_inibrw) != 'POSICIONE("JAH",1,XFILIAL("JAH")+JGL->JGL_CODCUR,"JAH_DESC")' 
	reclock("sx3",.f.)
	sx3->x3_inibrw := 'POSICIONE("JAH",1,XFILIAL("JAH")+JGL->JGL_CODCUR,"JAH_DESC")'
	sx3->( msunlock() )
endif

if SX3->( DbSeek("JGM_PERIOD") )
	cUsado := SX3->X3_USADO
	if SX3->( DbSeek("JGM_ANOLET") ) .and. SX3->X3_USADO <> cUsado
		Reclock("SX3", .F.)
		SX3->X3_USADO := cUsado		
		SX3->( MsUnlock() )
	EndIf	
	if SX3->( DbSeek("JGM_DDISCI") ) .and. SX3->X3_USADO <> cUsado
		Reclock("SX3", .F.)
		SX3->X3_USADO := cUsado		
		SX3->( MsUnlock() )
	EndIf	
EndIf	
return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501FilVigºAutor  ³Denis D. Almeida    º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtrando somente Vigencias para o Curso Padrão selecionado º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501FilVig()

local cRetorno  := ""
local cCursoPd  := ""
local cVersao   := ""  

cCursoPd  := cGetCurPd
cVersao   := cGetVersao

jah->( dbsetorder(4) ) 
cRetorno := xFilial("JAH")+cCursoPd+cVersao

return cRetorno 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501UniTurºAutor  ³Denis D. Almeida    º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Seta Unidade e Turno                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501UniTur()

local lRet := .t.

if !empty(cGetVigent)	
	cGetTurno := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_turno")
	cGetDesTu := tabela("F5",cGetTurno,.f.)
	cGetUnid  := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_unidad")
	cGetDUn   := posicione("ja3",1,xfilial("JA3")+cGetUnid,"ja3_desloc")
	oGetTurno:ReFresh()	
	oGetDesTu:ReFresh()	
	oGetUnid:ReFresh()
	oGetUnid:ReFresh()	
endif

return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac501Limp ºAutor  ³Denis D. Almeida    º Data ³  26/10/07   º±±           
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limpando os valores relacionados aos campos Get na tela     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac501Limp()

Local lPerLetJGL	:= JGL->(FieldPos("JGL_PERLET")) > 0

If oGetCurPd:lModified .or. oGetNumRa:lModified
	If oGetNumRa:lModified
		cGetCurPd  := Space(tamsx3("jah_curso")[1])
		cGetDesPd  := Space(tamsx3("jah_desc")[1])
		cGetVersao := Space(tamsx3("jah_versao")[1]) 
		If lPerLetJGL
			cGetPerLet := Space(tamsx3("JBE_PERLET")[1]) 
			oGetPerLet:Refresh()
		EndIf
		oGetCurPd:Refresh()
		oGetDesPd:Refresh()
		oGetVersao:Refresh()	
	EndIf
	cGetVigent := Space(tamsx3("jah_codigo")[1])
	cGetVig	   := Space(tamsx3("jah_codigo")[1])
	cGetDUn    := Space(tamsx3("ja3_desloc")[1])
	cGetTurno  := Space(tamsx3("jah_turno")[1])
	cGetDesTu  := Space(tamsx3("ja3_desloc")[1])
	cGetUnid   := Space(tamsx3("jah_unidad")[1])
	oGetVigent:Refresh()                        
	oGetVig:Refresh()
	oGetTurno:Refresh()
	oGetDesTu:Refresh()
	oGetUnid:Refresh()
	oGetUnid:Refresh()   
EndIf
return .t.       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcMontDiscºAutor  ³Denis D. Almeida    º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de GetDados e folders relativas a seleção da Vigen º±±
±±º          ³cia                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcMontDisc(nOpc,lAtualizA) 

local lRet      := .t.
local nCont,i,z := 0
local aFolder1  := {} 
local aFolder2  := {}
local nFolCnt   := 0  
local lOk 		:= .f.
local aCampos   := {"JGM_SITDIS","JGM_TOTFAL"}
local nCurrent  := 0
local lLimpou	:= .f. 
local cQuery3   := ""
local cAlias3   := GetNextAlias()
Local lNaoCic	:= .F.
Local aCursos	:= {}
Local lRaNew	:= .F.
Local lPerLetJGL:= JGL->(FieldPos("JGL_PERLET")) > 0

default lAtualizA := .f.

private aHeader := {}
private aCols   := {}

Inclui := ( nOpc == 3 )
Altera := ( nOpc == 4 )

aTitles 	:= {}
aPages  	:= {}
oFolder 	:= Nil 
nUsado  	:= 0 
oMeter  	:= Nil 
nMeter  	:= 0
aColsTmp    := {}
aHeaderTmp  := {}   
aGetTmp  	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a verificação da situação do aluno.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBE")
dbSetOrder(3)
If dbSeek(xFilial("JBE")+"1"+cGetNumra+cGetVigent)
	If JBE->JBE_SITUAC == "2"  	//Matriculado
		lMatriculado := .T.        
		If oGetNumra:lModified
			//Caso o aluno informado esteja matriculado em mais de um curso,
			//será desbloqueado o campo do curso padrão.
			aCursos := A501CurMat(cGetNumra)	//Retorna os cursos que o aluno está matriculado
			If Len(aCursos) > 1
				oGetCurPd:bWhen := {|| .T. }
				oGetCurPd:Refresh()
				oGetVersao:bWhen := {|| .T. }
				oGetVersao:Refresh()
			Else
				oGetCurPd:bWhen := {|| .F. }
				oGetCurPd:Refresh()
				oGetVersao:bWhen := {|| .F. }
				oGetVersao:Refresh()
			EndIf
			//Bloqueia o campo do periodo letivo
			If lPerLetJGL
				oGetPerlet:bWhen := {|| .F. }
				oGetPerlet:Refresh()		
			EndIf
		EndIf
	EndIf
ElseIf dbSeek(xFilial("JBE")+"2"+cGetNumra+cGetVigent)
	If JBE->JBE_SITUAC == "1"	//Pre-Matriculado
		lPreMatric := .T.
		If oGetNumra:lModified
			oGetCurPd:bWhen := {|| .F. }
			oGetCurPd:Refresh()
			oGetVersao:bWhen := {|| .F. }
			oGetVersao:Refresh()
		EndIf		
		If lPerLetJGL
			oGetPerlet:bWhen := {|| .F. }
			oGetPerlet:Refresh()		
		EndIf
	EndIf
Else
	//Se o aluno não estiver matriculado em nenhum curso
	JBE->(dbSetOrder(1))
	If !dbSeek(xFilial("JBE")+cGetNumra)
		lRaNew := .T.
		If oGetNumra:lModified
			oGetCurPd:bWhen := {|| .T. }
			oGetCurPd:Refresh()
			oGetVersao:bWhen := {|| .T. }
			oGetVersao:Refresh()
		EndIf		
		If lPerLetJGL
			If !Empty(cGetNumRa) .And. nOpc != 2 .and. nOpc != 4 .and. nOpc != 5  .and. nOpc != 6
				oGetPerlet:bWhen := {|| .T. }
				oGetPerlet:Refresh()		
			EndIf
		EndIf
	EndIf
EndIf

if oGetCurPd:lModified .or. oGetNumra:lModified .or. oGetVigent:lModified .or. oGetHab:lModified
	lModified := .t.
elseif !oGetCurPd:lModified .or. oGetNumra:lModified .or. oGetVigent:lModified
	if nOpc == 4 .or. nOpc == 6 .or. nOpc == 2 .Or. nOpc == 5
		if !jgm->( dbSeek( xfilial("JGM")+cGetNumero ) )                                                          
			lModified := .t.	                                                                                      
		endif
	else 
		iF oGetVigent <> NIL .and.!Empty(cGetVigent)	
			lModified := .T.
		Else
			lModified := .f.
		EndIf
	endif
endif

jgm->( dbsetorder(1) )
jay->( dbsetorder(1) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aCols.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
if nOpc == 3 .and. lModified //Inclusao e após selecao do campo Get Curso Padrao
	lOk := .t.
endif
//Alterar Excluir Visualizar Incluir
if nOpc == 2 .or. nOpc == 4 .or. nOpc == 5 .or. nOpc == 6
	lOk := .t.	
endif              

//Verifico se o curso vigente é não-ciclico.
If JAH->(FieldPos("JAH_MANCIC")) > 0
	If Posicione("JAH",1,xFilial("JAH")+cGetVigent,"JAH_MANCIC") == "1"
		lNaoCic := .T.
	EndIf
EndIf

//Posiciono no curso ativo para verificar se existe habilitação, pois neste momento o get sempre fica vazio.
If Empty(cGetHab) .And. !lNaoCic
	dbSelectArea("JBE")
	dbSetOrder(3)
	If MsSeek(xFilial("JBE")+"1"+cGetNumra+cGetVigent)
		cGetHab := JBE->JBE_HABILI
	ElseIf MsSeek(xFilial("JBE")+"2"+cGetNumra+cGetVigent)
		cGetHab := JBE->JBE_HABILI
	EndIf
EndIf

//Curso Não-Ciclico
If lNaoCic
	If !lPerLetJGL
		cQuery := " select jbe.JBE_ANOLET, jbe.JBE_PERIOD,jbe.JBE_HABILI "
		cQuery += "   from "+RetSqlName("JBE")+" jbe "
		cQuery += "  where jbe_filial = '"+xFilial("JBE")+"' "
		cQuery += "    and jbe_codcur = '"+cGetVigent+"' "
		cQuery += "    and jbe_numra  = '"+cGetNumra+"' "
		cQuery += "    and jbe_ativo  = '1'"
		cQuery += "    and jbe_situac = '2'"
		cQuery += "    and d_e_l_e_t_ = ' ' "
		cQuery := ChangeQuery( cQuery )
		If Select("TRC") > 0
			TRC->(dbCloseArea())
			dbSelectArea("JBE")
		endif
		dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery),"TRC",.F.,.F.)
		If TRC->(!Eof())
			cAnoLetCic := TRC->JBE_ANOLET
			cPeriodCic := TRC->JBE_PERIOD
			cGetHab    := TRC->JBE_HABILI
		EndIf
		TRC->(DBCloseArea())
	Else
		dbSelectArea("JAR")
		dbSetOrder(1)
		JAR->(dbSeek(xFilial("JAR")+cGetVigent+cGetPerlet))
		cAnoLetCic := JAR->JAR_ANOLET
		cPeriodCic := JAR->JAR_PERIOD
		If lModified
			If oComSitFn:nAt == 3	
				//Se a situaçao final for FORMADO, libero todos os periodos letivos para digitação.
				If !Empty(cUltPer)
					cUltPer := ""
				EndIf
				cAnoLetCic := ""
				cPeriodCic := ""
			Else
			 	cUltPer := cGetPerLet
			EndIf
		ElseIf nOpc == 2 .Or. nOpc == 4 .Or. nOpc == 5	//Alteração
			If oComSitFn:nAt == 3
				cUltPer    := ""
				cAnoLetCic := ""
				cPeriodCic := ""				
			Else
				cUltPer := cGetPerLet
			Endif
		EndIf		
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o Aluno foi selecionado e quais semestres ficarão³
	//³disponíveis para alterações durante a Digitação de Histórico.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Pegando os Semestres que realmente não existem para Alunos que já tenham Matricula - JBE 
	cQuery3 := " select  max(jbe.jbe_perlet) maxperl "
	cQuery3 += "    from "+retsqlname("jbe")+" jbe "
	cQuery3 += "   where jbe.jbe_filial='"+xfilial("JBE")+"' "
	cQuery3 += "     and jbe.d_e_l_e_t_=' ' "
	cQuery3 += "     and jbe.jbe_numra ='"+cGetNumra+"' "
	cQuery3 += "     and jbe.jbe_codcur='"+cGetVigent+"' "
	cQuery3 += " 	 and jbe.jbe_habili='"+padr(substr(cGetHab,1,tamsx3("jbe_habili")[1]),tamsx3("jbe_habili")[1])+"' "
	cQuery3 := ChangeQuery(cQuery3)
	if Select(cAlias3) > 0
		(cAlias3)->( dbCloseArea() )
		dbselectarea("jbe")
	endif
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery3), cAlias3, .f., .f. )
	(cAlias3)->( dbgotop() )
	if (cAlias3)->( !eof() )
		cUltPer := (cAlias3)->maxperl           
	endif
	If lPerLetJGL
		If lModified
			If oComSitFn:nAt == 3	
				//Se a situaçao final for FORMADO, libero todos os periodos letivos para digitação.
				cUltPer := ""
			Else
			   	cUltPer := cGetPerLet
			EndIf
		ElseIf nOpc == 2 .Or. nOpc == 4 .Or. nOpc == 5	//Alteração
			If oComSitFn:nAt == 3
				cUltPer := ""
			Else
				cUltPer := cGetPerLet
			Endif
		EndIf
	EndIf
EndIf

if lModified	
	if jay->( dbseek( xfilial("JAY")+cGetCurPd+JAH->JAH_VERSAO ) ) .and. lOk 
		while jay->( !eof() .and. jay_filial+jay_curso+jay_versao == xfilial("JAY")+cGetCurPd+JAH->JAH_VERSAO ) 				 
			//Montagem das Folders relativas aos Períodos Letivos Disponíveis
			if Ascan( aTitles, jay->jay_perlet ) == 0
				Aadd( aTitles, jay->jay_perlet )
				aadd( aPages,"HEADER")			
			endif   
			jay->( dbskip() )
		end 		
	else   
		//Não existem Disciplinas cadastradas na jay para o Semestre em questao X Versao
		Aadd( aTitles, "01" )
		aadd( aPages,"HEADER")	 
	endif
else
	if jgm->( dbSeek( xfilial("JGM")+cGetNumero ) ) .and. lOk
		while jgm->( !eof() .and. jgm_filial+jgm_num == xfilial("JGM")+cGetNumero )
			//Montagem das Folders relativas aos Períodos Letivos Disponíveis
			if Ascan( aTitles, jgm->jgm_perlet ) == 0
				Aadd( aTitles, jgm->jgm_perlet )
				aadd( aPages,"HEADER")			
			endif
			jgm->( dbskip() )
		end	
	else   
		//Não existem Disciplinas cadastradas na jay para o Semestre em questao X Versao
		Aadd( aTitles, "01" )
		aadd( aPages,"HEADER")
	endif
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Objeto Folder.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                                                                  
if !OAPP:LMDI
	oFolder := TFolder():New( aPosObj[2,1]+102, aPosObj[2,2]+3,aTitles,aPages,oDlg,,,,.t.,.t.,aPosObj[2,4]-15,aPosObj[2,3]-if(aPosObj[2,3]>270,195,168))
else
	oFolder := TFolder():New( aPosObj[2,1]+98/*-88*/, aPosObj[2,2]+3,aTitles,aPages,oDlg,,,,.t.,.t.,aPosObj[2,4]-15/*8*/,aPosObj[2,3]-if(aPosObj[2,3]>270,185,158)/*-165*/)
endif
	
oFolder:bChange := { || A501TrHabi(nOpc),AcAvaliacP(nOpc),lLimpou:=A501PosJAR(),iif(!lAtualizA,iif(lLimpou,"",Ac501MatAl(.t.)),""),A501FlGrad(cGetHab)  }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem de regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMeter:= tMeter():New(aPosObj[2,1]+202/*182*/,aPosObj[2,2],{|u|if(Pcount()>0,nMeter:=u,nMeter)},108,oDlg,aPosObj[2,4]-15,10,,.T.) // cria a régua

For i := 1 To Len(oFolder:aDialogs)
	oFolder:aDialogs[i]:oFont := oDlg:oFont
	Aadd( aFolder1, {Substr(oFolder:aprompts[i],1,tamsx3("jas_perlet")[1])} )	
	Aadd( aFolder2, {Substr(oFolder:aprompts[i],1,tamsx3("jas_perlet")[1])} )	
Next i

dbselectarea("jgm")
dbsetorder(1)
for i := 1 to len(aTitles)
	//Declaraçao de variáveis
	private &('aHeader'+alltrim(Str(i))) 	:= {}
	private &('aCols'+alltrim(Str(i))) 		:= {}
	private &('oGet'+alltrim(Str(i))) 		:= 0
	
	For z := 1 To Len(aFolder1)
		if Ascan(aFolder1,{|x| x[1] == aTitles[i]} ) > 0
			nFolCnt := Ascan(aFolder2,{|x| x[1] == aTitles[i]} )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Alimenta o aCols e aHeader para os usuarios do departamento ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SX3")
			dbSetOrder(1)
			dbSeek("JGM")
			while !eof() .and. sx3->x3_arquivo == "JGM"
				if x3uso(sx3->x3_usado) .and. cnivel >= sx3->x3_nivel
					if !alltrim(sx3->x3_campo)$"JGM_CODINS/JGM_NOMINS/JGM_ANOINS/JGM_TIPCUR/JGM_DTIPCU"
						if i == 1   //Monta uma única vez
							nUsado++
						endif
						aadd(&('aHeader'+alltrim(Str(i))),{trim(x3titulo()),;
						sx3->x3_campo	,;
						sx3->x3_picture,;
						sx3->x3_tamanho,;
						sx3->x3_decimal,;
						sx3->x3_valid	,;
						sx3->x3_usado	,;
						sx3->x3_tipo	,;
						sx3->x3_f3 		,;
						sx3->x3_context,;
						sx3->x3_cbox	,;
						sx3->x3_relacao	} )
					endif
				endif
				dbskip()
			end
			
			if !lModified
				dbselectarea("JGM")
				dbsetorder(1)
				//Montagem do aCols dinamico
				If dbSeek( xfilial("JGM")+cGetNumero ) .and. lOk
					Do While !EoF() .and. jgm_num == cGetNumero
						if jgm->jgm_perlet == StrZero(i,tamsx3("jgm_perlet")[1])
							Aadd(&('aCols'+alltrim(Str(i))),Array(nUsado+1))
							For nCont := 1 To nUsado
								cCampo := Alltrim(&('aHeader'+alltrim(Str(i)))[nCont,2])
								If &('aHeader'+alltrim(Str(i)))[nCont,10] # "V"
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := FieldGet(FieldPos(cCampo))
								Else
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := CriaVar(cCampo)
								EndIf
							Next nCont
							&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nUsado+1] := .F.
						endif
						dbSkip()
					EndDo
				Else
					//Montagem das Folders relativas aos Períodos Letivos Disponíveis
					if Ascan( aTitles, "01" ) == 0
						Aadd( aTitles, "01" )
						aadd( aPages,"HEADER")
					endif
					Aadd(&('aCols'+alltrim(Str(i))),Array(nUsado+1))
					n := len(&('aCols'+alltrim(Str(i))))
					For nCont := 1 To nUsado
						If Upper(Alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2])) = "JGM_ITEM"
							&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := StrZero( 1, TamSX3("JGM_ITEM")[1] )
						Else
							&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := CriaVar(&('aHeader'+alltrim(Str(i)))[nCont][2])
						Endif
					Next nCont
					&('aCols'+alltrim(Str(i)))[1][nUsado+1] := .F.
				EndIf                                
			else
				dbselectarea("JAY")
				dbsetorder(1)
				//Montagem do aCols dinamico
				If dbSeek( xfilial("JAY")+cGetCurPd+JAH->JAH_VERSAO ) .and. lOk
					Do While !EoF() .and. jay_curso+jay_versao == cGetCurPd+JAH->JAH_VERSAO
						if jay->jay_perlet == StrZero(i,tamsx3("jay_perlet")[1])
							Aadd(&('aCols'+alltrim(Str(i))),Array(nUsado+1))
							For nCont := 1 To nUsado
								If Upper(Alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2])) = "JGM_ITEM"
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := StrZero( 1, TamSX3("JGM_ITEM")[1] )
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_PERLET"
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := jay->jay_perlet
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_HABILI"
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := jay->jay_habili
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_DHABIL"
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := posicione("jdk",1,xfilial("JDK")+jay->jay_habili,"jdk_desc")
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_CODDIS"
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := jay->jay_coddis
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_DDISCI"
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := posicione("jae",1,xfilial("JAE")+jay->jay_coddis,"jae_desc")
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_DATA1"
									if !empty(cGetVigent)
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := dtos(posicione("jar",1,xfilial("JAR")+cGetVigent+jay->jay_perlet,"jar_data1"))
									else
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := CriaVar(&('aHeader'+alltrim(Str(i)))[nCont][2])
									endif
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_DATA2"
									if !empty(cGetVigent)
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := dtos(posicione("jar",1,xfilial("JAR")+cGetVigent+jay->jay_perlet,"jar_data2"))
									else
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := CriaVar(&('aHeader'+alltrim(Str(i)))[nCont][2])
									endif
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_ANOLET"
									if !empty(cGetVigent)
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := posicione("jar",1,xfilial("JAR")+cGetVigent+jay->jay_perlet,"jar_anolet")
									else
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := CriaVar(&('aHeader'+alltrim(Str(i)))[nCont][2])
									endif
								Elseif alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2]) == "JGM_PERIOD"
									if !empty(cGetVigent)
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := posicione("jar",1,xfilial("JAR")+cGetVigent+jay->jay_perlet,"jar_period")
									else
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := CriaVar(&('aHeader'+alltrim(Str(i)))[nCont][2])
									endif
								Else
									&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := CriaVar(&('aHeader'+alltrim(Str(i)))[nCont][2])
								Endif
							Next nCont
							&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nUsado+1] := .F.
						endif
						dbSkip()
					EndDo
				Else
					//Montagem do aCols dinamico
					If dbSeek( xfilial("JGM")+cGetNumero ) .and. lOk
						Do While !EoF() .and. JGM->JGM_NUM == cGetNumero
							if jgm->jgm_perlet == StrZero(i,tamsx3("jgm_perlet")[1])
								Aadd(&('aCols'+alltrim(Str(i))),Array(nUsado+1))
								For nCont := 1 To nUsado
									cCampo := Alltrim(&('aHeader'+alltrim(Str(i)))[nCont,2])
									If &('aHeader'+alltrim(Str(i)))[nCont,10] # "V"
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := FieldGet(FieldPos(cCampo))
									Else
										&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nCont] := CriaVar(cCampo)
									EndIf
								Next nCont
								&('aCols'+alltrim(Str(i)))[Len(&('aCols'+alltrim(Str(i))))][nUsado+1] := .F.
							endif
							dbSkip()
						EndDo
					else
						//Montagem das Folders relativas aos Períodos Letivos Disponíveis
						if Ascan( aTitles, "01" ) == 0
							Aadd( aTitles, "01" )
							aadd( aPages,"HEADER")
						endif
						Aadd(&('aCols'+alltrim(Str(i))),Array(nUsado+1))
						n := len(&('aCols'+alltrim(Str(i))))
						For nCont := 1 To nUsado
							If Upper(Alltrim(&('aHeader'+alltrim(Str(i)))[nCont][2])) = "JGM_ITEM"
								&('aCols'+alltrim(Str(i)))[1][nCont] := StrZero( 1, TamSX3("JGM_ITEM")[1] )
							Else
								&('aCols'+alltrim(Str(i)))[1][nCont] := CriaVar(&('aHeader'+alltrim(Str(i)))[nCont][2])
							Endif
						Next nCont
						&('aCols'+alltrim(Str(i)))[1][nUsado+1] := .F.
					endif
				EndIf
			endif
			//Montagem de GetDados relacionada as Avaliações do Curso Vigente
			if !OAPP:LMDI
				&('oGet'+alltrim(Str(i))) := MsNewGetDados():New(aPosObj[2,1]-84, aPosObj[2,2]-2, aPosObj[2,3]-if(aPosObj[2,3]>270,205,190) /*-205*/, aPosObj[2,4]-19,if(nOpc==2 .or. nOpc==5, Nil,GD_UPDATE),"AllwaysTrue","AllwaysTrue","+jgm_item",aCampos,/*freeze*/,120,/*fieldok*/,/*superdel*/,,oFolder:aDialogs[nFolCnt],&('aHeader'+alltrim(Str(nFolCnt))),&('aCols'+alltrim(Str(nFolCnt))))
			else
				&('oGet'+alltrim(Str(i))) := MsNewGetDados():New(aPosObj[2,1]-84, aPosObj[2,2]-2, aPosObj[2,3]-if(aPosObj[2,3]>270,205,178), aPosObj[2,4]-15,if(nOpc==2 .or. nOpc==5, Nil,GD_UPDATE),"AllwaysTrue","AllwaysTrue","+jgm_item",aCampos,/*freeze*/,120,/*fieldok*/,/*superdel*/,,oFolder:aDialogs[nFolCnt],&('aHeader'+alltrim(Str(nFolCnt))),&('aCols'+alltrim(Str(nFolCnt))))
			endif
			&('oGet'+alltrim(Str(i))):nMax 		:= 1000
			&('oGet'+alltrim(Str(i))):nAt		:= 1
			&('oGet'+alltrim(Str(i))):oBrowse:BLostFocus	:= {|| Ac501Block(1) }
			&('oGet'+alltrim(Str(i))):oBrowse:BGotFocus		:= {|| Ac501Block(2) }
			//Salvando informações relacionadas a aCols e aHeader temporário - Avaliações
			If lPerLetJGL .And. lNaoCic
				If !empty(cUltPer) .And. !Empty(cAnoLetCic) .And. !Empty(cPeriodCic)		
					If cAnoLetCic+cPeriodCic > &('oGet'+AllTrim(Str(i))):aCols[1][5]+&('oGet'+AllTrim(Str(i))):aCols[1][6]
						if empty( posicione("jbe",1,xfilial("JBE")+cGetNumra+cGetVigent+StrZero(i,tamsx3("jbe_perlet")[1]),"jbe_ativo") )
							&('oGet'+alltrim(Str(i))):lActive := .t. 
						elseif nOpc != 2 
							&('oGet'+alltrim(Str(i))):lActive := .f. 
						endif
					elseif nOpc != 2 //Visualizar
						&('oGet'+alltrim(Str(i))):lActive := .f.
					endif
				else
					If lRaNew	
						If !Empty(cGetPerLet) .AND. !Empty(cComSitFn)
							&('oGet'+alltrim(Str(i))):lActive := .T.
						Else
							&('oGet'+alltrim(Str(i))):lActive := .F. 
						Endif
					Else
						&('oGet'+alltrim(Str(i))):lActive := .T.
					Endif
				endif				
			Else
				if !empty(cUltPer)
					if cUltPer > aTitles[i] .and. nOpc != 2
						if empty( posicione("jbe",1,xfilial("JBE")+cGetNumra+cGetVigent+StrZero(i,tamsx3("jbe_perlet")[1]),"jbe_ativo") )
							&('oGet'+alltrim(Str(i))):lActive := .t. 
						elseif nOpc != 2 
							&('oGet'+alltrim(Str(i))):lActive := .f. 
						endif
					elseif nOpc != 2 //Visualizar
						&('oGet'+alltrim(Str(i))):lActive := .f.
					endif
				else
			   		If lRaNew	
						If !Empty(cGetPerLet) .AND. !Empty(cComSitFn)
							&('oGet'+alltrim(Str(i))):lActive := .T.
						Else
							&('oGet'+alltrim(Str(i))):lActive := .F. 
						Endif
					Else
						&('oGet'+alltrim(Str(i))):lActive := .T.
					Endif
				endif
			EndIf
			aAdd( aColsTmp  ,  &('aCols'+alltrim(Str(i))) )
			aAdd( aHeaderTmp,  &('aHeader'+alltrim(Str(i))) )
			aAdd( aGetTmp,  &('oGet'+alltrim(Str(i))) )
			aDel( aFolder1, Ascan(aFolder1,{|x| x[1] == aTitles[i]} ) )
			aSize( aFolder1, len( aFolder1 ) - 1 )			
		endif
	next z
	Sleep(3)
	ProcessMessages() // atualiza a pintura da janela, processa mensagens do windows
	nCurrent:= Eval(oMeter:bSetGet) // pega valor corrente da régua
	nCurrent+=108/len(aTitles)// atualiza régua
	oMeter:Set(nCurrent)
	&('oGet'+alltrim(Str(i))):oBrowse:Refresh()
next i
cCurAnt1 := cGetVigent
nCurrent := 0
oMeter:Set(nCurrent)  // inicia a régua
oFolder:SetOption(len(aTitles))
if len(aTitles) == 1
	AcAvaliacP(nOpc)
	lLimpou:=A501PosJAR()
	if lLimpou .and. !lAtualizA
		Ac501MatAl(.t.)
	endif
endif
oFolder:Refresh()
return lRet  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac501PreenºAutor  ³Denis D. Almeida    º Data ³  29/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua preenchimento automático dos campos Get e combo dispoº±±
±±º          ³níveis na tela                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac501Preen(nOpc)

local lRet  := .t.  
local aArea := GetArea()
Local lPerLetJGL	:= JGL->(FieldPos("JGL_PERLET")) > 0

//Preparação para posterior atualização de interface
if nOpc == 2 .or. nOpc == 4 .or. nOpc == 5 .or. nOpc == 6
	cGetNumra  := jgl->jgl_numra
	cGetCurPd  := jgl->jgl_curso
	cGetNomeA  := posicione("ja2",1,xfilial("JA2")+jgl->jgl_numra,"ja2_nome")
	cGetDesPd  := posicione("jaf",1,xfilial("JAF")+jgl->jgl_curso,"jaf_desc")
	cGetVersao := jgl->jgl_versao
	cGetVigent := jgl->jgl_codcur
	cGetVig    := posicione("jah",1,xfilial("JAH")+jgl->jgl_codcur,"jah_desc")
	cGetTurno  := posicione("jah",1,xfilial("JAH")+jgl->jgl_codcur,"jah_turno")
	cGetDesTu  := tabela("F5",cGetTurno,.f.)
	cGetUnid   := posicione("jah",1,xfilial("JAH")+jgl->jgl_codcur,"jah_unidad")
	cGetDUn    := posicione("ja3",1,xfilial("JA3")+cGetUnid,"ja3_desloc")
	If lPerLetJGL
		cGetPerLet := JGL->JGL_PERLET
		oGetPerLet:Refresh()
	EndIf
	oGetNumra:Refresh()
	oGetNomeA:Refresh()
	oGetCurPd:Refresh()
	oGetDesPd:Refresh()
	oGetVersao:Refresh()
	oGetVigent:Refresh()
	oGetVig:Refresh()
	oGetTurno:Refresh()
	oGetDesTu:Refresh()
	oGetUnid:Refresh()
	oGetDUn:Refresh()
endif
RestArea(aArea)

return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcAvaliacPºAutor  ³Denis D. Almeida    º Data ³  29/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica e traz automaticamente as avaliações para o Aluno  º±±
±±º          ³conforme seleção de Vigencia na interface                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcAvaliacP(nOpc)

local aTitles2 	  := {}
local aPages2 	  := {}
local i,z,m,n     := 0  
local nInd		  := 0
local aAvalia     := {}
local aCamposAlt  := {}
local lConceito   := .f.
local oGprAvaliac
local cChave      := ""
local nPosDic     := 0 
local nAvalLanc   := 0 
local aNotajbs    := {}
local cSituacao   := {}
local nMedia      := 0
local cHabilita   := Space(tamsx3("jbe_habili")[1])
LOCAL cSitAluno	  := ""
Local lNaoCic	  := .F. 
Local nPosCodDis  := Ascan(aHeaderTMP[1], {|x| AllTrim(x[2]) == "JGM_CODDIS"})
Local nPosHabili  := Ascan(aHeaderTMP[1], {|x| AllTrim(x[2]) == "JGM_HABILI"})
Local lPerLetJGL  := JGL->(FieldPos("JGL_PERLET")) > 0  
Local lRaNew	  := .F.

If JBE->(!dbSeek(xFilial("JBE")+cGetNumra))
	lRaNew := .T.
Endif

if valtype(aGetTmp) != "U" .and. !empty(substr(cGetHab,1,tamsx3("jbe_habili")[1]))
	cHabilita := substr(cGetHab,1,tamsx3("jbe_habili")[1])
endif

CursorWait()
aHeaderAv := {}
aColsAv   := {}
lCurDifer := .f.
nAval	  := 0
//Montagem de GetDados relativa as Avaliações conforme seleção do usuario
Aadd( aTitles2, STR0034 ) // // //"Aluno X Avaliações"
aadd( aPages2,"header")

oGprAvaliac := TGROUP():Create(oDlg)
oGprAvaliac:cName := "oGprAvaliac"
oGprAvaliac:cCaption := STR0035 // // //"Alunos X Avaliações - Lançamentos "
oGprAvaliac:nLeft := 10
oGprAvaliac:nTop 	:= aPosObj[2,1]+133
if !OAPP:LMDI
	oGprAvaliac:nWidth 	:= aPosObj[2,4]+248 
	oGprAvaliac:nHeight := aPosObj[2,3]- if(aPosObj[2,3] > 270, 128, 96)
Else
	oGprAvaliac:nWidth 	:= aPosObj[2,4]+268 //+248
	oGprAvaliac:nHeight := aPosObj[2,3]- if(aPosObj[2,3] > 270, 128, 96) //-159
EndIf
oGprAvaliac:lShowHint := .f.
oGprAvaliac:lReadOnly := .f.
oGprAvaliac:Align := 0
oGprAvaliac:lVisibleControl := .t.
                                                                                                        
A501Concei(@lConceito)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera aHeaderAv com base no arquivo temporario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
Aadd(aHeaderAv,{ STR0036,"trb_perlet","",tamsx3("jc7_perlet")[1],0,"","","C","","","","","","","",""} ) // // //"Per.Letivo"
Aadd(aHeaderAv,{ STR0037,"trb_discip","",tamsx3("jc7_discip")[1],0,"","","C","","","","","","","",""} )  // // //"Disciplina"
Aadd(aHeaderAv,{ STR0038,"trb_desc","",50,0,"","","C","","","","","","","",""} ) // // //"Descricao"

if oGetCurPd:lModified .or. oGetNumra:lModified .or. oGetVigent:lModified
    aAvaliacDg:= {}
	lModified := .t.
else
	lModified := .f.	                                                         
endif
    
If !lConceito
	sx3->(dbsetorder(2))
	sx3->(dbseek("JBS_NOTA"))
Else
	sx3->(dbsetorder(2))
	sx3->(dbseek("JBS_CONCEI"))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona JBQ(Curso X Avaliacoes) para apurar numero de avaliacoes para o curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Curso X Avaliacoes
jbq->( dbsetorder(1) )	// ra + curso + periodo letivo
if jbq->( dbseek(xfilial("JBQ")+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+cHabilita) )
	while jbq->jbq_filial+jbq->jbq_codcur+jbq->jbq_perlet+jbq->jbq_habili == xfilial("JBQ")+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+cHabilita
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera colunas referentes as notas na GetDados usando a descricao de cada ³
		//³ Avaliacao como titulo destas.											³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nAval++
		If !lConceito
			Aadd(aHeaderAv,{ AllTrim(jbq->jbq_desc),"trb_nota"+jbq->jbq_codava+Space(2),Iif(lConceito,ACPicture("JBS_CONCEI"),ACPicture("JBS_NOTA")),Iif(lConceito,4,tamsx3("jc7_discip")[1]),Iif(lConceito,0,sx3->x3_decimal),"A501NotOK()","","C","","","","","","","",""} )
			Aadd(aAvalia  ,{ jbq->jbq_codava,AllTrim(jbq->jbq_desc)})
			aAdd( aCamposAlt,"trb_nota"+jbq->jbq_codava+Space(2) )
		Else
			Aadd(aHeaderAv,{ AllTrim(jbq->jbq_desc),"trb_concei"+jbq->jbq_codava+Space(2),ACPicture("JBS_CONCEI"),sx3->x3_tamanho,0,"A501NotOK()","","C","JDF","","","","","","",""} )
			Aadd(aAvalia  ,{ jbq->jbq_codava,AllTrim(jbq->jbq_desc)})
			aAdd( aCamposAlt,"trb_concei"+jbq->jbq_codava+Space(2) )
		EndIf
		jbq->( dbskip() )
	enddo
else    
	if !empty(cGetVigent)
		nAval++
		If !lConceito
			Aadd(aHeaderAv,{ AllTrim(STR0039+alltrim(oFolder:aprompts[oFolder:noption])),"trb_nota"+alltrim(oFolder:aprompts[oFolder:noption]),ACPicture("JBS_NOTA"),tamsx3("jc7_discip")[1],sx3->x3_decimal,"A501NotOK()","","C","","","","","","","",""} ) // // //"NOTA UNICA "
			Aadd(aAvalia  ,{ "01",AllTrim(STR0039+alltrim(oFolder:aprompts[oFolder:noption]))}) // // //"NOTA UNICA "
			aAdd( aCamposAlt,"trb_nota"+alltrim(oFolder:aprompts[oFolder:noption]) )
		Else
			Aadd(aHeaderAv,{ AllTrim(STR0039+alltrim(oFolder:aprompts[oFolder:noption])),"trb_concei"+alltrim(oFolder:aprompts[oFolder:noption]),ACPicture("JBS_CONCEI"),sx3->x3_tamanho,0,"A501NotOK()","","C","JDF","","","","","","",""} ) // // //"NOTA UNICA "
			Aadd(aAvalia  ,{ "01",AllTrim(STR0039+alltrim(oFolder:aprompts[oFolder:noption]))}) // // //"NOTA UNICA "
			aAdd( aCamposAlt,"trb_concei"+alltrim(oFolder:aprompts[oFolder:noption]) )
		EndIf					
	endif
endif

aPerlets := {}
jbe->( dbsetorder(1) )
if jbe->( dbseek( xfilial("JBE")+Alltrim(cGetNumra+cGetVigent+cHabilita ) ))
	while jbe->( !eof() .and. jbe_filial+jbe_numra+jbe_codcur == xfilial("JBE")+cGetNumra+cGetVigent )
		//Adiciona Semestres cursados pelo Aluno
		aAdd( aPerlets, { jbe->jbe_numra,jbe->jbe_codcur,jbe->jbe_perlet,jbe->jbe_habili } )
		jbe->( dbskip() )
	end
endif

sx3->( dbsetorder(2) )
sx3->( dbseek("JBS_NOTA") )

Aadd(aHeaderAv,{ STR0040,"trb_media",ACPicture("JBS_NOTA"),tamsx3("JBS_NOTA")[1],sx3->x3_decimal,"","","N","","","","","","","",""} )  // // //"Media Final"
Aadd(aHeaderAv,{ STR0041,"trb_situac","",25,0,"","","C","","","","","","","",""} ) // // //"Situacao" //"Situacao"
//Se o aCols encontra-se em branco
if len(aColsAv) == 0 
	for i := 1 to len(aColsTmp)
		for z := 1 to len(aColsTmp[i])
			if alltrim(aColsTmp[i,z,2]) == alltrim(oFolder:aprompts[oFolder:noption]) .And. aColsTmp[i,z,nPosHabili] == cHabilita
				aAdd(aColsAv,Array(Len(aHeaderAv)+1))
				aColsAv[Len(aColsAv)][1] := alltrim(oFolder:aprompts[oFolder:noption])
				aColsAv[Len(aColsAv)][2] := aColsTmp[i,z,nPosCodDis]  //Codigo
				aColsAv[Len(aColsAv)][3] := aColsTmp[i,z,10] //Descricao
				
				For nInd:=1 To nAval
					if valtype(oGetAv) != "U"  
											
						cChave := cGetNumra+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+aColsTmp[i,z,nPosCodDis]+aHeaderAv[nInd+3,1]
						  
						nPosDic := Ascan( aAvaliacDg, { |x| x[1]+x[2]+x[3]+x[4]+x[5] == cChave } )
						if nPosDic == 0					      	
						 	If !lConceito
								aNotajbs := A501VerJbs(cGetNumra,cGetVigent,alltrim(oFolder:aprompts[oFolder:noption]),aColsTmp[i,z,7],"",aColsTmp[i,z,nPosCodDis],aHeaderAv[nInd+3,2])
							 	aColsAv[Len(aColsAv)][nInd+3] := iif(aNotajbs[2],aNotajbs[1],0)
							 	cSituacao := aNotajbs[4]
							 	nMedia    := aNotajbs[3]
						 	Else
								aNotajbs := A501VerJbs(cGetNumra,cGetVigent,alltrim(oFolder:aprompts[oFolder:noption]),aColsTmp[i,z,7],"",aColsTmp[i,z,nPosCodDis],aHeaderAv[nInd+3,2],lConceito)
							 	aColsAv[Len(aColsAv)][nInd+3] := iif(aNotajbs[5],aNotajbs[6],Space(tamsx3("JBS_CONCEI")[1]))
							   	If !Empty(aNotajbs[4])
							 		cSituacao := aNotajbs[4] 
							 	Endif
							 	If !Empty(aNotajbs[3]) .And. aNotajbs[3] > 0
							   		nMedia := aNotajbs[3] 
							  	Endif
						 	EndIf
						else							
							If !lConceito              
								aNotajbs := A501VerJbs(cGetNumra,cGetVigent,alltrim(oFolder:aprompts[oFolder:noption]),aColsTmp[i,z,7],"",aColsTmp[i,z,nPosCodDis],aHeaderAv[nInd+3,2])
								aColsAv[Len(aColsAv)][nInd+3] := iif(lModified,iif(aNotajbs[2],aNotajbs[1],0),aAvaliacDg[nPosDic,6])
								cSituacao := iif(lModified,aNotajbs[4],aAvaliacDg[nPosDic,8])
								nMedia    := iif(lModified,aNotajbs[3],aAvaliacDg[nPosDic,7])
							Else
								aNotajbs := A501VerJbs(cGetNumra,cGetVigent,alltrim(oFolder:aprompts[oFolder:noption]),aColsTmp[i,z,7],"",aColsTmp[i,z,nPosCodDis],aHeaderAv[nInd+3,2],lConceito)
								aColsAv[Len(aColsAv)][nInd+3] := iif(lModified,iif(aNotajbs[5],aNotajbs[6],Space(tamsx3("JBS_CONCEI")[1])),;
																	A501NotCon(aAvaliacDg[nPosDic,6],cGetVigent,alltrim(oFolder:aprompts[oFolder:noption]),aColsTmp[i,z,7]))
								If !Empty(aNotajbs[4])
									cSituacao := aNotajbs[4]
								Endif
								If !Empty(aNotajbs[3]).And. aNotajbs[3] > 0
							   		nMedia    := aNotajbs[3]
							 	Endif
							EndIf							
						endif
					else
						If !lConceito
							aNotajbs := A501VerJbs(cGetNumra,cGetVigent,alltrim(oFolder:aprompts[oFolder:noption]),aColsTmp[i,z,7],"",aColsTmp[i,z,nPosCodDis],aHeaderAv[nInd+3,2])
							aColsAv[Len(aColsAv)][nInd+3] := iif(aNotajbs[2],aNotajbs[1],0)
							cSituacao := aNotajbs[4]
							nMedia    := aNotajbs[3]
						Else
							aNotajbs := A501VerJbs(cGetNumra,cGetVigent,alltrim(oFolder:aprompts[oFolder:noption]),aColsTmp[i,z,7],"",aColsTmp[i,z,nPosCodDis],aHeaderAv[nInd+3,2],lConceito)
							aColsAv[Len(aColsAv)][nInd+3] := iif(aNotajbs[5],aNotajbs[6],Space(tamsx3("JBS_CONCEI")[1]))
							If !Empty(aNotajbs[4])
								cSituacao := aNotajbs[4]  
							Endif
							If !Empty(aNotajbs[3]) .And. aNotajbs[3] > 0 
						   		nMedia    := aNotajbs[3]
						 	Endif
						EndIf						
					endif
				Next nInd 
			
                //Verifica quantas Avaliações foram lançadas
                nAvalLanc := 0
                //nMediaDig := 0
                for m := 1 to len(aAvaliacDg)
                	if aAvaliacDg[m,1]+aAvaliacDg[m,2]+aAvaliacDg[m,3]+aAvaliacDg[m,4] == cGetNumra+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+aColsTmp[i,z,nPosCodDis]
						//If aAvaliacDg[m,7] > nMediadig
						//	nMediadig:= aAvaliacDg[m,7]
						//	cChave := cGetNumra+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+aColsTmp[i,z,nPosCodDis]+aAvaliacDg[m,5]
						//EndIf
                		nAvalLanc++
                	endif
                next m
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Sempre efetuo a busca para adição da Média Final     ³
				//³na última Avaliação lançada no aCols pois desta forma³
				//³a média geral foi coesamente calculada.              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				cChave := cGetNumra+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+aColsTmp[i,z,nPosCodDis]+aHeaderAv[nAvalLanc+3,1] 
			   
				nPosDic := Ascan( aAvaliacDg, { |x| alltrim(x[1]+x[2]+x[3]+x[4]+x[5]) == alltrim(cChave) } )
				if nPosDic == 0					
					aColsAv[Len(aColsAv)][nAval+4] := nMedia
					aColsAv[Len(aColsAv)][nAval+5] := iif(!empty(cSituacao),cSituacao,"")
				else					
					aColsAv[Len(aColsAv)][nAval+4] := iif(lModified,nMedia,aAvaliacDg[nPosDic,7])
					aColsAv[Len(aColsAv)][nAval+5] := iif(lModified,iif(!empty(cSituacao),cSituacao,""),aAvaliacDg[nPosDic,8])
				endif 
				//Lancamentos por Falta
				for n := 1 to len(aMediasFim)
					lSai := .f.
					if aMediasFim[n,1]+aMediasFim[n,2]+aMediasFim[n,3] == cGetNumra+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])
						for m := 1 to len(aMediasFim[n,5])						
							if !lSai
								nPosDisc := Ascan( aColsAv, { |x| alltrim(x[2]) == alltrim(aMediasFim[n,5,m,1]) } )
								if nPosDisc > 0								
									aColsAv[nPosDisc,nAval+5] := Upper(substr(aMediasFim[n,5,m,7],1,1))+lower(substr(aMediasFim[n,5,m,7],2,len(aMediasFim[n,5,m,7])))
									lSai := .t.
								endif
							endif
						next m
					endif
				next n
				aColsAv[Len(aColsAv)][nAval+6] := .f.							
			endif  		
		next z
	next i
    
	//Verifico se o curso vigente é não-ciclico.
	If JAH->(FieldPos("JAH_MANCIC")) > 0
		If Posicione("JAH",1,xFilial("JAH")+cGetVigent,"JAH_MANCIC") == "1"
			lNaoCic := .T.
		EndIf
	EndIf
/*
	//Verifico a situação do aluno, pois se estiver pre-matriculado faz o bloqueio dos periodos.
	cSitAluno := posicione("JBE",1,xfilial("JBE")+cGetNumra+cGetVigent,"JBE_SITUAC")
*/   
	If !lNaoCic
		If !lPerLetJGL
			//Habilitando todas Folders relativas ao Semestre
			for i := 1 to len(aTitles)
				if !empty(cUltPer)		
					if cUltPer > aTitles[i] 
						if empty( posicione("jbe",1,xfilial("JBE")+cGetNumra+cGetVigent+StrZero(i,tamsx3("jbe_perlet")[1]),"jbe_ativo") ) // .And.	cSitAluno <> "1"
							aGetTmp[i]:oBrowse:lActive  := .t. 			
						elseif nOpc != 2
							aGetTmp[i]:oBrowse:lActive  := .f. 			
						endif
					elseif nOpc != 2
						aGetTmp[i]:oBrowse:lActive  := .f.
					endif
					oFolder:Refresh()                        		
				else                                							
					aGetTmp[i]:oBrowse:lActive  := .t.
					oFolder:Refresh()
				endif                                               
			next i
		Else
			for i := 1 to len(aTitles)
				if !empty(cUltPer) .and. if(lRaNew,!Empty(cComSitFn),.T.)		
					if cUltPer > aTitles[i] 
						if empty( posicione("jbe",1,xfilial("JBE")+cGetNumra+cGetVigent+StrZero(i,tamsx3("jbe_perlet")[1]),"jbe_ativo") ) // .And.	cSitAluno <> "1"
							aGetTmp[i]:oBrowse:lActive  := .t. 			
						else
							aGetTmp[i]:oBrowse:lActive  := .f. 			
						endif
					else
						aGetTmp[i]:oBrowse:lActive  := .f.
					endif
					oFolder:Refresh()                        		
				else 
			   		If lRaNew	
				   		If !Empty(cGetPerLet) .AND. !Empty(cComSitFn)                               							
							aGetTmp[i]:oBrowse:lActive  := .T.
						Else
							aGetTmp[i]:oBrowse:lActive  := .F.
						Endif 
					Else
						aGetTmp[i]:oBrowse:lActive  := .T.
					Endif
					oFolder:Refresh()
				endif                                               
			next i
		EndIf
	Else
		//Quando for curso não-ciclico, verifico pelo ano + período.
		for i := 1 to len(aTitles)
			if !empty(cAnoLetCic) .And. !empty(cPeriodCic)		
				if cAnoLetCic+cPeriodCic > aGetTmp[i]:aCols[1][5]+aGetTmp[i]:aCols[1][6] .and. if(lRaNew,!Empty(cGetPerLet) .and. !Empty(cComSitFn),.T.)
					if empty( posicione("jbe",1,xfilial("JBE")+cGetNumra+cGetVigent+StrZero(i,tamsx3("jbe_perlet")[1]),"jbe_ativo") ) //.And.	cSitAluno <> "1"
						aGetTmp[i]:oBrowse:lActive  := .t. 			
					elseif nOpc != 2  //.And. cSitAluno == "1"
						aGetTmp[i]:oBrowse:lActive  := .f. 			
					endif
				elseif nOpc != 2
					aGetTmp[i]:oBrowse:lActive  := .f.
				endif
				oFolder:Refresh()                        		
			else 
				If lRaNew	
					If !Empty(cGetPerLet) .AND. !Empty(cComSitFn)
				   		aGetTmp[i]:oBrowse:lActive  := .T.
					Else
						aGetTmp[i]:oBrowse:lActive  :=  .F. 
					Endif
				Else
					aGetTmp[i]:oBrowse:lActive  := .T.
				Endif                               							
				
				oFolder:Refresh()
			endif                                               
		next i		
	Endif
endif 
nPosAv := 0
oGetAv := Nil                                                                      
if !OAPP:LMDI
	oGetAv := MsNewGetDados():New(aPosObj[2,1]+28, aPosObj[2,2]+3, aPosObj[2,3]-If( aPosObj[2,3] > 270,102,70), aPosObj[2,4]-124,if(nOpc==2 .or. nOpc==5, Nil,GD_UPDATE),"AllwaysTrue","AllwaysTrue",,aCamposAlt,/*freeze*/,120,/*fieldok*/,/*superdel*/,,oDlg,aHeaderAv,aColsAv)	 
Else
	oGetAv := MsNewGetDados():New(aPosObj[2,1]+29, aPosObj[2,2]+3, aPosObj[2,3]- If( aPosObj[2,3] > 270,102,70), aPosObj[2,4]-120,if(nOpc==2 .or. nOpc==5, Nil,GD_UPDATE),"AllwaysTrue","AllwaysTrue",,aCamposAlt,/*freeze*/,120,/*fieldok*/,/*superdel*/,,oDlg,aHeaderAv,aColsAv)	 
EndIf	
oGetAv:lActive := aGetTmp[oFolder:noption]:oBrowse:lActive
oGetAv:oBrowse:BLostFocus	:= {|| Ac501Block(1) }
oGetAv:oBrowse:BGotFocus	:= {|| Ac501Block(2) }
oGetAv:oBrowse:Refresh()
aGetTmp[oFolder:noption]:oBrowse:Setfocus()  
CursorArrow()

return   



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501PosJARºAutor  ³Denis D. Almeida    º Data ³  31/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina reponsável pela aualização de GetDados referente as  º±±
±±º          ³Disciplinas disponíveis no Curso Vigente                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501PosJAR()

local lLimpou 	:= .f.
local i 	  	:= 0 
local nPos    	:= 0
local nMedia  	:= 0
local cSituac1	:= ""
local cDiscip 	:= "" 
local lSeek   	:= .f.
local cAvalia 	:= ""
local lPassou 	:= .f.
local cTipAval	:= ""      
Local nPosCodDis := Ascan(aHeaderTMP[1], {|x| AllTrim(x[2]) == "JGM_CODDIS"})
Local lConceito := .F.
Local cEqvCon	:= ""
Local cMedCon   := ""
Local lPerLetJGL:= JGL->(FieldPos("JGL_PERLET")) > 0 
Local cSitFim	:= ""

CursorWait()
jgn->( dbsetorder(3) )
if !empty(cGetVigent)
	jar->( dbsetorder(1) )
	if jar->( dbseek( xfilial("JAR")+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+substr(cGetHab,1,tamsx3("jbe_habili")[1]) ) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o curso efetua apontamento por nota ou conceito³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lConceito := (jar->jar_criava == "2")
		cEqvCon	  := (jar->jar_eqvcon)
		
		if !Valtype(aGetTmp[oFolder:noption]) == "U"                                     					
			for i := 1 to len(aGetTmp[oFolder:noption]:aCols)
				if alltrim(aGetTmp[oFolder:noption]:aCols[i,2]) == alltrim(oFolder:aprompts[oFolder:noption])
					if valtype(oGetAv) != "U"
						cDiscip := aGetTmp[oFolder:noption]:aCols[i,nPosCodDis]
						lSeek   := jgn->( dbseek(xfilial("JGN")+cGetNumero+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+jar->jar_habili+cDiscip ) )
						nPos 	:= Ascan( oGetAv:aCols, { |x| x[2] == aGetTmp[oFolder:noption]:aCols[i,aScan( aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_CODDIS" } )] } ) //Disciplina
						If nPos > 0
							nMedia  := oGetAv:aCols[nPos,nAval+4] //Media Final
							cSituac1:= oGetAv:aCols[nPos,nAval+5] //Situacao Final
						Else
							nMedia  := 0
							cSituac1:= ""
						EndIf
						nFaltas1:= aGetTmp[oFolder:noption]:aCols[i,14]
					endif 
					jar->( dbseek( xfilial("JAR")+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption])+substr(cGetHab,1,tamsx3("jbe_habili")[1]) ) ) 					
				   
					aGetTmp[oFolder:noption]:aCols[i,3]  := jar->jar_data1
					aGetTmp[oFolder:noption]:aCols[i,4]  := jar->jar_data2
					aGetTmp[oFolder:noption]:aCols[i,5]  := jar->jar_anolet
					aGetTmp[oFolder:noption]:aCols[i,6]  := jar->jar_period					

					if empty(cSituac1) .and. empty(nFaltas1) .and. !lSeek //.and. empty(aGetTmp[oFolder:noption]:aCols[i,13])
						aGetTmp[oFolder:noption]:aCols[i,13] := ""
						aGetTmp[oFolder:noption]:aCols[i,15] := 0
						aGetTmp[oFolder:noption]:aCols[i,16] := ""
						lLimpou := .t.
					endif 

					If !Empty(cSituac1) .and. nMedia > 0
						JBQ->( dbsetorder(3) )
						JBQ->( dbseek( xfilial("JBQ")+JAR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI) ) )
						cTipoAval:= JBQ->JBQ_TIPO 
						
						aSituacao := A501SitDis(JAR->JAR_CODCUR,JAR->JAR_PERLET,JAR->JAR_HABILI,nMedia,100,.F.,,.F.,cTipoAval,,cDiscip)
						cSitFim	:= ""
						If Alltrim(Upper(cSituac1)) == Alltrim(Upper("Aprovado"))
							cSitFim := "2"
						Elseif Alltrim(Upper(cSituac1)) == Alltrim(Upper("Reprov.Nota"))
							cSitFim := "3"
						Elseif Alltrim(Upper(cSituac1)) == Alltrim(Upper("Reprov.Exame"))
							cSitFim := "5"
						Elseif Alltrim(Upper(cSituac1)) == Alltrim(Upper("Exame"))
							cSitFim := "6"
						Elseif Alltrim(Upper(cSituac1)) == Alltrim(Upper("Reprov.falta"))
							cSitFim := "4"
						Endif
						aGetTmp[oFolder:noption]:aCols[i,13] := If(!Empty(cSitFim),cSitFim,aSituacao[1])
						aGetTmp[oFolder:noption]:aCols[i,15] := oGetAv:aCols[nPos,nAval+4]

						If lPerLetJGL .And. lConceito .And. nOpc1 != 2 .And. nOpc1 != 4 .And. nOpc1 != 5
							//Preenche o campo MEDCON conforme o valor do MEDFIM
							dbSelectArea("JDF")
							dbSetOrder(1)
							JDF->(dbSeek(xFilial("JDF")+cEqvCon))
							While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon .And. !JDF->(Eof())
								If (oGetAv:aCols[nPos,nAval+4] >= JDF->JDF_NOTINI) .And. (oGetAv:aCols[nPos,nAval+4] <= JDF->JDF_NOTFIN)
									cMedCon := AllTrim(JDF->JDF_CONCEI)
									Exit
								EndIf
								JDF->(dbSkip())
							EndDo
							aGetTmp[oFolder:noption]:aCols[i,16] := cMedCon
						EndIf
						lPassou := .T.
					EndIf
				endif
			next i
		endif
	endif
endif 
If lPassou
   lLimpou := .F.
EndIf
aGetTmp[oFolder:noption]:oBrowse:Setfocus()
aGetTmp[oFolder:noption]:oBrowse:Refresh()
CursorArrow()

return lLimpou    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501Valid ºAutor  ³Denis D. Almeida    º Data ³  31/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação de campos Obrigatorios na Enchoice                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501Valid()

local lRet := .t.

if nOpc1 != 5
	if empty(cGetNumra) .or. empty(cGetCurPd) .or. empty(cGetVigent) //.or. oComSitFn:nAt == 1
		Aviso(STR0016,STR0042,{"OK"}) // //### //"Aviso"###"Campos Numero RA,Cur.Padrão,Curso Vig de preenchimento Obrigatório."
		lRet := .f.
	endif
endif

return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±± 
±±º Programa  ³ Ac501Dispeº Autor ³ Denis D. Almeida  º Data ³  12/10/07  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Exibir a interface com os dados para dispensa da          º±±
±±º           ³ disciplina.                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros³ EXPC1 - Indica se estah sendo chamada do X3_VALID (0) ou  º±±
±±º           ³ do botao na Enchoicebar (1)                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ Gestao Educacional                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac501Dispe( nChamada )

Local cSituacao    := ""
Local cDisciplina  := ""
Local cCodIns      := Space(6)
Local cConceito    := Space(TamSX3("JGM_MEDCON")[1])
Local cTipCur      := Space(3)
Local cDTipCu      := Space(30)
Local cAno         := Space(15)
Local cNomIns      := ""
Local lRet         := .T.
Local lConceito    := .T.
Local lNota        := .T.
Local nNota        := 0  
Local aSx3Box      := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza os campos na GetDados.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosDisciplina := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_CODDIS" })
Local nPosSitDis     := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_SITDIS" })
Local nPosDesc       := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_DSITDI" })
Local nPosMedCon     := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_MEDCON" })
Local nPosTipCur     := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_TIPCUR" })
Local nPosDTipCu     := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_DTIPCU" })
Local nPosMedFim     := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_MEDFIM" })
Local nPosSituac     := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_SITUAC" })///
Local nPosCodIns     := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_CODINS" })
Local nPosNomeIns    := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_NOMINS" })
Local nPosAnoIns     := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_ANOINS" })
Local nPos           := 0
Local cNomeDisciplina := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui um valor default para o parametro.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default nChamada := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem a situacao da disciplina.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSituacao := Iif(nChamada == 0, &(ReadVar()), aColsTmp[oFolder:noption][n][nPosSitDis])

If cSituacao == "003"	
	nNota           := aColsTmp[oFolder:noption][n][nPosMedFim]
	cConceito       := aColsTmp[oFolder:noption][n][nPosMedCon]
	if nPosTipCur > 0
		cTipCur			:= aColsTmp[oFolder:noption][n][nPosTipCur]
		cDTipCu			:= aColsTmp[oFolder:noption][n][nPosDTipCu]
	endif
	cDisciplina     := aColsTmp[oFolder:noption][n][nPosDisciplina]
	cNomeDisciplina := Posicione("JAE",1,xFilial("JAE") + cDisciplina,"JAE_DESC")
	lNota           := Iif(Empty(cConceito), .T., .F.)
	lConceito       := Iif(Empty(cConceito), .F., .T.)
	nOper			:= 1	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Disponibiliza dialogo de dispensa de disciplina                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACDlgDisp( @cCodIns, @cNomIns, @cConceito, @cAno, cNomeDisciplina, @nNota, lNota, lConceito, @lRet, .F., , @cTipCur, @cDTipCu, ,@nOper )	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os campos na GetDados.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		aColsTmp[oFolder:noption][n][nPosMedFim]  := nNota
		aColsTmp[oFolder:noption][n][nPosMedCon]  := cConceito
		aColsTmp[oFolder:noption][n][nPosSituac]  := "8"		
		If nOper == 3
			aColsTmp[oFolder:noption][n][nPosSitDis] := "010"
		else
			aColsTmp[oFolder:noption][n][nPosSitDis] := "003"
		Endif
		aColsTmp[oFolder:noption][n][nPosDesc] := Tabela("F3", aColsTmp[oFolder:noption][n][nPosSitDis], .F.)
	endif		
ElseIf cSituacao $ "006/001" //Adaptacao/Tutoria
	aColsTmp[oFolder:noption][n][nPosMedFim]  := nNota
	aColsTmp[oFolder:noption][n][nPosMedCon]  := cConceito 
	aColsTmp[oFolder:noption][n][nPosSitDis]  := &(ReadVar())  
	aColsTmp[oFolder:noption][n][nPosSituac]  := "A" //A Cursar
	aColsTmp[oFolder:noption][n][nPosDesc] 	  := Tabela("F3", aColsTmp[oFolder:noption][n][nPosSitDis], .F.)
ElseIf cSituacao $ "004" //Trancado
	aColsTmp[oFolder:noption][n][nPosMedFim]  := nNota
	aColsTmp[oFolder:noption][n][nPosMedCon]  := cConceito 
	aColsTmp[oFolder:noption][n][nPosSitDis]  := &(ReadVar())    
	aColsTmp[oFolder:noption][n][nPosSituac]  := "7" //Trancado
	aColsTmp[oFolder:noption][n][nPosDesc] 	  := Tabela("F3", aColsTmp[oFolder:noption][n][nPosSitDis], .F.)	
ElseIf cSituacao $ "008/009" //Cancelado
	aColsTmp[oFolder:noption][n][nPosMedFim]  := nNota
	aColsTmp[oFolder:noption][n][nPosMedCon]  := cConceito  
	aColsTmp[oFolder:noption][n][nPosSitDis]  := &(ReadVar())   
	aColsTmp[oFolder:noption][n][nPosSituac]  := "9" //Cancelado
	aColsTmp[oFolder:noption][n][nPosDesc] 	  := Tabela("F3", aColsTmp[oFolder:noption][n][nPosSitDis], .F.) 
Else
	aColsTmp[oFolder:noption][n][nPosMedFim]  := nNota
	aColsTmp[oFolder:noption][n][nPosMedCon]  := cConceito  
	aColsTmp[oFolder:noption][n][nPosSitDis]  := &(ReadVar())   
	aColsTmp[oFolder:noption][n][nPosSituac]  := "" 
	aColsTmp[oFolder:noption][n][nPosDesc] 	  := Tabela("F3", aColsTmp[oFolder:noption][n][nPosSitDis], .F.) 	
EndIf
aGetTmp[oFolder:noption]:aCols[n,nPosMedFim] := aColsTmp[oFolder:noption][n][nPosMedFim]
aGetTmp[oFolder:noption]:aCols[n,nPosMedCon] := aColsTmp[oFolder:noption][n][nPosMedCon]
aGetTmp[oFolder:noption]:aCols[n,nPosSitDis] := aColsTmp[oFolder:noption][n][nPosSitDis]
aGetTmp[oFolder:noption]:aCols[n,nPosSituac] := aColsTmp[oFolder:noption][n][nPosSituac]
aGetTmp[oFolder:noption]:aCols[n,nPosDesc]   := aColsTmp[oFolder:noption][n][nPosDesc]
if valtype(oGetAv) != "U"
	nPos 	:= Ascan( oGetAv:aCols, { |x| x[2] == aGetTmp[oFolder:noption]:aCols[n,nPosDisciplina] } )
	if nPos > 0 
		cSituacao := aGetTmp[oFolder:noption]:aCols[n,nPosSituac]
		if !empty(cSituacao)
			cSituacao := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cSituacao } )][3] ))
		endif
		oGetAv:aCols[nPos,nAval+4] := aGetTmp[oFolder:noption]:aCols[n,nPosMedFim]
		oGetAv:aCols[nPos,nAval+5] := iif(!empty(cSituacao),Upper(substr(cSituacao,1,1))+lower(subs(cSituacao,2)),"")
		oGetAv:oBrowse:Refresh() 
	endif
endif
aGetTmp[oFolder:noption]:oBrowse:Setfocus()
aGetTmp[oFolder:noption]:oBrowse:Refresh()


Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501NotOK ºAutor  ³Denis D. Almeida    º Data ³  01/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação de Notas digitação das Avaliações                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501NotOK()                                                      

local cDigitNota	:= &( ReadVar() )
local lRet  		:= .t.
local aAlunos   	:= {}
local cCurso        := ""
local cPerLet   	:= ""
local cHabilitacao  := ""
local cTurma   		:= ""
local cDisciplina   := ""
local cTipoAval  	:= ""
local lWeb  		:= .f.
local lForce  		:= .f.
local nPosHabili    := aScan(aHeaderAv, { |x| x[2] == "trb_habili" })
local nPosDiscip    := aScan(aHeaderAv, { |x| x[2] == "trb_discip" })
local nPosPerlet    := aScan(aHeaderAv, { |x| x[2] == "trb_perlet" })
local aTurmas       := {}
local nCont			:= 0
local lVaga			:= .f.
local lFinalMed
local i,z			:= 0 
local nPosDisci2    := 0
local nPosDisc      := 0
local cAvaliac      := {} 
local nMediaAp  	:= 0
local cSituacAp 	:= ""
local nPosAvAc      := 0 
local nFaltasDg     := 0 
local cAval         := ""
local nItem         := ""
local cAvaliacH     := ""
local cMedCon		:= ""
local lConceito		:= .F.
local cEqvCon		:= ""   
Local lBranco 		:= .F.


//Verifica se é nota por conceito
A501Concei(@lConceito)

If !lConceito
	nNotaDig := cDigitNota
Else
	nNotaDig := A501ConNot(cDigitNota,@lBranco)
	If nNotaDig <= 0  .And. !lBranco 
		lRet := .F.
	Endif
EndIf

//Aluno disponível para cálculo de mádia On-line
aAdd( aAlunos, { cGetNumra, "2" } )       
If lRet
	if nNotaDig < 0 .or. nNotaDig > 10
		lRet := .f.  	
	endif     
EndIf
nOpc 	:= nOpc1

if lRet
	jbq->( dbsetorder(3) )
	jbo->( dbsetorder(1) )
	if nPosPerlet > 0 .and. nPosDiscip > 0
		if oGetAv:oBrowse:ColPos > 0
			If !lConceito
				cAvaliacH := StrTran(aHeaderAv[oGetAv:oBrowse:ColPos,2],"trb_nota","")
			Else
				cAvaliacH := StrTran(aHeaderAv[oGetAv:oBrowse:ColPos,2],"trb_concei","")			
			EndIf
		endif
		//Linha onde existe a ocorrência da Disciplina existente na digitação da Nota
		nLine      := aScan( aColsTmp[oFolder:noption], { |x| x[9] == aColsAv[n,nPosDiscip] } )
		nLinGetTmp := aScan( aGetTmp[oFolder:noption]:aCols, { |x| x[9] == aColsAv[n,nPosDiscip] } )
		cCurso        	  := cGetVigent
		cPerLet   		  := aColsAv[n,nPosPerlet]
		If nLine > 0
			cHabilitacao  := aColsTmp[oFolder:noption][nLine,7]
		EndIf   
		If nLinGetTmp > 0
			nFaltasDg 	  := aGetTmp[oFolder:noption]:aCols[nLinGetTmp,14]
		EndIf
		cDisciplina   	  := aColsAv[n,nPosDiscip]
		if jbq->( dbseek( xfilial("JBQ")+cCurso+cPerlet+cHabilitacao ) )
			cTipoAval  	  := jbq->jbq_tipo 
			if cTipoAval == "4"
				jas->( dbsetorder(2) )
				if jas->(dbseek(xfilial("JAS")+cCurso+cPerLet+cHabilitacao+cDisciplina))
					if jas->jas_tipnot != "1"
						reclock("jas", .f.)
						jas->jas_tipnot := "1" //Nota Unica	
						jas->( msunlock() )
					endif			
				endif
			endif 
		else 
			jas->( dbsetorder(2) )
			if jas->(dbseek(xfilial("JAS")+cCurso+cPerLet+cHabilitacao+cDisciplina))
				if jas->jas_tipnot != "1"
					reclock("jas", .f.)
					jas->jas_tipnot := "1" //Nota Unica	
					jas->( msunlock() )
				endif			
			endif
			cTipoAval  	  := "4" //Nota Unica
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona apenas as turmas com vaga no curso e periodo informados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jbo->( dbseek( xfilial("JBO")+cCurso+cPerLet+cHabilitacao ) )
		while jbo->( !eof() .and. jbo_filial+jbo_codcur+jbo_perlet+jbo_habili == xfilial("JBO")+cCurso+cPerLet+cHabilitacao )
			//if jbo->( AcaVerJBO( jbo_codcur, jbo_perlet, jbo_habili, jbo_turma, 4 ) )
				AAdd( aTurmas, jbo->jbo_turma )
			//endif
			jbo->( dbskip() )
		end
		// Tem vaga em pelo menos uma turma
		lVaga := ( Len(aTurmas) > 0 )
		if lVaga
			For nCont := 1 to len(aTurmas)
				cTurma := aTurmas[nCont]
				Exit
			Next nCont
		endif 			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o lancamento de Notas e por Atividades³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	    A501Ativid(cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, nOpc, @nNotaDig)                      		
		//Força a rotina a efetuar o Cálculo de médias para a Disciplina informada - digitação das avaliações
		if !empty(cCurso) .and. !empty(cPerlet) .and. !empty(cTurma) .and. !empty(cDisciplina)
			ACalMedRed( cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, cTipoAval, lWeb, nOpc, lForce, nNotaDig, nFaltasDg )
		endif               
		//Insere Avaliações / Disciplinas alteradas / inclusas                      
		nPosAvH := Ascan( aAvalInc, { |x| x[1]+x[2]+x[3]+x[4]+x[5]+x[7] == cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina+cAvaliacH } )
		if nPosAvH > 0
			aDel(aAvalInc, nPosAvH)
			aSize(aAvalInc,len(aAvalInc)-1)
		endif
		aAdd( aAvalInc, { cCurso,cPerLet,cHabilitacao,cTurma,cDisciplina,nNotaDig,cAvaliacH,aHeaderAv[oGetAv:oBrowse:ColPos,1] } )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adicionando Media após cálculo para a Disciplina no aCols³
		//³de Avaliações e Disciplinas.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lFinalMed := .f.
		for i := 1 to len(aMediasFim)
			if aMediasFim[i,1]+aMediasFim[i,2]+aMediasFim[i,3]+aMediasFim[i,4] == cGetNumra+cCurso+cPerLet+cHabilitacao
				for z := 1 to len(aMediasFim[i,5])
					nPosDisci2 := Ascan( aGetTmp[oFolder:noption]:aCols, { |x| alltrim(x[9]) == alltrim(aMediasFim[i,5,z,1]) } )
				   	if nPosDisci2 > 0
						If !lConceito
							aGetTmp[oFolder:noption]:aCols[nPosDisci2,13] := aMediasFim[i,5,z,6]
							aGetTmp[oFolder:noption]:aCols[nPosDisci2,15] := aMediasFim[i,5,z,4]
						Else
							cEqvCon := Posicione("JAR",1,xFilial("JAR")+cCurso+cPerLet+cHabilitacao,"JAR_EQVCON")
							JDF->(dbSetOrder(1))
							JDF->(dbSeek(xFilial("JDF")+cEqvCon))
							While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon .and. !JDF->(Eof())
								If (aMediasFim[i,5,z,4] >= JDF->JDF_NOTINI) .and. (aMediasFim[i,5,z,4] <= JDF->JDF_NOTFIN)
									cMedCon := AllTrim(JDF->JDF_CONCEI)
									Exit
								EndIf
								JDF->(dbSkip())
							EndDo
							aGetTmp[oFolder:noption]:aCols[nPosDisci2,13] := aMediasFim[i,5,z,6]
							aGetTmp[oFolder:noption]:aCols[nPosDisci2,15] := aMediasFim[i,5,z,4]
							aGetTmp[oFolder:noption]:aCols[nPosDisci2,16] := cMedCon
						EndIf
					endif
					nPosDisc := Ascan( aColsAv, { |x| alltrim(x[2]) == alltrim(aMediasFim[i,5,z,1]) } )
					if nPosDisc > 0
						nMediaAp  := aMediasFim[i,5,z,4]
						cSituacAp :=Upper(substr(aMediasFim[i,5,z,7],1,1))+lower(substr(aMediasFim[i,5,z,7],2,len(aMediasFim[i,5,z,7])))
						oGetAv:aCols[nPosDisc,nAval+4] := aMediasFim[i,5,z,4]
						oGetAv:aCols[nPosDisc,nAval+5] := Upper(substr(aMediasFim[i,5,z,7],1,1))+lower(substr(aMediasFim[i,5,z,7],2,len(aMediasFim[i,5,z,7])))
						exit
					endif
				next z
			endif
		next i
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criando Array com valores para posterior validação na troca ³
	//³de Folders das Avaliações.                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAvaliac := aHeaderAv[oGetAv:oBrowse:ColPos,1]                                                           
	nPosAvAc := Ascan( aAvaliacDg, { |x| alltrim(x[1]+x[2]+x[3]+x[4]+x[5]) == alltrim(cGetNumra+cCurso+cPerLet+cDisciplina+cAvaliac) } )
	if nPosAvAc > 0
	   aDel(aAvaliacDg, nPosAvAc)
		aSize(aAvaliacDg,len(aAvaliacDg)-1)		
	endif
	aAdd( aAvaliacDg, {cGetNumra,cCurso,cPerLet,cDisciplina,cAvaliac,nNotaDig,nMediaAp,cSituacAp})    
	For i:= 1 to Len(aAvaliacDg)
		If alltrim(cGetNumra+cCurso+cPerLet+cDisciplina)  == alltrim(aAvaliacDg[i,1]+aAvaliacDg[i,2]+aAvaliacDg[i,3]+aAvaliacDg[i,4])
		   If aAvaliacDg[i,7] <> nMediaAp
		      aAvaliacDg[i,7] := nMediaAp
		   EndIf
		EndIf
	Next
	//aMediasFim := {} 	                      
	aGetTmp[oFolder:noption]:oBrowse:Setfocus()
	aGetTmp[oFolder:noption]:oBrowse:Refresh()
	oGetAv:oBrowse:Refresh()
endif

return lRet   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501SitDisºAutor  ³Denis D. Almeida    º Data ³  02/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validando a situação da Disciplina                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A501SitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMedia,nPercFreq,lExame,nAprovExame,lFaltaCur,cTipoAval,lReprExame,cCodDis)

Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local cSituacao := ""
Local cDescSit  := ""
Local nFreqMin  := 0

Default lExame      := .F.
Default lFaltaCur   := .F.
Default lReprExame  := .F.
Default nAprovExame := jar->jar_medexa

jas->( dbsetorder(2) )
jas->( dbseek( xfilial("JAS")+cPesqCurso + cPesqPerLet + cPesqHabili + cCodDis ) )

nFreqMin := If( lFaltaCur, jar->jar_frqmin, jas->jas_frqmin )

If !lExame // Avaliacao normal	
	// posicionar jar
	jar->( dbsetorder(1) )
	jar->( dbseek( xfilial("JAR")+cPesqCurso+cPesqPerLet+cPesqHabili ) )
	
	if !lFaltaCur	
		if nPercFreq < nFreqMin
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reprovado por falta.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSituacao := "4"		
		endif       
	endif 
	if empty(cSituacao)
		if nMedia >= jar->jar_medapr
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Aprovado por nota e frequencia.                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSituacao := "2"	
		elseif jar->jar_exame == "1" .and. cTipoAval <> "4" .and. nMedia >= jar->jar_notmin
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Em exame.                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSituacao := "6"		
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reprovado por nota.                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSituacao := "3"		
		endif              
	endif
Else  // Avaliacao de exame
	if !lFaltaCur
		If nPercFreq < nFreqMin
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reprovado por falta.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSituacao := "4"		
		endif
	endif 
	if empty(cSituacao)
		If nMedia >= nAprovExame
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Aprovado por nota no exame.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSituacao := "2"		
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reprovado por nota no exame.                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSituacao := "5"
		EndIf              
	endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem a descricao da situacao da disciplina.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDescSit := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cSituacao} )][3] ))

Return { cSituacao, cDescSit }    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501VlFal ºAutor  ³Denis D. Almeida    º Data ³  02/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao relativa ao numero de Faltas no periodo  º±±
±±º          ³letivo                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501VlFal()

local cTipoFlt 	:= ""
local aColsFlt 	:= aClone(aCols) 
local nPosFlt  	:= aScan(aHeader, { |x| x[2] == "JGM_TOTFAL" }) //Total de Faltas digitadas no período letivo para a Disciplina
local nPosPer  	:= aScan(aHeader, { |x| x[2] == "JGM_PERLET" }) //Perlet
local nPosHab  	:= aScan(aHeader, { |x| x[2] == "JGM_HABILI" }) //Habilitacao
local nPosDt1  	:= aScan(aHeader, { |x| alltrim(x[2]) == "JGM_DATA1" })  //Data Inicio
local nPosDt2  	:= aScan(aHeader, { |x| alltrim(x[2]) == "JGM_DATA2" })  //Data Fim
local nPosDis  	:= aScan(aHeader, { |x| x[2] == "JGM_CODDIS" }) //Data Fim
local cCursoVg 	:= cGetVigent
local cPerlet   := ""
local cHabili	:= ""
local cTurma	:= ""
local cDiscipli	:= ""
local cDataI	:= ""
local cDataF	:= ""
local nTotFal   := 0
local cTurmaVl  := "" 
local aAulas    := {} 
local lRet      := .t.
local cTipoAval := "" 
local aAlunos   := {}
local lWeb      := .f.
local nOpc      := nOpc1
local lForce    := .f.
local nNotaDig  := 0
local i,z       := 0
local nPosDisci2:= 0
local nPosjbs   := 0

nQtdMax := 0  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validação relativa a existencia realmente dos campos na ³
//³MsGetDados                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nPosPer > 0 .and. nPosHab > 0 .and. nPosFlt > 0
	cPerlet   := aColsFlt[n,nPosPer]
	cHabili   := aColsFlt[n,nPosHab]
	cDiscipli := aColsFlt[n,nPosDis]
	cDataI 	  := DtoS(aColsFlt[n,nPosDt1])
	cDataF 	  := DtoS(aColsFlt[n,nPosDt2])
	nTotFal	  := &( ReadVar() )
	cTurmaVl  := iif(empty(posicione("jbo",1,xfilial("JBO")+cCursoVg+cPerlet+cHabili,"jbo_turma")),padr("A",tamsx3("jbo_turma")[1]),posicione("jbo",1,xfilial("JBO")+cCursoVg+cPerlet+cHabili,"jbo_turma"))
	cTurma 	  := cTurmaVl
	cTipoFlt  := posicione("jar",1,xfilial("JAR")+cCursoVg+cPerlet+cHabili,"jar_apfalt")
	nPosjbs := Ascan( oGetAv:aCols, { |x| x[1]+alltrim(x[2]) == cPerlet+alltrim(cDiscipli) } )
	if nPosjbs > 0
		nNotaDig  := oGetAv:aCols[nPosjbs,nAval+3] //Ocorrencia da Nota digitada
	endif
endif

if !empty(cCursoVg) .and. !empty(cPerlet) .and. !empty(cTurma) .and. !empty(cDiscipli) .and. !empty(cDataI) .and. !empty(cDataF)
	
	aAdd( aAlunos, { cGetNumra,"2" } ) 	
	if jbq->( dbseek( xfilial("JBQ")+cCursoVg+cPerlet+cHabili ) )
		cTipoAval  	  := jbq->jbq_tipo
	endif

		// Periodo letivo e Avaliacao
		aAulas := ACAulas( cCursoVg, cPerlet, cTurma, cHabili, cDiscipli, StoD(cDataI), StoD(cDataF),,,,.T. )
		aEval( aAulas, {|x| nQtdMax += x[3] } )
		//if nTotFal >= nQtdMax
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chamada de rotina de Cálculo de médias³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ACalMedRed( cCursoVg, cPerLet, cHabili, cTurma, cDiscipli, aAlunos, cTipoAval, lWeb, nOpc, lForce, nNotaDig, nTotFal )
		//endif

endif

for i := 1 to len(aMediasFim)
	if aMediasFim[i,1]+aMediasFim[i,2]+aMediasFim[i,3]+aMediasFim[i,4] == cGetNumra+cCursoVg+cPerLet+cHabili
		for z := 1 to len(aMediasFim[i,5])
			nPosDisci2 := Ascan( aGetTmp[oFolder:noption]:aCols, { |x| alltrim(x[9]) == alltrim(aMediasFim[i,5,z,1]) } )
			if nPosDisci2 > 0				                                        
				aGetTmp[oFolder:noption]:aCols[nPosDisci2,13] := aMediasFim[i,5,z,6]  //Situacao
				aGetTmp[oFolder:noption]:aCols[nPosDisci2,15] := aMediasFim[i,5,z,4]  //Media Final
			endif
		    nPosDisc := Ascan( aColsAv, { |x| alltrim(x[2]) == alltrim(aMediasFim[i,5,z,1]) } )
			if nPosDisc > 0
				nMediaAp  := aMediasFim[i,5,z,4]
				cSituacAp :=Upper(substr(aMediasFim[i,5,z,7],1,1))+lower(substr(aMediasFim[i,5,z,7],2,len(aMediasFim[i,5,z,7])))				
				oGetAv:aCols[nPosDisc,nAval+5] := Upper(substr(aMediasFim[i,5,z,7],1,1))+lower(substr(aMediasFim[i,5,z,7],2,len(aMediasFim[i,5,z,7])))
				exit
			endif
		next z
	endif
next i
aGetTmp[oFolder:noption]:oBrowse:Refresh()
aGetTmp[oFolder:noption]:oBrowse:Setfocus()
oGetAv:oBrowse:Refresh()

return lRet   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501AtividºAutor  ³Denis D. Almeida    º Data ³  03/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a existencia de Atividades para a Disciplina / Avaliaº±±
±±º          ³cao atualizando a média da mesma automaticamente            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501Ativid(cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, nOpc, nNotaDig)

local cAvaliac 	 	:= ""
local nCont         := 0
local oDlgAtiv      := Nil
local aAtivids      := {}
local lConceito     := .f.
local nNotaAtv      := &( ReadVar() )
local nNotaCalc 	:= 0
local nNotasAtv 	:= 0
local nPesosAtv 	:= 0
local nFor1         := 0
local nLenAtiv		:= 0
local nB			:= 0
local nMaiorPeso	:= 0
local nPos			:= 0
local cAvaSub    	:= ""
local nSubstitui 	:= 0
local nTotNota 		:= 0
local nTotAval 		:= 0
local nExame        := 0
local cMVACEXSUB  	:= GetNewPar("MV_ACEXSUB","1")
local lAC760VerAt 	:= ExistBlock("AC760VerAt")
local lExame        := .f.
local nPosDelAt     := 0
local nPosAt        := 0
local nSimul        := 0
local aSimul        := 0 
local nCurrent      := 0

private aHeaderAti  := {}
private aColsAtiv 	:= {}
private aGetAtiv 	:= {}

If lModified
	aAtivids2 := {}
	aAtivids  := {}
EndIf

if oGetAv:oBrowse:ColPos > 0
	cAvaliac := StrTran(aHeaderAv[oGetAv:oBrowse:ColPos,2],"trb_nota","")
endif
A050Concei(@lConceito)

jas->( dbsetorder(1) )
jbq->( dbsetorder(3) )
jas->( dbseek( xfilial("JAS")+cCurso+cPerLet+cHabilitacao ) )
jbq->( dbseek( xfilial("JBQ")+cCurso+cPerLet+cHabilitacao+Padr(cAvaliac,tamsx3("jbq_codava")[1]) ) )
//Lancamento por Atividades
if jas->jas_tipnot == "3" .And. jbq->jbq_ativid == "1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols e aHeader para os usuarios do departamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aHeaderAti,{ STR0036,"_perlet","",tamsx3("jc7_perlet")[1],0,"","","C","","","","","","","",""} ) // // //"Per.Letivo"
	Aadd(aHeaderAti,{ STR0037,"_discip","",tamsx3("jc7_discip")[1],0,"","","C","","","","","","","",""} ) // // //"Disciplina"
	Aadd(aHeaderAti,{ STR0038,"_desc","",50,0,"","","C","","","","","","","",""} ) // // //"Descricao"
	Aadd(aHeaderAti,{ STR0043,"_ativ","",tamsx3("jda_ativid")[1],0,"","","C","","","","","","","",""} ) // // //"Atividade"
	Aadd(aHeaderAti,{ STR0038,"_descatv","",tamsx3("jda_desc")[1],0,"","","C","","","","","","","",""} ) // // //"Descricao"
	sx3->(dbsetorder(2))
	sx3->( dbseek("JDC_NOTA") )
	Aadd(aHeaderAti,{ STR0044,"_nota",Iif(lConceito,ACPicture("JBS_CONCEI"),ACPicture("JBS_NOTA")),Iif(lConceito,4,tamsx3("jdc_nota")[1]),Iif(lConceito,0,sx3->x3_decimal),"A501AtiOK()","","C","","","","","","","",""} ) // // //"Nota"
	Aadd(aHeaderAti,{ STR0045,"_conceito","",tamsx3("jdc_concei")[1],0,"","","C","","","","","","","",""} ) // // //"Conceito"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria um vetor com as possiveis atividades a serem substituidas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	jdc->( dbsetorder(1) )
	jda->( dbsetorder(1) )
	jda->( dbseek( xfilial("JDA")+cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina+Padr(cAvaliac,tamsx3("jbq_codava")[1]) ) )
	bChaveJDA := { || jda->( jda_filial+jda_codcur+jda_perlet+jda_habili+jda_turma+jda_coddis+jda_codava ) == xfilial("JDA")+cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina+Padr(cAvaliac,tamsx3("jbq_codava")[1]) }
	
	while jda->( ! eof() ) .And. Eval( bChaveJDA )
		Aadd(aColsAtiv,Array(len(aHeaderAti)+1))
		For nCont := 1 To len(aHeaderAti)
			cCampo := Alltrim(aHeaderAti[nCont,2])
			If alltrim(cCampo) == "_perlet"
				aColsAtiv[Len(aColsAtiv)][nCont] := jda->jda_perlet
			Elseif alltrim(cCampo) == "_discip"
				aColsAtiv[Len(aColsAtiv)][nCont] := jda->jda_coddis
			Elseif alltrim(cCampo) == "_desc"
				aColsAtiv[Len(aColsAtiv)][nCont] := posicione("jae",1,xfilial("JAE")+jda->jda_coddis,"jae_desc")
			Elseif alltrim(cCampo) == "_ativ"
				aColsAtiv[Len(aColsAtiv)][nCont] := jda->jda_ativid
			Elseif alltrim(cCampo) == "_descatv"
				aColsAtiv[Len(aColsAtiv)][nCont] := jda->jda_desc
			Elseif alltrim(cCampo) == "_nota"
				nPosAt := Ascan( aAtivids2, { |x| x[1]+x[2]+x[7]+x[8]+x[9] == jda->jda_codava+jda->jda_ativid+jda->jda_coddis+jda->jda_perlet+cGetNumra } )
				if nPosAt > 0
					aColsAtiv[Len(aColsAtiv)][nCont] := aAtivids2[nPosAt,5]											                                              					
				else
					aColsAtiv[Len(aColsAtiv)][nCont] := 0																				                                              					
				endif
			Else
				aColsAtiv[Len(aColsAtiv)][nCont] := ""
			EndIf
		Next nCont
		aColsAtiv[Len(aColsAtiv)][len(aHeaderAti)+1] := .F.
		//Salvando avaliações para posterior cálculo de Media
		jda->( aAdd( aAtivids, { jda_codava,jda_ativid,jda_peso,.t.,0,.f. } ) )
		nPosDelAt := Ascan( aAtivids2, { |x| x[1]+x[2]+x[7]+x[8]+x[9] == jda->jda_codava+jda->jda_ativid+jda->jda_coddis+jda->jda_perlet+cGetNumra } )
		if nPosDelAt == 0			
			jda->( aAdd( aAtivids2, { jda_codava,jda_ativid,jda_peso,.t.,0,.f.,jda->jda_coddis,jda->jda_perlet,cGetNumra } ) )			
		endif 												
		jda->( dbskip() )
	enddo
	if len(aAtivids) == 0
		Aviso(STR0016,STR0046,{"OK"}) // //### //"Aviso"###"A Avaliação em questão foi definida nas configurações do Curso Vigente como por Atividades, porém, não existe cadastro de Atividades vinculado a mesma."
	endif
endif
//Montagem de interface
if len(aAtivids) > 0
	//Montagem de Dialog
	define msdialog oDlgAtiv title STR0047 from 50,50 to 202,790 pixel // // //"Aluno X Atividades"
	oGetAtiv := MsNewGetDados():New(aPosObj[2,1]-73, aPosObj[2,2], aPosObj[2,3]-180, aPosObj[2,4]-134,if(nOpc==2 .or. nOpc==5, Nil,GD_UPDATE),"AllwaysTrue","AllwaysTrue",,{"_nota","_conceito"},/*freeze*/,120,/*fieldok*/,/*superdel*/,,oDlgAtiv,aHeaderAti,aColsAtiv)
	activate msdialog oDlgAtiv on init EnchoiceBar(oDlgAtiv, { || nOpca := 1,oDlgAtiv:End() },{ || nOpca := 2,oDlgAtiv:End() }) center
	
	if nOpca == 1
		
		if lExame
			if GetNewPar("MV_ACEXSS","2") == "1"
				aSimul := {}
			endif
			cQuery := "select JBQ.JBQ_CODAVA CODAVA, '  ' ATIVID "
			cQuery += "  from "+RetSQLName("JBQ")+" JBQ "
			cQuery += " where JBQ.JBQ_FILIAL = '"+xFilial("JBQ")+"' "
			cQuery += "   and JBQ.JBQ_CODCUR = '"+cPesqCurso+"' "
			cQuery += "   and JBQ.JBQ_PERLET = '"+cPesqPerLet+"' "
			cQuery += "   and JBQ.JBQ_HABILI = '"+cPesqHabili+"' "
			cQuery += "   and JBQ.JBQ_EXASUB = '1' "
			cQuery += "   and JBQ.JBQ_TIPO  <> '2' "
			cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
			cQuery += " union "
			cQuery += "select JDA.JDA_CODAVA CODAVA, JDA.JDA_ATIVID ATIVID "
			cQuery += "  from "+RetSQLName("JDA")+" JDA "
			cQuery += " where JDA.JDA_FILIAL = '"+xFilial("JDA")+"' "
			cQuery += "   and JDA.JDA_CODCUR = '"+cPesqCurso+"' "
			cQuery += "   and JDA.JDA_PERLET = '"+cPesqPerLet+"' "
			cQuery += "   and JDA.JDA_HABILI = '"+cPesqHabili+"' "
			cQuery += "   and JDA.JDA_TURMA  = '"+cPesqTurma+"' "
			cQuery += "   and JDA.JDA_CODDIS = '"+cDisciplina+"' "
			cQuery += "   and JDA.JDA_EXASUB = '1' "
			cQuery += "   and JDA.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSUBS", .F., .F.)
			while QRYSUBS->( !eof() )
				aAdd( aSimul, QRYSUBS->CODAVA+QRYSUBS->ATIVID )
				QRYSUBS->( dbSkip() )
			end
			QRYSUBS->( dbCloseArea() )
			dbSelectArea("JA2")
		endif
		
		if n == 0
			n := 1
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa variavel para o calculo da nota que serah substituida ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nNotaCalc := 99999
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa acumuladores das notas e pesos das atividades ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nNotasAtv := 0
		nPesosAtv := 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a nota de qual atividade deve ser substituida ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLenAtiv := Len( aAtivids )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetuar a atualização da array com as notas das atividades             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nFor1 := 1 To nLenAtiv
			If aAtivids[nFor1,4]
				aAtivids[nFor1,5]  := oGetAtiv:aCols[nFor1,6]				
			EndIf
		Next nFor1                                           
		
		For nFor1 := 1 to len(oGetAtiv:aCols)			
			nPosDelAt := Ascan( aAtivids2, { |x| alltrim(x[1])+x[2]+x[7]+x[8] == alltrim(cAvaliac)+oGetAtiv:aCols[nFor1,4]+oGetAtiv:aCols[nFor1,2]+oGetAtiv:aCols[nFor1,1] } )
			if nPosDelAt > 0								
				aAtivids2[nPosDelAt,5]  := oGetAtiv:aCols[nFor1,6]
			endif
		Next nFor1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os parametros para efetuar as substituicoes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nB := 1 To nLenAtiv
			If aAtivids[nB,4]
				nExame := Iif( jbq->jbq_tipo == "2", oGetAtiv:aCols[nB,6], nExame )
				lExame := Iif( jbq->jbq_tipo == "2",.t., lExame )
				If !( cMVACEXSUB $ "23" )	// Substitui a menor nota antes de aplicar o peso
					If aAtivids[nB,5] < nNotaCalc .OR. ( GetNewPar("MV_ACEXSS","2") == "1" )
						//Verifica se existe repetição desta nota
						If aAtivids[nB,6]
							nMaiorPeso 	:= aAtivids[nB,3]
							nPos  		:= nB
							//Quando encontradas notas repetidas ira procurar dentre elas qual possui o maior peso
							For nFor1 := 1 To nLenAtiv
								If aAtivids[nFor1,6] .And. aAtivids[nFor1,5] == aAtivids[nB,5] .And. aAtivids[nFor1,3] > nMaiorPeso
									nPos  		:= nFor1
									nMaiorPeso 	:= aAtivids[nFor1,3]
								EndIf
							Next nFor1
							cAvaSub    := aAtivids[nPos,1]
							nSubstitui := nPos
							nNotaCalc  := aAtivids[nPos,5]
						Else
							cAvaSub    := aAtivids[nB,1]
							nSubstitui := nB
							nNotaCalc  := aAtivids[nB,5]
						EndIf
					EndIf
				ElseIf cMVACEXSUB == "2"	// Substitui a menor nota depois de aplicar o peso
					If aAtivids[nB,5] * aAtivids[nB,3] < nNotaCalc .and. ( ( aAtivids[nB,5] * aAtivids[nB,3] ) < ( nExame * aAtivids[nB,3] ) .or. GetNewPar("MV_ACEXSS","2") == "1" )
						cAvaSub    := aAtivids[nB,1]
						nSubstitui := nB
						nNotaCalc  := aAtivids[nB,5] * aAtivids[nB,3]
					EndIf
				EndIf
			EndIf
		Next nB
		
		if cMVACEXSUB == "3"	// Substitui a menor nota depois de calcular a média final
			for nSimul := 1 to len(aSimul)			
				For nB := 1 To nLenAtiv
					If aAtivids[nB,4]				   
						If aAtivids[nB,1]+aAtivids[nB,2] == aSimul[nSimul]
							cAvaSub    := aAtivids[nB,1]
							nSubstitui := nB
						Endif
					endif
				next nB
			next nSimul                                                                       
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for necessario substituir alguma nota de avaliacao, recalcula a media da ³
		//³	atividade com a nota substitutiva, e substitui a nota da JBS no aTipoProva  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jda->( dbsetorder(1) )
		jda->( dbseek( xfilial("JDA")+cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina+cAvaSub ) )
		
		jdb->( dbsetorder(1) )
		jdb->( dbseek( xfilial("JDB")+cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina+cAvaSub ) )
		If nSubstitui > 0
			nTotNota := 0
			nTotAval := 0
			For nB := 1 To nLenAtiv
				If aAtivids[nB,1] == cAvaSub
					nExame := Iif( jbq->jbq_tipo == "2", oGetAtiv:aCols[nB,6], nExame )
					lExame := Iif( jbq->jbq_tipo == "2",.t., lExame )
					If !lAC760VerAt .or. U_Ac760VerAt(aAtivids[nB,2], @nTotnota, @nTotaval, if( nB == nSubstitui, nExame, oGetAtiv:aCols[n,6] ))
						If nB == nSubstitui .and. lExame
							nNotasAtv += ( nExame * aAtivids[nB,3] )
						Else
							nNotasAtv += ( oGetAtiv:aCols[nB,6] * aAtivids[nB,3] )
						EndIf
						nPesosAtv += aAtivids[nB,3]
					EndIf
				EndIf
				Sleep(3)
				ProcessMessages() // atualiza a pintura da janela, processa mensagens do windows
				nCurrent:= Eval(oMeter:bSetGet) // pega valor corrente da régua
				nCurrent+=108/nLenAtiv// atualiza régua
				oMeter:Set(nCurrent)
			Next nB
			nNotaCalc := Iif(ExistBlock("AC760Calcm"), U_AC760Calcm(nNotasAtv, nPesosAtv, @nTotnota, @nTotaval), nNotasAtv / nPesosAtv)
			// Arredonda a nova nota da atividade
			If ExistBlock("ACAA760N")
				//Criacao de variaveis de memória
				AcaMemory("JDB")
				nNotaCalc := U_ACAA760N( nNotaCalc )
			EndIf
		EndIf
	endif
endif
nCurrent := 0// atualiza régua
oMeter:Set(nCurrent)
//Joga valor de Média calculada para GetDados de Avaliações
if nNotaCalc > 0 .and. oGetAv:oBrowse:ColPos > 0 .and. n > 0
    If nNotaCalc <> 99999
		nNotaDig := nNotaCalc
		oGetAv:aCols[n,oGetAv:oBrowse:ColPos] := nNotaCalc
	EndIf
	oGetAv:oBrowse:Refresh()
endif

return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501AtiOK ºAutor  ³Denis D. Almeida    º Data ³  03/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação de Atividades                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501AtiOK() 

local lRet 		:= .t.
local nNotaAtv  := &( ReadVar() )

if nNotaAtv < 0 .or. nNotaAtv > 10
	lRet := .f.  	
endif   

return lRet  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac501MatAlºAutor  ³Denis D. Almeida    º Data ³  04/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica conforme RA indicado se existe Matricula em Curso  º±±
±±º          ³anterior trazendo automaticamente as informações relativas  º±±
±±º          ³a matricula mencionada  									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac501MatAl(lFolder) 

local lRet 	   := .t.
local cQuery   := ""             
local cQuery2  := ""
local cQuery3  := ""  
local cQuery4  := ""
local cAlias   := GetNextAlias() 
local cAlias2  := GetNextAlias()
local cAlias3  := GetNextAlias()
local cAlias4  := GetNextAlias()
local nCont    := 0
local nCont1   := 0
local aSx3Box  := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
local cDescSit := ""
Local lPerLetJGL	:= JGL->(FieldPos("JGL_PERLET")) > 0

default lFolder := .f. 

if oGetNumra:lModified
	lModified := .f.	
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetuando a busca para verificar Semestres do Aluno		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lModified
	CursorWait()
	cQuery := " select  jbe.jbe_numra, "
	cQuery += " 	jbe.jbe_codcur, "
	cQuery += " 	jbe.jbe_perlet, "
	cQuery += " 	jbe.jbe_habili, "
	cQuery += " 	jbe.jbe_turma, "
	cQuery += " 	jc7.jc7_discip, "
	cQuery += " 	jc7.jc7_sitdis, "
	cQuery += " 	jc7.jc7_situac, "
	cQuery += " 	jc7.jc7_medfim, "
	cQuery += " 	jc7.jc7_medcon, "
	cQuery += " 	jar.jar_data1, "
	cQuery += " 	jar.jar_data2, "
	cQuery += " 	jar.jar_anolet, "
	cQuery += " 	jar.jar_period "
	cQuery += "    from "+retsqlname("jbe")+" jbe, "+retsqlname("jc7")+" jc7, "+retsqlname("jar")+" jar "
	cQuery += "   where jbe.jbe_filial='"+xfilial("JBE")+"' "
	cQuery += "     and jc7.jc7_filial='"+xfilial("JC7")+"' "
	cQuery += "     and jar.jar_filial='"+xfilial("JAR")+"' "
	cQuery += "     and jbe.jbe_numra = jc7.jc7_numra "
	cQuery += "     and jbe.jbe_codcur= jc7.jc7_codcur "
	cQuery += "     and jbe.jbe_perlet= jc7.jc7_perlet "
	cQuery += "     and jbe.jbe_habili= jc7.jc7_habili "
	cQuery += "     and jbe.jbe_turma = jc7.jc7_turma "
	cQuery += "     and jc7.jc7_codcur= jar.jar_codcur "
	cQuery += "     and jc7.jc7_perlet= jar.jar_perlet "
	cQuery += "     and jc7.jc7_habili= jar.jar_habili "
	cQuery += "     and jbe.jbe_numra in ('"+cGetNumra+"') "
	cQuery += "     and jbe.jbe_perlet = '"+StrZero(oFolder:noption,2)+"' "
	cQuery += "     and jbe.d_e_l_e_t_=' '	 "
	cQuery += "     and jc7.d_e_l_e_t_=' ' "
	cQuery += "     and jar.d_e_l_e_t_=' ' "
	cQuery += "  group by "
	cQuery += " 	jbe.jbe_numra, "
	cQuery += " 	jbe.jbe_codcur, "
	cQuery += " 	jbe.jbe_perlet, "
	cQuery += " 	jbe.jbe_habili, "
	cQuery += " 	jbe.jbe_turma, "
	cQuery += " 	jc7.jc7_discip, "
	cQuery += " 	jc7.jc7_sitdis, "
	cQuery += " 	jc7.jc7_situac, "
	cQuery += " 	jc7.jc7_medfim, "
	cQuery += " 	jc7.jc7_medcon, "
	cQuery += " 	jar.jar_data1, "
	cQuery += " 	jar.jar_data2, "
	cQuery += " 	jar.jar_anolet, "
	cQuery += " 	jar.jar_period "
	cQuery += " order by "
	cQuery += " 	jbe.jbe_perlet "
	cQuery := ChangeQuery(cQuery)
	if Select(cAlias) > 0
		(cAlias)->( dbCloseArea() )
	endif
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .f., .f. )
	(cAlias)->( dbEval( {|| nCont1++ } ) )
	//Procura Itens disponíveis na tabela jgm
	if nCont1 == 0
		cQuery4 := " select distinct "
		cQuery4 += " 	 jgl.jgl_numra, "
		cQuery4 += " 	 jgl.jgl_curso, "
		cQuery4 += " 	 jgl.jgl_versao, "
		cQuery4 += " 	 jgl.jgl_codcur, "
		cQuery4 += " 	 jgm.jgm_perlet, "
		cQuery4 += " 	 jgm.jgm_habili, "
		cQuery4 += " 	 jgm.jgm_sitdis, "
		cQuery4 += " 	 jgm.jgm_situac, "
		cQuery4 += " 	 jgm.jgm_totfal, "
		cQuery4 += " 	 jgm.jgm_medfim, "
		cQuery4 += " 	 jgm.jgm_medcon, "
		cQuery4 += " 	 jgm.jgm_coddis "
		cQuery4 += "    from "+retsqlname("jgm")+" jgm, "+retsqlname("jgl")+" jgl "
		cQuery4 += "   where jgm.jgm_filial ='"+xfilial("JGM")+"' "
		cQuery4 += "     and jgl.jgl_filial ='"+xfilial("JGL")+"' "
		cQuery4 += "     and jgl.jgl_num    = jgm.jgm_num "
		cQuery4 += "     and jgl.jgl_numra  = '"+cGetNumra+"' "
		cQuery4 += "     and jgl.jgl_codcur = '"+cGetVigent+"' "
		cQuery4 += "     and jgm.jgm_perlet = '"+StrZero(oFolder:noption,2)+"' "
		cQuery4 += "     and jgl.d_e_l_e_t_ =' ' "
		cQuery4 += "     and jgm.d_e_l_e_t_ =' ' "
		cQuery4 := ChangeQuery(cQuery4)
		if Select(cAlias4) > 0
			(cAlias4)->( dbCloseArea() )
		endif
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery4), cAlias4, .f., .f. )
	endif
	
	//Pega o max recno para saber a ultima ocorrencia de Matricula do Aluno
	cQuery2 := " select max(r_e_c_n_o_) recnojbe "
	cQuery2 += "    from "+retsqlname("jbe")+" jbe "
	cQuery2 += "   where jbe.jbe_filial='"+xfilial("JBE")+"' "
	cQuery2 += "     and jbe.d_e_l_e_t_=' ' "
	cQuery2 += "     and jbe.jbe_numra in ('"+cGetNumra+"') "
	cQuery2 := ChangeQuery(cQuery2)
	if Select(cAlias2) > 0
		(cAlias2)->( dbCloseArea() )
	endif
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery2), cAlias2, .f., .f. )
	
	if oGetNumra:lModified
		lModified := .t.	
	endif
	
	nOpc := nOpc1
	if nCont1 > 0 // == 0 Nao encontrou registros relativos a jc7 procura na jgm/jgl
		(cAlias2)->( dbgotop() )
		if (cAlias2)->( !eof() )
			cNumraAnt := jbe->jbe_numra
			jbe->( dbgoto( (cAlias2)->recnojbe ) ) //Posicionando o registro na linha relativa a ultima ocorrencia cursada
			jah->( dbsetorder(1) )
			if jah->( dbseek( xfilial("JAH")+jbe->jbe_codcur ) )
				if nOpc == 3//cNumraAnt != jbe->jbe_numra .and. nOpc == 3
					//Setando o Curso Padrão para posterior atualização de linha relativa ao aCols de Disciplinas JGM
					if (!lFolder .and. (cGetCurPd <> jah->jah_curso .or. cGetVigent <> jah->jah_codigo))
						Ac501Limp()
						cGetCurPd := jah->jah_curso
						cGetDesPd := posicione("jaf",1,xfilial("JAF")+jah->jah_curso,"jaf_desc")
						cGetVersao:= jah->jah_versao
						If lPerLetJGL
							cGetPerLet:= JBE->JBE_PERLET
						EndIf
						cGetVigent:= jah->jah_codigo
						cGetVig   := jah->jah_desc
						cGetTurno := jah->jah_turno
						cGetDesTu := tabela("f5",cGetTurno,.f.)
						cGetUnid  := jah->jah_unidad
						cGetDUn   := posicione("ja3",1,xfilial("JA3")+jah->jah_unidad,"ja3_desloc")
						m->jgl_curso := cGetCurPd
					endif
				endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua a Montagem automatica dos filtros relativos ao      ³
				//³Aluno selecionado no caso do mesmo já possuir Matricula no ³
				//³Curso Vigente.                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if oGetCurPd:lModified .or. oGetNumra:lModified .or. oGetVigent:lModified 					
					AcMontDisc(nOpc,.t.)
				endif
				//Inicia processo de atualização do aCols de Disciplinas
				(cAlias)->( dbgotop() )
				while (cAlias)->( !eof() )
					For nCont := 1 To len(aGetTmp[oFolder:noption]:aCols)
						if alltrim((cAlias)->jc7_discip) == alltrim(aGetTmp[oFolder:noption]:aCols[nCont,9])
							cQuery3 := " select  jch.jch_qtd "
							cQuery3 += "    from "+retsqlname("jch")+" jch "
							cQuery3 += "   where jch.jch_filial='"+xfilial("JCH")+"' "
							cQuery3 += "     and jch.d_e_l_e_t_=' ' "
							cQuery3 += "     and jch.jch_codcur='"+(cAlias)->jbe_codcur+"' "
							cQuery3 += "     and jch.jch_perlet='"+(cAlias)->jbe_perlet+"' "
							cQuery3 += "     and jch.jch_habili='"+(cAlias)->jbe_habili+"' "
							cQuery3 += "     and jch.jch_turma ='"+(cAlias)->jbe_turma+"' "
							cQuery3 += "     and jch.jch_discip='"+(cAlias)->jc7_discip+"' "
							cQuery3 += "     and jch.jch_numra ='"+(cAlias)->jbe_numra+"' "
							cQuery3 := ChangeQuery(cQuery3)
							if Select(cAlias3) > 0
								(cAlias3)->( dbCloseArea() )
							endif
							dbUseArea( .T., "TopConn", TCGenQry(,,cQuery3), cAlias3, .f., .f. )
							//Atualizando Array com Disciplinas
							if empty(aGetTmp[oFolder:noption]:aCols[nCont,13]) .and. !empty(cGetVigent)
								aGetTmp[oFolder:noption]:aCols[nCont,11] := (cAlias)->jc7_sitdis
								aGetTmp[oFolder:noption]:aCols[nCont,13] := (cAlias)->jc7_situac
								aGetTmp[oFolder:noption]:aCols[nCont,14] := (cAlias3)->jch_qtd
								aGetTmp[oFolder:noption]:aCols[nCont,15] := (cAlias)->jc7_medfim
								aGetTmp[oFolder:noption]:aCols[nCont,16] := (cAlias)->jc7_medcon
							endif
							(cAlias3)->( dbCloseArea() )
						endif
					Next nCont
					(cAlias)->( dbskip() )
				end
			endif
		endif
	else //Executa atraves da jgm/jgl		
		(cAlias2)->( dbgotop() )
		if (cAlias2)->( !eof() )
			cNumraAnt := jbe->jbe_numra
			jbe->( dbgoto( (cAlias2)->recnojbe ) ) //Posicionando o registro na linha relativa a ultima ocorrencia cursada
			jah->( dbsetorder(1) )
			if jah->( dbseek( xfilial("JAH")+jbe->jbe_codcur ) )
				if nOpc == 3//cNumraAnt != jbe->jbe_numra .and. nOpc == 3
					//Setando o Curso Padrão para posterior atualização de linha relativa ao aCols de Disciplinas JGM
					if !lFolder .and. (cGetCurPd <> jah->jah_curso .or. cGetVigent <> jah->jah_codigo)
						Ac501Limp()
						cGetCurPd := jah->jah_curso
						cGetDesPd := posicione("jaf",1,xfilial("JAF")+jah->jah_curso,"jaf_desc")
						cGetVersao:= jah->jah_versao
						If lPerLetJGL
							cGetPerLet:= JBE->JBE_PERLET
						EndIf
						cGetVigent:= jah->jah_codigo
						cGetVig   := jah->jah_desc
						cGetTurno := jah->jah_turno
						cGetDesTu := tabela("F5",cGetTurno,.f.)
						cGetUnid  := jah->jah_unidad
						cGetDUn   := posicione("ja3",1,xfilial("JA3")+jah->jah_unidad,"ja3_desloc")
						m->jgl_curso := cGetCurPd
					endif			
				endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua a Montagem automatica dos filtros relativos ao      ³
				//³Aluno selecionado no caso do mesmo já possuir Matricula no ³
				//³Curso Vigente.                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if oGetCurPd:lModified .or. oGetNumra:lModified .or. oGetVigent:lModified					
					AcMontDisc(nOpc,.t.)
				endif
				//Inicia processo de atualização do aCols de Disciplinas
				(cAlias4)->( dbgotop() )
				while (cAlias4)->( !eof() )
					For nCont := 1 To len(aGetTmp[oFolder:noption]:aCols)
						if alltrim((cAlias4)->jgm_coddis) == alltrim(aGetTmp[oFolder:noption]:aCols[nCont,9])
							cQuery3 := " select  jch.jch_qtd "
							cQuery3 += "    from "+retsqlname("jch")+" jch "
							cQuery3 += "   where jch.jch_filial='"+xfilial("JCH")+"' "
							cQuery3 += "     and jch.d_e_l_e_t_=' ' "
							cQuery3 += "     and jch.jch_codcur='"+(cAlias4)->jgl_codcur+"' "
							cQuery3 += "     and jch.jch_perlet='"+(cAlias4)->jgm_perlet+"' "
							cQuery3 += "     and jch.jch_habili='"+(cAlias4)->jgm_habili+"' "
							cQuery3 += "     and jch.jch_discip='"+(cAlias4)->jgm_coddis+"' "
							cQuery3 += "     and jch.jch_numra ='"+(cAlias4)->jgl_numra+"' "
							cQuery3 := ChangeQuery(cQuery3)
							if Select(cAlias3) > 0
								(cAlias3)->( dbCloseArea() )
							endif
							dbUseArea( .T., "TopConn", TCGenQry(,,cQuery3), cAlias3, .f., .f. )
							//Atualizando Array com Disciplinas
							if empty(aGetTmp[oFolder:noption]:aCols[nCont,13]) .and. !empty(cGetVigent)
								aGetTmp[oFolder:noption]:aCols[nCont,11] := (cAlias4)->jgm_sitdis
								aGetTmp[oFolder:noption]:aCols[nCont,13] := (cAlias4)->jgm_situac
								aGetTmp[oFolder:noption]:aCols[nCont,14] := (cAlias3)->jch_qtd
								aGetTmp[oFolder:noption]:aCols[nCont,15] := (cAlias4)->jgm_medfim
								aGetTmp[oFolder:noption]:aCols[nCont,16] := (cAlias4)->jgm_medcon
								cDescSit := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = aGetTmp[oFolder:noption]:aCols[nCont,13]} )][3] )
								oGetAv:aCols[nCont,nAval+5] := Upper(substr(cDescSit,1,1))+lower(subs(cDescSit,2))
							endif
							(cAlias3)->( dbCloseArea() )
						endif
					Next nCont
					(cAlias4)->( dbskip() )
				end
				(cAlias4)->( dbCloseArea() )
			else
				Ac501Limp() 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua a Montagem automatica dos filtros relativos ao      ³
				//³Aluno selecionado no caso do mesmo já possuir Matricula no ³
				//³Curso Vigente.                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if oGetCurPd:lModified .or. oGetNumra:lModified .or. oGetVigent:lModified					
					AcMontDisc(nOpc,.t.)
				endif

			endif
		(cAlias2)->( dbCloseArea() )	
		endif
	endif	                           
	oGetAv:oBrowse:Refresh()
	aGetTmp[oFolder:noption]:oBrowse:SetFocus()
	aGetTmp[oFolder:noption]:oBrowse:Refresh()
	CursorArrow()
	(cAlias)->( dbCloseArea() )	
	dbselectarea("jbe")
	dbselectarea("ja2")
	dbselectarea("jah")
endif

return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501VerJbsºAutor  ³Denis D. Almeida    º Data ³  04/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existem lançamentos de Notas anteriores para o  º±±
±±º          ³Aluno trazendo setado automaticamente na tela para posteriorº±±
±±º          ³cadastro													  º±±			
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501VerJbs(cNumra,cCodCur,cPerlet,cHabilit,cTurma,cDisciplina,cAvaliac2,lConceito)

local nNota   	:= 0
local nCont   	:= 0 
local lVaga
local aTurmas 	:= {} 
local lNota   	:= .f.
local aArea   	:= GetArea()
local cSituacao := ""
local nMedFim   := 0 
Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local cNConcei  := ""
Local CMedCon	:= ""
Local lNConcei	:= .F.
Local cQuery    := ""

DEFAULT lConceito := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existem Notas para as Disciplinas / Avaliações³
//³informadas.                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If !lConceito
	cAvaliac2 := Padr(StrTran(cAvaliac2,"trb_nota",""),tamsx3("jbq_codava")[1])
Else
	cAvaliac2 := Padr(StrTran(cAvaliac2,"trb_concei",""),tamsx3("jbq_codava")[1])
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona apenas as turmas com vaga no curso e periodo informados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
jbo->( dbseek( xfilial("JBO")+cCodCur+cPerLet+cHabilit ) )
while jbo->( !eof() .and. jbo_filial+jbo_codcur+jbo_perlet+jbo_habili == xfilial("JBO")+cCodCur+cPerLet+cHabilit )
	if jbo->( AcaVerJBO( jbo_codcur, jbo_perlet, jbo_habili, jbo_turma, 4 ) )
		AAdd( aTurmas, jbo->jbo_turma )
	endif
	jbo->( dbskip() )
end
// Tem vaga em pelo menos uma turma
lVaga := ( Len(aTurmas) > 0 )
if lVaga
	For nCont := 1 to len(aTurmas)
		cTurma := aTurmas[nCont]
		Exit
	Next nCont
endif 

//Procurando por Media e situacao na tabela JGN - Avaliaçoes da Digitação de Historico
jgn->( dbsetorder(3) )
if jgn->( dbseek( xfilial("JGN")+cGetNumero+cCodCur+cPerlet+cHabilit+cDisciplina+cAvaliac2 ) )
	if valtype(aGetTmp[val(cPerlet)]) != "U"
		nPosD := Ascan(aGetTmp[val(cPerlet)]:aCols, {|x| alltrim(x[9]) == alltrim(cDisciplina) } )
		if nPosD > 0
			nNota 	  := jgn->jgn_nota
			cNConcei  := jgn->jgn_concei
			cSituacao := aGetTmp[val(cPerlet)]:aCols[nPosD,13]
			if !empty(cSituacao)
				cSituacao := AllTrim( aSx3Box[ Ascan( aSx3Box , { |aBox| aBox[2] = cSituacao } )][3] )
			endif
			nMedFim	  := aGetTmp[val(cPerlet)]:aCols[nPosD,15]
			cMedCon	  := aGetTmp[val(cPerlet)]:aCols[nPosD,16]
			lNota 	  := .t.
			lNConcei  := .T.
		endif
	endif
	if empty(cSituacao)
		nNota 	  := jgn->jgn_nota
		cNConcei  := jgn->jgn_concei
		cSituacao := posicione("jc7",1,xfilial("JC7")+cNumra+cCodCur+cPerlet+cHabilit+cTurma+cDisciplina,"jc7_situac")
		cSituacao := AllTrim( aSx3Box[ Ascan( aSx3Box , { |aBox| aBox[2] = cSituacao } )][3] )
		nMedFim   := posicione("jc7",1,xfilial("JC7")+cNumra+cCodCur+cPerlet+cHabilit+cTurma+cDisciplina,"jc7_medfim")
		cMedCon   := posicione("jc7",1,xfilial("JC7")+cNumra+cCodCur+cPerlet+cHabilit+cTurma+cDisciplina,"jc7_medcon")
		lNota 	  := .t.
		lNConcei  := .T.
	endif
endif

if empty(nNota)
	jbs->( dbsetorder(2) )
	if jbs->( dbseek( xfilial("JBS")+cNumra+cCodCur+cPerlet+cHabilit+cTurma+cDisciplina+cAvaliac2 ) )
		nNota 	  := jbs->jbs_nota
		cNConcei  := jbs->jbs_concei
		cSituacao := posicione("jc7",1,xfilial("JC7")+cNumra+cCodCur+cPerlet+cHabilit+cTurma+cDisciplina,"jc7_situac")
		cSituacao := AllTrim( aSx3Box[ Ascan( aSx3Box , { |aBox| aBox[2] = cSituacao } )][3] )
		nMedFim   := posicione("jc7",1,xfilial("JC7")+cNumra+cCodCur+cPerlet+cHabilit+cTurma+cDisciplina,"jc7_medfim")
		cMedCon   := posicione("jc7",1,xfilial("JC7")+cNumra+cCodCur+cPerlet+cHabilit+cTurma+cDisciplina,"jc7_medcon")
		lNota 	  := .t.
		lNConcei  := .T.
		
	Else                          

		cQuery := " SELECT JGM_MEDFIM, JGM_MEDCON, JGM_SITUAC FROM "
		cQuery += RetSqlName("JGM") 
		cQuery += " WHERE JGM_FILIAL = '" + xFilial("JGM") + "' "
		cQuery += " AND JGM_NUM = '" +cGetNumero + "' "
		cQuery += " AND JGM_PERLET = '" + cPerlet + "' "	
		cQuery += " AND JGM_HABILI = '" + cHabilit + "' "		
		cQuery += " AND JGM_CODDIS = '" + cDisciplina+ "' "		
		cQuery += " AND D_E_L_E_T_ = ' ' "		
	    cQuery := changeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSIT", .F., .T.)

		If QRYSIT->( !Eof() )			
			if !empty(QRYSIT->JGM_SITUAC)
				cSituacao := AllTrim( aSx3Box[ Ascan( aSx3Box , { |aBox| aBox[2] = QRYSIT->JGM_SITUAC } )][3] )
				nMedFim   := QRYSIT->JGM_MEDFIM
				cMedCon   := QRYSIT->JGM_MEDCON   
				lNota 	  := .t.
	   			lNConcei  := .T.				
			endif
		EndIf 
		QRYSIT->( DBCloseArea() )
	endif
endif
RestArea(aArea)

return { nNota, lNota, nMedFim, cSituacao, lNConcei, cNConcei, cMedCon } 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC501GravaºAutor  ³Denis D. Almeida    º Data ³  04/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a atualização dos dados jogando as informações exis- º±±
±±º          ³tentes na jgm jgl para jbe jc7 e tabelas relacionadas       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     
Function AC501Grava(cAliasjgl, nReg, nOpc, lProcessa)

local lRet 		:= .t.
local lSubtjbe  := jbe->( fieldpos( "jbe_subtur" ) ) > 0
local lSubtjbl  := jbe->( fieldpos( "jbl_subtur" ) ) > 0
local lSubtjbr  := jbe->( fieldpos( "jbr_subtur" ) ) > 0
local ljbeOk    := .f.
local lTPParc	:= jah->( fieldpos("jah_tpparc") ) > 0
local nCont     := 0
local nCposJGM  := jgm->( fcount() )
local nInd      := 0
local nSaveSX8  := GetSX8Len()
local nExc      := 0
local lAtuDados := .f.
local nCpo      := 0
local nPosCpo   := 0
local nAval     := 0
local nCnt      := 0
local lNotJbq   := .f.
local dData1 	:= jar->jar_data1
local dData2 	:= jar->jar_data2
local cAlias    := GetNextAlias()
local cQuery    := ""        
local i			:= 0     
local nItem     := 0
local aPerlAt   := {} //Semestre que relamente sofreu alterações na JGM alterações
local cAlias2   := GetNextAlias()
local cQuery2   := ""
local cPath     := __RelDir
local cNomeArq  := "Ac501Log"
local cExtArq   := ".##R"
Local lPerLetJGL:= JGL->(FieldPos("JGL_PERLET")) > 0
Local nQtdPer   := 0
Local lNaoCic   := .F.
Local lRaNew	:= .F.

private aHeader := {}
private aCols   := {}

default lProcessa := .f.

jgm->( dbsetorder(1) )
jgm->( dbseek( xfilial("JGM")+jgl->jgl_num ) )
ProcRegua( RecCount() )

if nOpc == 7 //Processar 
	if jgl->jgl_status == "2"  
		Aviso(STR0016,STR0017,{"OK"}) //### //### //"Aviso"###"Digitação de Histórico já Processada, não será possivel efetuar alterações."
		return lRet
	endif
	cArquivo := cPath+cNomeArq+cExtArq
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetuando processamento das informações Através do botão³
	//³Processar.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa( { || A501Proces(jgl->jgl_num,jgl->jgl_codcur,jgl->jgl_curso,jgl->jgl_numra,jgl->jgl_versao,jgl->jgl_sitfim,nOpc) } ,STR0048) // // //"Gerando Grade Curricular do Aluno..."
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra o arquivo de Log.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If File( cArquivo )
		If MsgYesNo(STR0049) // // //"Visualiza o Arquivo de Log ?"
			OurSpool(cNomeArq)
		EndIf
	EndIf
	return lRet
endif

if nOpc == 2 // na visualizacao retorna
	return .t.
endif 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inciando Transação na Base de Dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lProcessa
	Begin Transaction
	//Pegando os Semestres que realmente não existem para Alunos que já tenham Matricula - JBE 
	cQuery2 := " select  distinct
	cQuery2 += " 	jar.jar_codcur,
	cQuery2 += " 	jar.jar_perlet,
	cQuery2 += " 	jar.jar_habili
	cQuery2 += "    from "+retsqlname("jar")+" jar
	cQuery2 += "   where jar.jar_filial='"+xfilial("JAR")+"'
	cQuery2 += "     and jar.jar_codcur='"+cGetVigent+"'
	cQuery2 += "     and jar.jar_perlet not in
	cQuery2 += " 	( select  jbe.jbe_perlet
	cQuery2 += " 	    from "+retsqlname("jbe")+" jbe
	cQuery2 += " 	   where jbe.jbe_filial='"+xfilial("JBE")+"'
	cQuery2 += " 	     and jbe.jbe_numra='"+cGetNumra+"'
	cQuery2 += " 	     and jbe.jbe_codcur='"+cGetVigent+"'
	cQuery2 += " 	     and jbe.d_e_l_e_t_=' ' )
	cQuery2 := ChangeQuery(cQuery2)
	if Select(cAlias2) > 0
		(cAlias2)->( dbCloseArea() )
	endif
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery2), cAlias2, .f., .f. )
	
	(cAlias2)->( dbgotop() )
	while (cAlias2)->( !eof() )
		aAdd( aPerlAt, { (cAlias2)->jar_perlet } )
		(cAlias2)->( dbskip() )
	end
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravação de Cabeçalho relativo a Digitação de Historico³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc != 5
		jgl->( dbsetorder(1) )
		if jgl->( dbseek( xfilial("JGL")+cGetNumero ) )
			reclock("jgl", .f.)
		Else
			reclock("jgl", .t.)
		EndIf
		jgl->jgl_filial := xfilial("JGL")
		jgl->jgl_status := "1" // pendente
		jgl->jgl_num    := cGetNumero
		jgl->jgl_numra  := cGetNumra
		jgl->jgl_codcur	:= cGetVigent
		jgl->jgl_curso	:= cGetCurPd
		jgl->jgl_versao	:= cGetVersao
		If lPerLetJGL
			JGL->JGL_PERLET := cGetPerLet
		EndIf
		jgl->jgl_dcurso	:= posicione("jaf",1,xfilial("JAF")+cGetCurPd,"jaf_desc")
		jgl->jgl_unidad	:= posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_unidad")
		jgl->jgl_turno	:= posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_turno")
		jgl->jgl_area	:= posicione("jaf",1,xfilial("JAF")+cGetCurPd,"jaf_area")
		jgl->jgl_regime	:= posicione("jaf",1,xfilial("JAF")+cGetCurPd,"jaf_regime")
		jgl->jgl_criava := posicione("jar",1,xfilial("JAr")+cGetVigent,"jar_criava")
		jgl->jgl_sitfim	:= cComSitFn
		jgl->( msunlock() )
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End		
	EndIf
	
	if nOpc == 5 //Exclusão
		jgl->( dbsetorder(1) )
		if jgl->( dbseek( xfilial("JGL")+cGetNumero ) )
			if jgl->jgl_status == "2"
				Aviso(STR0016,STR0050+jgl->jgl_num+STR0051,{"OK"}) //###### //###### //"Aviso"###"Não será possível efetuar a Exclusão da Digitação "###" pois a mesma encontra-se processada."
				return lRet
			endif
		endif
	endif
	
	//Verifico se o curso vigente é não-ciclico.
	If JAH->(FieldPos("JAH_MANCIC")) > 0
		If Posicione("JAH",1,xFilial("JAH")+cGetVigent,"JAH_MANCIC") == "1"
			lNaoCic := .T.
		EndIf
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclusao/alteracao dos itens da digitacao de historico ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nItem := 0
	jgm->( dbsetorder(1) )
	nQtdPer := IIf(!lPerLetJGL .Or. lNaoCic,len(aGetTmp),IIf(!Empty(cUltPer),Val(cUltPer),len(aGetTmp)))

	for i := 1 to nQtdPer 
		If lPerLetJGL
			//Se o periodo não estiver ativo e for diferente do periodo informado, não faz a gravação na JGM.
			If !aGetTmp[i]:lActive .And. (i != IIf(cComSitFn != "5",Val(cUltPer),nQtdPer))   //Formado
				Loop
			EndIf
		EndIf 
		
	
		If JBE->(!dbSeek(xFilial("JBE")+cGetNumra))
	   		lRaNew := .T.
	 	Endif
		aCols  := aClone(aGetTmp[i]:aCols)
		aHeader:= aClone(aGetTmp[i]:aHeader)
		for nInd := 1 to len(aCols)
			//Status do processamento
			IncProc(STR0052+Alltrim(aCols[nInd,9])+STR0053) //### //### //"Processando Disciplina "###" e suas possíveis Avaliações..."
			nItem++
			if jgm->( dbseek( xfilial("JGM")+cGetNumero+StrZero(nItem,2) ) )
				reclock("jgm", .f.)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (nOpc == 5) .or. GDDeleted(nInd)
					jgm->( dbdelete() )
					nExc++
				Else
					lAtuDados := .T.
				EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclui se a linha do aCols nao estiver deletada ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !GDDeleted(nInd)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inclusao de registros e atualizacao de campos chaves ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					reclock("jgm", .t.)
					jgm->jgm_filial := xfilial("JGM")
					jgm->jgm_num    := cGetNumero
					jgm->jgm_item   := StrZero(nItem,2)
					lAtuDados := .T.
				EndIf
			EndIf
			
			If lAtuDados
				For nCpo := 1 To nCposJGM
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava somente se o campo da estrutura existe no aCols³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !AllTrim( Field(nCpo) )== "JGM_ITEM" 
						nPosCpo := GDFieldPos( jgm->(Field(nCpo)) )
						if AllTrim( Field(nCpo) )== "JGM_PERLET" 
							If nPosCpo > 0
								jgm->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
							EndIf
							//Atualiza campo AnoIns somente para os Semestres realmente afetados pelas alterações
							if Ascan( aPerlAt, {|x| x[1] == aCols[nInd][nPosCpo] } ) > 0
								jgm->jgm_anoins := aCols[nInd][5]
							endif
						endif
						If lPerLetJGL .And. !lNaoCic
							If !AllTrim( Field(nCpo) ) $ "JGM_ANOINS/JGM_PERLET"						
								If nPosCpo > 0
									If lRaNew .And. i == nQtdPer .And. AllTrim(Field(nCpo)) == "JGM_SITDIS"
										If cComSitFn == "4"				//Trancado
											JGM->(FieldPut(nCpo,"004"))
										ElseIf cComSitFn == "5"			//Formado
											jgm->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
										ElseIf cComSitFn $ "6789AB"		//Cancelado, Desistencia, Obito, Debitos Fin., Integralizado e Evadido
									    	JGM->(FieldPut(nCpo,"009")) //Cancelado
									    EndIf
									ElseIf lRaNew .And. i == nQtdPer .And. AllTrim(Field(nCpo)) == "JGM_SITUAC"
										If cComSitFn == "4"				//Trancado
											JGM->(FieldPut(nCpo,"7"))
										ElseIf cComSitFn == "5"			//Formado
											JGM->(FieldPut(nCpo,"2"))	//Aprovado
										ElseIf cComSitFn $ "6789AB"		//Cancelado, Desistencia, Obito, Debitos Fin., Integralizado e Evadido
									    	JGM->(FieldPut(nCpo,"9")) 	//Cancelado
									    EndIf
									Else
										jgm->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
									EndIf
								EndIf
							EndIf
						ElseIf lPerLetJGL .And. lNaoCic
							If !AllTrim( Field(nCpo) ) $ "JGM_ANOINS/JGM_PERLET"						
								If nPosCpo > 0
									If lRaNew .And. i == Val(cUltPer) .And. AllTrim(Field(nCpo)) == "JGM_SITDIS"
										If cComSitFn == "4"				//Trancado
											JGM->(FieldPut(nCpo,"004"))
										ElseIf cComSitFn == "5"			//Formado
											jgm->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
										ElseIf cComSitFn $ "6789AB"		//Cancelado, Desistencia, Obito, Debitos Fin., Integralizado e Evadido
									    	JGM->(FieldPut(nCpo,"009")) //Cancelado
									    EndIf
									ElseIf lRaNew .And. (i == IIf(JGL->JGL_SITFIM != "5",Val(cUltPer),nQtdPer)) .And. AllTrim(Field(nCpo)) == "JGM_SITUAC"
										If cComSitFn == "4"				//Trancado
											JGM->(FieldPut(nCpo,"7"))   //Trancado
										ElseIf cComSitFn == "5"			//Formado
											JGM->(FieldPut(nCpo,"2"))	//Aprovado
										ElseIf cComSitFn $ "6789AB"		//Cancelado, Desistencia, Obito, Debitos Fin., Integralizado e Evadido
									    	JGM->(FieldPut(nCpo,"9")) 	//Cancelado
									    EndIf
									Else
										jgm->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
									EndIf
								EndIf
							EndIf
						ElseIf !lPerLetJGL
							If !AllTrim( Field(nCpo) ) $ "JGM_ANOINS/JGM_PERLET"						
								If nPosCpo > 0
									jgm->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
								EndIf
							EndIf			
						EndIf
					Endif
				Next nCpo
				lAtuDados := .F.  
				jgm->( msunlock() )
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua Gravação de Avaliações conforme parametros informados³
			//³na tela de Digitação de Historico.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if Ascan( ArrayAval, {|x| x[1]+x[2]+x[3]+x[4] == jgl->jgl_codcur+aCols[nInd,2]+aCols[nInd,7]+aCols[nInd,9] } ) == 0
				A501GrvAva( jgl->jgl_codcur,aCols[nInd,2],aCols[nInd,7],aCols[nInd,9] )
			endif
		Next nInd
	next i
	//Exclusao
	If nOpc == 5
		jgl->( dbsetorder(1) )
		If jgl->( dbseek( xfilial("JGL")+cGetNumero ) )
			reclock("jgl",.f.)
			jgl->( dbdelete() )
			jgl->( msunlock() )
		EndIf
	EndIf
	End Transaction
	ArrayAval := {}
endif

return lRet       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501GrvAvaºAutor  ³Denis D. Almeida    º Data ³  05/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetiva gravação de Avaliações relacionadas aos filtros     º±±
±±º          ³para o Curso Vigente / Aluno indicados                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Getao Educacional                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501GrvAva(cCodCur,cPerlet,cHabili,cDisciplina)

local nItem 	 := 0
local cAvaliacao := ""
local nPosAval   := 0
local aArea      := GetArea()
local lRet       := .t.     
local i			 := 0  
local nNota 	 := 0
local cPerljgn   := ""
local cCodDisc   := "" 
local cQuery     := ""
local cAlias1    := GetNextAlias() 
local cNotCon	 := "" 
local lConceito  := .F.

A501Concei(@lConceito,cPerlet)

//Apagando Avaliações                            
if nOpc1 == 5
	jgn->( dbsetorder(1) )
	if jgn->( dbseek( xfilial("JGN")+jgl->jgl_num ) )
		while jgn->( !eof() .and. jgn_filial+jgn_num == xfilial("JGN")+jgl->jgl_num )
			IncProc(STR0054+alltrim(jgn->jgn_descav)+STR0055+alltrim(jgn->jgn_coddis)) //### //### //"Processando Exclusão da Avaliação "###" para a Disciplina "
			reclock("jgn", .f.)
			jgn->( dbdelete() )
			jgn->( MsUnlock() )
			jgn->( dbskip() )
		end
	endif
	return lRet
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Avaliações alteradas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
cQuery := " select max(jgn.jgn_item) maxitem from "+retsqlname("jgn")+" jgn where jgn.jgn_filial='"+xfilial("JGN")+"' and jgn.d_e_l_e_t_=' ' and jgn.jgn_num='"+jgl->jgl_num+"' "
cQuery := ChangeQuery(cQuery)
if Select(cAlias1) > 0
	(cAlias1)->( dbCloseArea() )
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .f., .f. )
(cAlias1)->( dbgotop() )
if (cAlias1)->( !eof() )
	nItem := val( (cAlias1)->maxitem )
endif
//ordem de perlet
if len(aAvalInc) > 0
	aAvalInc := Asort(aAvalInc,,, { |x,y| x[2]  < y[2] } )
endif

jbq->( dbsetorder(1) )
jas->( dbsetorder(2) )
for i := 1 to len(oGetAv:aCols)
	if Ascan(aAvalInc, {|x| x[2] == oGetAv:aCols[i,1] } ) == 0
		If jbq->( dbseek( xfilial("JBQ")+cCodCur+oGetAv:aCols[i,1]+cHabili ) ) .And. cHabili == A501RetHabi(JGL->JGL_NUM,oGetAv:aCols[i,1])
			while jbq->( !eof() .and. jbq_filial+jbq_codcur+jbq_perlet+jbq_habili == xfilial("JBQ")+cCodCur+oGetAv:aCols[i,1]+cHabili )
				If !lConceito
					nPosAval := aScan(oGetAv:aHeader, { |x| alltrim(x[2]) == alltrim("trb_nota"+jbq->jbq_codava) })
				Else
					nPosAval := aScan(oGetAv:aHeader, { |x| alltrim(x[2]) == alltrim("trb_concei"+jbq->jbq_codava) })
				EndIf					
				if nPosAval > 0
					If !lConceito
						nNota 	   := oGetAv:aCols[i,nPosAval]
						cNotCon    := A501NotCon(nNota,cCodCur,cPerlet,cHabili)
					Else
						nNota 	   := A501ConNot(oGetAv:aCols[i,nPosAval])
						cNotCon    := oGetAv:aCols[i,nPosAval]					
					EndIf
					cPerljgn   := jbq->jbq_perlet
					cCodDisc   := oGetAv:aCols[i,2]
				else
					nNota 	   := 0
					cNotCon	   := ""
					cPerljgn   := jbq->jbq_perlet
					cCodDisc   := oGetAv:aCols[i,2]
				endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se realmente a Disciplina encontra-se disponivel no³
				//³semestre referenciado.                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if jas->( dbseek( xfilial("JAS")+jbq->jbq_codcur+cPerljgn+jbq->jbq_habili+cCodDisc ) ) .and. !Empty(oGetAv:aCols[i,6])
					if Ascan( ArrayAval, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+alltrim(str(x[6])) == jbq->jbq_codcur+jbq->jbq_perlet+jbq->jbq_habili+cCodDisc+jbq->jbq_codava+alltrim(str(nNota)) } ) == 0
						IncProc(STR0056+alltrim(jbq->jbq_desc)+STR0055+alltrim(cCodDisc)) //### //### //"Processando Avaliação "###" para a Disciplina "
						//Inicia validação de informações relacionadas a tabela jgn
						jgn->( dbsetorder(3) )
						lSeek := jgn->( dbseek(xfilial("JGN")+jgl->jgl_num+jbq->jbq_codcur+jbq->jbq_perlet+jbq->jbq_habili+cCodDisc+jbq->jbq_codava ) )
						if !lSeek
							nItem++
						endif
						//Gravação dos dados
						reclock("jgn", !lSeek)
						jgn->jgn_filial		:= xfilial("JGN")
						if !lSeek
							jgn->jgn_num		:= jgl->jgl_num
							jgn->jgn_item		:= StrZero(nItem,2)
						endif
						jgn->jgn_codava		:= jbq->jbq_codava
						jgn->jgn_descav		:= jbq->jbq_desc
						jgn->jgn_compar		:= "1"
						jgn->jgn_nota		:= nNota
						jgn->jgn_concei		:= Iif(Empty(cNotCon) .And. nNota > 0 ,A501NotCon(nNota,jbq->jbq_codcur,cPerljgn,jbq->jbq_habili),cNotCon)
						jgn->jgn_codcur		:= jbq->jbq_codcur
						jgn->jgn_perlet		:= cPerljgn
						jgn->jgn_habili		:= jbq->jbq_habili
						jgn->jgn_coddis		:= cCodDisc
						jgn->jgn_data1		:= jbq->jbq_data
						jgn->jgn_data2		:= jbq->jbq_data2
						jgn->jgn_peso		:= jbq->jbq_peso
						jgn->jgn_tipo		:= jbq->jbq_tipo
						jgn->jgn_chamad		:= jbq->jbq_chamad
						jgn->jgn_dtapon		:= jbq->jbq_dtapon
						jgn->jgn_exasub		:= jbq->jbq_exasub
						jgn->jgn_ativid		:= jbq->jbq_ativid
						jgn->jgn_consnc		:= jbq->jbq_consnc
						jgn->( MsUnlock() )
						aAdd( ArrayAval, {jgn->jgn_codcur,jgn->jgn_perlet,jgn->jgn_habili,jgn->jgn_coddis,jbq->jbq_codava,jgn->jgn_nota} )
					endif
				else
					exit
				endif
				jbq->( dbskip() )
				loop
			EndDo
		EndIf
	endif
next i

jar->( dbsetorder(1) )
jbq->( dbsetorder(3) )
for i := 1 to len(aAvalInc)
	if jbq->( dbseek( xfilial("JBQ")+aAvalInc[i,1]+aAvalInc[i,2]+aAvalInc[i,3]+aAvalInc[i,7] ) ) .And. aAvalInc[i,3] == A501RetHabi(JGL->JGL_NUM,aAvalInc[i,2])
		if Ascan( ArrayAval, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+alltrim(str(x[6])) == jbq->jbq_codcur+jbq->jbq_perlet+jbq->jbq_habili+aAvalInc[i,5]+jbq->jbq_codava+alltrim(str(aAvalInc[i,6])) } ) == 0
			IncProc(STR0056+alltrim(jbq->jbq_desc)+STR0055+alltrim(aAvalInc[i,5])) //### //### //"Processando Avaliação "###" para a Disciplina "
			nItem++
			//Inicia validação de informações relacionadas a tabela jgn
			jgn->( dbsetorder(3) )
			lSeek := jgn->( dbseek(xfilial("JGN")+jgl->jgl_num+aAvalInc[i,1]+aAvalInc[i,2]+aAvalInc[i,3]+aAvalInc[i,5]+aAvalInc[i,7] ) )
			//Gravação dos dados
			reclock("jgn", !lSeek)
			jgn->jgn_filial		:= xfilial("JGN")
			if !lSeek
				jgn->jgn_num		:= jgl->jgl_num
				jgn->jgn_item		:= StrZero(nItem,2)
			endif
			jgn->jgn_codava		:= jbq->jbq_codava
			jgn->jgn_descav		:= jbq->jbq_desc
			jgn->jgn_compar		:= "1"
			jgn->jgn_nota		:= aAvalInc[i,6]
			jgn->jgn_concei		:= Iif(Empty(cNotCon),A501NotCon(Iif(!Empty(nNota),nNota,aAvalInc[i,6]),jbq->jbq_codcur,JBQ->JBQ_PERLET,jbq->jbq_habili),cNotCon)
			jgn->jgn_codcur		:= jbq->jbq_codcur
			jgn->jgn_perlet		:= aAvalInc[i,2]
			jgn->jgn_habili		:= jbq->jbq_habili
			jgn->jgn_coddis		:= aAvalInc[i,5]
			jgn->jgn_data1		:= jbq->jbq_data
			jgn->jgn_data2		:= jbq->jbq_data2
			jgn->jgn_peso		:= jbq->jbq_peso
			jgn->jgn_tipo		:= jbq->jbq_tipo
			jgn->jgn_chamad		:= jbq->jbq_chamad
			jgn->jgn_dtapon		:= jbq->jbq_dtapon
			jgn->jgn_exasub		:= jbq->jbq_exasub
			jgn->jgn_ativid		:= jbq->jbq_ativid
			jgn->jgn_consnc		:= jbq->jbq_consnc
			jgn->( MsUnlock() )
			aAdd( ArrayAval, {jgn->jgn_codcur,jgn->jgn_perlet,jgn->jgn_habili,jgn->jgn_coddis,jbq->jbq_codava,jgn->jgn_nota} )
		endif
	else
		If jar->( dbseek( xfilial("JAR")+aAvalInc[i,1]+aAvalInc[i,2]+aAvalInc[i,3] ) )  .And. aAvalInc[i,3] == A501RetHabi(JGL->JGL_NUM,aAvalInc[i,2])
			dData1 := jar->jar_data1
			dData2 := jar->jar_data2
			//Somente nos casos onde existam Cursos Vigentes sem Avaliações cadastradas gerando automaticamente uma Ava Nota Unica
			if Ascan( ArrayAval, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+alltrim(str(x[6])) == jbq->jbq_codcur+jbq->jbq_perlet+jbq->jbq_habili+aAvalInc[i,5]+jbq->jbq_codava+alltrim(str(aAvalInc[i,6])) } ) == 0
				IncProc(STR0056+alltrim(jbq->jbq_desc)+STR0055+alltrim(aAvalInc[i,5])) //### //### //"Processando Avaliação "###" para a Disciplina "
				nItem++
				//Inicia validação de informações relacionadas a tabela jgn
				jgn->( dbsetorder(3) )
				lSeek := jgn->( dbseek(xfilial("JGN")+jgl->jgl_num+aAvalInc[i,1]+aAvalInc[i,2]+aAvalInc[i,3]+aAvalInc[i,5]+aAvalInc[i,7] ) )
				//Gravação dos dados
				reclock("jgn", !lSeek)
				jgn->jgn_filial		:= xfilial("JGN")
				if !lSeek
					jgn->jgn_num		:= jgl->jgl_num
					jgn->jgn_item		:= StrZero(nItem,2)
				endif
				jgn->jgn_codava		:= aAvalInc[i,7]
				jgn->jgn_descav		:= aAvalInc[i,8]
				jgn->jgn_compar		:= "1"
				jgn->jgn_nota		:= aAvalInc[i,6]
				jgn->jgn_concei		:= Iif(Empty(cNotCon),A501NotCon(aAvalInc[i,6],aAvalInc[i,1],aAvalInc[i,2],aAvalInc[i,3]),cNotCon)
				jgn->jgn_codcur		:= aAvalInc[i,1]
				jgn->jgn_perlet		:= aAvalInc[i,2]
				jgn->jgn_habili		:= aAvalInc[i,3]
				jgn->jgn_coddis		:= aAvalInc[i,5]
				jgn->jgn_data1		:= DataValida( dData2 - If( dData2 - dData1 > 60, 40, 20 ), .T. )
				jgn->jgn_data2		:= DataValida( dData2 - If( dData2 - dData1 > 60, 30, 10 ), .T. )
				jgn->jgn_peso		:= 1
				jgn->jgn_tipo		:= "4"
				jgn->jgn_chamad		:= "2"
				jgn->jgn_dtapon		:= DataValida( dData2, .t. )
				jgn->jgn_exasub		:= "2"
				jgn->jgn_ativid		:= "2"
				jgn->jgn_consnc		:= "2"
				jgn->( MsUnlock() )
				aAdd( ArrayAval, {jgn->jgn_codcur,jgn->jgn_perlet,jgn->jgn_habili,jgn->jgn_coddis,jbq->jbq_codava,jgn->jgn_nota} )
			endIf
		endif
	endif
next i
(cAlias1)->( dbCloseArea() )
RestArea(aArea)

return lRet    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501EstornºAutor  ³Denis D. Almeida    º Data ³  06/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua Estorno de Operações vinculadas ao Historico Livre   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501Estorn()
local lRet := .t.
Processa( {|| lRet := AProcesEst() }, STR0057 )  // // //"Inicio do Processamento de Estorno..."
return lRet      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501ProcesºAutor  ³Denis D. Almeida    º Data ³  07/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua processamento e gravação das informações relacionadasº±±
±±º          ³a Digitação de Historico focada                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501Proces(cNumero,cCodCur,cCurPdr,cNumra,cVersao,cSitFim,nOpc)

local lRet 		 := .t. 
local cGetNumero := cNumero
local cGetVigent := cCodCur   
local cGetNumra  := cNumra
local nCont      := 0
local nAval      := 0
local lNotJbq    := .f.
local aTurmas    := {}
local lVaga      := .f.
local cTurma     := ""
local ljbeOk     := ""
local lSubtjbe   := jbe->( fieldpos( "jbe_subtur" ) ) > 0
local lSubtjbl   := jbl->( fieldpos( "jbl_subtur" ) ) > 0
local lTPParc	 := jah->( fieldpos( "jah_tpparc") ) > 0
local lSeqjbe    := jbe->( fieldpos( "jbe_seq" ) ) > 0
local cAlias     := GetNextAlias()
local cQuery     := ""       
local cQuery2    := ""
local cQuery3    := ""
local cQuery5    := ""
local cAlias2    := GetNextAlias()
local cAlias3    := GetNextAlias()
local cAlias5    := GetNextAlias()
local lSubtjbr   := jbr->( fieldpos( "jbr_subtur" ) ) > 0
local dData1 	 := jar->jar_data1
local dData2 	 := jar->jar_data2
local cChavejbr  := ""
local aPerlGer   := {}
local cUltPer    := "" 
local lSeekjd7
local cUltPerjgm := ""
local cGrade     := Iif(jaf->( fieldpos( "jaf_tipgrd") ) > 0, posicione("jaf",1,xfilial("JAF")+cCurPdr+cVersao,"jaf_tipgrd"), "1") 
local nMens      := 0
local aInconsist := {} //Relaciona inconsistências existentes durante a geração da rotina para posterior geração de arquivo de Log
local i          := 0
local lLog       := .f.
local lProcessAt := .t.
local nVlCont    := 0
Local lNaoCic	 := .F.
Local lPerLetJGL := JGL->(FieldPos("JGL_PERLET")) > 0
Local cUltPerCic := ""
Local cHabiPer   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia geração de Matricula do Aluno conforme seleção ³
//³de filtros e confirmação de Processamento na interface³
//³de Digitação de Histórico.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

jbo->( dbsetorder(1) )
jar->( dbsetorder(1) )
jbe->( dbsetorder(1) )
ja2->( dbsetorder(1) )
jah->( dbsetorder(1) )
jgl->( dbsetorder(1) )
jgm->( dbsetorder(1) )
jgn->( dbsetorder(3) )
jah->( dbseek( xfilial("JAH")+cGetVigent ) )
jgm->( dbseek( xfilial("JGM")+cGetNumero ) ) 
ProcRegua( RecCount() )

//Verifico se o curso vigente é não-ciclico.
If JAH->(FieldPos("JAH_MANCIC")) > 0
	If Posicione("JAH",1,xFilial("JAH")+cGetVigent,"JAH_MANCIC") == "1"
		lNaoCic := .T.
	EndIf
EndIf
If lNaoCic
	If nOpc == 7 .or. nOpc == 8    //Processar
		Private cAnoLetCic := ""
		Private cPeriodCic := ""
	EndIf
EndIf
//Pegando todos os Semestres envolvidos
cQuery5 := " select "
cQuery5 += " 	max(jgm.jgm_perlet) maxjgm "
cQuery5 += "    from "+retsqlname("JGM")+" jgm "
cQuery5 += "   where jgm.jgm_filial='"+xfilial("JGM")+"' "
cQuery5 += "     and jgm.d_e_l_e_t_=' ' "
cQuery5 += "     and jgm.jgm_num = '"+cGetNumero+"' "
cQuery5 := ChangeQuery(cQuery5)
if Select(cAlias5) > 0
	(cAlias5)->( dbCloseArea() )
	dbselectarea("JGM")
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery5), cAlias5, .f., .f. )
(cAlias5)->( dbgotop() )
if (cAlias5)->( !eof() )
	cUltPerjgm := (cAlias5)->maxjgm           
endif

//Curso Não-Ciclico
If lNaoCic
	cQuery3 := " select jbe.JBE_ANOLET, jbe.JBE_PERIOD,jbe.JBE_HABILI,jbe.JBE_PERLET "
	cQuery3 += "   from "+RetSqlName("JBE")+" jbe "
	cQuery3 += "  where jbe_filial = '"+xFilial("JBE")+"' "
	cQuery3 += "    and jbe_codcur = '"+cGetVigent+"' "
	cQuery3 += "    and jbe_numra  = '"+cGetNumra+"' "
	cQuery3 += "    and jbe_ativo  = '1'"
	cQuery3 += "    and jbe_situac = '2'"
	cQuery3 += "    and d_e_l_e_t_ = ' ' "
	cQuery3 := ChangeQuery(cQuery3)
	If Select(cAlias3) > 0
		(cAlias3)->(dbCloseArea())
		dbSelectArea("JBE")
	endif
	dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery3),cAlias3,.F.,.F.)
	If (cAlias3)->(!Eof())
		cAnoLetCic := (cAlias3)->JBE_ANOLET
		cPeriodCic := (cAlias3)->JBE_PERIOD
		cGetHab    := (cAlias3)->JBE_HABILI
		cUltPer	   := (cAlias3)->JBE_PERLET
	Else
		If lPerLetJGL
			dbSelectArea("JGM")
			dbSetOrder(1)
			If JGM->(dbSeek(xFilial("JGM")+cNumero))
            	While JGM->(!Eof()) .And. JGM->JGM_FILIAL+JGM->JGM_NUM == xFilial("JGN")+cNumero
					If JGM->JGM_PERLET == JGL->JGL_PERLET
						cAnoLetCic := JGM->JGM_ANOLET
						cPeriodCic := JGM->JGM_PERIOD
						cGetHab    := JGM->JGM_HABILI
						cUltPerCic := JGM->JGM_PERLET
						Exit
					EndIf
					JGM->(dbSkip())
                EndDo
 			EndIf
		EndIf
	EndIf
	(cAlias3)->(dbCloseArea())
Else
	cQuery3 := " select jbe.jbe_ativo, jbe.jbe_situac, max(jbe.jbe_perlet) maxperl "
	cQuery3 += "    from "+retsqlname("JBE")+" jbe "
	cQuery3 += "   where jbe.jbe_filial='"+xfilial("JBE")+"' "
	cQuery3 += "     and jbe.d_e_l_e_t_=' ' "
	cQuery3 += "     and jbe.jbe_numra='"+cGetNumra+"' "
	cQuery3 += "     and jbe.jbe_codcur='"+cGetVigent+"' "
	cQuery3 += "   group by jbe.jbe_ativo, jbe.jbe_situac "
	cQuery3 := ChangeQuery(cQuery3)
	if Select(cAlias3) > 0
		(cAlias3)->( dbCloseArea() )
		dbselectarea("JBE")
	endif
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery3), cAlias3, .f., .f. )
	(cAlias3)->( dbgotop() )
	if (cAlias3)->( !eof() )
		cUltPer := (cAlias3)->maxperl
	endif
EndIf

//Pegando todos os Semestres envolvidos
cQuery := " select  distinct "
cQuery += " 	jgm.jgm_perlet, "
cQuery += " 	jgm.jgm_anolet, "
cQuery += " 	jgm.jgm_period "
cQuery += "    from "+retsqlname("JGM")+" jgm "
cQuery += "   where jgm.jgm_filial='"+xfilial("JGM")+"' "
cQuery += "     and jgm.d_e_l_e_t_=' ' "
cQuery += "     and jgm.jgm_num = '"+cGetNumero+"' "
cQuery := ChangeQuery(cQuery)
if Select(cAlias) > 0
	(cAlias)->( dbCloseArea() )
	dbselectarea("JGM")
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .f., .f. )

cQuery2 := " select  distinct
cQuery2 += " 	jar.jar_codcur,
cQuery2 += " 	jar.jar_perlet,
cQuery2 += " 	jar.jar_habili
cQuery2 += "    from "+retsqlname("JAR")+" jar
cQuery2 += "   where jar.jar_filial='"+xfilial("JAR")+"'
cQuery2 += "     and jar.jar_codcur='"+cGetVigent+"'
cQuery2 += "     and jar.jar_perlet not in
cQuery2 += " 	( select  jbe.jbe_perlet
cQuery2 += " 	    from "+retsqlname("JBE")+" jbe
cQuery2 += " 	   where jbe.jbe_filial='"+xfilial("JBE")+"'
cQuery2 += " 	     and jbe.jbe_numra='"+cGetNumra+"'
cQuery2 += " 	     and jbe.jbe_codcur='"+cGetVigent+"'
cQuery2 += " 	     and jbe.d_e_l_e_t_=' ' )
cQuery2 := ChangeQuery(cQuery2)
if Select(cAlias2) > 0
	(cAlias2)->( dbCloseArea() )
	dbselectarea("JBE")
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery2), cAlias2, .f., .f. )

(cAlias2)->( dbgotop() )
while (cAlias2)->( !eof() )
	aAdd( aPerlGer, { (cAlias2)->jar_perlet } )
	(cAlias2)->( dbskip() )
end

jbe->( dbsetorder(1) )
(cAlias)->( dbgotop() )
while (cAlias)->( !eof() )	
	//Nos casos onde o semestre disponivel na tabela jgm não foi ou esta sendo cursado pelo Aluno
	if Ascan( aPerlGer, {|x| x[1] == (cAlias)->jgm_perlet } ) > 0
		nVlCont++  
		If !lNaoCic
			if !empty(cUltPer)
				if cUltPer < (cAlias)->jgm_perlet				
					(cAlias)->( dbskip() )
					loop				
				endif            
			endif		
		Else
			//Quando for curso não-ciclico, verifico pelo ano + período.
			if !empty(cAnoLetCic) .And. !empty(cPeriodCic)
				if cAnoLetCic+cPeriodCic < (cAlias)->jgm_anolet+(cAlias)->jgm_period
					(cAlias)->( dbskip() )
					loop				
				endif            
			endif		
		EndIf
		IncProc(STR0058+alltrim(cGetNumra)) // // //"Processando - Aluno "
		//Pegando Avaliações
		jbq->( dbsetorder(1) )
		if jbq->( dbseek( xfilial("JBQ")+cGetVigent+(cAlias)->jgm_perlet ) )
			while jbq->jbq_filial+jbq->jbq_codcur+jbq->jbq_perlet == xfilial("JBQ")+cGetVigent+(cAlias)->jgm_perlet
				nAval++
				jbq->( dbskip() )
			enddo
		else
			if !empty(cGetVigent)
				nAval++
				lNotJbq := .t.
			endif
		endif
		//Posiciona na JGM para pegar a habilitação do peírodo processado
		If lPerLetJGL
			dbSelectArea("JGM")
			dbSetOrder(1)
			If JGM->(dbSeek(xFilial("JGM")+cNumero))
            	While JGM->(!Eof()) .And. JGM->JGM_FILIAL+JGM->JGM_NUM == xFilial("JGM")+cNumero
					If JGM->JGM_PERLET == (cAlias)->JGM_PERLET
						cHabiPer := JGM->JGM_HABILI
						Exit
					EndIf
					JGM->(dbSkip())
                EndDo
 			EndIf
		EndIf
		//Buscando registros na tabela de Semestes
		If !lPerLetJGL
			jar->( dbseek( xfilial("JAR")+cGetVigent+(cAlias)->jgm_perlet ) )
		Else
			jar->( dbseek( xfilial("JAR")+cGetVigent+(cAlias)->jgm_perlet+cHabiPer ) )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona apenas as turmas com vaga no curso e periodo informados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jbo->( dbseek( xfilial("JBO")+cGetVigent+(cAlias)->jgm_perlet+jar->jar_habili ) )
		while jbo->( !eof() .and. jbo_filial+jbo_codcur+jbo_perlet+jbo_habili == xfilial("JBO")+cGetVigent+(cAlias)->jgm_perlet+jar->jar_habili )
			//if jbo->( AcaVerJBO( jbo_codcur, jbo_perlet, jbo_habili, jbo_turma, 4 ) )
				AAdd( aTurmas, jbo->jbo_turma )
			//endif
			jbo->( dbskip() )
		end
		// Tem vaga em pelo menos uma turma
		lVaga := ( Len(aTurmas) > 0 )
		if lVaga
			For nCont := 1 to len(aTurmas)				
				cTurma := aTurmas[nCont]
				Exit
			Next nCont
		endif
		if empty(cTurma)
			aAdd( aInconsist, { DtoC(dDataBase)+STR0059+Time()+STR0060+alltrim(cGetVigent+(cAlias)->jgm_perlet) } )			 //### //### //' - "###' Não existe Turma disponível para o Curso/Semestre "
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicio de Gravação dos dados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jbl->( dbsetorder(1) ) 
		if jbl->( !dbseek( xfilial("JBL")+cGetVigent+(cAlias)->jgm_perlet+jar->jar_habili+cTurma ) )
			aAdd( aInconsist, { DtoC(dDataBase)+STR0059+Time()+STR0061+cGetVigent+STR0062+(cAlias)->jgm_perlet+STR0063+jar->jar_habili+STR0064+alltrim(cTurma)+STR0065 } )			 //############### //############### //' - "###' Não Existe Grade de Aulas para o Curso ["###'] / Perlet ["###'] / Habilitação ["###'] Turma ["###']."
			(cAlias)->( dbskip() )
			loop
		endif
		if !jbe->( dbseek( xfilial("JBE")+cGetVigent+(cAlias)->jgm_perlet+jar->jar_habili+cTurma ) )					
			reclock("jbe", .t.)
			jbe->jbe_filial := xFilial("JBE")
			jbe->jbe_numra  := cGetNumra
			jbe->jbe_codcur := cGetVigent
			jbe->jbe_perlet := (cAlias)->jgm_perlet
			jbe->jbe_habili := jar->jar_habili
			jbe->jbe_turma  := cTurma
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento para SubTurmas													       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lSubtjbe .and. lSubtjbl
				jbe->jbe_subtur := posicione("jbl",1,xfilial("JBL")+cGetVigent+(cAlias)->jgm_perlet+jar->jar_habili+cTurma,"jbl_subtur")
			endif
			jbe->jbe_tipo   := "1" //Periodo Letivo Normal			
            If !lNaoCic
				if !empty(cUltPer)
					if jbe->jbe_perlet != cUltPer             
						JBE->JBE_ATIVO  := "2"		//Nao
						JBE->JBE_SITUAC := "2"		//Matriculado
					else                   
						jbe->jbe_situac := if(posicione("jb5",1,xfilial("JB5")+cGetVigent+(cAlias)->jgm_perlet+jar->jar_habili+"01", "jb5_matpag") == "1" .and. posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_valor") == "1","1","2")	// 1=prematricula; 2=matricula
						jbe->jbe_ativo  := if(jbe->jbe_situac=="1","2","1")   // 1=Sim; 2=Nao
					endif
				else 
					if jbe->jbe_perlet == cUltPerjgm
						jbe->jbe_situac := "2"								
						jbe->jbe_ativo  := iif(!empty(jgl->jgl_sitfim),jgl->jgl_sitfim,if(jbe->jbe_situac=="1","2","1")) //Situacao Final definida no Historico
					else
						jbe->jbe_situac := "2"
						jbe->jbe_ativo  := "2"   // 2=Nao
					endif
				endif
			Else
				if !empty(cUltPer)
					if jbe->jbe_perlet != cUltPer
						JBE->JBE_ATIVO  := "2"		//Nao
						JBE->JBE_SITUAC := "2"		//Matriculado
					else                   
						jbe->jbe_situac := if(posicione("jb5",1,xfilial("JB5")+cGetVigent+(cAlias)->jgm_perlet+jar->jar_habili+"01", "jb5_matpag") == "1" .and. posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_valor") == "1","1","2")	// 1=prematricula; 2=matricula
						jbe->jbe_ativo  := if(jbe->jbe_situac=="1","2","1")   // 1=Sim; 2=Nao
					endif
				else 
					if jbe->jbe_perlet == cUltPerCic
						jbe->jbe_situac := "2"								
						jbe->jbe_ativo  := iif(!empty(jgl->jgl_sitfim),jgl->jgl_sitfim,if(jbe->jbe_situac=="1","2","1")) //Situacao Final definida no Historico
					else
						jbe->jbe_situac := "2"
						jbe->jbe_ativo  := "2"   // 2=Nao
					endif
				endif
			EndIf			
			jbe->jbe_dtmatr := dDataBase
			jbe->jbe_anolet := jar->jar_anolet
			jbe->jbe_period := jar->jar_period
			jbe->jbe_tptran := ""
			jbe->jbe_kitmat := "2" //Pendente
			if lSeqjbe
				jbe->jbe_seq := ACSequence(jbe->jbe_numra,jbe->jbe_codcur,jbe->jbe_perlet,jbe->jbe_turma,jbe->jbe_habili)
			endif
			jbe->( msunlock() )  
			
			If JBE->JBE_ATIVO <> "1"
				If TCCanOpen(RetSqlName("JJ2"))
					JJ2->( dbSetOrder( 1 ) )
		   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
		   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
							RecLock( "JJ2", .F. )	
							JJ2->JJ2_ATIVO  := "2"	
			   				JJ2->( MsUnlock() )
			   			   
			   				JJ2->(dbSkip())
			   			End
				    Endif
				Endif
			Endif      
			 
			if ExistBlock("AC501JBE")
				ExecBlock("AC501JBE",.F.,.F.)
			endif
			ljbeOk := .t.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controla a vaga no JAR³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if nOpc == 7 .and. jbe->jbe_situac == "2"		// 2 - Matriculado
				AcaVerJAR( jbe->jbe_codcur,jbe->jbe_perlet,jbe->jbe_habili,6 )// 6 - Matricula direto
			elseif nOpc == 7 .and. jbe->jbe_situac == "1"	// 1 - Pre-matriculado
				AcaVerJAR( jbe->jbe_codcur,jbe->jbe_perlet,jbe->jbe_habili,1 )// 1 - Reserva de vaga
			endif
			//Atualiza o ja2 do Aluno para manter a consistência
			if ja2->( dbseek( xfilial("JA2")+jbe->jbe_numra ) )
				reclock("ja2", .f.)
				If lTPParc .and. jah->jah_tpparc != "2" // Se o fipo de parcelamento nao for por forma de pagamento
					ja2->ja2_status := "1"  // 1=efetivo
				Else
					ja2->ja2_status := "1"  // 1=efetivo
				EndIf
				ja2->( msunlock() )
			endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os documentos no Arquivo Alunos x Documentos (JC6).      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AcGeraDoc(jbe->jbe_numra, jbe->jbe_codcur)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a reserva na Turma³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if jbe->jbe_ativo == "1" .and. jbe->jbe_situac != "1" //Pré-matricula
				AcaVerJBO(jbe->jbe_codcur, jbe->jbe_perlet, jbe->jbe_habili, jbe->jbe_turma, 3) // 3=Efetiva reserva
			endif
		endif
		//Gravando Grade de Aulas para o Aluno
		jc7->( dbsetorder(1) )
		jco->( dbsetorder(1) )
		jbl->( dbsetorder(1) )
		jgm->( dbsetorder(1) )
		jgm->( dbseek( xfilial("JGM")+cGetNumero ) )
		while jgm->( !eof() .and. jgm_filial+jgm_num == xfilial("JGM")+cGetNumero )
			if jgm->jgm_perlet != (cAlias)->jgm_perlet
				jgm->( dbskip() )								
				loop
			endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valida se o Tipo de Grade é Diaria ou Semanal³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if cGrade == "1" //Semanal
				jbl->( dbSeek( xFilial("JBL")+cGetVigent+jgm->jgm_perlet+jgm->jgm_habili+cTurma+jgm->jgm_coddis ) )
				While jbl->( !eof() .and. jbl_filial+jbl_codcur+jbl_perlet+jbl_habili+jbl_turma+jbl_coddis == xFilial("JBL")+cGetVigent+jgm->jgm_perlet+jgm->jgm_habili+cTurma+jgm->jgm_coddis )
					if jc7->( !dbseek( xfilial("JC7")+cGetNumra+jbe->( jbe_codcur+jbe_perlet+jbe_habili+jbe_turma )+jgm->jgm_coddis+jbl->( jbl_codloc+jbl_codpre+jbl_andar+jbl_codsal+jbl_diasem+jbl_hora1 ) ) )
						IncProc(STR0066+alltrim(jbl->jbl_coddis)) // // //"Criando Grade Curricular - Disciplina "
						reclock("jc7", .t.)
						jc7->jc7_filial := xfilial("JC7")
						jc7->jc7_numra  := jbe->jbe_numra
						jc7->jc7_codcur := jbl->jbl_codcur
						jc7->jc7_perlet := jbl->jbl_perlet
						jc7->jc7_habili := jbl->jbl_habili
						jc7->jc7_turma  := jbe->jbe_turma
						jc7->jc7_discip := jbl->jbl_coddis
						jc7->jc7_sitdis := jgm->jgm_sitdis
						jc7->jc7_diasem := jbl->jbl_diasem
						jc7->jc7_codhor := jbl->jbl_codhor
						jc7->jc7_hora1  := jbl->jbl_hora1
						jc7->jc7_hora2  := jbl->jbl_hora2
						jc7->jc7_codprf := jbl->jbl_matprf
						jc7->jc7_codpr2 := jbl->jbl_matpr2
						jc7->jc7_codpr3 := jbl->jbl_matpr3
						jc7->jc7_codpr4 := jbl->jbl_matpr4
						jc7->jc7_codpr5 := jbl->jbl_matpr5
						jc7->jc7_codpr6 := jbl->jbl_matpr6
						jc7->jc7_codpr7 := jbl->jbl_matpr7
						jc7->jc7_codpr8 := jbl->jbl_matpr8
						jc7->jc7_codloc := jbl->jbl_codloc
						jc7->jc7_codpre := jbl->jbl_codpre
						jc7->jc7_andar  := jbl->jbl_andar
						jc7->jc7_codsal := jbl->jbl_codsal
						jc7->jc7_situac := jgm->jgm_situac
						jc7->jc7_medfim := jgm->jgm_medfim
						jc7->jc7_medcon := jgm->jgm_medcon
						jc7->jc7_codins := ""
						jc7->jc7_anoins := ""
						if jc7->( fieldpos( "jc7_tipcur" ) ) > 0
							jc7->jc7_tipcur := ""
						endif
						if jc7->( fieldpos("jc7_seq") ) > 0
							jc7->jc7_seq	:= jbe->jbe_seq
						endif
						jc7->( msunlock() )
						if ExistBlock("AC501JC7")
							ExecBlock("AC501JC7",.F.,.F.)
						endif 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Efetiva a reserva da Disciplina na sala de Aula.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						AcaVerJCE(jc7->jc7_codcur,jc7->jc7_perlet,jc7->jc7_habili,jc7->jc7_turma,jc7->jc7_discip,jc7->jc7_codloc,jc7->jc7_codpre,jc7->jc7_andar,jc7->jc7_codsal,jc7->jc7_diasem,jc7->jc7_hora1,jc7->jc7_hora2, 3)					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Gravando Faltas nos casos onde existam apontamentos³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						IncProc(STR0067+alltrim(jc7->jc7_discip)) // // //"Processando Faltas para Disciplina "
	     				If JGM->JGM_TOTFAL > 0
		                    A501GrFalt(jc7->jc7_numra,jc7->jc7_codcur,jc7->jc7_perlet,jc7->jc7_habili,jc7->jc7_turma,jc7->jc7_discip,jc7->jc7_codloc,cCurPdr,cGrade)
						EndIf
					endif
					//Efetuando a gravação de Dispensas para o Aluno
					if jc7->jc7_situac == "8" .and. jco->( !dbseek( xfilial("JCO")+jc7->(jc7_numra+jc7_codcur+jc7_perlet+jc7_habili+jc7_discip) ) )
						IncProc(STR0068+alltrim(jc7->jc7_discip)) // // //"Avaliando Dispensas "
						Reclock("JCO", .t.)
						jco->jco_filial := xfilial("JCO")
						jco->jco_numra  := jc7->jc7_numra
						jco->jco_codcur := jc7->jc7_codcur
						jco->jco_perlet := jc7->jc7_perlet
						jco->jco_habili := jc7->jc7_habili
						jco->jco_discip := jc7->jc7_discip
						jco->jco_medfim := jc7->jc7_medfim
						jco->jco_medcon := jc7->jc7_medcon
						jco->jco_codins := jc7->jc7_codins
						jco->jco_anoins := jc7->jc7_anoins
						if jco->( fieldpos( "jco_tipcur" ) ) > 0 .and. jc7->( fieldpos( "jc7_tipcur" ) ) > 0
							jco->jco_tipcur := jc7->jc7_tipcur
						endif
						jco->( MsUnlock() )
						TcSQLExec("commit")
						if ExistBlock("AC501JCO")
							ExecBlock("AC501JCO",.F.,.F.)
						endif
					endif
					jbl->( dbskip() )
				end
			else //Diaria
				jd2->( dbsetorder(5) ) 
				jd2->( dbSeek( xFilial("JD2")+cGetVigent+jgm->jgm_perlet+jgm->jgm_habili+cTurma+jgm->jgm_coddis ) )
				While jd2->( !eof() .and. jd2_filial+jd2_codcur+jd2_perlet+jd2_habili+jd2_turma+jd2_coddis == xFilial("JD2")+cGetVigent+jgm->jgm_perlet+jgm->jgm_habili+cTurma+jgm->jgm_coddis )
					if jc7->( !dbseek( xfilial("JC7")+cGetNumra+jbe->( jbe_codcur+jbe_perlet+jbe_habili+jbe_turma )+jgm->jgm_coddis+jd2->( jd2_codloc+jd2_codpre+jd2_andar+jd2_codsal+jd2_diasem+jd2_hora1 ) ) )
						IncProc(STR0069+alltrim(jd2->jd2_coddis)) // // //"Criando Grade Curricular Aluno "
						reclock("jc7", .t.)
						jc7->jc7_filial := xfilial("JC7")
						jc7->jc7_numra  := jbe->jbe_numra
						jc7->jc7_codcur := jd2->jd2_codcur
						jc7->jc7_perlet := jd2->jd2_perlet
						jc7->jc7_habili := jd2->jd2_habili
						jc7->jc7_turma  := jbe->jbe_turma
						jc7->jc7_discip := jd2->jd2_coddis
						jc7->jc7_sitdis := jgm->jgm_sitdis
						jc7->jc7_diasem := jd2->jd2_diasem
						jc7->jc7_codhor := jd2->jd2_codhor
						jc7->jc7_hora1  := jd2->jd2_hora1
						jc7->jc7_hora2  := jd2->jd2_hora2
						jc7->jc7_codprf := jd2->jd2_matprf
						jc7->jc7_codpr2 := jd2->jd2_matpr2
						jc7->jc7_codpr3 := jd2->jd2_matpr3
						jc7->jc7_codpr4 := jd2->jd2_matpr4
						jc7->jc7_codpr5 := jd2->jd2_matpr5
						jc7->jc7_codpr6 := jd2->jd2_matpr6
						jc7->jc7_codpr7 := jd2->jd2_matpr7
						jc7->jc7_codpr8 := jd2->jd2_matpr8
						jc7->jc7_codloc := jd2->jd2_codloc
						jc7->jc7_codpre := jd2->jd2_codpre
						jc7->jc7_andar  := jd2->jd2_andar
						jc7->jc7_codsal := jd2->jd2_codsal
						jc7->jc7_situac := jgm->jgm_situac
						jc7->jc7_medfim := jgm->jgm_medfim
						jc7->jc7_medcon := jgm->jgm_medcon
						JC7->JC7_AULA	:= JD2->JD2_AULA
						jc7->jc7_codins := ""
						jc7->jc7_anoins := ""
						if jc7->( fieldpos( "jc7_tipcur" ) ) > 0
							jc7->jc7_tipcur := ""
						endif
						if jc7->( fieldpos("jc7_seq") ) > 0
							jc7->jc7_seq	:= jbe->jbe_seq
						endif
						jc7->( msunlock() )
						if ExistBlock("AC501JC7")
							ExecBlock("AC501JC7",.F.,.F.)
						endif 	 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Efetiva a reserva da Disciplina na sala de Aula.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						AcaVerJCE(jc7->jc7_codcur,jc7->jc7_perlet,jc7->jc7_habili,jc7->jc7_turma,jc7->jc7_discip,jc7->jc7_codloc,jc7->jc7_codpre,jc7->jc7_andar,jc7->jc7_codsal,jc7->jc7_diasem,jc7->jc7_hora1,jc7->jc7_hora2, 3)											
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Gravando Faltas nos casos onde existam apontamentos³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
						IncProc(STR0067+alltrim(jc7->jc7_discip)) // // //"Processando Faltas para Disciplina "
	                    If JGM->JGM_TOTFAL > 0
		                    A501GrFalt(jc7->jc7_numra,jc7->jc7_codcur,jc7->jc7_perlet,jc7->jc7_habili,jc7->jc7_turma,jc7->jc7_discip,jc7->jc7_codloc,cCurPdr,cGrade)
						EndIf
					endif
					//Efetuando a gravação de Dispensas para o Aluno
					if jc7->jc7_situac == "8" .and. jco->( !dbseek( xfilial("JCO")+jc7->(jc7_numra+jc7_codcur+jc7_perlet+jc7_habili+jc7_discip) ) )
						IncProc(STR0068+alltrim(jc7->jc7_discip)) // // //"Avaliando Dispensas "
						Reclock("JCO", .t.)
						jco->jco_filial := xfilial("JCO")
						jco->jco_numra  := jc7->jc7_numra
						jco->jco_codcur := jc7->jc7_codcur
						jco->jco_perlet := jc7->jc7_perlet
						jco->jco_habili := jc7->jc7_habili
						jco->jco_discip := jc7->jc7_discip
						jco->jco_medfim := jc7->jc7_medfim
						jco->jco_medcon := jc7->jc7_medcon
						jco->jco_codins := jc7->jc7_codins
						jco->jco_anoins := jc7->jc7_anoins
						if jco->( fieldpos( "jco_tipcur" ) ) > 0 .and. jc7->( fieldpos( "jc7_tipcur" ) ) > 0
							jco->jco_tipcur := jc7->jc7_tipcur
						endif
						jco->( MsUnlock() )
						TcSQLExec("commit") 
						if ExistBlock("AC501JCO")
							ExecBlock("AC501JCO",.F.,.F.)
						endif
					endif
					jd2->( dbskip() )
				end
			endif		   
			jgm->( dbskip() )
		end
		
		if lNotJbq
			dData1 := jar->jar_data1
			dData2 := jar->jar_data2
			//Criação de Avaliação Nota Unica
			reclock( "jbq", .t. )
			jbq->jbq_filial := xfilial("JBQ")
			jbq->jbq_codcur := jah->jah_codigo
			jbq->jbq_perlet := (cAlias)->jgm_perlet
			jbq->jbq_habili := jar->jar_habili
			jbq->jbq_item   := jar->jar_perlet
			jbq->jbq_data   := DataValida( dData2 - If( dData2 - dData1 > 60, 40, 20 ), .T. )
			jbq->jbq_data2  := DataValida( dData2 - If( dData2 - dData1 > 60, 30, 10 ), .T. )
			jbq->jbq_codava := "01"
			jbq->jbq_desc   := jgn->jgn_descav
			jbq->jbq_tipo   := "4"
			jbq->jbq_peso   := 1
			jbq->jbq_chamad := "2"
			jbq->jbq_exasub := "2"
			jbq->jbq_ativid := "2"
			jbq->jbq_dtapon := DataValida( dData2, .t. )
			jbq->jbq_consnc := "2"
			jbq->( msunlock() )
			if ExistBlock("AC501JBQ")
				ExecBlock("AC501JBQ",.F.,.F.)
			endif
		endif
		//Efetuando a Gravação de Notas para o Aluno em questão
		//Verifica se ainda nao existe cabecalho para estes apontamentos no JBR e cria se necessario.
		jgn->( dbsetorder(3) )
		if jgn->( dbseek( xfilial("JGN")+cGetNumero+jbe->jbe_codcur+jbe->jbe_perlet ) )
			while jgn->( !eof() .and. jgn_filial+jgn_num+jgn_codcur+jgn_perlet == xfilial("JGN")+cGetNumero+jbe->jbe_codcur+jbe->jbe_perlet )
				IncProc(STR0070+alltrim(jgn->jgn_coddis)) // // //"Apontamentos de Notas/Disciplina "
				//Cabeçalho de Notas
				jbr->( dbsetorder(1) )
				if jbr->( !dbseek(xfilial("JBR")+jgn->jgn_codcur+jgn->jgn_perlet+jgn->jgn_habili+jbe->jbe_turma+jgn->jgn_coddis + jgn->jgn_codava ) )
					if cChavejbr != jgn->jgn_codcur+jgn->jgn_perlet+jgn->jgn_habili+jbe->jbe_turma+jgn->jgn_codava+jgn->jgn_coddis
						reclock("jbr", .t.)
						jbr->jbr_filial	:= xfilial("JBR")
						jbr->jbr_codcur	:= jgn->jgn_codcur
						jbr->jbr_perlet	:= jgn->jgn_perlet
						jbr->jbr_habili	:= jgn->jgn_habili
						jbr->jbr_turma	:= jbe->jbe_turma
						jbr->jbr_codava	:= jgn->jgn_codava
						jbr->jbr_coddis	:= jgn->jgn_coddis
						jbr->jbr_matprf	:= posicione("jbl",1,xfilial("JBL")+jbr->jbr_codcur+jbr->jbr_perlet+jbr->jbr_habili+jbr->jbr_turma+jbr->jbr_coddis,"jbl_matprf")
						if lSubtjbr
							jbr->jbr_subtur := jbe->jbe_subtur
						endif
						jbr->( msunlock() )
						cChavejbr := jgn->jgn_codcur+jgn->jgn_perlet+jgn->jgn_habili+jbe->jbe_turma+jgn->jgn_codava+jgn->jgn_coddis
					endif
				endif
				
				jbq->( dbseek( xfilial("JBQ")+cGetVigent+jgn->jgn_perlet ) )
				jbs->( dbsetorder(2) )
				lSeek	:= jbs->( dbseek( xfilial("JBS")+jbe->jbe_numra+jgn->jgn_codcur+jgn->jgn_perlet+jgn->jgn_habili+jbe->jbe_turma+jgn->jgn_coddis+jgn->jgn_codava ) )

				reclock("jbs", !lSeek)
				jbs->jbs_filial := xfilial("JBS")
				jbs->jbs_codcur := jbe->jbe_codcur
				jbs->jbs_perlet := jbe->jbe_perlet
				jbs->jbs_habili := jbe->jbe_habili
				jbs->jbs_turma  := jbe->jbe_turma
				jbs->jbs_coddis := jgn->jgn_coddis
				jbs->jbs_codava := jgn->jgn_codava
				jbs->jbs_numra  := jbe->jbe_numra
				jbs->jbs_compar := "1"
				jbs->jbs_dtapon := jbq->jbq_dtapon
				jbs->jbs_outrat := "2"
				jbs->jbs_matprf := posicione("jbl",1,xfilial("JBL")+jgn->jgn_codcur+jgn->jgn_perlet+jgn->jgn_habili+jbe->jbe_turma+jgn->jgn_coddis,"jbl_matprf")
				if jgl->jgl_criava == "1"
					jbs->jbs_nota   := jgn->jgn_nota
				else
				jbs->jbs_nota   := jgn->jgn_nota
				jbs->jbs_concei := jgn->jgn_concei
				endif
				jbs->( msunlock() )
			
				//Gravando Historico de lançamento de Notas 
				jd7->( dbsetorder(1) )
				lSeekjd7 := jd7->( dbseek(xfilial("JD7")+jbs->jbs_codcur+jbs->jbs_perlet+jbs->jbs_habili+jbs->jbs_turma+jbs->jbs_coddis+jbs->jbs_matprf+jbs->jbs_numra ) )
				reclock( "jd7", !lSeekjd7 )
				jd7->jd7_filial := xfilial("JD7")
				jd7->jd7_codcur := jbs->jbs_codcur
				jd7->jd7_perlet := jbs->jbs_perlet
				jd7->jd7_habili := jbs->jbs_habili
				jd7->jd7_turma  := jbs->jbs_turma
				jd7->jd7_coddis := jbs->jbs_coddis
				jd7->jd7_codava := jbs->jbs_codava
				jd7->jd7_matprf := jbs->jbs_matprf
				jd7->jd7_numra  := jbs->jbs_numra
				jd7->jd7_dtalte := msdate()
				jd7->jd7_hora   := time()
				jd7->jd7_nota   := jbs->jbs_nota
				jd7->jd7_situac := jbe->jbe_situac
				jd7->jd7_compar := jbs->jbs_compar					
				jd7->jd7_usua   := substr(cUsuario,7,15)
				jd7->( msunlock() )					
				
				jgn->( dbskip() )
			EndDo                        
			if ExistBlock("AC501JBS")
				ExecBlock("AC501JBS",.F.,.F.)
			endif
		endif                                           
		If !lNaoCic
			if nVlCont == 1
				jgl->( dbsetorder(1) )
				If jgl->( dbseek( xfilial("JGL")+cGetNumero ) ) .and. len(aInconsist) == 0
					if jgl->jgl_status != "2"
						reclock("jgl",.f.)
						jgl->jgl_status := "2"  //Processado
						jgl->( msunlock() )     
					endif
				EndIf          
			endif
		Else
			jgl->( dbsetorder(1) )
			If jgl->( dbseek( xfilial("JGL")+cGetNumero ) ) .and. len(aInconsist) == 0
				if jgl->jgl_status != "2"
					reclock("jgl",.f.)
					jgl->jgl_status := "2"  //Processado
					jgl->( msunlock() )     
				endif
			EndIf    
		EndIf
		IncProc(STR0071+alltrim(cGetNumra)) // // //"Finalizando processamento Aluno "
	endif
	(cAlias)->( dbskip() )
end 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do Arquivo de Log com respectivas mensagens.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for i := 1 to len(aInconsist)
	AcaLog( cArquivo, aInconsist[i,1] ) 
	lLog := .t.	
next i                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua o Estorno automático da operação.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lLog
	AProcesEst(lProcessAt)
endif
    
if ExistBlock("AC501GRV")
	ExecBlock("AC501GRV",.F.,.F.,{jbe->jbe_numra, jbe->jbe_codcur, jbe->jbe_perlet, jbe->jbe_habili, jbe->jbe_turma})
endif
End Transaction    
If Select(cAlias) > 0
	(cAlias)->(dbCloseArea())
Endif
If Select(cAlias2) > 0
	(cAlias2)->(dbCloseArea())
Endif
If Select(cAlias3) > 0
	(cAlias3)->(dbCloseArea())
Endif
dbselectarea("JGM")

return lRet  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501GrFaltºAutor  ³Denis D. Almeida    º Data ³  08/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gerando Apontamento de Faltas para o Aluno                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501GrFalt(cNumra,cCodCur,cPerlet,cHabili,cTurma,cDisciplin,cCodLoc,cCurPdr,cGrade)

local cOpcao    := ACAW590Tip(cCodCur, cPerlet, cHabili)
local dData     := jar->jar_data2
local cQueryjch := ""
local cAlias4   := GetNextAlias()
local cQueryjcg := ""
local cAlias5   := GetNextAlias()
local nItemjch  := 0
local nItemjcg  := 0
local lSeekjcg
local lSeekjch
local lSubtjcg  := jbr->( fieldpos( "jbr_subtur" ) ) > 0
Local nMaxjcg 	:= 0 //Criada para apoio a query jcg, pois Oracle e DB2 nao permitem o operando '+'
Local nMaxjch 	:= 0 //Criada para apoio a query jcg, pois Oracle e DB2 nao permitem o operando '+'	
Local cItemJCG	:= ""

if cOpcao == "3"					// Periodo Letivo
	dData := jar->jar_data2
elseif cOpcao == "4"				// Avaliacao
	dData := jbq->jbq_data2
elseif ExistBlock("AC590TIP")
	aData := ExecBlock("AC590TIP",.F.,.F.,{cOpcao,dData})
	dData := Min(Max(aData[2],jar->jar_data1),jar->jar_data2)
else  								//Mensal
	dData := LastDay(dData)
endif

cQueryjcg := " select "
cQueryjcg += " 	max(jcg.jcg_codcur) maxjcg "
cQueryjcg += "    from "+retsqlname("jcg")+" jcg "
cQueryjcg += "   where jcg.jcg_filial='"+xfilial("JCG")+"' "
cQueryjcg += "     and jcg.d_e_l_e_t_=' ' "
cQueryjcg += "     and jcg.jcg_codcur='"+cCodCur+"' "
cQueryjcg += "     and jcg.jcg_perlet='"+cPerlet+"' "
cQueryjcg += "     and jcg.jcg_habili='"+cHabili+"' "
cQueryjcg += "     and jcg.jcg_turma ='"+cTurma+"' "
cQueryjcg += "     and jcg.jcg_discip='"+cDisciplin+"' "
cQueryjcg := ChangeQuery(cQueryjcg)
if Select(cAlias5) > 0
	(cAlias5)->( dbCloseArea() )
	dbselectArea("jcg")
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQueryjcg), cAlias5, .f., .f. )
TCSetField( cAlias5, "maxjcg", "N", 10, 0 )
(cAlias5)->( dbgotop() )
nMaxjcg := (cAlias5)->MAXJCG + 1 
if (cAlias5)->( !eof() )
	nItemjcg :=  iif( nMaxjcg == 0,1,nMaxjcg )
endif

cQueryjch := " select "
cQueryjch += " 	max(jch.jch_numra) maxjch "
cQueryjch += "    from "+retsqlname("jch")+" jch "
cQueryjch += "   where jch.jch_filial='"+xfilial("JCH")+"' "
cQueryjch += "     and jch.d_e_l_e_t_=' ' "
cQueryjch += "     and jch.jch_codcur='"+cCodCur+"' "
cQueryjch += "     and jch.jch_perlet='"+cPerlet+"' "
cQueryjch += "     and jch.jch_habili='"+cHabili+"' "
cQueryjch += "     and jch.jch_turma ='"+cTurma+"' "
cQueryjch += "     and jch.jch_discip='"+cDisciplin+"' "
cQueryjch += "     and jch.jch_numra ='"+cNumra+"' "
cQueryjch := ChangeQuery(cQueryjch)
if Select(cAlias4) > 0
	(cAlias4)->( dbCloseArea() )
	dbselectArea("jch")
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQueryjch), cAlias4, .f., .f. )
TCSetField( cAlias4, "maxjch", "N", 10, 0 )
(cAlias4)->( dbgotop() )
nMaxjch := (cAlias4)->MAXJCH + 1 
if (cAlias4)->( !eof() )
	nItemjch := iif( nMaxjch==0,1,nMaxjch )
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua gravação de cabeçalho de Faltas para o Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JCG->(dbsetorder(1))
If JCG->(FieldPos("JCG_MATPRF")) > 0 .And. JCG->(FieldPos("JCG_ITEM")) > 0
	If cOpcao == "1" // Diario, localiza por item
		cItemJCG := StrZero(nItemjcg,TamSx3("JCG_ITEM")[1])
		lSeekjcg := JCG->(dbseek(xfilial("JCG")+cCodCur+cPerlet+cHabili+cTurma+DTOS(dData)+cItemJCG+cDisciplin))
	ElseIf cOpcao == "4" // Por avaliacao
		JGN->( DBSeek( xfilial("JGN")+jgl->jgl_num+cCodCur+cPerlet+cHabili+cDisciplin) )
		lSeekjcg := JCG->(dbseek(xfilial("JCG")+cCodCur+cPerlet+cHabili+cTurma+DTOS(dData)+Space(TamSx3("JCG_ITEM")[1]) + cDisciplin + JGN->jgn_codava))
	Else
		lSeekjcg := JCG->(dbseek(xfilial("JCG")+cCodCur+cPerlet+cHabili+cTurma+DTOS(dData)+Space(TamSx3("JCG_ITEM")[1]) + cDisciplin ))
	endIf
Else
	lSeekjcg := JCG->(dbseek(xfilial("JCG")+cCodCur+cPerlet+cHabili+cTurma+DTOS(dData)+cDisciplin))
EndIf	
If !lSeekjcg
	reclock("JCG",.T.)
	jcg->jcg_filial	:= xfilial("JCG")
	jcg->jcg_codcur  := cCodCur
	jcg->jcg_perlet  := cPerlet
	jcg->jcg_habili  := cHabili
	jcg->jcg_turma   := cTurma
	jcg->jcg_discip  := cDisciplin
	jcg->jcg_tipo    := cOpcao
	jcg->jcg_codava  := Iif(cOpcao == "4" ,posicione("jgn",3,xfilial("JGN")+jgl->jgl_num+cCodCur+cPerlet+cHabili+cDisciplin,"jgn_codava"), Space(TamSx3("JCG_CODAVA")[1]) )
	jcg->jcg_data    := dData
	if lSubtjcg
		jcg->jcg_subtur  := iif(cGrade=="1",jbl->jbl_subtur,jd2->jd2_subtur)
	endif
	if jcg->( FieldPos("JCG_MATPRF") ) > 0 .and. jcg->( FieldPos("JCG_ITEM") ) > 0
		jcg->jcg_matprf  := iif(cGrade=="1",jbl->jbl_matprf,jd2->jd2_matprf)
		jcg->jcg_item    := iif(cGrade=="1",cItemJCG,Space(TamSx3("JCG_ITEM")[1]))
	endif
	jcg->( msunlock() )
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens relativos as Faltas para o Aluno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
jch->( dbsetorder(2) )
lSeekjch := jch->( dbseek( xfilial("JCH")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDisciplin ) )
reclock("jch", !lSeekjch)
jch->jch_filial 	:= xfilial("JCH")
jch->jch_numra  	:= cNumra
jch->jch_codava 	:= Iif(cOpcao == "4", jcg->jcg_codava,Space(TamSx3("JCG_CODAVA")[1]) )
jch->jch_codcur 	:= cCodCur
jch->jch_perlet 	:= cPerlet
jch->jch_turma 		:= cTurma
jch->jch_habili 	:= cHabili
jch->jch_data 		:= jcg->jcg_data
jch->jch_discip		:= cDisciplin
jch->jch_hora1 		:= iif(cGrade=="1",jbl->jbl_hora1,jd2->jd2_hora1)
jch->jch_tipo 		:= cOpcao
jch->jch_qtd 		:= jgm->jgm_totfal 
if jch->( FieldPos("JCH_ABNQTD") ) > 0 .and. jch->( FieldPos("JCH_HISQTD") ) > 0
	jch->jch_abnqtd 	:= 0
	jch->jch_hisqtd 	:= 0
endif
if jch->( FieldPos("JCH_MATPRF") ) > 0
	jch->jch_matprf 	:= iif(cGrade=="1",jbl->jbl_matprf,jd2->jd2_matprf)
endif
if jch->( FieldPos("JCH_ITEM") ) > 0
	jch->jch_item   	:= iif(cGrade=="1",cItemJCG,Space(TamSx3("JCG_ITEM")[1]))
endif
jch->( msunlock() )
TCSQLExec( "commit" ) //Comitando para poder visualizar proximo max na query pois a transação encontra-se em Transaction Database
//Gravando Historico de Faltas
reclock( "jd8", .t. )
jd8->jd8_filial := xfilial( "jd8" )
jd8->jd8_numra  := cNumra
jd8->jd8_codcur := cCodCur
jd8->jd8_perlet := cPerlet
jd8->jd8_habili := cHabili
jd8->jd8_turma  := cTurma
jd8->jd8_data   := jch->jch_data
jd8->jd8_dtalte := MsDate()
jd8->jd8_hralte := Time()
jd8->jd8_usua   := substr(cUsuario,7,15)
jd8->jd8_discip	:= jch->jch_discip
jd8->jd8_tipo	:= "1"		// deferido
jd8->jd8_qtd	:= jch->jch_qtd
jd8->( msunlock() )

if ExistBlock("AC501JCH")
	ExecBlock("AC501JCH",.F.,.F.)
endif

(cAlias4)->( dbCloseArea() )
(cAlias5)->( dbCloseArea() )
dbselectArea("jch")

return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AProcesEstºAutor  ³Denis D. Almeida    º Data ³  08/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua o processamento do Estorno                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AProcesEst(lProcessAt)    

local cNumra		:=	""
local cCodCur		:=	""
local cPerlet		:=	""
local cHabili		:=	""
local cTurma		:=	""
local cDiscip		:=	""
local cHavCompl		:=	""
local lComponent  	:= TCCanOpen( RetSqlName("JHZ") )//Verifica se existe a implementacao de Componentes Curriculares  
local aArea			:= GetArea() 
local nCont         := 0
local aTurmas       := {}
local lVaga
local nPerl			:= 0
Local cQuery		:= ""
Local lDelJCG		:= .F.
Local lVerJCH		:= .F.
Local lDelJBR		:= .F.
Local lVerJBS		:= .F.
Local lSeekJCG		:= .F.

default lProcessAt  := .f.
                    
cGetNumero := jgl->jgl_num

jgl->( dbsetorder(1) )
jgm->( dbsetorder(1) )
jgm->( dbseek( xfilial("JGM")+cGetNumero ) )
//Atualiza informações relacionadas ao cabeçalho da Digitação de Historico
if !lProcessAt
	If jgl->( dbseek( xfilial("JGL")+cGetNumero ) )
		if jgl->jgl_status == "2" //Ja Processado
			reclock("jgl",.f.)
			jgl->jgl_status := "1"
			jgl->( msunlock() )
		else
			Aviso(STR0016,STR0072+alltrim(cGetNumero)+STR0073,{"OK"}) //###### //###### //"Aviso"###"A solicitação não pode ser efetuada pois o registro relativo a Digitação "###" ainda não foi Processado."
			return .t.
		endif
	EndIf
else //Estorno Automatico
	If jgl->( dbseek( xfilial("JGL")+cGetNumero ) )
		if jgl->jgl_status == "2" //Ja Processado
			reclock("jgl",.f.)
			jgl->jgl_status := "1"
			jgl->( msunlock() )
		endif		
	EndIf
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio do processamento de Estorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

jbe->( dbsetorder(1) )
while jgm->( !eof() ) .and. jgm->jgm_num == jgl->jgl_num 
	nPerl := 0		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Anoins preenchido - somente registros que realmente devem³
	//³ser Estornados -> somente itens que foram gerados pela   ³
	//³digitação de Histórico livre.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !empty(jgm->jgm_anoins)
		IncProc(STR0074+alltrim(jgl->jgl_numra)) // // //"Estornando registros Aluno "
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona apenas as turmas com vaga no curso e periodo informados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jbo->( dbseek( xfilial("JBO")+jgl->jgl_codcur+jgm->jgm_perlet+jgm->jgm_habili ) )
		while jbo->( !eof() .and. jbo_filial+jbo_codcur+jbo_perlet+jbo_habili == xfilial("JBO")+jgl->jgl_codcur+jgm->jgm_perlet+jgm->jgm_habili )			
			if jbo->( AcaVerJBO( jbo_codcur, jbo_perlet, jbo_habili, jbo_turma, 4 ) )
				AAdd( aTurmas, jbo->jbo_turma )
			endif
			jbo->( dbskip() )
		end
		// Tem vaga em pelo menos uma turma
		lVaga := ( Len(aTurmas) > 0 )
		if lVaga
			For nCont := 1 to len(aTurmas)
				cTurma := aTurmas[nCont]
				Exit
			Next nCont
		endif
		cNumra		:=	jgl->jgl_numra
		cCodcur		:=	jgl->jgl_codcur
		cPerlet		:=	jgm->jgm_perlet
		cHabili		:=	jgm->jgm_habili
		cDiscip		:= 	jgm->jgm_coddis
		cHavCompl	:=	cNumra+cCodcur+cPerlet+cHabili+cTurma
		cHavComds	:=	cNumra+cCodcur+cPerlet+cHabili+cDiscip 
		//Reserva de Vagas
		jbe->( dbseek( xfilial("JBE")+cHavCompl ) )
		if jbe->jbe_situac == "1"									
			AcaVerJAR( cCodcur, cPerlet, cHabili, 2 )// 2 - Estorna reserva
		elseif jbe->jbe_situac == "2"	
			AcaVerJAR( cCodcur, cPerlet, cHabili, 5 )// 5 - Estorna vaga
		endif 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desaloca o aluno do curso, periodo e turma                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AcaVerJBO( cCodcur, cPerlet, cHabili, cTurma, 5 )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³exclusÃo de dados financeiro do aluno³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		se1->( dbsetorder(18) )	// ordem de estorno	02
		se1->(dbseek(xfilial("SE1")+cNumra))
		while cNumra == se1->e1_numra
			if alltrim(se1->e1_nrdoc) == alltrim(cCodcur+cPerlet) .or. alltrim(cCodcur+cPerlet+cDiscip) == alltrim(se1->e1_nrdoc)
				IncProc(STR0075) // // //"Excluindo Títulos..."
				se5->( dbsetorder(7) )	// ordem de estorno	01
				while se5->( dbseek( xfilial("SE5")+se1->(e1_prefixo+e1_num+e1_parcela+e1_tipo) ) )
					reclock("se5", .f.)
					se5->( dbdelete() )
					se5->( msunlock() )
					se5->(dbskip())
				end
				reclock("se1", .f.)
				se1->( dbdelete() )
				se1->( msunlock() )
			endif
			se1->(dbskip())
		end
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³exclusÃo de ocorrencias³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jbu->( dbsetorder(1) )	// ordem de estorno	03
		while jbu->( dbseek( xfilial("JBU")+cNumra+cCodcur+cPerlet+cHabili ) )
			IncProc(STR0076) // // //"Excluindo Ocorrências..."
			reclock("jbu", .f.)
			jbu->( dbdelete() )
			jbu->( msunlock() )
			jbu->(dbskip())
		end
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir os registros do aluno x documentos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jc6->( dbsetorder( 1 ) )	// ordem de estorno	05
		while jc6->(dbseek(xfilial("JC6")+cNumra))
			IncProc(STR0077) // // //"Excluindo Documentos..."
			reclock("jc6",.f.)
			jc6->(dbdelete())
			jc6->( msunlock() )
			jc6->(dbskip())
		end
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir o historico de notas alteradas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jd7->( dbsetorder( 1 ) )	// ordem de estorno	06
		if jd7->(dbseek(xfilial("JD7")+cCodcur+cPerlet+cHabili+cTurma+cDiscip))
			while cCodcur+cPerlet+cHabili+cTurma+cDiscip == jd7->(jd7_codcur+jd7_perlet+jd7_habili+jd7_turma+jd7_coddis)
				if jd7->jd7_numra == cNumra 
					IncProc(STR0078+alltrim(jd7->jd7_coddis)) // // //"Excluindo Log de Notas "
					reclock("jd7",.f.)
					jd7->(dbdelete())
					jd7->( msunlock() )
				endif
				jd7->(dbskip())
			end
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir o historico de faltas alteradas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jd8->( dbsetorder( 1 ) )	// ordem de estorno	07
		while jd8->(dbseek(xfilial("JD7")+cHavCompl))
			IncProc(STR0079+alltrim(jd8->jd8_discip)) // // //"Excluindo Log de Faltas "
			reclock("jd8",.f.)
			jd8->(dbdelete())
			jd8->( msunlock() )
			jd8->(dbskip())
		end
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir o apontamento de falta do aluno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Verifica se existem faltas apontadas de outros alunos no mesmo curso
        If !lVerJCH
			cQuery := " SELECT COUNT(*) TOTAL"
			cQuery += " FROM "+RetSqlName("JCH")
			cQuery += " WHERE JCH_FILIAL = '"+xFilial("JCH")+"'"
			cQuery += " AND JCH_NUMRA <> '"+cNumra +"'"
			cQuery += " AND JCH_CODCUR = '"+cCodcur+"'"
			cQuery += " AND JCH_PERLET = '"+cPerlet+"'"
			cQuery += " AND JCH_HABILI = '"+cHabili+"'"
			cQuery += " AND JCH_TURMA  = '"+cTurma +"'"
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			If Select("TRB") > 0
				TRB->(dbCloseArea())
				dbSelectArea("JCH")
			EndIf
			dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery),"TRB",.F.,.F.)
			If TRB->(!Eof())
				If TRB->TOTAL == 0
					lDelJCG := .T.
				EndIf
				lVerJCH := .T.
			EndIf
			TRB->(dbCloseArea())
        EndIf
        //Faz a exclusão das faltas do aluno
		jch->( dbsetorder( 2 ) )	// ordem de estorno	09
		While jch->(dbseek(xfilial("JCH")+cHavCompl))
			IncProc(STR0080+alltrim(jch->jch_discip)) // // //"Excluindo Faltas "
			If lDelJCG
				If JCG->(FieldPos("JCG_ITEM")) > 0
					lSeekJCG := JCG->(dbSeek(xFilial("JCG")+JCH->(JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP)))
				Else			
					lSeekJCG := JCG->(dbSeek(xFilial("JCG")+JCH->(JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP)))
				EndIf
				If lSeekJCG
					RecLock("JCG",.F.)
					JCG->(dbDelete())
					JCG->(MsUnlock())
				EndIf
			EndIf
			reclock("jch",.f.)
			jch->(dbdelete())
			jch->( msunlock() )
			jch->(dbskip())
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir o apontamento de notas do aluno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Verifica se existem notas apontadas de outros alunos no mesmo curso
        If !lVerJBS
			cQuery := " SELECT COUNT(*) TOTAL"
			cQuery += " FROM "+RetSqlName("JBS")
			cQuery += " WHERE JBS_FILIAL = '"+xFilial("JBS")+"'"
			cQuery += " AND JBS_NUMRA <> '"+cNumra +"'"
			cQuery += " AND JBS_CODCUR = '"+cCodcur+"'"
			cQuery += " AND JBS_PERLET = '"+cPerlet+"'"
			cQuery += " AND JBS_HABILI = '"+cHabili+"'"
			cQuery += " AND JBS_TURMA  = '"+cTurma +"'"
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			If Select("TRB") > 0
				TRB->(dbCloseArea())
				dbSelectArea("JCH")
			EndIf
			dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery),"TRB",.F.,.F.)
			If TRB->(!Eof())
				If TRB->TOTAL == 0
					lDelJBR := .T.
				EndIf
				lVerJBS := .T.
			EndIf
			TRB->(dbCloseArea())
        EndIf
        //Faz a exclusão das faltas do aluno
		jbs->( dbsetorder( 2 ) )	// ordem de estorno	10
		while jbs->(dbseek(xfilial("JBS")+cHavCompl)) 
			IncProc(STR0081+alltrim(jbs->jbs_coddis)) // // //"Excluindo Notas "
			If lDelJBR .And. JBR->(dbSeek(xFilial("JBR")+JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA)))
				RecLock("JBR",.F.)
				JBR->(dbDelete())
				JBR->(MsUnlock())
			EndIf
			reclock("jbs",.f.)
			jbs->(dbdelete())
			jbs->( msunlock() )
			jbs->(dbskip())
		enddo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir o apontamento de disciplinas dispensadas para o aluno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jco->( dbsetorder( 1 ) )	// ordem de estorno	12
		while jco->(dbseek(xfilial("JCO")+cHavComds))
			IncProc(STR0082+alltrim(jco->jco_discip)) // // //"Excluindo Dispensas "
			reclock("jco",.f.)
			jco->(dbdelete())
			jco->(msunlock())
			jco->(dbskip())
		end
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir a matricula do aluno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jc7->( dbsetorder( 1 ) )	// ordem de estorno	13
		while jc7->(dbseek(xfilial("JC7")+cHavCompl))
			IncProc(STR0083+alltrim(jc7->jc7_discip)) // // //"Excluindo Grade Curricular "
			reclock("jc7",.f.)
			jc7->(dbdelete())
			jc7->(msunlock())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desfaz a reserva da disciplina na sala de aula para disciplina que  ³
			//³ exija controle de vagas. JAE_CONVAG == "1".							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AcaVerJCE(jc7->jc7_codcur,jc7->jc7_perlet,jc7->jc7_habili,jc7->jc7_turma,jc7->jc7_discip,jc7->jc7_codloc,jc7->jc7_codpre,jc7->jc7_andar,jc7->jc7_codsal,jc7->jc7_diasem,jc7->jc7_hora1,jc7->jc7_hora2,if(jbe->jbe_situac == "1",2,5) )
			jc7->(dbskip())
		end
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir a disciplinas extra curricular do aluno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jd1->( dbsetorder( 2 ) )	// ordem de estorno	13
		while jd1->(dbseek(xfilial("JC7")+cHavComds))
			reclock("jd1",.f.)
			jd1->(dbdelete())
			jd1->(msunlock())
			jd1->(dbskip())
		end
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³excluir a matricula do aluno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		jbe->( dbsetorder( 1 ) )	// ordem de estorno	14
		while jbe->(dbseek(xfilial("JBE")+cNumra+cCodcur+cPerlet+cHabili+cTurma))
			IncProc(STR0084+alltrim(jbe->jbe_numra)) // // //"Excluindo Matr´cula do Aluno "
			reclock("jbe",.f.)
			jbe->(dbdelete())
			jbe->(msunlock())
			jbe->(dbskip())
		end
		
		//Atualiza o ja2 do Aluno para manter a consistência
		jbe->( dbsetorder( 1 ) )	// ordem de estorno	14
		jbe->( dbseek( xfilial("JBE")+cNumra ))
		while jbe->( !eof() .and. jbe_filial+jbe_numra == xfilial("JBE")+cNumra )
			nPerl++
			jbe->( dbskip() )
		end
		if nPerl == 0
			ja2->( dbsetorder(1) )
			if ja2->( dbseek( xfilial("JA2")+cNumra ) )
				reclock("ja2", .f.)			
				ja2->ja2_status := "2"  // 1=Provisorio			
				ja2->( msunlock() )
			endif
	    endif
	
		if lComponent //se existe a implementacao de componentes curriculares
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³excluir os componentes do aluno³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ji6->( dbsetorder( 1 ) ) //ji6_filial+ji6_numra+ji6_codcur+ji6_comp
			while ji6->(dbseek(xfilial("JI6")+cNumra+cCodcur))
				reclock("ji6",.f.)
				ji6->(dbdelete())
				ji6->(msunlock())
				ji6->(dbskip())
			end
		endif
	endif
	jgm->(dbskip())
end
End Transaction     
RestArea(aArea)

return .t. 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC501PrLotºAutor  ³Denis D. Almeida    º Data ³  08/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera Interface para processamento em Lote                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC501PrLot()

Local cTitTela      := STR0013					 // // //"Digitação de Histórico"
Local cGrupoFil		:= Space(nTamGrupo)
Local cCursoFil		:= Space(nTamCurso)
Local cUnidFil		:= Space(nTamUnid)
Local cTurnoFil		:= Space(nTamTurno)
Local cAnoFil		:= Space(nTamAno)
Local cPeriodFil	:= Space(nTamPeriod)
Local cPerLetFil	:= Space(nTamPerlet)
Local cTurmaFil		:= Space(nTamTurma)
Local nValor        := 0
Local dDtVct		:= dDatabase + 15
Local cBtn1         := Space(01)
Local cBtn2         := Space(01)
Local lChk          := .F.
Local oGrp1,oSay1,oCursoFil,oSay4,oUnidFil,oSay5,oTurnoFil,oDescFil,oSay2,oSay3,oAnoFil,oPeriodFil,oSay6,oPerLetFil,oSay0,oGrupoFil,oSay8,oTurmaFil,oChkAll
Local aGrupos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FC"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_GRUPO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aCursos		:= {""}
Local aTurnos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "F5"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_TURNO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aUnidades		:= aSort( ACToArray( "JA3" /*cAlias*/, 1/*nIndex*/,     /*cChave sem filial*/, {|| PadR(JA3->JA3_DESLOC,200)+JA3->JA3_CODLOC }/*bRet*/, .T./*lBranco*/, {|| JA3->JA3_TIPO == "1" }/*bFiltro*/) )
Local cTipAlu		:= ""
Local aCampos       := {} // utilizado para definir campos que serao exibidos no MsMark
Local aCamposUsr	:= {} // utilizado para armazenar campos de usuário, que aparecerão no MsMark
Local aStruct		:= {}
Local i
Local k
Local cGrpDesc		:= Space(TamSX3("JAH_DGRUPO")[1])
Local cCurDesc		:= Space(TamSX3("JAF_DESC")[1]  )
Local cDescUnid		:= Space(TamSX3("JAH_DUNID")[1] )
Local cDescTurno	:= Space(TamSX3("JAH_DTURNO")[1])
//******************************************************************************************************************
// O Ano Letivo e o Periodo do Ano sao obtidos atraves de um parametro, onde o usuario informa o periodo corrente
//******************************************************************************************************************
Local cAnoLet := GetNewPar( "MV_ACANOCR", Space(4) )  //Parametro que controla o Ano Letivo corrente
Local cPerAno := GetNewPar( "MV_ACPERCR", Space(2) )  //Parametro que controla o Periodo do Ano corrente
Local nCol    := 182

Private oDlgOpcao, oGetD
Private aHeader		:= {}
Private aCols		:= {}
Private aRotina		:= { {"","",0,1}, {"","",0,2}, {"","",0,3}, {"","",0,4} }
Private lCombo		:= .t.

// Ajustes de dicionario
AjustaSX()
aAdd( aCampos, { "JAH_CHECK" , "'LBOK'"		, " " } )
aAdd( aCampos, { "JGL_NUM"   , ""			, "Cod.Historico" } )
aAdd( aCampos, { "JBE_NUMRA" , ""			, "Aluno" } )
aAdd( aCampos, { "JA2_NOME" , ""			, "Nome" } )
aAdd( aCampos, { "JAH_CODIGO", ""			, "Cur.Vigente" } )
aAdd( aCampos, { "JAH_DESC"  , ""			, "Descricao"} )
aAdd( aCampos, { "JAH_DUNID" , ""			, "Unidade" } )	
aAdd( aCampos, { "JAH_TURNO" , ""			, "Turno" } )	
//Ponto de Entrada que permite o usuário adicionar campos de usuário na tela, que serão
//tratados e gravados no ponto de entrada AC682Grv.
If ExistBlock( "Ac501Cpo1" )
	aCamposUsr := ExecBlock( "Ac501Cpo1", .F., .F.)
	for k := 1 to len( aCamposUsr )
		aAdd(aCampos,{aCamposUsr[k,1], aCamposUsr[k,2], aCamposUsr[k,3]})
	next k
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo de trabalho para selecao de usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgOpcao := MSDIALOG():Create()
oDlgOpcao:cName := "oDlgOpcao"
oDlgOpcao:cCaption := cTitTela
oDlgOpcao:nLeft := 0
oDlgOpcao:nTop := 0
oDlgOpcao:nWidth := 750
oDlgOpcao:nHeight := 495
oDlgOpcao:lShowHint := .F.
oDlgOpcao:lCentered := .T.

oGrp1 := TGROUP():Create(oDlgOpcao)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := "Filtros"
oGrp1:nLeft := 4
oGrp1:nTop := 15
oGrp1:nWidth := 730
oGrp1:nHeight := 118
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

if lCombo
	TSay():New(  34/2/*<nRow>*/, 268/2/*<nCol>*/, {|| STR0085 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )//Curso // // //"Curso"
else
	TSay():New(  34/2/*<nRow>*/, 314/2/*<nCol>*/, {|| STR0085 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Curso // // //"Curso"
	TSay():New(  34/2/*<nRow>*/, 160/2/*<nCol>*/, {|| STR0028 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao // // //"Descrição"
	TSay():New(  34/2/*<nRow>*/, 380/2/*<nCol>*/, {|| STR0028 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao // // //"Descrição"
	TSay():New(  78/2/*<nRow>*/, 78/02/*<nCol>*/, {|| STR0028 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao // // //"Descrição"
	TSay():New(  78/2/*<nRow>*/, 362/2/*<nCol>*/, {|| STR0028 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao // // //"Descrição"
endif

TSay():New(  34/2/*<nRow>*/, 014/2/*<nCol>*/,  {|| STR0086 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  90/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Ano/Período // // //"Ano/Período"
TSay():New(  34/2/*<nRow>*/, 098/2/*<nCol>*/,  {|| STR0087 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Grupo // // //"Grupo"
TSay():New(  78/2/*<nRow>*/, 14/2/*<nCol>*/,   {|| STR0030 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Unidade // // //"Unidade"
TSay():New(  78/2/*<nRow>*/, 300/2/*<nCol>*/,  {|| STR0029 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Turno // // //"Turno"
//ano letivo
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

//periodo letivo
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
	//grupos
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
	oGrupoFil:bChange := {|| aCursos := AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, @aCursos ), oCursoFil:aItems := aClone( aCursos ), oCursoFil:Refresh() }
	
	//cursos
	oCursoFil := TCOMBOBOX():Create(oDlgOpcao)	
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
	oCursoFil:aItems := aCursos
	oCursoFil:nAt := 0
	oCursoFil:bChange := {|| AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil , cUnidFil, cTurnoFil ) }
	oCursoFil:bWhen := {|| !Empty(cGrupoFil) }
	
	//unidades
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
	oUnidFil:bChange := {|| AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) }
	oUnidFil:bWhen := {|| !Empty(cGrupoFil) }
	
	//turno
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
	oTurnoFil:bChange := {|| AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) }
	oTurnoFil:bWhen := {|| !Empty(cGrupoFil) }		
	
else
	/***************************************************************************************************/
	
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
	oGrupoFil:bValid  := {|| ExistCpo("SX5","FC"+cGrupoFil) .and. Eval({|| cGrpDesc := if( Empty(cGrupoFil),"", Tabela("FC",cGrupoFil,.F.)),.T.} ),oCursoFil:SetFocus() }
	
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
	
	/********************************************** curso padrao **********************************/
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
	oCursoFil:bValid := {|| (Empty(cCursoFil) .or. ExistCpo("JAF",cCursoFil,1)) .and. Eval( {|| cCurDesc := if( Empty(cCursoFil), "", Posicione("JAF",1,xFilial("JAF")+cCursoFil,"JAF_DESC") ) , .T.} ) .and. AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ),oUnidFil:SetFocus() }
	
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
	
	//************************************************unidades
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
	oUnidFil:bValid := {|| (Empty(cUnidFil) .or. ExistCpo("JA3",cUnidFil)) .and. Eval( {|| cDescUnid := if( Empty(cUnidFil), "", Posicione("JA3",1,xFilial("JA3")+cUnidFil, "JA3_DESLOC") ) , .T.} ) .and. AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ),oTurnoFil:SetFocus() }
	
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
	
	//turno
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
	oTurnoFil:bValid := {|| (Empty(cTurnoFil) .or. ExistCpo("SX5","F5"+cTurnoFil)) .and. Eval({|| cDescTurno := if(Empty(cTurnoFil),"", Tabela("F5",cTurnoFil,.F.)),.T.}) .and. AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ),oGetD:oBrowse:Setfocus() }
	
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
	
endif

oChkAll := TCHECKBOX():Create(oDlgOpcao)
oChkAll:cName := "oChkAll"
oChkAll:cCaption := "Marcar todas Digitações de Histórico" // Marcar todos os cursos
oChkAll:nLeft := 4
oChkAll:nTop := 130
oChkAll:nWidth := 210
oChkAll:nHeight := 17
oChkAll:lShowHint := .F.
oChkAll:lReadOnly := .F.
oChkAll:cVariable := "lChk"
oChkAll:bSetGet := {|u| If(PCount()>0,lChk:=u,lChk) }
oChkAll:Align := 0
oChkAll:lVisibleControl := .T.
oChkAll:bChange := {|| A501MarkAl(lChk), oGetD:oBrowse:Refresh() }

oGetD := MsGetDados():New(76, 2, 215, 368, 4,,,, .T., {"JAH_CHECK"}, , ,501 , , , ,".F.", oDlgOpcao )

oAnoFil:Refresh()
oPeriodFil:Refresh()
//botao Gerar Historico de Digitação em Lote
oSBtn1:= SBUTTON():Create(oDlgOpcao)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := "Processar Históricos >>"
oSBtn1:nLeft := 400
oSBtn1:nTop := 440
oSBtn1:nWidth := 200
oSBtn1:nHeight := 22
oSBtn1:lShowHint := .F.
oSBtn1:lReadOnly := .F.
oSBtn1:Align := 0
oSBtn1:cVariable := "cBtn1"
oSBtn1:bSetGet := {|u| If(PCount()>0,cBtn1:=u,cBtn1) }
oSBtn1:lVisibleControl := .T.
oSBtn1:nType := 1
oSBtn1:bLClicked := {|| A501RunLot(aCols),oDlgOpcao:End() }

//botao cancelar
oSBtn2:= SBUTTON():Create(oDlgOpcao)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "Cancelar" // "Cancelar"
oSBtn2:nLeft := oSBtn1:nLeft+oSBtn1:nWidth+5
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

Processa( {|| AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) })

activate msdialog oDlgOpcao

Return .t. 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC501CursoºAutor  ³Denis d. Almeida    º Data ³  08/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Listagem de Curso Padrao e Vigencias                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC501Curso( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, aCursos )

local cQuery   := ""
local cQuery2  := ""
local nValor   := 0
local lFilCur  := aCursos <> nil
local i
local cDescVg  := ""
local cDesUni  := ""
local cDesTur  := ""
local cNomeAl  := ""

default lFilCur := .F.
default aCursos := {}

aCols := {}
CursorWait()
if lCombo
	cGrupoFil := iif( !Empty(cGrupoFil), Substr(cGrupoFil,201)	, "" )
	cCursoFil := iif( !Empty(cGrupoFil), Substr(cCursoFil,201)	, "" )
	cUnidFil  := iif( !Empty(cUnidFil),  Substr(cUnidFil ,201)	, "" )
	cTurnoFil := iif( !Empty(cTurnoFil), Substr(cTurnoFil,201)	, "" )
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array com os cursos vigentes ativos do ano e periodo passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select distinct jah_codigo,jah_desc,jaf_regime,ja3_desloc, "
cQuery += " x5_descri,jaf_cod,jaf_versao,jah_unidad,jah_turno,jaf_desc "
cQuery += "  from " + retsqlname("jar") + " jar, "
cQuery +=  retsqlname("jah")+ " jah, "
cQuery +=  retsqlname("jaf")+ " jaf, "
cQuery +=  retsqlname("ja3")+ " ja3, "
cQuery +=  retsqlname("sx5")+ " sx5  "
cQuery += " where jar_filial = '" + xfilial("JAR") + "' and jar.d_e_l_e_t_ = ' '"
cQuery += "   and jah_filial = '" + xfilial("JAH") + "' and jah.d_e_l_e_t_ = ' '"
cQuery += "   and jaf_filial = '" + xfilial("JAF") + "' and jaf.d_e_l_e_t_ = ' '"
cQuery += "   and ja3_filial = '" + xfilial("JA3") + "' and ja3.d_e_l_e_t_ = ' '"
cQuery += "   and x5_filial  = '" + xfilial("SX5") + "' and sx5.d_e_l_e_t_ = ' '" 
if !empty(cAnoLet)
	cQuery += "   and jar_anolet = '" + cAnoLet + "'"
endif
if !empty(cPerAno)
	cQuery += "   and jar_period = '" + cPerAno + "'"
endif
cQuery += "   and jaf_cod    = jah_curso "
cQuery += "   and jaf_versao = jah_versao "
cQuery += "   and jah_codigo = jar_codcur "
cQuery += "   and ja3_codloc = jah_unidad "
cQuery += "   and x5_tabela  = 'f5' "
cQuery += "   and x5_chave   = jah_turno "
if !Empty( cGrupoFil )
	cQuery += "   and jah_grupo  = '" + cGrupoFil + "'"
endif
if !Empty( cCursoFil )
	cQuery += "   and jah_curso  = '" + cCursoFil + "'"
endif
if !Empty( cTurnoFil )
	cQuery += "   and jah_turno  = '" + cTurnoFil + "'"
endif
if !Empty( cUnidFil )
	cQuery += "   and jah_unidad = '" + cUnidFil + "'"
endif
cQuery += "  order by jah_desc "
cQuery := ChangeQuery( cQuery )
dbUseArea( .t., "Topconn", TCgenqry(,,cQuery),"QRYCUR", .f., .t.)

while qrycur->( !eof() )
	if lFilCur
		if aScan( aCursos, padr(qrycur->jaf_desc, 200)+qrycur->jaf_cod ) == 0
			aAdd( aCursos, padr(qrycur->jaf_desc, 200)+qrycur->jaf_cod )
		endif
	else 		
		//Pegando Registros vinculados ao Curso selecionado nos filtros - Digitação JGL / JGM
		cQuery2 := " select "  
		cQuery2 += "       jgl.jgl_num, "
		cQuery2 += " 	   jgl.jgl_codcur, "
		cQuery2 += " 	   jgl.jgl_curso, "
		cQuery2 += " 	   jgl.jgl_dcurso, "
		cQuery2 += " 	   jgl.jgl_versao, "
		cQuery2 += "       jgl.jgl_unidad, "
		cQuery2 += " 	   jgl.jgl_turno, "
		cQuery2 += " 	   jgl.jgl_regime, "
		cQuery2 += " 	   jgl.jgl_numra  "
		cQuery2 += "  from "+retsqlname("jgl")+" jgl "
		cQuery2 += " where jgl.jgl_filial = '"+xfilial("JGL")+"' "
		cQuery2 += "   and jgl.jgl_curso  = '"+qrycur->jaf_cod+"' "
		cQuery2 += "   and jgl.jgl_versao = '"+qrycur->jaf_versao+"' "
		cQuery2 += "   and jgl.jgl_unidad = '"+qrycur->jah_unidad+"' "
		cQuery2 += "   and jgl.jgl_turno  = '"+qrycur->jah_turno+"' "
		if !empty(qrycur->jaf_regime) 
			cQuery2 += "   and jgl.jgl_regime = '"+qrycur->jaf_regime+"' "
		endif
		cQuery2 += "   and jgl.d_e_l_e_t_ = ' ' "
		cQuery2 += " group by "
		cQuery2 += " 	   jgl.jgl_num, "
		cQuery2 += " 	   jgl.jgl_codcur, "
		cQuery2 += " 	   jgl.jgl_curso, "
		cQuery2 += " 	   jgl.jgl_dcurso, "
		cQuery2 += " 	   jgl.jgl_versao, "
		cQuery2 += "   	   jgl.jgl_unidad, "
		cQuery2 += " 	   jgl.jgl_turno, "
		cQuery2 += " 	   jgl.jgl_regime, "
		cQuery2 += " 	   jgl.jgl_numra  "		
		cQuery2 := ChangeQuery( cQuery2 )		
	    if Select("TRBJGL") > 0
	    	trbjgl->( dbCloseArea() )
	    	dbselectarea("jgl")
	    endif                          
	    dbUseArea( .t., "Topconn", TCgenqry(,,cQuery2),"TRBJGL", .f., .t.)	    
	    
	    trbjgl->( dbgotop() )
	    while trbjgl->( !eof() )
	    	IncProc()	    	                                                    
	    	cDescVg := posicione("jah",1,xfilial("JAH")+trbjgl->jgl_codcur,"jah_desc")
	    	cDesUni := posicione("ja3",1,xfilial("JA3")+trbjgl->jgl_unidad,"ja3_desloc")
	    	cDesTur := Tabela("F5",trbjgl->jgl_turno,.f.)
	    	cNomeAl := posicione("ja2",1,xfilial("JA2")+trbjgl->jgl_numra,"ja2_nome")
			qrycur->( aAdd( aCols, {'LBOK',trbjgl->jgl_num,trbjgl->jgl_numra,cNomeAl,trbjgl->jgl_codcur,cDescVg,cDesUni,cDesTur,.f. } ) )					
			trbjgl->( dbskip() )	
		end
	endif	
	qrycur->( dbSkip() )
end
qrycur->( dbCloseArea() ) 
if Select("TRBJGL") > 0
	trbjgl->( dbCloseArea() )
endif
dbSelectArea("JA2")

if Empty( aCols )
	aAdd( aCols, Array(Len(aHeader)+1) )
	for i := 1 to len( aHeader )
		aCols[1,i] := &( aHeader[i,12] )
	next i	
	aCols[1,len(aHeader)+1] := .F.
endif
aCols := aSort( aCols,,, {|x,y| x[1]+x[2] < y[1]+y[2]} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o componente refresh do MsSelect()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if oGetD <> nil
	oGetD:oBrowse:Refresh()
endif
if lFilCur
	aCursos := aSort( aCursos )
endif
CursorArrow()

Return aCursos 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501MarkAl  ºAutor  ³Denis D. Almeida    º Data ³  08/11/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina que dispara a marcacao de todos os cursos vigentes     º±±
±±º          ³gerados no processo de filtro                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional						                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A501MarkAl( lChk )
Local i
for i := 1 to len( aCols )
	GDFieldPut( "JAH_CHECK", if( lChk, 'LBOK', 'LBNO' ), i )
next i
Return        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501RunLotºAutor  ³Denis D. Almeida    º Data ³  08/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua chamada de rotina de Gravação em Lote                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501RunLot()  
local lRet := .t.
local i    := 0  
local nOpc := 7   
local aArea:= GetArea()
if valtype(oGetD) != "U"      
	jgl->( dbsetorder(1) )
	for i := 1 to len(aCols)
		if aCols[i,1] == 'LBOK' //Somente itens selecionados
			if jgl->( dbseek( xfilial("JGL")+Padr(aCols[i,2],tamsx3("jgl_num")[1]) ) )
				Processa( {|| lRet := A501Proces(jgl->jgl_num,jgl->jgl_codcur,jgl->jgl_curso,jgl->jgl_numra,jgl->jgl_versao,jgl->jgl_sitfim,nOpc) },STR0088)  // // //"Inicio do processamento em Lote..."
			endif
		endif
	next i
endif
RestArea(aArea)
return lRet       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC501VigenºAutor  ³Denis D. Almeida    º Data ³  08/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Facilitador para inclusão de Vigências à Alunos selecionadosº±±
±±º          ³gerando cabeçalho de Digitação do Histórico                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC501Vigen(cAlias, nReg, nOpc)

Local cTitTela      := STR0089					 // // //"Alocação de Vigências"
Local cGrupo		:= Space(nTamGrupo)
Local cUnidF		:= Space(nTamUnid)
Local cTurnoF		:= Space(nTamTurno)
Local cAnoF			:= Space(nTamAno)
Local cPeriodF	    := Space(nTamPeriod)
Local cPerLetF   	:= Space(nTamPerlet)
Local cTurmaF		:= Space(nTamTurma)
Local cBtn3         := Space(01)
Local cBtn4         := Space(01)
Local lChkV         := .F.
Local oGrpV,oSay1,oCursoF,oSay4,oUnidF,oSay5,oTurnoF,oDescF,oSay2,oSay3,oAnoF,oPeriodF,oSay6,oPerLetF,oSay0,oGrupoF,oSay8,oTurmaF,oChkAll
Local aGrupos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FC"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_GRUPO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aCursos		:= {""}
Local aTurnos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "F5"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_TURNO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aUnidades		:= aSort( ACToArray( "JA3" /*cAlias*/, 1/*nIndex*/,     /*cChave sem filial*/, {|| PadR(JA3->JA3_DESLOC,200)+JA3->JA3_CODLOC }/*bRet*/, .T./*lBranco*/, {|| JA3->JA3_TIPO == "1" }/*bFiltro*/) )
Local cTipAlu		:= ""
Local aCampos       := {} // utilizado para definir campos que serao exibidos no MsMark
Local aCamposUsr	:= {} // utilizado para armazenar campos de usuário, que aparecerão no MsMark
Local aStruct		:= {}
Local i
Local k
Local cGrpDesc		:= Space(TamSX3("JAH_DGRUPO")[1])
Local cCurDesc		:= Space(TamSX3("JAF_DESC")[1]  )
Local cDescUnid		:= Space(TamSX3("JAH_DUNID")[1] )
Local cDescTurno	:= Space(TamSX3("JAH_DTURNO")[1])
//******************************************************************************************************************
// O Ano Letivo e o Periodo do Ano sao obtidos atraves de um parametro, onde o usuario informa o periodo corrente
//******************************************************************************************************************
Local cAnoLet := GetNewPar( "MV_ACANOCR", Space(4) )  //Parametro que controla o Ano Letivo corrente
Local cPerAno := GetNewPar( "MV_ACPERCR", Space(2) )  //Parametro que controla o Periodo do Ano corrente
Local nCol    := 182

Private oDlgVigenc, oGetD
Private aHeader		:= {}
Private aCols		:= {}
Private aRotina		:= { {"","",0,1}, {"","",0,2}, {"","",0,3}, {"","",0,4} }
Private cCursoF		:= Space(nTamCurso)
Private lCombo		:= .t.

// Ajustes de dicionario
AjustaSX()
aAdd( aCampos, { "JAH_CHECK" , "'LBOK'"		, " " } )
aAdd( aCampos, { "JAH_CODIGO", ""			, "Cur.Vigente" } )
aAdd( aCampos, { "JAH_DESC"  , ""			, "Descricao"} )
aAdd( aCampos, { "JAH_DUNID" , ""			, "Unidade" } )	
aAdd( aCampos, { "JAH_TURNO" , ""			, "Turno" } )	
aAdd( aCampos, { "JAR_PERLET" , ""			, "Semestre" } )
//Ponto de Entrada que permite o usuário adicionar campos de usuário na tela, que serão
//tratados e gravados no ponto de entrada AC682Grv.
If ExistBlock( "Ac501Cpo2" )
	aCamposUsr := ExecBlock( "Ac501Cpo2", .F., .F.)
	for k := 1 to len( aCamposUsr )
		aAdd(aCampos,{aCamposUsr[k,1], aCamposUsr[k,2], aCamposUsr[k,3]})
	next k
Endif

SX3->( dbSetOrder(2) )
for i := 1 to len( aCampos )
	if SX3->( dbSeek( aCampos[i,1] ) )
		aAdd( aHeader, {	aCampos[i,3],;
		SX3->X3_CAMPO,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,; 		
		iif(alltrim(aCampos[i,1])=="JAH_CHECK","A501Mark3()",SX3->X3_VALID),;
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo de trabalho para selecao de usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgVigenc := MSDIALOG():Create()
oDlgVigenc:cName := "oDlgVigenc"
oDlgVigenc:cCaption := cTitTela
oDlgVigenc:nLeft := 0
oDlgVigenc:nTop := 0
oDlgVigenc:nWidth := 750
oDlgVigenc:nHeight := 495
oDlgVigenc:lShowHint := .F.
oDlgVigenc:lCentered := .T.

oGrpV := TGROUP():Create(oDlgVigenc)
oGrpV:cName := "oGrpV"
oGrpV:cCaption := "Filtros"
oGrpV:nLeft := 4
oGrpV:nTop := 15
oGrpV:nWidth := 730
oGrpV:nHeight := 118
oGrpV:lShowHint := .F.
oGrpV:lReadOnly := .F.
oGrpV:Align := 0
oGrpV:lVisibleControl := .T.

if lCombo
	TSay():New(  34/2/*<nRow>*/, 268/2/*<nCol>*/, {|| STR0085 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )//Curso // // //"Curso"
else
	TSay():New(  34/2/*<nRow>*/, 314/2/*<nCol>*/, {|| STR0085 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Curso // // //"Curso"
	TSay():New(  34/2/*<nRow>*/, 160/2/*<nCol>*/, {|| STR0028 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao // // //"Descrição"
	TSay():New(  34/2/*<nRow>*/, 380/2/*<nCol>*/, {|| STR0028 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao // // //"Descrição"
	TSay():New(  78/2/*<nRow>*/, 78/02/*<nCol>*/, {|| STR0028 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao // // //"Descrição"
	TSay():New(  78/2/*<nRow>*/, 362/2/*<nCol>*/, {|| STR0028 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao // // //"Descrição"
endif

TSay():New(  34/2/*<nRow>*/, 014/2/*<nCol>*/,  {|| STR0086 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  90/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Ano/Período // // //"Ano/Período"
TSay():New(  34/2/*<nRow>*/, 098/2/*<nCol>*/,  {|| STR0087 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Grupo // // //"Grupo"
TSay():New(  78/2/*<nRow>*/, 14/2/*<nCol>*/,   {|| STR0030 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Unidade // // //"Unidade"
TSay():New(  78/2/*<nRow>*/, 300/2/*<nCol>*/,  {|| STR0029 }	/*<{cText}>*/, oDlgVigenc/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Turno // // //"Turno"
//ano letivo
oAnoF := TGET():Create(oDlgVigenc)
oAnoF:cName := "oAnoF"
oAnoF:nLeft := 14
oAnoF:nTop := 50
oAnoF:nWidth := 48
oAnoF:nHeight := 21
oAnoF:lShowHint := .F.
oAnoF:lReadOnly := .F.
oAnoF:Align := 0
oAnoF:cVariable := "cAnoLet"
oAnoF:bSetGet := {|u| If(PCount()>0,cAnoLet:=u,cAnoLet) }
oAnoF:lVisibleControl := .T.
oAnoF:lPassword := .F.
oAnoF:lHasButton := .F.
oAnoF:bChange := {|| Eval( oGrupoF:bChange ) }

//periodo letivo
oPeriodF := TGET():Create(oDlgVigenc)
oPeriodF:cName := "oPeriodF"
oPeriodF:nLeft := 64
oPeriodF:nTop := 50
oPeriodF:nWidth := 24
oPeriodF:nHeight := 21
oPeriodF:lShowHint := .F.
oPeriodF:lReadOnly := .F.
oPeriodF:Align := 0
oPeriodF:cVariable := "cPerAno"
oPeriodF:bSetGet := {|u| If(PCount()>0,cPerAno:=u,cPerAno) }
oPeriodF:lVisibleControl := .T.
oPeriodF:lPassword := .F.
oPeriodF:lHasButton := .F.
oPeriodF:bChange := {|| Eval( oGrupoF:bChange ) }

if lCombo
	//grupos
	oGrupoF := TCOMBOBOX():Create(oDlgVigenc)
	oGrupoF:cName := "oGrupoF"
	oGrupoF:nLeft := 98
	oGrupoF:nTop := 50
	oGrupoF:nWidth := 160
	oGrupoF:nHeight := 21
	oGrupoF:lShowHint := .F.
	oGrupoF:lReadOnly := .F.
	oGrupoF:Align := 0
	oGrupoF:cVariable := "cGrupo"
	oGrupoF:bSetGet := {|u| If(PCount()>0,cGrupo:=u,cGrupo) }
	oGrupoF:lVisibleControl := .T.
	oGrupoF:aItems := aGrupos
	oGrupoF:nAt := 0
	oGrupoF:bChange := {|| aCursos := AC501VCurs( oGetD, cAnoLet, cPerAno, cGrupo, cCursoF, cUnidF, cTurnoF, @aCursos ), oCursoF:aItems := aClone( aCursos ), oCursoF:Refresh() }
	
	//cursos
	oCursoF := TCOMBOBOX():Create(oDlgVigenc)	
	oCursoF:cName := "oCursoF"
	oCursoF:nLeft := 268
	oCursoF:nTop := 50
	oCursoF:nWidth := 450
	oCursoF:nHeight := 21
	oCursoF:lShowHint := .F.
	oCursoF:lReadOnly := .F.
	oCursoF:Align := 0
	oCursoF:cVariable := "cCursoF"
	oCursoF:bSetGet := {|u| If(PCount()>0,cCursoF:=u,cCursoF) }
	oCursoF:lVisibleControl := .T.
	oCursoF:aItems := aCursos
	oCursoF:nAt := 0
	oCursoF:bChange := {|| AC501VCurs( oGetD, cAnoLet, cPerAno, cGrupo, cCursoF , cUnidF, cTurnoF ) }
	oCursoF:bWhen := {|| !Empty(cGrupo) }
	
	//unidades
	oUnidF := TCOMBOBOX():Create(oDlgVigenc)
	oUnidF:cName := "oUnidF"
	oUnidF:nLeft := 14
	oUnidF:nTop := 94
	oUnidF:nWidth := 275
	oUnidF:nHeight := 21
	oUnidF:lShowHint := .F.
	oUnidF:lReadOnly := .F.
	oUnidF:Align := 0
	oUnidF:cVariable := "cUnidF"
	oUnidF:bSetGet := {|u| If(PCount()>0,cUnidF:=u,cUnidF) }
	oUnidF:lVisibleControl := .T.
	oUnidF:aItems := aUnidades
	oUnidF:nAt := 0
	oUnidF:bChange := {|| AC501VCurs( oGetD, cAnoLet, cPerAno, cGrupo, cCursoF, cUnidF, cTurnoF ) }
	oUnidF:bWhen := {|| !Empty(cGrupo) }
	
	//turno
	oTurnoF := TCOMBOBOX():Create(oDlgVigenc)
	oTurnoF:cName := "oTurnoF"
	oTurnoF:nLeft := 300
	oTurnoF:nTop := 94
	oTurnoF:nWidth := 190
	oTurnoF:nHeight := 21
	oTurnoF:lShowHint := .F.
	oTurnoF:lReadOnly := .F.
	oTurnoF:Align := 0
	oTurnoF:cVariable := "cTurnoF"
	oTurnoF:bSetGet := {|u| If(PCount()>0,cTurnoF:=u,cTurnoF) }
	oTurnoF:lVisibleControl := .T.
	oTurnoF:aItems := aTurnos
	oTurnoF:nAt := 0
	oTurnoF:bChange := {|| AC501VCurs( oGetD, cAnoLet, cPerAno, cGrupo, cCursoF, cUnidF, cTurnoF ) }
	oTurnoF:bWhen := {|| !Empty(cGrupo) }		
	
else
	/***************************************************************************************************/
	
	oGrupoF := TGET():Create(oDlgVigenc)
	oGrupoF:cName := "oGrupoF"
	oGrupoF:nLeft := 98
	oGrupoF:nTop := 50
	oGrupoF:nWidth := 48
	oGrupoF:nHeight := 21
	oGrupoF:lShowHint := .F.
	oGrupoF:lReadOnly := .F.
	oGrupoF:Align := 0
	oGrupoF:cVariable := "cGrupo"
	oGrupoF:bSetGet := {|u| If(PCount()>0,cGrupo:=u,cGrupo) }
	oGrupoF:lVisibleControl := .T.
	oGrupoF:lPassword := .F.
	oGrupoF:lHasButton := .F.
	oGrupoF:cF3 := "FC"
	oGrupoF:bValid  := {|| ExistCpo("SX5","FC"+cGrupo) .and. Eval({|| cGrpDesc := if( Empty(cGrupo),"", Tabela("FC",cGrupo,.F.)),.T.} ),oCursoF:SetFocus() }
	
	oGrpDesc := TGET():Create(oDlgVigenc)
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
	
	/********************************************** curso padrao **********************************/
	oCursoF := TGET():Create(oDlgVigenc)
	oCursoF:cF3 := "JAF"
	oCursoF:cName := "oCursoF"
	oCursoF:nLeft := 314
	oCursoF:nTop := 50
	oCursoF:nWidth := 48
	oCursoF:nHeight := 21
	oCursoF:lShowHint := .F.
	oCursoF:lReadOnly := .F.
	oCursoF:Align := 0
	oCursoF:cVariable := "cCursoF"
	oCursoF:bSetGet := {|u| If(PCount()>0,cCursoF:=u,cCursoF) }
	oCursoF:lVisibleControl := .T.
	oCursoF:lPassword := .F.
	oCursoF:lHasButton := .F.
	oCursoF:bWhen := {|| !Empty(cGrupo) }
	oCursoF:bValid := {|| (Empty(cCursoF) .or. ExistCpo("JAF",cCursoF,1)) .and. Eval( {|| cCurDesc := if( Empty(cCursoF), "", Posicione("JAF",1,xFilial("JAF")+cCursoF,"JAF_DESC") ) , .T.} ) .and. AC501VCurs( oGetD, cAnoLet, cPerAno, cGrupo, cCursoF, cUnidF, cTurnoF ),oUnidF:SetFocus() }
	
	oCurDesc := TGET():Create(oDlgVigenc)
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
	
	//************************************************unidades
	oUnidF := TGET():Create(oDlgVigenc)
	oUnidF:cName := "oUnidF"
	oUnidF:cF3 := "JA3"
	oUnidF:nLeft := 14
	oUnidF:nTop := 94
	oUnidF:nWidth := 48
	oUnidF:nHeight := 21
	oUnidF:lShowHint := .F.
	oUnidF:lReadOnly := .F.
	oUnidF:Align := 0
	oUnidF:cVariable := "cUnidF"
	oUnidF:bSetGet := {|u| If(PCount()>0,cUnidF:=u,cUnidF) }
	oUnidF:lVisibleControl := .T.
	oUnidF:bWhen := {|| !Empty(cGrupo) }
	oUnidF:lPassword := .F.
	oUnidF:lHasButton := .F.
	oUnidF:bValid := {|| (Empty(cUnidF) .or. ExistCpo("JA3",cUnidF)) .and. Eval( {|| cDescUnid := if( Empty(cUnidF), "", Posicione("JA3",1,xFilial("JA3")+cUnidF, "JA3_DESLOC") ) , .T.} ) .and. AC501VCurs( oGetD, cAnoLet, cPerAno, cGrupo, cCursoF, cUnidF, cTurnoF ),oTurnoF:SetFocus() }
	
	oDescUnid := TGET():Create(oDlgVigenc)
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
	
	//turno
	oTurnoF := TGET():Create(oDlgVigenc)
	oTurnoF:cName := "oTurnoF"
	oTurnoF:cF3 := "F5"
	oTurnoF:nLeft := 301
	oTurnoF:nTop := 94
	oTurnoF:nWidth := 49
	oTurnoF:nHeight := 21
	oTurnoF:lShowHint := .F.
	oTurnoF:lReadOnly := .F.
	oTurnoF:Align := 0
	oTurnoF:cVariable := "cTurnoF"
	oTurnoF:bSetGet := {|u| If(PCount()>0,cTurnoF:=u,cTurnoF) }
	oTurnoF:lVisibleControl := .T.
	oTurnoF:bWhen := {|| !Empty(cGrupo) }
	oTurnoF:bValid := {|| (Empty(cTurnoF) .or. ExistCpo("SX5","F5"+cTurnoF)) .and. Eval({|| cDescTurno := if(Empty(cTurnoF),"", Tabela("F5",cTurnoF,.F.)),.T.}) .and. AC501VCurs( oGetD, cAnoLet, cPerAno, cGrupo, cCursoF, cUnidF, cTurnoF ),oGetD:oBrowse:Setfocus() }
	
	oDescTurno := TGET():Create(oDlgVigenc)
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
	
endif

oChkAll := TCHECKBOX():Create(oDlgVigenc)
oChkAll:cName := "oChkAll"
oChkAll:cCaption := "Marcar todas Digitações de Histórico" // Marcar todos os cursos
oChkAll:nLeft := 4
oChkAll:nTop := 130
oChkAll:nWidth := 210
oChkAll:nHeight := 17
oChkAll:lShowHint := .F.
oChkAll:lReadOnly := .F.
oChkAll:cVariable := "lChkV"
oChkAll:bSetGet := {|u| If(PCount()>0,lChkV:=u,lChkV) }
oChkAll:Align := 0
oChkAll:lVisibleControl := .T.
oChkAll:bChange := {|| A501Mark3(lChkV), oGetD:oBrowse:Refresh() }

oGetD := MsGetDados():New(76, 2, 215, 368, 4,,,, .T., {"JAH_CHECK"}, , ,501 , , , ,, oDlgVigenc )
oGetD:oBrowse:bChange:={||A501Mark3(lChkV),oGetD:oBrowse:Refresh()}

oAnoF:Refresh()
oPeriodF:Refresh()
//botao Gerar Historico de Digitação em Lote
oSBtn1:= SBUTTON():Create(oDlgVigenc)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := "Selecionar Alunos >>"
oSBtn1:nLeft := 400
oSBtn1:nTop := 440
oSBtn1:nWidth := 200
oSBtn1:nHeight := 22
oSBtn1:lShowHint := .F.
oSBtn1:lReadOnly := .F.
oSBtn1:Align := 0
oSBtn1:cVariable := "cBtn3"
oSBtn1:bSetGet := {|u| If(PCount()>0,cBtn3:=u,cBtn3) }
oSBtn1:lVisibleControl := .T.
oSBtn1:nType := 1
oSBtn1:bLClicked := {|| Processa( {|| A501LstAlu(aCols) },"Efetuando seleção dos Alunos..." ) }

//botao cancelar
oSBtn2:= SBUTTON():Create(oDlgVigenc)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "Cancelar" // "Cancelar"
oSBtn2:nLeft := oSBtn1:nLeft+oSBtn1:nWidth+5
oSBtn2:nTop := 440
oSBtn2:nWidth := 132
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:cVariable := "cBtn4"
oSBtn2:bSetGet := {|u| If(PCount()>0,cBtn4:=u,cBtn4) }
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 2        	
oSBtn2:bLClicked := {|| oDlgVigenc:End() }

activate msdialog oDlgVigenc

return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC501CursoºAutor  ³Denis d. Almeida    º Data ³  08/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Listagem de Curso Padrao e Vigencias                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC501VCurs( oGetD, cAnoLet, cPerAno, cGrupo, cCursoF, cUnidF, cTurnoF, aCursos )

local cQuery   := ""
local cQuery2  := ""
local nValor   := 0
local lFilCur  := aCursos <> nil
local i
local cDescVg  := ""
local cDesUni  := ""
local cDesTur  := ""
local cNomeAl  := ""

default lFilCur := .F.
default aCursos := {}

aCols := {}
CursorWait()
if lCombo
	cGrupo := iif( !Empty(cGrupo), Substr(cGrupo,201)	, "" )
	cCursoF := iif( !Empty(cGrupo), Substr(cCursoF,201)	, "" )
	cUnidF  := iif( !Empty(cUnidF),  Substr(cUnidF ,201)	, "" )
	cTurnoF := iif( !Empty(cTurnoF), Substr(cTurnoF,201)	, "" )
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array com os cursos vigentes ativos do ano e periodo passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select jah_codigo, jah_desc, jaf_regime, ja3_desloc, jar_anolet, jar_perlet, x5_descri"
if lFilCur
	cQuery += ", jaf_cod, jaf_desc"
endif
cQuery += "  from " + retsqlname("jar") + " jar, "
cQuery +=  retsqlname("jah")+ " jah, "
cQuery +=  retsqlname("jaf")+ " jaf, "
cQuery +=  retsqlname("ja3")+ " ja3, "
cQuery +=  retsqlname("sx5")+ " sx5  "
cQuery += " where jar_filial = '" + xfilial("JAR") + "' and jar.d_e_l_e_t_ = ' '"
cQuery += "   and jah_filial = '" + xfilial("JAH") + "' and jah.d_e_l_e_t_ = ' '"
cQuery += "   and jaf_filial = '" + xfilial("JAF") + "' and jaf.d_e_l_e_t_ = ' '"
cQuery += "   and ja3_filial = '" + xfilial("JA3") + "' and ja3.d_e_l_e_t_ = ' '"
cQuery += "   and x5_filial  = '" + xfilial("SX5") + "' and sx5.d_e_l_e_t_ = ' '" 
cQuery += "   and jar_anolet = '" + cAnoLet + "'"
cQuery += "   and jar_period = '" + cPerAno + "'"
cQuery += "   and jaf_cod    = jah_curso "
cQuery += "   and jaf_versao = jah_versao "
cQuery += "   and jah_codigo = jar_codcur "
cQuery += "   and ja3_codloc = jah_unidad "
cQuery += "   and x5_tabela  = 'F5' "
cQuery += "   and x5_chave   = jah_turno "
if !Empty( cGrupo )
	cQuery += "   and jah_grupo  = '" + cGrupo + "'"
endif
if !Empty( cCursoF )
	cQuery += "   and jah_curso  = '" + cCursoF + "'"
endif
if !Empty( cTurnoF )
	cQuery += "   and jah_turno  = '" + cTurnoF + "'"
endif
if !Empty( cUnidF )
	cQuery += "   and jah_unidad = '" + cUnidF + "'"
endif
cQuery += "  order by jah_desc "
cQuery := ChangeQuery( cQuery )
dbUseArea( .t., "Topconn", TCgenqry(,,cQuery),"QRYCUR", .f., .t.)

while qrycur->( !eof() )
	if lFilCur
		if aScan( aCursos, padr(qrycur->jaf_desc, 200)+qrycur->jaf_cod ) == 0
			aAdd( aCursos, padr(qrycur->jaf_desc, 200)+qrycur->jaf_cod )
		endif
	else
		qrycur->( aAdd( aCols, { 'LBNO', qrycur->jah_codigo, qrycur->jah_desc, qrycur->ja3_desloc, qrycur->x5_descri, qrycur->jar_perlet, .f. } ) )
	endif	
	qrycur->( dbSkip() )
end
qrycur->( dbCloseArea() ) 
dbSelectArea("JA2")

if Empty( aCols )
	aAdd( aCols, Array(Len(aHeader)+1) )
	for i := 1 to len( aHeader )
		aCols[1,i] := &( aHeader[i,12] )
	next i	
	aCols[1,len(aHeader)+1] := .F.
endif
aCols := aSort( aCols,,, {|x,y| x[1]+x[2] < y[1]+y[2]} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o componente refresh do MsSelect()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if oGetD <> nil
	oGetD:oBrowse:Refresh()
endif
if lFilCur
	aCursos := aSort( aCursos )
endif
CursorArrow()

Return aCursos   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501Mark3   ºAutor  ³Denis D. Almeida    º Data ³  08/11/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina que dispara a marcacao de todos os cursos vigentes     º±±
±±º          ³gerados no processo de filtro                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional						                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A501Mark3( lChk )

Local i := 0
default lChk := .f.

for i := 1 to len( aCols )	
	aCols[i,1] := 'LBNO'
next i
for i := 1 to len( aCols )
	GDFieldPut( "JAH_CHECK", if( lChk, 'LBOK', 'LBNO' ), i )
next i   

Return .t. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501LstAluºAutor  ³Denis D. Almeida    º Data ³  08/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Listagem de Alunos disponíveis para criação de cabeçalho    º±±
±±º          ³de Histórico - JGL                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501LstAlu(aCols)

Local oMark, oDlgSel, oOrder
Local cAlias	 := Alias()
Local nOpca		 := 0
Local cQuery	 := ""
Local aStru		 := {}
Local aCpos		 := {}
Local cMark		 := GetMark()
Local cTrb		 := ""
Local lInverte	 := .f.
Local aCores	 := { {"BR_VERDE", STR0090}, {"BR_AMARELO", STR0091} }	//"Matriculado"###"Pré-matriculado" //### //### //"Efetivo"###"Provisório"
Local aButtons 	 := { {"BRANCO", { || BrwLegenda( STR0012, STR0092, aCores) }, STR0012} }	//### //######### //######"Situaçào"###"Legenda" //"Legenda"###"Alunos"###"Situaçào"###"Legenda"
Local cOrder	 := STR0094 // // //"R.A."
Local aOrders	 := {STR0094, STR0025} //### //### //"R.A."###"Nome"
Local aSubTurmas := {}
Local lChkV2     := .f.
Local oChkAl2 
Local cCursoPd   := "" 
Local lAlun
Local nCont      := 0
//Estrutura
aAdd( aStru, { "OK"        , "C", 2                      , 0 } )
aAdd( aStru, { "JA2_STATUS", "C", 10                     , 0 } )
aAdd( aStru, { "JA2_NUMRA" , "C", TamSX3("JA2_NUMRA")[1] , 0 } )
aAdd( aStru, { "JA2_NOME"  , "C", TamSX3("JA2_NOME")[1]  , 0 } )
//Campos que aparecerão na Mark
aAdd( aCpos, { "OK"        ,, " "		  , "" 	 } )
aAdd( aCpos, { "JA2_NUMRA" ,, STR0095		  , "" 	 } ) // // //"RA"
aAdd( aCpos, { "JA2_NOME"  ,, STR0025	  , "@!" } )                                                                                                                 // // //"Nome"
cTrb := CriaTrab( aStru, .T. )

If Select("TRB") > 0  // Se a area estiver aberta, fecha e abre novamente
	TRB->( dbCloseArea() )
EndIf

dbUseArea( .T., "DBFCDX", cTrb, "TRB", .F., .F. )
cIndTRB1 := Left(cTrb,7)+"A"
cIndTRB2 := Left(cTrb,7)+"B"
IndRegua("TRB",cIndTRB1,"DESCEND(JA2_STATUS)+JA2_NUMRA")
IndRegua("TRB",cIndTRB2,"DESCEND(JA2_STATUS)+JA2_NOME")
dbClearIndex()
dbSetIndex(cIndTRB1 + OrdBagExt())
dbSetIndex(cIndTRB2 + OrdBagExt())

cQuery := " select "   
cQuery += "      ja2.ja2_numra, "
cQuery += " 	 ja2.ja2_nome, "
cQuery += " 	 ja2.ja2_status "
cQuery += "     from "+retsqlname("ja2")+" ja2, "+retsqlname("jgl")+" jgl "
cQuery += "    where ja2.ja2_filial='"+xfilial("JA2")+"' "
cQuery += "      and ja2.d_e_l_e_t_=' ' "
cQuery += "      and jgl.jgl_filial='"+xfilial("JGL")+"' "
cQuery += "      and jgl.d_e_l_e_t_=' ' "
cQuery += "      and jgl.jgl_status='1' " 
cQuery += "      and jgl.jgl_curso ='"+subs(cCursoF,201)+"' "  
cQuery += "      and ja2.ja2_numra = jgl.jgl_numra " 
cQuery += " group by "
cQuery += " 	 ja2.ja2_numra, "
cQuery += " 	 ja2.ja2_nome, "
cQuery += " 	 ja2.ja2_status "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
QRY->( dbEval( { || nCont++} ) )

ProcRegua(nCont)

QRY->( DbGoTop() )
while QRY->( !eof() )
	IncProc()
	RecLock( "TRB", .T. )
	TRB->JA2_STATUS := if( qry->ja2_status == "1", "BR_VERDE","BR_AMARELO" )
	TRB->JA2_NUMRA  := qry->ja2_numra
	TRB->JA2_NOME   := qry->ja2_nome
	TRB->( msUnlock() )
	QRY->( dbSkip() )
end
QRY->( dbCloseArea() )

TRB->( dbGoTop() )
define msDialog oDlgSel title STR0096    from 00,00 to 400,600 pixel     // // //"Seleção de Alunos"
@ 15,03 say STR0097 size 200,008 of oDlgSel pixel // // //"Ordenar por:"
@ 25,03 combobox oOrder var cOrder items aOrders size 125,08 of oDlgSel pixel valid ( TRB->( dbSetOrder( oOrder:nAt ) ), TRB->( dbGoTop() ), oMark:oBrowse:Refresh(), .T. )

oChkAl2 := TCHECKBOX():Create(oDlgSel)
oChkAl2:cName := "oChkAll"
oChkAl2:cCaption := STR0098 // // //"Marcar todos Alunos"
oChkAl2:nLeft := 300
oChkAl2:nTop := 50
oChkAl2:nWidth := 210
oChkAl2:nHeight := 17
oChkAl2:lShowHint := .F.
oChkAl2:lReadOnly := .F.
oChkAl2:cVariable := "lChkV"
oChkAl2:bSetGet := {|u| If(PCount()>0,lChkV2:=u,lChkV2) }
oChkAl2:Align := 0
oChkAl2:lVisibleControl := .T.
oChkAl2:bChange := {|| lMarcado:=A501MkAll( cMark, lChkV2 ), oMark:oBrowse:Refresh() }     

@ 40,03 say STR0099 size 200,008 of oDlgSel pixel // // //"Selecione os alunos - Vincular com Vigência"

oMark := MsSelect():New( "TRB", "OK", "JA2_STATUS = '1'", aCpos, @lInverte, @cMark, { 050, 002, 200, 300 } ,,, oDlgSel )
oMark:oBrowse:lHasMark    := .T.
oMark:oBrowse:lCanAllMark := .F.
oMark:oBrowse:aColumns[1]:bData := {|SETVAL| IF(SETVAL==NIL, TRB->JA2_STATUS, TRB->JA2_STATUS:= SETVAL )}
oMark:bAval := {|| AC501Mark( cMark ), oMark:oBrowse:Refresh() }
oMark:oBrowse:Refresh()
activate msDialog oDlgSel on init EnchoiceBar( oDlgSel, { || (nOpca := 1, oDlgSel:end()) },{|| (nOpca := 0, oDlgSel:end()) },,aButtons) center
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gerando cabeçalho de Digitação de Histórico para Alunos³
//³selecionados.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpca == 1 
	Processa( {|| A501CabJGL(aCols) },STR0100)	 // // //"Inicio da Gravação do Header/Digitação..."
endif

TRB->( dbCloseArea() )
FErase( cTrb+GetDBExtension() )
FErase( cIndTRB1+OrdBagExt())
FErase( cIndTRB2+OrdBagExt())
dbSelectArea( cAlias )

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501MkAll    ºAutor  ³Denis D. Almeida    º Data ³ 08/11/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca todos os alunos 										 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Digitação de Historico                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501MkAll( cMark, lMarcado, oDlgSel )

Local lOk := .t.
Local nRecno := Recno()

TRB->( dbGoTop() )
While ! TRB->(Eof())
	RecLock( "TRB", .F. )
	TRB->OK := if( TRB->OK == cMark, "", cMark )
	TRB->( msUnlock() )
	TRB->( dbSkip() )
EndDo
dbGoTo(nRecno)          

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC501Mark ºAutor  ³Denis D. Almeida    º Data ³ 08/11/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca ou desmarca um aluno para a Vigencia selecionada      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Digitação de Histórico                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC501Mark( cMark )

Local lOk := TRB->OK == cMark
RecLock( "TRB", .F. )
TRB->OK := if( TRB->OK == cMark, "", cMark )
TRB->( msUnlock() )
Return lOk


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501CabJGLºAutor  ³Denis D. Almeida    º Data ³  09/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gerando Cabeçalho de Digitação de Historico da tabela JGL   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501CabJGL()                                                     

Local nRecno 	:= Recno()
Local i		 	:= 0
Local nSaveSX8  := GetSX8Len()
local cQuery 	:= ""
local cAlias 	:= GetNextAlias() 
local lExistjgl := .f. 
local cQuery2   := ""

ProcRegua(len(aCols))
for i := 1 to len(aCols)
	if aCols[i,1] == 'LBOK' //Curso Vigente selecionado
		jgl->( dbsetorder(1) )
		TRB->( dbGoTop() )
		While !TRB->(Eof())
			if !empty(TRB->OK)
				lExistjgl := .f.
				cQuery := " select  count(*) totjgl "
				cQuery += "    from "+retsqlname("jgl")+" jgl "
				cQuery += "   where jgl.jgl_filial='"+xfilial("JGL")+"' "
				cQuery += "     and jgl.d_e_l_e_t_=' ' "
				cQuery += "     and jgl.jgl_numra='"+trb->ja2_numra+"'	 "
				cQuery := ChangeQuery(cQuery)
				if Select(cAlias) > 0
					(cAlias)->( dbCloseArea() )
					dbselectArea("jgl")
				endif
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
				
				(cAlias)->( dbgotop() )
				if (cAlias)->( !eof() ) .and. (cAlias)->totjgl > 0
					lExistjgl := .t.
				endif
				(cAlias)->( dbCloseArea() )
				dbselectArea("jgl")
								
				IncProc(STR0101+alltrim(trb->ja2_numra)) // // //"Efetuando gravação para o Aluno "
				//Casos onde já exista jgl e que somente deve-se efetuar o vínculo da Vigencia
				if lExistjgl                                      
					cQuery2 := " UPDATE "+retsqlname("jgl")+" "
  					cQuery2 += "  SET JGL_CODCUR='"+aCols[i,2]+"', "
  					cQuery2 += "  JGL_CURSO ='"+posicione("jah",1,xfilial("JAH")+aCols[i,2],"jah_curso")+"', "
  					cQuery2 += "  JGL_VERSAO='"+posicione("jah",1,xfilial("JAH")+aCols[i,2],"jah_versao")+"', " 
  					cQuery2 += "  JGL_DCURSO='"+posicione("jaf",1,xfilial("JAF")+posicione("jah",1,xfilial("JAH")+aCols[i,2],"jah_curso"),"jaf_desc")+"' "
					cQuery2 += "   WHERE JGL_FILIAL='"+xfilial("JGL")+"' "
					cQuery2 += "     AND D_E_L_E_T_=' ' "
					cQuery2 += "     AND JGL_NUMRA='"+trb->ja2_numra+"'	 "
					TcSqlExec( cQuery2 )
					TcSqlExec( "COMMIT" )
				else                                                                          
					//Casos onde não exista a tabela jgl
					reclock("jgl", .t.)
					jgl->jgl_filial := xfilial("JGL")
					jgl->jgl_status := "1"
					jgl->jgl_num    := GetSxeNum("JGL","JGL_NUM")
					jgl->jgl_numra  := trb->ja2_numra
					jgl->jgl_codcur := aCols[i,2]
					jgl->jgl_curso  := posicione("jah",1,xfilial("JAH")+aCols[i,2],"jah_curso")
					jgl->jgl_versao := posicione("jah",1,xfilial("JAH")+aCols[i,2],"jah_versao")
					jgl->jgl_dcurso := POSICIONE("JAF",1,xfilial("JAF")+JGL->JGL_CURSO,"JAF_DESC")
					jgl->jgl_unidad := posicione("jah",1,xfilial("JAH")+aCols[i,2],"jah_unidad")
					jgl->jgl_turno  := posicione("jah",1,xfilial("JAH")+aCols[i,2],"jah_turno")
					jgl->jgl_area   := posicione("jaf",1,xfilial("JAF")+jgl->jgl_curso,"jaf_area")
					jgl->jgl_regime := posicione("jaf",1,xfilial("JAF")+jgl->jgl_curso,"jaf_regime")
					jgl->jgl_criava := posicione("jaf",1,xfilial("JAF")+jgl->jgl_curso,"jaf_criava")
					jgl->jgl_sitfim := " "
					jgl->( msunlock() )
					While (GetSX8Len() > nSaveSX8)
						ConfirmSX8()
					End
				endif
			endif
			TRB->( dbskip() )
		EndDo
	endif
next i
dbGoTo(nRecno)

return .t.     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac501TOk  ºAutor  ³Denis D. Almeida    º Data ³  11/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua validação Final para inclusão nas tabelas JGM / JGL  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac501TOk()

local lRet 	 	 := .t.	
local cQuery 	 := ""
local cAlias 	 := GetNextAlias()
local i,z    	 := 0
local nPosSituac := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_SITUAC" })
Local nPosSitdis := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_SITDIS" })
Local nPosPerlet := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_PERLET" })
Local nPosHabili := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_HABILI" })
Local nPosDiscip := aScan(aHeaderTmp[oFolder:noption], { |x| x[2] == "JGM_CODDIS" })
local lExistVaz  := .f.
Local lPerLetOk  := .F.
Local lPerLetJGL := JGL->(FieldPos("JGL_PERLET")) > 0

//Não faz a verificação da situação quando está visualizando ou excluíndo o registro.
If nOpc1 != 2 .And. nOpc1 != 5
	for i := 1 to len(aGetTmp)
		for z := 1 to len(aGetTmp[i]:aCols)
			if aGetTmp[i]:oBrowse:lActive .and. (empty(aGetTmp[i]:aCols[z,nPosSituac]) .or. aGetTmp[i]:aCols[z,nPosSituac] == "6")
				If aGetTmp[i]:aCols[z,nPosSitdis] == "010" 
			   		lExistVaz := .t.
			   		exit 
			 	Endif
			endif
		next z	
	next i               
	//Existem situações não preenchidas
	if lExistVaz                       
		Aviso(STR0016,STR0108,{"OK"}) 	//"Existem Disciplinas com situação não definida no Grid de Digitação de Histórico."
		lRet := .f.
	endif
	If lRet .and. nOpc1 == 3 
		// verifica se foi apontado nota para todas as avaliaçoes que nao seja exame
		// e que a disciplina seja matriculado (sitdis = 010)
		lExistVaz	:= .F.
	
		For i := 1 To (Len(aGetTmp) )
			If aGetTmp[i]:oBrowse:lActive
				for z := 1 to len(aGetTmp[i]:aCols)
			   		If aGetTmp[i]:aCols[z,nPosSitdis] == "010"
			   			JBQ->( DbSetOrder(3) ) //JBQ_FILIAL, JBQ_CODCUR, JBQ_PERLET, JBQ_HABILI, JBQ_CODAVA, R_E_C_N_O_, D_E_L_E_T_
			   			JBQ->( DBSeek( xFilial("JBQ") +  cGetVigent + aGetTmp[i]:aCols[1][nPosPerlet] +  aGetTmp[i]:aCols[1][nPosHabili] ) )
			   			While JBQ->( !Eof() ) .and. JBQ->( JBQ_FILIAL + JBQ_CODCUR + JBQ_PERLET + JBQ_HABILI ) == xFilial("JBQ") +  cGetVigent + aGetTmp[i]:aCols[1][nPosPerlet] +  aGetTmp[i]:aCols[1][nPosHabili]
					 		If JBQ->JBQ_TIPO <> "2" 
					 			If Ascan(aAvalInc,  { |x| x[2] + Alltrim(UPPER(x[5])) + Alltrim(UPPER(x[7])) == JBQ->JBQ_PERLET +  Alltrim(UPPER(aGetTmp[i]:aCols[z,nPosDiscip])) +Alltrim(UPPER(JBQ->JBQ_CODAVA)) } )  == 0
				   					lExistVaz := .T. 
				  	 				Exit
				  	  			EndIf
					  		EndIf				
	                 		JBQ->( DBSkip() )
			   	   		Enddo
	            	EndIf
	        	Next z
	        EndIf
		Next i              
		If lExistVaz 
			Aviso(STR0016,STR0112,{"OK"}) 	//"Existe Avaliação sem apontamento."
			lRet := .f.
		endif
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não deixa o usuário confirmar a digitação,   ³ 
//³caso todos os períodos estejam desabilitados ³
//³para digitação.								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	For i := 1 To Len(aGetTmp)
    	If aGetTmp[i]:oBrowse:lActive
    		lPerLetOk := .T.
    		Exit
    	EndIf    
    Next i
	If !lPerLetOk
		Aviso("Aviso",STR0109,{"OK"}) 	//"O Histórico não poderá ser gravado, pois não existem períodos disponíveis para digitação."
		lRet := .F.
	EndIf
EndIf

If lRet
	If lRaNew
		JBE->(dbSetOrder(1))
		If JBE->(!dbSeek(xFilial("JBE")+cGetNumra+cGetVigent))
			If oComSitFn:nAt == 1 .And. nOpc1 != 2 .And. nOpc1 != 5		//Não selecionado
				Aviso("Aviso",STR0110,{"OK"})	//"O campo 'Situação Final' é de preenchimento obrigatório."
				lRet := .F.
			EndIf
		EndIf
	EndIf
	If lPerLetJGL .And. lRet
		If Empty(cGetPerLet) .And. nOpc1 != 2 .And. nOpc1 != 5
			Aviso("Aviso",STR0111,{"OK"})	//"O campo 'Período Letivo' é de preenchimento obrigatório."
			lRet := .F.
	    EndIf
		If lRet .And. Val(cGetPerLet) > Len(aGetTmp) .And. nOpc1 == 3
			Aviso("Aviso","O Período Letivo informado não possui no curso escolhido.",{"OK"})
			lRet := .F.
		EndIf			
	EndIf
EndIf

if lRet
	if nOpc1 == 3
		cQuery := " select  count(*) totjgl "
		cQuery += "    from "+retsqlname("jgl")+" jgl "
		cQuery += "   where jgl.jgl_filial='"+xfilial("JGL")+"' "
		cQuery += "     and jgl.d_e_l_e_t_=' ' "
		cQuery += "     and jgl.jgl_codcur='"+cGetVigent+"' "
		cQuery += "     and jgl.jgl_numra='"+cGetNumra+"'	 "
		cQuery := ChangeQuery(cQuery)
		if Select(cAlias) > 0
			(cAlias)->( dbCloseArea() )
			dbselectArea("jgl")
		endif
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
		(cAlias)->( dbgotop() )
		if (cAlias)->( !eof() ) .and. (cAlias)->totjgl > 0
			Aviso(STR0016,STR0102+alltrim(cGetNumra)+STR0103+alltrim(cGetVigent)+STR0104,{"OK"}) //######### //######### //"Aviso"###"Existe Digitação para o Aluno "###" no Curso "###" indicado.Deseja prosseguir ?"
			lRet := .f.
		endif
		(cAlias)->( dbCloseArea() )
		dbselectArea("jgl")
	endif
endif

return lRet           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac501GatGrºAutor  ³Denis D. Almeida    º Data ³  12/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua gatilhos relacionados aos filtros de tela            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac501GatGr()

Local lPerLetJGL := JGL->(FieldPos("JGL_PERLET")) > 0
Local aCursos    := {}
Local cVersaoJAH := "" 

If JBE->(!dbSeek(xFilial("JBE")+cGetNumra))
	lRaNew := .T.
Endif	
if oGetNumra:lModified
	lMatriculado := .F.
	lPreMatric	 := .F.
	lRaNew		 := .F.
	cGetNumra    := &(readvar())
	cGetNomeA    := posicione("JA2",1,xfilial("JA2")+cGetNumra,"JA2_NOME")
	oGetNumra:Refresh()
	oGetNomeA:Refresh()
elseif oGetCurPd:lModified
	cGetCurPd  := &(readvar())
	If lMatriculado
		aCursos := A501CurMat(cGetNumra)
		If !Empty(aCursos)
			nPosCur := aScan(aCursos,{|x| x == cGetCurPd})			
			If nPosCur > 0
				cGetDesPd  := posicione("JAF",1,xfilial("JAF")+cGetCurPd+cGetVersao,"JAF_DESC")
				cGetVigent := posicione("JAH",4,xfilial("JAH")+cGetCurPd+cGetVersao,"JAH_CODIGO")
				cGetVig    := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_desc")
				If lPerLetJGL
					cGetPerLet := posicione("JBE",3,xfilial("JBE")+"1"+cGetNumra+cGetVigent,"JBE_PERLET")
					oGetPerlet:Refresh()
				EndIf
				cGetTurno  := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_turno")
				cGetDesTu  := tabela("F5",cGetTurno,.f.)
				cGetUnid   := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_unidad")
				cGetDUn    := posicione("ja3",1,xfilial("JA3")+cGetUnid,"ja3_desloc")
				oGetDesPd:Refresh()
				oGetVigent:Refresh()
				oGetVig:Refresh()
				oGetTurno:Refresh()
				oGetDesTu:Refresh()
				oGetUnid:Refresh()
				oGetDUn:Refresh()
			Else
				cGetCurPd  := Space(tamsx3("jah_curso")[1])
				cGetDesPd  := Space(tamsx3("jah_desc")[1])
				cGetVersao := Space(tamsx3("jah_versao")[1]) 
				If lPerLetJGL
					cGetPerLet := Space(tamsx3("JBE_PERLET")[1]) 
					oGetPerLet:Refresh()
				EndIf
				oGetCurPd:Refresh()
				oGetDesPd:Refresh()
				oGetVersao:Refresh()
				Return .F.
			EndIf
		EndIf		
	ElseIf lRaNew
		cGetDesPd  := posicione("JAF",1,xfilial("JAF")+cGetCurPd+cGetVersao,"JAF_DESC")
		cGetVigent := posicione("JAH",4,xfilial("JAH")+cGetCurPd+cGetVersao,"JAH_CODIGO")
		cGetVig    := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_desc")	
		cGetTurno  := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_turno")
		cGetDesTu  := tabela("F5",cGetTurno,.f.)
		cGetUnid   := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_unidad")
		cGetDUn    := posicione("ja3",1,xfilial("JA3")+cGetUnid,"ja3_desloc")
		oGetDesPd:Refresh()
		oGetVigent:Refresh()
		oGetVig:Refresh()
		oGetTurno:Refresh()
		oGetDesTu:Refresh()
		oGetUnid:Refresh()
		oGetDUn:Refresh()
		If lPerLetJGL .And. !Empty(cGetVigent)
			oGetPerlet:bWhen := {|| .T. }
			oGetPerlet:Refresh()		
		EndIf    
		If !Empty(cGetVigent)
			oComSitFn:bWhen := {|| .T. }
			oComSitFn:Refresh()
		EndIf
	ElseIf lPreMatric
		oGetCurPd:bWhen := {|| .F. }
		oGetCurPd:Refresh()
		oGetVersao:bWhen := {|| .F. }
		oGetVersao:Refresh()
		If lPerLetJGL
			oGetPerlet:bWhen := {|| .F. }
			oGetPerlet:Refresh()		
		EndIf	
	EndIf
	oGetCurPd:Refresh()
	oGetDesPd:Refresh()
	oGetVersao:Refresh()
elseif oGetVigent:lModified
	If alltrim(upper(readvar())) == "CGETVIGENT"
		cGetVigent := &(readvar())
	EndIf
	If lRaNew
		JAH->(dbSetOrder(1))
		JAH->(dbSeek(xFilial("JAH")+cGetVigent))
		If JAH->JAH_CURSO != cGetCurPd
			cGetVigent := Space(tamsx3("jah_codigo")[1])
			cGetVig	   := Space(tamsx3("jah_codigo")[1])
			cGetDUn    := Space(tamsx3("ja3_desloc")[1])
			cGetTurno  := Space(tamsx3("jah_turno")[1])
			cGetDesTu  := Space(tamsx3("ja3_desloc")[1])
			cGetUnid   := Space(tamsx3("jah_unidad")[1])
			oGetVigent:Refresh()                        
			oGetVig:Refresh()
			oGetTurno:Refresh()
			oGetDesTu:Refresh()
			oGetUnid:Refresh()
			oGetUnid:Refresh()         	   	        	
        	Return .F.
		EndIf
    EndIf
	cGetVig    := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_desc")
	cGetTurno  := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_turno")
	cGetDesTu  := tabela("F5",cGetTurno,.f.)
	cGetUnid   := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_unidad")
	cGetDUn    := posicione("ja3",1,xfilial("JA3")+cGetUnid,"ja3_desloc")
	oGetVigent:Refresh()
	oGetVig:Refresh()
	oGetTurno:Refresh()
	oGetDesTu:Refresh()
	oGetUnid:Refresh()
	oGetDUn:Refresh()    
elseif oGetVersao:lModified
	cGetVersao := &(readvar())
	If lRaNew .Or. lMatriculado
		cGetVigent := posicione("JAH",4,xfilial("JAH")+cGetCurPd+cGetVersao,"JAH_CODIGO")
		cGetDesPd  := posicione("JAF",1,xfilial("JAF")+cGetCurPd+cGetVersao,"JAF_DESC")
		cGetVig    := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_desc")	
		cGetTurno  := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_turno")
		cGetDesTu  := tabela("F5",cGetTurno,.f.)
		cGetUnid   := posicione("jah",1,xfilial("JAH")+cGetVigent,"jah_unidad")
		cGetDUn    := posicione("ja3",1,xfilial("JA3")+cGetUnid,"ja3_desloc")
		oGetDesPd:Refresh()
		oGetVigent:Refresh()
		oGetVig:Refresh()
		oGetTurno:Refresh()
		oGetDesTu:Refresh()
		oGetUnid:Refresh()
		oGetDUn:Refresh()
		If lPerLetJGL .And. !Empty(cGetVigent) .And. lRaNew
			oGetPerlet:bWhen := {|| .T. }
			oGetPerlet:Refresh()		
		EndIf    
		If !Empty(cGetVigent)
			oComSitFn:bWhen := {|| .T. }
			oComSitFn:Refresh()
		EndIf		
    EndIf
endif

return .t.      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501TrHabiºAutor  ³Denis D. Almeida    º Data ³  26/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua filtros relativos a habilitação para o Semestre      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501TrHabi(nOpc)

CursorWait()
if !empty(cGetVigent)
	aHabilit1 := {}
	If nOpc != 2 .and. nOpc != 4 .and. nOpc != 5
		//Atualizando combo de Habilitações
		jar->( dbsetorder(1) )
		if jar->( dbseek( xfilial("JAR")+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption]) ) )
			while jar->( !eof() .and. jar_filial+jar_codcur+jar_perlet == xfilial("JAR")+cGetVigent+alltrim(oFolder:aprompts[oFolder:noption]) )
				if !empty(jar->jar_habili)
					aAdd( aHabilit1, jar->jar_habili+" - "+posicione("jdk",1,xfilial("JDK")+jar->jar_habili,"jdk_desc") )
				else                                                                                                     
					aAdd( aHabilit1, jar->jar_habili )
				endif
				jar->( dbskip() )
			end
		endif	
	Else
		JGM->(dbSeek(xFilial("JGM")+JGL->JGL_NUM))
		While JGM->(!Eof()) .And. JGM->JGM_FILIAL+JGM->JGM_NUM == xFilial("JGL")+JGL->JGL_NUM
			If JGM->JGM_PERLET == AllTrim(oFolder:aPrompts[oFolder:nOption])
		    	If !Empty(JGM->JGM_HABILI)
			    	aAdd( aHabilit1, JGM->JGM_HABILI+" - "+AllTrim(JGM->JGM_DHABIL) )
				Else 
					aAdd( aHabilit1, JGM->JGM_HABILI )
				EndIf
		    EndIf
		JGM->(dbSkip())
		EndDo
	Endif

	oGetHab:aItems := aHabilit1

	if len(aHabilit1) > 0
		if empty(aHabilit1[1])
		 	oGetHab:bWhen := {|| .F.}	
		elseIf nOpc != 2 .and. nOpc != 4 .and. nOpc != 5
			oGetHab:bWhen := {|| .T.}
		Else
			oGetHab:bWhen := {|| .F.}
		endif	
	endif
	oGetHab:ReFresh()
endif
CursorArrow()

return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501FlGradºAutor  ³Denis D. Almeida    º Data ³  26/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtrando Disciplinas conforme Habilitacao selecionada      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501FlGrad(cGetHab)

local cHabilitacao := substr(cGetHab,1,tamsx3("jbe_habili")[1])
local nCont        := 0
local aColsNew     := {}
local cSitDis  	   := ""
local cDescSit 	   := ""
local cSituac  	   := ""
local nFaltas  	   := ""
local nMeidaA  	   := ""
local nCurrent     := 0

if !empty(cHabilitacao) .and. valtype(aGetTmp[oFolder:nOption]) != "U"
	dbselectarea("jay")      
	dbsetorder(1)
	//Montagem do aCols dinamico
	If dbSeek( xfilial("JAY")+cGetCurPd+JAH->JAH_VERSAO )
		Do While !EoF() .and. jay_curso+jay_versao == cGetCurPd+JAH->JAH_VERSAO
			if jay->jay_perlet == StrZero(oFolder:nOption,tamsx3("jay_perlet")[1]) .and. jay->jay_habili == cHabilitacao 
				nPosAnt := Ascan( aGetTmp[oFolder:noption]:aCols, { |x| alltrim(x[9]) == alltrim(jay->jay_coddis) } )
				if nPosAnt > 0  
					cSitDis  := aGetTmp[oFolder:noption]:aCols[nPosAnt,11]
					cDescSit := aGetTmp[oFolder:noption]:aCols[nPosAnt,12]
					cSituac  := aGetTmp[oFolder:noption]:aCols[nPosAnt,13]
					nFaltas  := aGetTmp[oFolder:noption]:aCols[nPosAnt,14]					
					nMeidaA  :=	aGetTmp[oFolder:noption]:aCols[nPosAnt,15]
				Else
					nPosAnt := aScan( aColsTmp[oFolder:noption], { |x| alltrim(x[9]) == alltrim(jay->jay_coddis) } )				
					If nPosAnt > 0
						cSitDis  := aColsTmp[oFolder:noption][nPosAnt,11]
						cDescSit := aColsTmp[oFolder:noption][nPosAnt,12]
						cSituac  := aColsTmp[oFolder:noption][nPosAnt,13]
						nFaltas  := aColsTmp[oFolder:noption][nPosAnt,14]					
						nMeidaA  :=	aColsTmp[oFolder:noption][nPosAnt,15]
					Else
						cSitDis  := "010"
						cDescSit := "MATRICULADO"
						nFaltas  := 0
						nMeidaA  := 0
					EndIf
				endif
				Aadd(aColsNew,Array(nUsado+1))                                           
				For nCont := 1 To nUsado
					If Upper(Alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2])) = "JGM_ITEM"
						aColsNew[Len(aColsNew)][nCont] := StrZero( 1, TamSX3("JGM_ITEM")[1] )
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_PERLET"
						aColsNew[Len(aColsNew)][nCont] := jay->jay_perlet
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_HABILI"
						aColsNew[Len(aColsNew)][nCont] := jay->jay_habili
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_DHABIL"
						aColsNew[Len(aColsNew)][nCont] := posicione("jdk",1,xfilial("JDK")+jay->jay_habili,"jdk_desc")
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_CODDIS"
						aColsNew[Len(aColsNew)][nCont] := jay->jay_coddis
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_DDISCI"
						aColsNew[Len(aColsNew)][nCont] := posicione("jae",1,xfilial("JAE")+jay->jay_coddis,"jae_desc")
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_DATA1"
						if !empty(cGetVigent)
							aColsNew[Len(aColsNew)][nCont] := posicione("jar",1,xfilial("JAR")+cGetVigent+jay->jay_perlet,"jar_data1")
						else
							aColsNew[Len(aColsNew)][nCont] := CriaVar(aGetTmp[oFolder:nOption]:aHeader[nCont][2])
						endif
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_DATA2"
						if !empty(cGetVigent)
							aColsNew[Len(aColsNew)][nCont] := posicione("jar",1,xfilial("JAR")+cGetVigent+jay->jay_perlet,"jar_data2")
						else
							aColsNew[Len(aColsNew)][nCont] := CriaVar(aGetTmp[oFolder:nOption]:aHeader[nCont][2])
						endif
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_ANOLET"
						if !empty(cGetVigent)
							aColsNew[Len(aColsNew)][nCont] := posicione("jar",1,xfilial("JAR")+cGetVigent+jay->jay_perlet,"jar_anolet")
						else
							aColsNew[Len(aColsNew)][nCont] := CriaVar(aGetTmp[oFolder:nOption]:aHeader[nCont][2])
						endif
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_PERIOD"
						if !empty(cGetVigent)
							aColsNew[Len(aColsNew)][nCont] := posicione("jar",1,xfilial("JAR")+cGetVigent+jay->jay_perlet,"jar_period")
						else
							aColsNew[Len(aColsNew)][nCont] := CriaVar(aGetTmp[oFolder:nOption]:aHeader[nCont][2])
						endif
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_SITDIS"
						aColsNew[Len(aColsNew)][nCont] := cSitDis
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_DSITDI"               
						aColsNew[Len(aColsNew)][nCont] := cDescSit
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_SITUAC"
						aColsNew[Len(aColsNew)][nCont] := cSituac
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_TOTFAL"               
						aColsNew[Len(aColsNew)][nCont] := nFaltas
					Elseif alltrim(aGetTmp[oFolder:nOption]:aHeader[nCont][2]) == "JGM_MEDFIM"               
						aColsNew[Len(aColsNew)][nCont] := nMeidaA
					Else
						aColsNew[Len(aColsNew)][nCont] := CriaVar(aGetTmp[oFolder:nOption]:aHeader[nCont][2])
					Endif
				Next nCont
				aColsNew[Len(aColsNew)][nUsado+1] := .F.
			endif
			Sleep(3)
			ProcessMessages() // atualiza a pintura da janela, processa mensagens do windows
			nCurrent:= Eval(oMeter:bSetGet) // pega valor corrente da régua
			nCurrent+=108/(27*2)// atualiza régua
			oMeter:Set(nCurrent)
			JAY->(dbSkip())
		EndDo
		aGetTmp[oFolder:nOption]:aCols := {}
		aGetTmp[oFolder:nOption]:aCols := aClone(aColsNew)
		aGetTmp[oFolder:nOption]:oBrowse:Refresh()
	endif
	nCurrent := 0// atualiza régua
	oMeter:Set(nCurrent)
endif
AcAvaliacP(nOpc1) 

return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac501BlockºAutor  ³Denis D. Almeida    º Data ³  03/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua atualização dos campos BOx Curso Padrão e Vigente    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac501Block(nType)
if nOpc1 != 3       
	if nType == 2
		oGetCurPd:lReadonly := .t. 
		oGetCurPd:Refresh()
	else                           
	    oGetCurPd:lReadonly := .f. 
		oGetCurPd:Refresh()
	endif
endif
return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac501FilSxbºAutor  ³ Marcio Menon	     º Data ³  05/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Filtra a consulta padrão JGL001, para selecionar somente   º±±
±±º          ³ os cursos vigentes que o aluno está matriculado.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac501FilSxb()

Local aArea := GetArea()
Local lRetFil  := .F.
Local cFilCurJBE := ""
JBE->(DBSetOrder(1) )
If JBE->(DbSeek(xfilial("JBE")+ cGetNumra ))
	cFilCurJBE := Posicione("JBE",3,xFilial("JBE")+"1"+cGetNumra,"JBE_CODCUR")
	If !Empty(cFilCurJBE)
		lRetFil := 	cFilCurJBE == JAH->JAH_CODIGO
	EndIf   
Else
	lRetFil := .T.
Endif

RestArea(aArea)

Return (lRetFil)

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A501Concei³ Autor ³ Marcio Menon  	    ³ Data ³ 07/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o criterio de avaliacao do curso eh conceito    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A501Concei()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA501                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A501Concei(lConceito,cPerAux)

Local lRet	  := .T.  // Conteudo de retorno
Local cPerLet := ""
JBE->(DBSetOrder(1) )
If JBE->(DbSeek(xfilial("JBE")+cGetNumra+cGetVigent ))
	If cPerAux == Nil
		cPerLet := alltrim(oFolder:aprompts[oFolder:noption]) 
	Else
		cPerLet := cPerAux
	EndIf
	
	If Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+cPerLet+JBE->JBE_HABILI,"JAR_CRIAVA") == "2" // Se for conceito
		lConceito := .T.
	Else 
		lConceito := .F.
	EndIf     
Else
	If Posicione("JAR",1,xFilial("JAR")+cGetVigent+"01","JAR_CRIAVA") == "2" // Se for conceito
		lConceito := .T.
	Else 
		lConceito := .F.
	EndIf 
Endif   

Return (lRet)

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A501NotCon³ Autor ³ Marcio Menon  	    ³ Data ³ 07/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Converte a nota ou media (numerica) em conceito (caracter). ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A501NotCon()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA501                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A501NotCon(nNotConc,cCodCur,cPerlet,cHabilit)

Local cEqvCon := ""
Local cNotCon := ""

cEqvCon := Posicione("JAR",1,xFilial("JAR")+cCodCur+cPerLet+cHabilit,"JAR_EQVCON")

JDF->(dbSetOrder(1))
JDF->(dbSeek(xFilial("JDF")+cEqvCon))
While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon .and. !JDF->(Eof())
	If (nNotConc >= JDF->JDF_NOTINI) .and. (nNotConc <= JDF->JDF_NOTFIN)
		cNotCon := JDF->JDF_CONCEI
		Exit
	EndIf
	JDF->(dbSkip())
EndDo

Return (cNotCon)

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A501ConNot³ Autor ³ Marcio Menon  	    ³ Data ³ 07/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Converte o conceito (caracter) em nota (numerica).		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A501ConNot()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA501                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A501ConNot(cNotConc,lBranco)

Local cEqvCon := ""
Local cPerLet := ""
Local nRetNot := 0   

DEFAULT cNotConc := ""
DEFAULT lBranco  := .F.

JBE->(DBSetOrder(1) )
If JBE->(DbSeek(xfilial("JBE")+ cGetNumra ))
	If !Empty(cNotConc)
		cPerLet := alltrim(oFolder:aprompts[oFolder:noption])
		cEqvCon := Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+cPerLet+JBE->JBE_HABILI,"JAR_EQVCON")
		nRetNot := Posicione("JDF",1,xFilial("JDF")+cEqvCon+cNotConc,"JDF_NOTAPO")
	Else
		lBranco := .T.
	Endif 
Else
	If !Empty(cNotConc)
		cEqvCon := Posicione("JAR",1,xFilial("JAR")+cGetVigent+"01","JAR_EQVCON")
		nRetNot := Posicione("JDF",1,xFilial("JDF")+cEqvCon+cNotConc,"JDF_NOTAPO") 
	Else
		lBranco := .T.
	Endif 
Endif  
		
Return (nRetNot)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501CurFil ºAutor  ³ Marcio Menon	     º Data ³  30/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Filtra a consulta padrão JGL002, para selecionar somente   º±±
±±º          ³ os cursos padroes que o aluno está matriculado.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A501CurFil()

Local aArea 	:= GetArea()
Local aAreaJAH 	:= JAH->(GetArea())
Local aAreaJBE 	:= JBE->(GetArea()) 

JBE->(dbSetOrder(1))
If JBE->(dbSeek(xFilial("JBE")+cGetNumra))
	JAH->(dbSetOrder(4))
	If JAH->(dbSeek(xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO))
		While JAH->(!Eof()) .And. xFilial("JAH")+JAH->JAH_CURSO+JAH->JAH_VERSAO == JAF->JAF_FILIAL+JAF->JAF_COD+JAF->JAF_VERSAO  
			JBE->(dbSetOrder(3))
			If JBE->(dbSeek(xFilial("JBE")+"1"+cGetNumra+JAH->JAH_CODIGO))
				RestArea(aAreaJAH)
				RestArea(aAreaJBE)
				RestArea(aArea)
				Return .T.
			EndIf
			JAH->(dbSkip())
	    EndDo
	EndIf     
Else
	Return .T.
EndIf
RestArea(aAreaJAH)
RestArea(aAreaJBE)
RestArea(aArea)

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501CurMat ºAutor  ³ Marcio Menon	     º Data ³  01/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna os cursos em que o aluno está matriculado.		  º±±
±±º          ³ 															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A501CurMat(cNumRA)

Local aArea     := GetArea()
Local aAreaJAH 	:= JAH->(GetArea())
Local aAreaJBE 	:= JBE->(GetArea()) 
Local aCursos   := {}

JBE->(dbSetOrder(3))
If JBE->(dbSeek(xFilial("JBE")+"1"+cNumRA))
	While JBE->(!Eof()) .And. JBE->JBE_FILIAL+"1"+JBE->JBE_NUMRA == xFilial("JBE")+"1"+cNumRA
		JAH->(dbSetOrder(1))
		If JAH->(dbSeek(xFilial("JAH")+JBE->JBE_CODCUR))
			aAdd(aCursos,JAH->JAH_CURSO)
		EndIf
		JBE->(dbSkip())
	EndDo
EndIf     

RestArea(aAreaJAH)
RestArea(aAreaJBE)
RestArea(aArea)

Return (aCursos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501SitFim ºAutor  ³ Marcio Menon	     º Data ³  03/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz as validações conforme o tipo de situação final 		  º±±
±±º          ³ informada.												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A501SitFim(nOpc)

Local lPerLetJGL := JGL->(FieldPos("JGL_PERLET")) > 0

If cGetPerLet == Nil	
	cGetPerLet	:= Space(TamSx3("JGL_PERLET")[1])
Endif 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ComboBox: Situação Final	³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ [1] <em branco>				³ 
//³ [2] 4 = Trancado			³
//³	[3] 5 = Formado				³ 
//³ [4] 6 = Cancelado			³ 
//³ [5]	7 = Desistencia			³
//³	[6] 8 = Obito				³
//³ [7] 9 = Debitos Financeiros ³ 
//³ [8] A = Integralizado		³
//³	[9] B = Evadido				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If oComSitFn:nAt == 3	//Formado
	//Preencho o campo periodo letivo com o ultimo período do curso vigente e bloqueio o campo para edição.
	If lPerLetJGL
		cGetPerLet := StrZero(Len(aGetTmp),TamSx3("JGM_PERLET")[1])
		AcMontDisc(nOpc)
		oGetPerlet:bWhen := {|| .F. }
		oGetPerlet:Refresh()		
	EndIf    
Else
	If lPerLetJGL .And. oComSitFn:nAt != 3
		If Val(cGetPerLet) > Len(aGetTmp)
			cGetPerLet := StrZero(Len(aGetTmp),TamSx3("JGM_PERLET")[1])
		EndIf
		oGetPerlet:bWhen := {|| .T. }
		oGetPerlet:Refresh()
		If !Empty(cGetPerLet)
			AcMontDisc(nOpc)
		Else
			oGetPerlet:SetFocus()
			oGetPerlet:Refresh()
		EndIf
	EndIf    
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501ValPerLºAutor  ³ Marcio Menon	     º Data ³  17/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz as validações do campo do pe´riodo letivo.			  º±±
±±º          ³   														  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A501ValPerL(cGetPerLet)


Local nPerLet := 0 
Local lNaoCic := .F.

Default cGetPerLet := ""
nPerLet := Val(cGetPerLet)
//Verifico se o curso vigente é não-ciclico.
If JAH->(FieldPos("JAH_MANCIC")) > 0
	If Posicione("JAH",1,xFilial("JAH")+cGetVigent,"JAH_MANCIC") == "1"
		lNaoCic := .T.
	EndIf
EndIf

If (nPerlet > Len(aGetTmp) .Or. If(!lNaoCic,nPerLet <= 1, .F.) ) .and. !Empty(cGetPerLet) 
	cGetPerLet := Space(TamSx3("JGL_PERLET")[1])
	oGetPerLet:Refresh() 
	Return .T.
EndIf


If oComSitFn:nAt == 3 .And. nPerlet != Len(aGetTmp)		//Formado
	Return .F.
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A501RetHabiºAutor  ³ Marcio Menon	     º Data ³  20/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a Habilitação, conforme foi gravado na tabela JGM. º±±
±±º          ³   														  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A501RetHabi(cNumJGL,cPerLetProc)

Local aAreaJGM    := JGM->(GetArea())
Local cHabiPer := ""

DEFAULT cNumJGL     := ""
DEFAULT cPerLetProc := ""

If !Empty(cNumJGL)
	dbSelectArea("JGM")
	dbSetOrder(1)
	If JGM->(dbSeek(xFilial("JGM")+cNumJGL))
		While JGM->(!Eof()) .And. JGM->JGM_FILIAL+JGM->JGM_NUM == xFilial("JGM")+cNumJGL
			If JGM->JGM_PERLET == cPerLetProc
				cHabiPer := JGM->JGM_HABILI
				Exit
			EndIf
			JGM->(dbSkip())
		EndDo
	EndIf	
EndIf
RestArea(aAreaJGM)

Return (cHabiPer)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//³    6 - Replicar registro                                     ³
//³    7 - Processar registro                                    ³
//³    8 - Processar em Lote                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRotina		:= {;
{ STR0002, "AxPesQui"  , 0, 1 },;	 // //"Pesquisar"
{ STR0003, "ACA501Man" , 0, 2 },;	 // //"Visualizar"
{ STR0004, "ACA501Man" , 0, 3, 81 },;	 // //"Incluir"
{ STR0005, "ACA501Man" , 0, 4, 82 },;	 // //"Alterar"
{ STR0006, "ACA501Man" , 0, 5, 3 },;	 // //"Excluir"
{ STR0007, "ACA501Man" , 0, 6 },;	 // //"Replicar"
{ STR0008, "AC501Grava", 0, 7, 1 },; // //"Processar"
{ STR0009, "AC501PrLot", 0, 8, 1 },; // //"Processar em Lote"
{ STR0010, "AC501Vigen", 0, 3, 1 },; // //"Aplicar Vigência"
{ STR0011, "A501Estorn", 0, 6 },;      // //"Estorno"
{ STR0012, "Aca501Lege" , 0, 6 } }	 // //"Legenda"

Return aRotina
