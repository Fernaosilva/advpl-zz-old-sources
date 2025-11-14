#include "PROTHEUS.CH"
#include "FONT.CH"
#include "COLORS.CH"
#include "ICEA200.CH"
#include "MSGRAPHI.CH"

#define IMPACTO			1
#define PROBABILIDADE	2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA200    ³Autor  ³ Lucas				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Avaliacao de Riscos...                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static   Function    MenuDef()
Local aRotina := {{STR0001, "AxPesqui"        , 0, 1 },; 	//"Pesquisar"
				{STR0002, "ICEA200VIS"      , 0, 2 },; 	//"Visualizar"
				{STR0003, "ICEA200AVA"      , 0, 4 }} 	//"Avaliar"
				
Return aRotina

Function ICEA200(aRotAuto,nOpc)

Local aCores := {}
Local cFiltro := ""
Local nTam := 0
Local cUsrLogin := ""
Local cUsrMatri := ""
Local cStartPath 	:= GetSrvProfString("Startpath","")
Local aHlpPor	:= {OemToAnsi(STR0078)}		//"Preencha o campo corretamente!"
Local aHlpEng	:= {OemToAnsi(STR0078)}
Local aHlpSpa	:= {OemToAnsi(STR0078)}

Private aRotina := MenuDef()

Private cCadastro  	:= OemToAnsi(STR0005) //"Avaliacao de Riscos"
Private aCheckList 	:= {}
Private aTopico    	:= {}
Private aGraphAux 	:= {}
Private lVisual  	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetuar Selects para que os arquivos sejam criados.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("ICH")
DbSelectArea("ICI")
DbSelectArea("ICJ")
DbSelectArea("ICK")
DbSelectArea("ICL")
DbSelectArea("ICM")
DbSelectArea("ICN")

If Right(cStartPath,1) <> "\"
	cStartPath += "\"
Endif
    
PPAPBMP("GR_RISKENC.BMP", cStartPath)
PPAPBMP("GR_RISKENG.BMP", cStartPath)
PPAPBMP("GR_RISKSPC.BMP", cStartPath)
PPAPBMP("GR_RISKSPA.BMP", cStartPath)
PPAPBMP("GR_RISKPOC.BMP", cStartPath)
PPAPBMP("GR_RISKPOR.BMP", cStartPath)
PPAPBMP("GR_BLUE00.BMP", cStartPath)
PPAPBMP("GR_BLUE01.BMP", cStartPath)
PPAPBMP("GR_BLUE02.BMP", cStartPath)
PPAPBMP("GR_BLUE03.BMP", cStartPath)
PPAPBMP("GR_BLUE02.BMP", cStartPath)
PPAPBMP("GR_BLUE03.BMP", cStartPath)
PPAPBMP("GR_BLUE04.BMP", cStartPath)
PPAPBMP("GR_BLUE05.BMP", cStartPath)
PPAPBMP("GR_BLUE06.BMP", cStartPath)
PPAPBMP("GR_BLUE07.BMP", cStartPath)
PPAPBMP("GR_BLUE08.BMP", cStartPath)
PPAPBMP("GR_BLUE09.BMP", cStartPath)
PPAPBMP("GR_BLUE10.BMP", cStartPath)
PPAPBMP("GR_BLUE11.BMP", cStartPath)
PPAPBMP("GR_BLUE12.BMP", cStartPath)
PPAPBMP("GR_BLUE13.BMP", cStartPath)
PPAPBMP("GR_BLUE14.BMP", cStartPath)
PPAPBMP("GR_BLUE15.BMP", cStartPath)
PPAPBMP("GR_BLUE16.BMP", cStartPath)
PPAPBMP("GR_BLUE17.BMP", cStartPath)
PPAPBMP("GR_BLUE18.BMP", cStartPath)
PPAPBMP("GR_BLUE19.BMP", cStartPath)
PPAPBMP("GR_BLUE20.BMP", cStartPath)
PPAPBMP("GR_BLUE21.BMP", cStartPath)
PPAPBMP("GR_BLUE22.BMP", cStartPath)
PPAPBMP("GR_BUE23.BMP", cStartPath)
PPAPBMP("GR_BUE24.BMP", cStartPath)
PPAPBMP("GR_BUE25.BMP", cStartPath)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for administrador nao processar filtro.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! ICEXIsAdmin(__cUserId)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtrar respostas por Usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cUsrLogin := ICEXUser(__cUserId,2)
	cUsrMatri := ICEXMat(cUsrLogin)
	nTam := TamSX3("ICH_MAT")[1]
	cFiltro := "ICH_MAT='"+Subs(cUsrMatri,1,nTam)+"'"
	
	DbSelectArea("ICH")

	MBrowse( 6, 1,22,75,"ICH",,,,,,aCores,,,,,,,,,,,, cFiltro )

Else
	MsgStop("Usuario administrador sem acesso para avaliar riscos!")	
EndIf
Return(NIL)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200Vis³ Autor ³ Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar Eventos potenciais de Riscos...                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200Ava(cAlias,nReg,nOpcx)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200Vis(cAlias,nReg,nOpcx)
lVisual := .T.
ICEA200Ava(cAlias,nReg,nOpcx)
lVisual := .F.
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200Ava³ Autor ³ Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar Eventos potenciais de Riscos...                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200Ava(cAlias,nReg,nOpcx)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200Ava(cAlias,nReg,nOpcx)

Local lRet
Local lRetQ130
Local lEncAud  :=.F.
Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local aButtons
Local nNotaAlt := 0
Local cTxtEvi  := ''

Local aRadio  := {}
Local aMemo   := {}
Local aLimite := {}

Local aRiscos     := {}
Local aRiskMosler := {}
Local aRiskTFine  := {}
Local aRiskStatic := {}

Local aBrwRiscos  := {}
Local aBrwMoesler := {}
Local aBrwTFine   := {}
Local aBrwStatic  := {}

Local oRadio
Local oLimite
Local oMemo
Local nRadio := 1
Local nLimite := 150
Local cMemo := Space(nLimite)

Local aRow := { 05, 23, 41, 59 }
Local cCodQT := CriaVar("IC6_CODQT")
Local cProcesso := CriaVar("IC4_PROCES")
LocaL oDlg200

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aTitulos := {}
Local aPaginas := {}
Local nControl := 0

Local oOk		  := LoadBitMap(GetResources(), "LBOK")
Local oNo		  := LoadBitMap(GetResources(), "LBNO")

Local aSizes      := {05,20,90,30,30,30}  
Local aSizesICL   := {}
Local aPergs	  := {}
Local nOpcA 	  := 0
Local bCampo

Local aGestao := {}
Local cGestao := ""
Local cNomeFolder := ""
Local aAlter := {}
Local cDescFCS := ""
Local oFCS
Local oDescFCS
Local oMark1, oMark2, oMark3, oMark4
Local dData := CtoD("  /  /  ")
Local nIcePer := VAL(GETMV("MV_QICEMEP",.F.,"5"))  

Private cFCS := CriaVar("IC4_FCS")     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se esta' na filial correta                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If xFilial("ICH") != ICH_FILIAL
	Help(" ",1,"A000FI")
	Return
Endif

// Verifica a existencia  dos Fatos de acordo com o MV_QICEMEP
For nX := 1 to nIcePer
	If !(ICL->(FieldPos("ICL_FATO"+strzero(nX,2))) > 0)
		MsgAlert(STR0077)
		Return
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bCampo    := {|nCPO|Field(nCPO)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aTela[0][0]
PRIVATE aGets[0]

PRIVATE aHeadICI := {}
PRIVATE aHeadICJ := {}
PRIVATE aHeadICK := {}
PRIVATE aHeadICL := {}

PRIVATE aFldICI := {}
PRIVATE aFldICJ := {}
PRIVATE aFldICK := {}
PRIVATE aFldICL := {}

PRIVATE aColsICI := {}
PRIVATE aColsICJ := {}
PRIVATE aColsICK := {}
PRIVATE aColsICL := {}

PRIVATE lContinua
PRIVATE nUsado    := 0
PRIVATE lTab      := .F.

DbSelectArea(cAlias)
RegToMemory("ICH",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de definição da tela                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize	  := MsAdvSize()
Private aObjects  := {}
Private aPosObj   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializar FCS...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IC4->(DbSetOrder(1))
If IC4->(DbSeek(xFilial("IC4")+ICH->ICH_CODQT+ICH->ICH_PROCES))
	cFCS := IC4->IC4_FCS
EndIf	
If !Empty(cFCS)
	IC3->(DbSetOrder(1))
	IC3->(DbSeek(xFilial("IC3")+cFCS))
	cDescFCS := IC3->IC3_DESCRI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializar Array com Questionarios.  						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aGets := {}
aTela := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao da rotina automatica ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("l120Auto") == "U" .Or. !l120Auto
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aObjects, { 040, 040, .T., .T. } ) //160,160
	AAdd( aObjects, { 090, 090, .T., .T. } )
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ] , 0 , 0 }
	aPosObj := MsObjSize( aInfo, aObjects , .T. )
	
	IC5->(DbSetOrder(1))
	IC5->(DbSeek(xFilial("ICH")+ICH->ICH_CODPQ))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guardo a data de inicio da  pesquisa.            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dData := IC5->IC5_DTDE                                   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pegar a Gestao selecionada pela Cliente para compor  ³
	//³ o 1o. Folder.                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aGestao := ICEXCBOX("IC5_GESTAO")
	
	If !Empty(IC5->IC5_GESTAO) .AND. Len(aGestao) > 0
		cGestao 	:= aGestao[Val(IC5->IC5_GESTAO)][1]
		cNomeFolder := aGestao[Val(IC5->IC5_GESTAO)][2]
	EndIf
	
	AADD(aTitulos,cNomeFolder)
	AADD(aTitulos,STR0006)		//"Metodo Mosler"
	AADD(aTitulos,STR0007)		//"Metodo T. Fine"
	AADD(aTitulos,STR0008)		//"Metodo Estatistico"
	
	AADD(aPaginas,"USERDEF")
	AADD(aPaginas,"MOSLER")
	AADD(aPaginas,"TFINE")
	AADD(aPaginas,"ESTATISTICO")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montar MarkBrwose para as gestoes 1-Riscos em Projetos,  ³
	//³ 2-Sarbanes-Oxley e ou especifica definida pelo Usuario.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cGestao == "1" .OR. cGestao == "2" .OR. cGestao > 5
		aHeadICI   := ICEXHead("ICI",.T.,"oMark")
		aFldICI    := ICEXFld("ICI",.T.,"oMark")
		aBrwRiscos := ICEXBrw("ICI",1,"ICI_FILIAL+ICI_EVENTO",ICH->ICH_FILIAL+ICH->ICH_EVENTO,"oMark",.T.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montar MarkBrwose para as gestoes de Riscos existentes   ³
	//³ no Mercado (Mosler, T.Fine e ou Estatisticos.            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeadICJ   := ICEXHead("ICJ",.T.,"oMark")
	aFldICJ    := ICEXFld("ICJ",.T.,"oMark")
	aBrwMosler := ICEXBrw("ICJ",1,"ICJ_FILIAL+ICJ_EVENTO",ICH->ICH_FILIAL+ICH->ICH_EVENTO,"oMark",.T.)
	
	aHeadICK   := ICEXHead("ICK",.T.,"oMark")
	aFldICK    := ICEXFld("ICK",.T.,"oMark")
	aBrwTFine  := ICEXBrw("ICK",1,"ICK_FILIAL+ICK_EVENTO",ICH->ICH_FILIAL+ICH->ICH_EVENTO,"oMark",.T.)
	
	aHeadICL   := ICEXHead("ICL",.T.,"oMark")
	aFldICL    := ICEXFld("ICL",.T.,"oMark",dData,@aSizesICL)
	aBrwStatic := ICEXBrw("ICL",1,"ICL_FILIAL+ICL_EVENTO",ICH->ICH_FILIAL+ICH->ICH_EVENTO,"oMark",.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo variaveis para uso no Folder.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nFolder := 1
	nI      := 1
	nOption := 1
	nUsado  := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo Tela                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg200 TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	
    oGet := MSMGet():New("ICH",nReg,2,,,,,aPosObj[1],,3,,,,,,.T.)
    oGet:oBox:Align:=CONTROL_ALIGN_TOP
	
	lTab  := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do Folder											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder := TFolder():New(72,aPosObj[2][1],aTitulos,aPaginas,oDlg200,,,,.T., .T.,aPosObj[2][4],aPosObj[2][3])	//390,134
	oFolder:Align := CONTROL_ALIGN_ALLCLIENT
	For nX := 1 to Len(oFolder:aDialogs)
		DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Agrupamentos de objetos do 1o. Folder...					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita a classificacao da FCS...							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 07,005 SAY STR0009 OF oFolder:aDialogs[1] PIXEL SIZE 45,09 
	@ 05,025 MSGET oFCS VAR cFCS PICT "@!" F3 "IC3" OF oFolder:aDialogs[1] PIXEL SIZE 40,09 VALID ICEA200FCS(cFCS,oDescFCS,@cDescFCS)
	
	@ 05,075 MSGET oDescFCS VAR cDescFCS PICT "@!" OF oFolder:aDialogs[1] PIXEL SIZE 130,09 WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Botoes de Grafico, Impactos, outros...				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 005, 220 BUTTON STR0010   SIZE 40,11 FONT oDlg200:oFont ;
	ACTION (nI := ICEA200Imp(oMark1,oMark1:nAt,aBrwRiscos));
	OF oFolder:aDialogs[1] PIXEL   //"Impactos>>"
	
	@ 005, 270 BUTTON STR0011	SIZE 40,11 FONT oDlg200:oFont ;
	ACTION (nI := ICEA200Gra());
	OF oFolder:aDialogs[1] PIXEL   //"Grafico>>"
	
	@ 019, 002 	TO aPosObj[2][1]+70, aPosObj[2][4] LABEL STR0012 OF oFolder:aDialogs[1] PIXEL  //"Riscos..."
	
	oMark1:=TWBrowse():New(26,05,aPosObj[2][4]-08,aPosObj[2][1]+40,,aFldICI,aSizes,oFolder:aDialogs[1],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oMark1:SetArray(aBrwRiscos)
    oMark1:bLDblClick := { || ICEA200Click(oMark1,oMark1:nAt,1,@aBrwRiscos) }
	oMark1:bLine := { || ICEA200bLine(oMark1,oMark1:nAt,aBrwRiscos,"oMark")}
	/*oMark1:bLine := { || IIf(Len(aBrwRiscos)>0,{If(aBrwRiscos[oMark1:nAt,1]>0,oOk,oNo),;
	                                               aBrwRiscos[oMark1:nAt,2],;
	                                               aBrwRiscos[oMark1:nAt,3],;
	                                               aBrwRiscos[oMark1:nAt,4],;
	                                               aBrwRiscos[oMark1:nAt,5],;
	                                               aBrwRiscos[oMark1:nAt,6]},;
	                                               {"","","","","",""})}*/

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Agrupamentos de objetos do 2o. Folder, metodo Mosler...      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita a classificacao da FCS...							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 07,005 SAY STR0009 OF oFolder:aDialogs[2] PIXEL SIZE 45,09 COLOR CLR_HBLUE
	@ 05,025 MSGET oFCS VAR cFCS PICT "@!" F3 "IC3" OF oFolder:aDialogs[2] PIXEL SIZE 40,09	VALID ICEA200FCS(cFCS,oDescFCS,@cDescFCS)
	
	@ 05,075 MSGET oDescFCS VAR cDescFCS PICT "@!" OF oFolder:aDialogs[2] PIXEL SIZE 130,09	WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Botoes de Grafico, Impactos, outros...				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 005, 220 BUTTON STR0010   SIZE 40,11 FONT oDlg200:oFont ;
	ACTION (nI := ICEA201Imp(oMark2,oMark2:nAt,aBrwMosler));
	OF oFolder:aDialogs[2] PIXEL   //"Impactos>>"
	
	@ 005, 270 BUTTON STR0011	SIZE 40,11 FONT oDlg200:oFont ;
	ACTION (nI := ICEA201Gra());
	OF oFolder:aDialogs[2] PIXEL   //"Grafico>>"
	
	@ 019, 002 	TO aPosObj[2][1]+70, aPosObj[2][4] LABEL STR0012 OF oFolder:aDialogs[2] PIXEL  //"Riscos..."
	
	oMark2:=TWBrowse():New(26,05,aPosObj[2][4]-08,aPosObj[2][1]+40,,aFldICJ,aSizes,oFolder:aDialogs[2],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oMark2:SetArray(aBrwMosler)
	oMark2:bLDblClick := { || aRiskMosler := ICEA201MoslerClick(oMark2,oMark2:nAt,2,aBrwMosler) }
	oMark2:bLine := { || ICEA200bLine(oMark2,oMark2:nAt,aBrwMosler,"oMark")}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Agrupamentos de objetos do 3o. Folder...					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita a classificacao da FCS...							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 07,005 SAY STR0009 OF oFolder:aDialogs[3] PIXEL SIZE 45,09 COLOR CLR_HBLUE
	@ 05,025 MSGET oFCS VAR cFCS PICT "@!" F3 "IC3" OF oFolder:aDialogs[3] PIXEL SIZE 40,09	VALID ICEA200FCS(cFCS,oDescFCS,@cDescFCS)
	
	@ 05,075 MSGET oDescFCS VAR cDescFCS PICT "@!" OF oFolder:aDialogs[3] PIXEL SIZE 130,09	WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Botoes de Grafico, Impactos, outros...				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 005, 220 BUTTON STR0010   SIZE 40,11 FONT oDlg200:oFont ;
	ACTION (nI := ICEA202Imp(oMark3,oMark3:nAt,aBrwTFine));
	OF oFolder:aDialogs[3] PIXEL   //"Impactos>>"
	
	@ 005, 270 BUTTON STR0011	SIZE 40,11 FONT oDlg200:oFont ;
	ACTION (nI := ICEA202Gra());
	OF oFolder:aDialogs[3] PIXEL   //"Grafico>>"
	
	@ 019, 002 	TO aPosObj[2][1]+70, aPosObj[2][4] LABEL STR0012 OF oFolder:aDialogs[3] PIXEL  //"Riscos..."
	
	oMark3:=TWBrowse():New(26,05,aPosObj[2][4]-08,aPosObj[2][1]+40,,aFldICK,aSizes,oFolder:aDialogs[3],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oMark3:SetArray(aBrwTFine)
	oMark3:bLDblClick := { || aRiskTFine := ICEA202TFineClick(oMark3,oMark3:nAt,3,aBrwTFine) }
	oMark3:bLine := { || ICEA200bLine(oMark3,oMark3:nAt,aBrwTFine,"oMark")}
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Agrupamentos de objetos do 4o. Folder...					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita a classificacao da FCS...							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 07,005 SAY STR0009 OF oFolder:aDialogs[4] PIXEL SIZE 45,09 COLOR CLR_HBLUE
	@ 05,025 MSGET oFCS VAR cFCS PICT "@!" F3 "IC3" OF oFolder:aDialogs[4] PIXEL SIZE 40,09	VALID ICEA200FCS(cFCS,oDescFCS,@cDescFCS)
	
	@ 05,075 MSGET oDescFCS VAR cDescFCS PICT "@!" OF oFolder:aDialogs[4] PIXEL SIZE 130,09	WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Botoes de Grafico, Impactos, outros...				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 005, 220 BUTTON STR0010   SIZE 40,11 FONT oDlg200:oFont ;
	ACTION (nI := ICEA203Imp(oMark4,oMark4:nAt,aBrwStatic));
	OF oFolder:aDialogs[4] PIXEL   //"Impactos>>"
	
	@ 005, 270 BUTTON STR0011	SIZE 40,11 FONT oDlg200:oFont ;
	ACTION (nI := ICEA203Gra());
	OF oFolder:aDialogs[4] PIXEL   //"Grafico>>"
	
	@ 019, 002 	TO aPosObj[2][1]+70, aPosObj[2][4] LABEL STR0012 OF oFolder:aDialogs[4] PIXEL  //"Riscos..."
	
	oMark4:=TWBrowse():New(26,05,aPosObj[2][4]-08,aPosObj[2][1]+40,,aFldICL,aSizesICL,oFolder:aDialogs[4],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oMark4:SetArray(aBrwStatic)
	oMark4:bLDblClick := { || aRiskStatic := ICEA203StatisClick(oMark4,oMark4:nAt,4,aBrwStatic,dData) }
	oMark4:bLine := { || ICEA200bLine(oMark4,oMark4:nAt,aBrwStatic,"oMark")}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativando a Tela                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlg200 ON INIT EnchoiceBar(oDlg200,    {||nOpcA := 1,If(ICEA200Ok() ,oDlg200:End(),nOpcA:=0)},{||oDlg200:End()})
	
	If nOpcA == 1
		Begin Transaction
		ICEA200GRV(aRiscos,aRiskMosler,aRiskTFine,aRiskStatic,cFCS)
		End Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Enviar Email para o CEO e CFO comunicando sobre o processo ³
		//³ de Avaliacao de Riscos efetuado pelo RCO-Gestor de Riscos  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IC5->(DbSetOrder(1))
		IC5->(DbSeek(xFilial("ICH")+ICH->ICH_CODPQ))
        If IC5->IC5_MIDIA == "2"
			MsgRun(OemtoAnsi("Enviando e-mails aos CEO e CFOs..."),"",{|| ICEWF200()})   //   "Atualizando o repositório de objetos. aguarde..."
		EndIf	
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200bLine |Author ³ Lucas				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retornar Bloco bLine para o objeto MarkBrowse ou ListBox.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200bLine(cAlias,nReg,nOpcx)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200bLine(oObj,nPosLin,aArray,cObj)

Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")
Local nC  := 0
Local abLine := {}                     

If Len(aArray) > 0
	For nC := 1 To Len(aArray[1])
		If nC == 1 
			AADD(abLine,If(aArray[nPosLin,nC]>0,oOk,oNo))
		Else
			AADD(abLine,aArray[nPosLin,nC])
		EndIf
	Next nC
EndIf
Return( abLine )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200Click |Autor  ³ Lucas				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar criterios de cada risco (ProbabilidadexImpactos)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200Click(ExpO1,ExpN1,ExpN2,ExpA1)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMark                                       ³±±
±±³          ³ ExpN1 = Posicao do elemento do MarkBrowse                  ³±±
±±³          ³ ExpN2 = Numero do Folder                                   ³±±
±±³          ³ ExpA1 = Array com riscos a avaliar                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200Click(oMark,nPosElem,nFolder,aRiscos)

Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0
Local nOpcA  := 0

Local oRisco
Local oDscRisco
Local oTipoRisco
Local oImpacto
Local oProbab
Local oDscTpRisc

Local cRisco     := ""
Local cCodRisco  := ""
Local cDscRisco  := ""
Local cTipoRisco := Space(06)
Local cDscTpRisc := Space(80)
Local cProbab    := STR0025		//"Probalidade"
Local cImpactos  := STR0026		//"Impacto"

Local aProbab  := {}
Local aImpacto := {}

Local nProbab  := 0
Local nImpacto := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro := STR0013	//"Classificao de criterios"
Local nControl  := 0
Local oDlgRisk

Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")

Local nPosPb   := 0
Local nPosImp  := 0
Local nPosTipo := 0
Local nPosIRisco := 0
Local nPosRRisco := 0

If Len(aRiscos) == 0
	ApMsgStop("Não existem riscos para avaliar os impactos! Utilize pesquisa de Gestão de Projetos (Utiliza as questões como riscos) ou " + ;
	"Sarbanes-Oxley com questão de risco (Questões com Tab.Relac. ICP).","Não há riscos para avaliar o impacto!")
	Return
EndIf

PRIVATE lChange := If(lVisual,.F.,.T.)
PRIVATE nQtdClick := 0
PRIVATE oObjGet

nPosPb  := Ascan(aHeadICI,"ICI_PB")
nPosImp := Ascan(aHeadICI,"ICI_IMPACT")
nPosTipo:= Ascan(aHeadICI,"ICI_TIPO")
nPosIRisco := Ascan(aHeadICI,"ICI_ITEM")
nPosRRisco := Ascan(aHeadICI,"ICI_DESC")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inverter a Marca do elemento do Objeto oMark.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aRiscos[nPosElem][1] == -1
	aRiscos[nPosElem][1] := 1
Else
	If nPosPb > 0
		nProbab  := Abs(Val(aRiscos[nPosElem][nPosPb])-6)
	EndIf
	If nPosIMp > 0
		nImpacto :=	Abs(Val(aRiscos[nPosElem][nPosImp])-6)
	EndIf
	If nPosTipo > 0
		cTipoRisco := aRiscos[nPosElem][nPosTipo]
		cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
	EndIf
EndIf

cCodRisco := aRiscos[nPosElem][nPosIRisco]
cDscRisco := aRiscos[nPosElem][nPosRRisco]

nI      := 1
nOption := 1
nUsado  := 0

//Definir tabelas no SX5
aImpacto := {STR0015,;		//Muito Alto
STR0016,;		//Alto
STR0017,;    	//Normal
STR0018,;    	//Baixo
STR0019}		//Muito Baixo

//Definir tabelas no SX5
aProbab	 := {STR0020,;		//Muito Alta
STR0021,;		//Alta
STR0022,;    	//Normal
STR0023,;    	//Baixa
STR0024}		//Muito Baixa

DEFINE MSDIALOG oDlgRisk FROM  05,10 TO 27,74 TITLE cCadastro //"Classificacao de criteiros"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,002 SAY STR0014 OF oDlgRisk	PIXEL SIZE 45,09
@ 05,040 MSGET oRisco	 VAR cCodRisco	PICT "@!" OF oDlgRisk PIXEL SIZE 20,09 	WHEN .F.

@ 17,002 SAY STR0027 OF oDlgRisk	PIXEL SIZE 45,09
@ 17,040 MSGET oDscRisco VAR cDscRisco	PICT "@!" OF oDlgRisk SIZE 206,20 PIXEL when .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 40,002 SAY STR0028 OF oDlgRisk	PIXEL SIZE 45,09 COLOR CLR_HBLUE	//"Tipo de Risco"
@ 40,040 MSGET oTipoRisco VAR cTipoRisco PICT "@!" F3 "I1" OF oDlgRisk	PIXEL SIZE 19,09;
VALID ICEA200Tp(cTipoRisco,oDscTpRisc,@cDscTpRisc)	WHEN lChange

@ 40,075 MSGET oDscTpRisc VAR cDscTpRisc PICT "@!" OF oDlgRisk PIXEL SIZE 171,09 	WHEN lChange

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RadioBox do criterio 1 - Probabilidade...              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@  57,002 TO 140, 123 OF oDlgRisk PIXEL

@  67,010 	SAY cProbab   OF oDlgRisk	 PIXEL SIZE 60,18 COLOR CLR_HBLUE

@  77,015	RADIO oProbab VAR nProbab 3D SIZE 50,12 ;
PROMPT aProbab[1],aProbab[2],aProbab[3],aProbab[4],aProbab[5];
OF oDlgRisk PIXEL ON CHANGE (oProbab:Refresh(.F.)) WHEN lChange
SetFocus(oProbab:hWnd)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RadioBox do criterio 2 - Impactos...                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@  57,124 	TO 140, 246 OF oDlgRisk PIXEL

@  67,134	SAY cImpactos OF oDlgRisk	 PIXEL SIZE 45,18	COLOR CLR_HBLUE

@  77,139	RADIO oImpacto VAR nImpacto 3D SIZE 50,12 ;
PROMPT aImpacto[1],aImpacto[2],aImpacto[3],aImpacto[4],aImpacto[5];
OF oDlgRisk PIXEL ON CHANGE (oImpacto:Refresh(.F.)) WHEN lChange    
SetFocus(oImpacto:hWnd)

DEFINE SBUTTON FROM 147, 177 TYPE 1 ACTION ( nOpcA := 1, ICEA200COk(oDlgRisk,cTipoRisco,nProbab,nImpacto)) ENABLE OF oDlgRisk
DEFINE SBUTTON FROM 147, 216 TYPE 2 ACTION ( nOpcA := 2, oDlgRisk:End()) ENABLE OF oDlgRisk

ACTIVATE MSDIALOG oDlgRisk CENTERED VALID (nOpcA == 1 .And. ICEA200Ok())

If 	nOpcA == 1  .AND. !lVisual
	For nI := 1 To Len(aHeadICI)
		If AllTrim(aHeadICI[nI]) == "ICI_PB"
			aRiscos[nPosElem][nI] := ICEInvProb(nProbab)
		EndIf
		If AllTrim(aHeadICI[nI]) == "ICI_IMPACT"
			aRiscos[nPosElem][nI] := ICEInvProb(nImpacto)
		EndIf
		If AllTrim(aHeadICI[nI]) == "ICI_TIPO"
			aRiscos[nPosElem][nI] := cTipoRisco
		EndIf
	Next nI

	DbSelectArea("ICH")
	RecLock("ICH",.F.) 
	Replace ICH_FCS With cFCS
	MsUnLock()		

	DbSelectArea("ICI")
	DbSetOrder(1)
	If DbSeek(xFilial("ICI")+ICH->ICH_EVENTO+aRiscos[nPosElem][nPosIRisco])
		RecLock("ICI",.F.)
		If nPosTipo > 0 .and. nPosElem > 0
			Replace ICI_TIPO	With aRiscos[nPosElem][nPosTipo]
		EndIf
		If nPosPb > 0 .and. nPosElem > 0
			Replace ICI_PB		With aRiscos[nPosElem][nPosPb]
		EndIf
		If nPosImp > 0 .and. nPosElem > 0
			Replace ICI_IMPACT	With aRiscos[nPosElem][nPosImp]
		EndIf
		MsUnLock()	
	EndIf
EndIf

RestArea(aArea)
Return( aRiscos )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200Lbx |Autor  ³ Lucas			    ³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar Eventos potenciais de Riscos...                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200Lbx(cAlias,nReg,nOpcx)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200Lbx()
MsgStop("Estou  no ListBox...")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200Ok  |Autor  ³ Lucas			    ³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar e Encerrar dialogo...                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200Ok(cAlias,nReg,nOpcx)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200Ok()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200FCS |Autor  ³ Lucas		  		³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retornar Descricao da FCS e fazer Refresh do Objeto.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200FCS(ExpO1, ExpC1)	                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                   							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200FCS(cFCS,oDescFCS,cDescFCS)
Local aArea := GetArea()
Local lRet := .F.
IC3->(DbSetOrder(1))
If IC3->(DbSeek(xFilial("IC3")+cFCS))
	cDescFCS := IC3->IC3_DESCRI
	oDescFCS:Refresh()
	lRet := .T.
EndIf
RestArea( aArea )
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200IMP |Autor  ³ Lucas		  		³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar o Impacto dos Riscos x Perda Esperada...           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200IMP()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                   							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200IMP(oMark,nPosElem,aRiscos)

Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0
Local nOpcA  := 0

Local oRisco
Local oDscRisco
Local oTipoRisco
Local oImpacto
Local oImpPb
Local oImpFin
Local oPerda
Local oImpClass

Local cRisco     := ""
Local cCodRisco  := ""
Local cDscRisco  := ""
Local cTipoRisco := Space(06)
Local cDscTpRisc := Space(80)

Local nImpPb    := 0
Local nImpFin   := 0
Local nPerda    := 0
Local cImpacto  := ""
Local cImpClass := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro := STR0013	//"Avaliacao de impactos"
Local nControl  := 0
Local oDlgImp

Local nPosTipo   := Ascan(aHeadICI,"ICI_TIPO")
Local nPosIRisco := Ascan(aHeadICI,"ICI_ITEM")
Local nPosRRisco := Ascan(aHeadICI,"ICI_DESC")

Local lIntQNC := ( GetNewPar("MV_ICEXQNC","2") == "1" )

Local cFNC := CriaVar("ICI_FNC")
Local cRev := CriaVar("ICI_REV")
Local cPlanoAcao := CriaVar("ICI_CODACA")
Local cRevAcao := CriaVar("ICI_REVACA")  
Local cRevFNC := CriaVar("ICI_REV")
Local aClassRisco := {}
Local oClassRisco
Local cClassRisco := ""
Local nQuadrante := 0   
Local lPln := .T.
Local nPX5Filial:= 1
Local nPX5Chave	:= 3
Local nPX5Descr	:= 4
Local aRetSX5I3 := FWGetSX5("I3")
Local aRetSX5I4 := FWGetSX5("I4")
Local cFilSX5	:= xFilial("SX5")

PRIVATE lChange := If(lVisual,.F.,.T.)
PRIVATE nQtdClick := 0
PRIVATE oObjGet

If Len(aRiscos) == 0
	ApMsgStop("Não existem riscos para avaliar os impactos! Utilize pesquisa de Gestão de Projetos (Utiliza as questões como riscos) ou " + ;
	"Sarbanes-Oxley com questão de risco (Questões com Tab.Relac. ICP).","Não há riscos para avaliar o impacto!")
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inverter a Marca do elemento do Objeto oMark.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aRiscos[nPosElem][1] == -1
	aRiscos[nPosElem][1] := 1
Else
	If nPosTipo > 0
		cTipoRisco := aRiscos[nPosElem][nPosTipo]
		cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
	EndIf
EndIf

cCodRisco := aRiscos[nPosElem][nPosIRisco]
cDscRisco := aRiscos[nPosElem][nPosRRisco]

nFolder := 1
nI      := 1
nOption := 1
nUsado  := 0

ICI->(DbSetOrder(1))
ICI->(DbSeek(xFilial("ICI")+ICH->ICH_EVENTO+cCodRisco))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregar Impacto da Matriz de Vulnerabildade (SX5)...         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aImpacto := {}

If !Empty(aRetSX5I3) .AND. aScan(aRetSX5I3,{|x| x[nPX5Filial]==cFilSX5})>0
	For nX := 1 to Len(aRetSX5I3)
		If  aRetSX5I3[nX][nPX5Filial] == cFilSX5
			AADD(aImpacto,AllTrim(aRetSX5I3[nX][nPX5Chave])+"-"+aRetSX5I3[nX][nPX5Descr])
		EndIf
	Next nX
	cImpacto := aImpacto[1]
EndIf
aProbab := { 1,  25,  50, 75, 100 }

If !Empty(ICI->ICI_IMPACT)
	cImpacto := aImpacto[Val(ICI->ICI_IMPACT)]
EndIf

If !Empty(ICI->ICI_PB)
	nImpPB  := aProbab[Val(ICI->ICI_PB)]
EndIf

aImpN := { 0, 25, 50, 75, 100 }
nImpacto := 0
If !Empty(ICI->ICI_IMPACT)
	nImpacto := aImpN[Val(ICI->ICI_IMPACT)]
	nImpFin := nImpacto
EndIf	

If ICI->ICI_PERDA > 0
	nPerda := ICI->ICI_PERDA
Else
	nPerda := nImpFin * nImpPb
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregar Classificacao do Risco (SX5 Tabela I4)...            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aClassRisco := {}
If !Empty(aRetSX5I4) .AND. aScan(aRetSX5I4,{|x| x[nPX5Filial]==cFilSX5})>0
	For nX := 1 to Len(aRetSX5I4)
		If  aRetSX5I4[nX][nPX5Filial] == cFilSX5
			AADD(aClassRisco,aRetSX5I4[nX][nPX5Descr])
		EndIf
	Next nX
EndIf

If  Val(ICI->ICI_PB) >= 3 .AND. VAL(ICI->ICI_IMPACT) >= 3
	nQuadrante := 4
ElseIf Val(ICI->ICI_PB) < 3  .AND. VAL(ICI->ICI_IMPACT) >= 3
    nQuadrante := 2
ElseIf Val(ICI->ICI_PB) >= 3 .AND. VAL(ICI->ICI_IMPACT) < 3
    nQuadrante := 3
ElseIf Val(ICI->ICI_PB) < 3  .AND. VAL(ICI->ICI_IMPACT) < 3
	nQuadrante := 1
EndIf   

If nQuadrante > 0
	cClassRisco := aClassRisco[nQuadrante]
EndIf

DEFINE MSDIALOG oDlgImp FROM  05,10 TO 27,74 TITLE cCadastro //"Classificacao de criteiros"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,002 SAY STR0014 OF oDlgImp	 PIXEL SIZE 45,09
@ 05,040 MSGET oRisco	 VAR cCodRisco	PICT "@!" OF oDlgImp PIXEL SIZE 20,09 	WHEN .F.

@ 17,002 SAY STR0027 OF oDlgImp	 PIXEL SIZE 45,09
@ 17,040 MSGET oDscRisco VAR cDscRisco	PICT "@!" OF oDlgImp SIZE 206,20 PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 40,002 SAY STR0028 OF oDlgImp	PIXEL SIZE 45,09 COLOR CLR_HBLUE	//"Tipo de Risco"
@ 40,040 MSGET oTipoRisco VAR cTipoRisco PICT "@!" OF oDlgImp	PIXEL SIZE 19,09 WHEN .F.
@ 40,075 MSGET oDscTpRisc VAR cDscTpRisc PICT "@!" OF oDlgImp PIXEL SIZE 171,09 WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Impactos e Probabilidades para compor a Perda Esperada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 57,002 TO 140, 246 LABEL STR0063 OF oDlgImp PIXEL

@ 67,005 SAY STR0064  OF oDlgImp	PIXEL SIZE 70,09 COLOR CLR_HBLUE	//"Impacto Vulnerabilidade"
@ 75,005 COMBOBOX oImpacto VAR cImpacto ITEMS aImpacto OF oDlgImp	PIXEL SIZE 70,40  WHEN lChange

@ 67,105 SAY STR0065 OF oDlgImp	PIXEL SIZE 50,09 COLOR CLR_HBLUE	//"probabilidade"
//@ 75,105 MSGET oImpPb VAR nImpPb	 PICT PesqPict("ICI","ICI_PROBAB") OF oDlgImp	PIXEL SIZE 50,09	WHEN .F.
@ 75,105 MSGET oImpPb VAR nImpPb	 PICT "@E 999.99" OF oDlgImp	PIXEL SIZE 50,09	WHEN .F.

@ 67,180 SAY STR0066 OF oDlgImp	PIXEL SIZE 55,09 COLOR CLR_HBLUE	//"Impacto Financeiro"
@ 75,180 MSGET oImpFin VAR nImpFin	 PICT "@E 9,999,999.99" OF oDlgImp VALID ICEA200PE(nImpFin,nImpPb,@nPerda,oPerda) PIXEL SIZE 50,09 WHEN lChange

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perda Esperada e Classificacao...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 090,005 SAY STR0067 OF oDlgImp PIXEL SIZE 70,09 COLOR CLR_HBLUE	//"Perda Esperada"
@ 098,005 MSGET oPerda VAR nPerda   	 PICT "@E 9,999,999.99" OF oDlgImp	PIXEL SIZE 70,09		WHEN lChange

If !lVisual
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executar FNC, Plano de Acao e gravar dados na tab de Riscos.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 090,105 SAY STR0068 OF oDlgImp	PIXEL SIZE 90,09 COLOR CLR_HBLUE	//"Plano de Acao"
	If lIntQNC 
		@ 098, 105 BUTTON STR0069   SIZE 55,11 FONT oDlgImp:oFont ;
			ACTION ( If(ICE200IsPlano(.T.),(QNC030Alt("QI3",0,3),lPln:=.T.),(MsgStop(STR0070),lPln:=.F.))) OF oDlgImp PIXEL   //"Plano de Acao>>"	
	Else
		@ 098, 105 BUTTON STR0069   SIZE 55,11 FONT oDlgImp:oFont ;
			ACTION ( If(ICE200IsPlano(.F.),ICEA200Plano(),MsgStop(STR0070))) OF oDlgImp PIXEL   //"Plano de Acao>>"
	EndIf
EndIf
@ 115,005 SAY STR0071 OF oDlgImp	PIXEL SIZE 90,09 COLOR CLR_HBLUE	//"Classificacao"
@ 123,005 MSGET oClassRisco VAR cClassRisco	 PICT "@!" OF oDlgImp	PIXEL SIZE 226,09 WHEN .F.

DEFINE SBUTTON FROM 147, 177 TYPE 1 ACTION ( nOpcA := 1, If(ICEA200IOk(cImpacto),oDlgImp:End(),.F.)) ENABLE OF oDlgImp
DEFINE SBUTTON FROM 147, 216 TYPE 2 ACTION ( nOpcA := 2, oDlgImp:End()) ENABLE OF oDlgImp

ACTIVATE MSDIALOG oDlgImp CENTERED //VALID (nOpcA == 1 .And. ICEA200IOk())

If 	nOpcA == 1 .and. !lVisual

	If lIntQNC .AND. lPln
		cPlanoAcao := QI3->QI3_CODIGO
		cRevAcao := QI3->QI3_REV
    ElseIf !lIntQNC
		cPlanoAcao := ICM->ICM_CODIGO
		cRevAcao := ICM->ICM_REV   
    EndIf
    
		DbSelectArea("ICI")
		DbSetOrder(1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar Impactos e Perda Esperada                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If DbSeek(xFilial("ICI")+ICH->ICH_EVENTO+aRiscos[nPosElem][2])
			RecLock("ICI",.F.)
			Replace ICI_IMPVUL	With cImpacto
			Replace ICI_IMPFIN	With nImpFin
			Replace ICI_PERDA	With nPerda
			Replace ICI_PROBAB	With nImpPb
			Replace ICI_CLASSE	With StrZero(nQuadrante,1)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar codigo da FNC e Revisao, somente qdo MV_EICXQNC=="1"... ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lIntQNC .AND. lPln 
				Replace ICI_FNC		With cFNC
				Replace ICI_REV		With cRevFNC
			EndIf		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar codigo do Plano de Acao e Revisao da QNC...     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lPln 
				Replace ICI_CODACA	With cPlanoAcao
				Replace ICI_REVACA	With cRevAcao
			EndIf	
			MsUnLock()
	EndIf	
EndIf
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200COk |Autor  ³ Lucas		  		³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Dialog de Classificao de Criterios, verificando o  ³±±
±±³          ³ conteudo dos Radios Probabilidade, Impactos e Tipo Risco.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA200COk(ExpO1,ExpN1,ExpN2,ExpC1)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Objeto do Dialog   				                  ³±±
±±³          ³ ExpN1 := Variavel de controle do RadioBox de probabilidade ³±±
±±³          ³ ExpN2 := Variavel de controle do RadioBox de impactos      |±±
±±³          ³ ExpC1 := Tipo de Risco   				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200COk(oDlgRisk,cTipoRisco,nProbab,nImpacto)
Local lRet := .T.

If Empty(nProbab)
	Help("",1,"ICEA200_01")		//Probabilidade...
	lRet := .F.
EndIf
If lRet .and. Empty(nImpacto)
	Help("",1,"ICEA200_02")		//Impacto...
	lRet := .F.
EndIf
If lRet .and. Empty(cTipoRisco)
	Help("",1,"ICEA200_03")		//Tipo de Risco...
	lRet := .F.
EndIf
If lRet
	oDlgRisk:End()
EndIf
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200IOk |Autor  ³ Lucas		  		³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Dialog de Impactos...                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA200IOk(ExpO1,ExpN1,ExpN2,ExpC1)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Impacto de Vulnerabilidade...	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200IOk(cImpacto)
Local lRet := .T.
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200Tp  |Autor  ³ Lucas		  		³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar o Tipo de Risco.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA200Tp(ExpO1,ExpC1,ExpC2)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Objeto do oGet da Descricao.                      ³±±
±±³          ³ ExpC1 := Codigo do Tipo de Risco.                          ³±±
±±³          ³ ExpC2 := Descricao do Tipo de Risco.                       |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200Tp(cTipoRisco,oDscTpRisc,cDscTpRisc)
Local lRet := .T.
Local aArea := GetArea()
cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
If !Empty(cDscTpRisc)
	Help("",1,"ICEA200_04")
	lRet := .F.
EndIf
oDscTpRisc:Refresh()
RestArea(aArea)
Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA200GRA³ Autor ³ Lucas                ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibir Grafico de Risco (Matriz de Vulnerabilidade).       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200GRA(ExpO1,ExpA1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Revisao do Produto                                  ³±±
±±³          ³ ExpA1: Indica se montou o browse para escolha dos ensaios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA200GRA()
Local oDlgGraph
Local oSer
Local oVisual
Local oPloter
Local oBmpGraph
Local cCbx := "Pontos"
Local nCbx := 3
Local nVisual := 1
Local nSerie  := 3
Local nSerie2 := 1
Local nMoeda  := 1
Local cPanel  := " "

Local aArea := GetArea()
Local lRiskClass := .T.
Local aDados  := {}
Local aMatriz := {}
Local cArqSPC := ""
Local cDir := GetMV("MV_QDIRGRA")
Local nI := 0
Local nX := 0
Local aProbab  := { "0%","25%","50%","75%","100%" }
Local aImpacto := { 0,1,2,3,4 }
Local nPagepoints := 10
Local aColors := {}
Local aLin := { 52, 072, 084, 104, 124 }
Local aCol := { 55, 110, 160, 220, 285 }
Local nPX5Filial:= 1
Local nPX5Descr	:= 4
Local aRetSX5I3 := FWGetSX5("I3")
Local aRetSX5I4 := FWGetSX5("I4")
Local cFilSX5	:= xFilial("SX5")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribuir coordenadas do Eixo Y para uso no grafico...          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aEixoY := {}
//Local lGraphColor := ( GetNewPar("MV_ICEGRAP","2") == "1" )
Local lGraphColor := .T.
aGraphAux := {}

// Verifica se o diretorio do grafico é  um  diretorio Local
If !QA_VerQDir(cDir) 
	Return
EndIf

If !Empty(aRetSX5I3) .AND. aScan(aRetSX5I3,{|x| x[nPX5Filial]==cFilSX5})>0
	For nX := 1 to Len(aRetSX5I3)
		If  aRetSX5I3[nX][nPX5Filial] == cFilSX5
			AADD(aEixoY,AllTrim(aRetSX5I3[nX][nPX5Descr]))
		EndIf
	Next nX
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao das cores para utilizacao do objeto oGraphic...      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aColors,  CLR_BLACK     )
AAdd( aColors,  CLR_BLUE      )
AAdd( aColors,  CLR_GREEN     )
AAdd( aColors,  CLR_CYAN      )
AAdd( aColors,  CLR_RED       )
AAdd( aColors,  CLR_MAGENTA   )
AAdd( aColors,  CLR_BROWN     )
AAdd( aColors,  CLR_HGRAY     )
AAdd( aColors,  CLR_LIGHTGRAY )
AAdd( aColors,  CLR_GRAY      )
AAdd( aColors,  CLR_HBLUE     )
AAdd( aColors,  CLR_HGREEN    )
AAdd( aColors,  CLR_HCYAN     )
AAdd( aColors,  CLR_HRED      )
AAdd( aColors,  CLR_HMAGENTA  )
AAdd( aColors,  CLR_YELLOW    )
AAdd( aColors,  CLR_WHITE     )

If IC5->IC5_GESTAO == "1" .or. IC5->IC5_GESTAO == "2"	//Riscos de Projetos, Sarbanes-Oxley
	DbSelectArea("ICI")
	DbSetOrder(1)
	If DbSeek(xFilial("ICI")+ICH->ICH_EVENTO)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Correr arquivo ICI para montar para ordenado com Probabilidade |
		//| e Impactos                                                     |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nColor := 0
		lRiskClass := .T.
		While !Eof() .AND. ICI_FILIAL == xFilial("ICI");
			.AND. ICI_EVENTO == ICH->ICH_EVENTO
			
			If nColor > 15
				nColor := 0
			EndIf
			nColor ++
			
			If Empty(ICI_PB) .AND. Empty(ICI_IMPACT)
				lRiskClass := .F.
				Exit
			EndIf
			AADD(aMatriz,{AllTrim(ICI_ITEM),Val(ICI_PB),Val(ICI_IMPACT),aColors[nColor]})     
			DbSelectArea("ICI")
			DbSkip()
		End
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao das coordenadas X,Y para usar no metodo ADD(nSerie... |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aXY := {{1,"0%"},;
{2,"25%"},;
{3,"50%"},;
{4,"75%"},;
{5,"100%"}}

aMsGraph := AClone(aXY)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialogo para apresentacao da imagem ou grafico...               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgGraph FROM 0,0 TO 450,700 PIXEL TITLE STR0072	//Matriz de Vulnerabilidade

DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

// Layout da janela
@ 000, 000 BITMAP oBmp RESNAME "ProjetoAP" oF oDlgGraph SIZE 50, 250 NOBORDER WHEN .F. PIXEL

@ 003, 035 SAY STR0073 FONT oBold PIXEL //"Classificao de Riscos"

@ 014, 035 TO 16 ,400 LABEL '' OF oDlgGraph  PIXEL
@ 014, 035 TO 16 ,400 LABEL '' OF oDlgGraph  PIXEL

cPanel := " "
@ 020, 015 MSPANEL oPanel PROMPT cPanel OF oDlgGraph CENTERED ;
	  	COLOR  CLR_WHITE,CLR_WHITE  SIZE 320,158 RAISED
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pinta grafico no Dialogo...                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If __language == "ENGLISH"
	If lGraphColor .AND. File("GR_RISKENC.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKENC.BMP" SIZE 320, 158 OF oPanel PIXEL
	ElseIf File("GR_RISKENG.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKENG.BMP" SIZE 320, 158 OF oPanel PIXEL
	EndIf
ElseIf __language == "SPANISH"
	If lGraphColor .AND. File("GR_RISKSPC.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKSPC.BMP" SIZE 320, 158 OF oPanel PIXEL
	ElseIf File("GR_RISKSPA.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKSPA.BMP" SIZE 320, 158 OF oPanel PIXEL
	EndIf
Else
	If lGraphColor .AND. File("GR_RISKPOC.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKPOC.BMP" SIZE 320, 158 OF oPanel PIXEL
	ElseIf File("GR_RISKPOR.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKPOR.BMP" SIZE 320, 158 OF oPanel PIXEL
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime as coordenadas do Eixo Y. (Impactos)...                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 018, 252 SAY AllTrim(aEixoY[5]) OF oPanel PIXEL FONT oBold  	SIZE 45,12			//Era 267
@ 043, 252 SAY AllTrim(aEixoY[4]) OF oPanel PIXEL FONT oBold	SIZE 45,12
@ 068, 252 SAY AllTrim(aEixoY[3]) OF oPanel PIXEL FONT oBold	SIZE 45,12
@ 092, 252 SAY AllTrim(aEixoY[2]) OF oPanel PIXEL FONT oBold	SIZE 45,12
@ 117, 252 SAY AllTrim(aEixoY[1]) OF oPanel PIXEL FONT	 oBold   SIZE 45,12

@ 207, 050 TO 209 ,400 LABEL '' OF oPanel  PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de botoes para impressao, envio de email ao Dialogo.    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//@ 190, 211 	BUTTON STR0074 SIZE 40,12 OF oDlgGraph PIXEL ACTION CtbGrafPrint(oGraphic) WHEN .F.
//@ 190, 253 	BUTTON STR0075 SIZE 40,12 OF oDlgGraph PIXEL ACTION PmsGrafMail(oGraphic)  WHEN .F.
@ 190, 295  BUTTON STR0076 SIZE 40,12 OF oDlgGraph PIXEL ACTION ICESaveGraphic(oDlgGraph,oPanel,"SOX")	//Sair

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Plota os paineis, representado cada Risco nos Quadrantes...      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ICEA200PP(oPanel,aMatriz)

ACTIVATE MSDIALOG oDlgGraph CENTER

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA200GRV³ Autor ³ Lucas                ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibir Grafico de Risco (Matriz de Vulnerabilidade).       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200GRV(ExpO1,ExpA1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Revisao do Produto                                  ³±±
±±³          ³ ExpA1: Indica se montou o browse para escolha dos ensaios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA200GRV(aRiscos,cFCS)
Local nI := 0
Local nPosRisco := Ascan(aHeadICI,"ICI_ITEM")
Local nPosPb := Ascan(aHeadICI,"ICI_PB")
Local nPosImp := Ascan(aHeadICI,"ICI_IMPACT")
Local nPosTipo := Ascan(aHeadICI,"ICI_TIPO")

If nPosRisco > 0
	DbSelectArea("ICI")
	DbSetOrder(1)
	For nI := 1 To Len(aRiscos)
		If DbSeek(xFilial("ICI")+aRiscos[nI][nPosRisco])
			RecLock("ICI",.F.)
			If nPosPb > 0 .and. !Empty(aHeadICI[nI][nPosPb])
				Replace ICI_PB	With aHeadICI[nI][nPosPb]
			EndIf
			If nPosImp > 0 .and. !Empty(aHeadICI[nI][nPosImp])
				Replace ICI_IMPACT	With aHeadICI[nI][nPosImp]
			EndIf
			If nPosTipo > 0 .and. !Empty(aHeadICI[nI][nPosTipo])
				Replace ICI_TIPO	With aHeadICI[nI][nPosTipo]
			EndIf
			MsUnLock()
		EndIf
	Next nI
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA200IsPlano ³ Autor ³ Lucas           ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar se ja existe plano de acao associado ao risco.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA200IsPlano(ExpL2)	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL2 := Flag que identica integracao com SIGAQNC.   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := .T. ou .F.                              	   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICE200IsPlano(lQNC)
Local aArea := GetArea()
Local lRet := .T.
If lQNC
	QI3->(DbSetOrder(2))
	If !Empty(ICI->ICI_CODACA) .AND. QI3->(DbSeek(xFilial("QI3")+ICI->ICI_CODACA+ICI->ICI_REVACA))
		lRet := .F.
	EndIf
Else
	ICM->(DbSetOrder(1))
	If !Empty(ICI->ICI_CODACA) .AND. ICM->(DbSeek(xFilial("ICM")+ICI->ICI_CODACA+ICI->ICI_REVACA))
		lRet := .F.
	EndIf
EndIf	
RestArea(aArea)
Return(lRet)	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA200Plano   ³ Autor ³ Lucas           ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registrar Plano de Acao qdo nao houver integracao entre o  ³±±
±±³          ³ modulo SIGAQNC ou seja, MV_ICEXQNC == "2".                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA200Plano()       	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NULL                                                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA200Plano()
Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0
Local nOpcA  := 0

Local oCodAcao
Local oMemoAcao
Local oDataPrev
Local oResponsavel
Local oNomeResp
Local aQNC := {}
Local cQNC := GetSXENum("ICM","ICM_QNCTRL")

Local cCodAcao := ICEQNCNum("ICM","ICM_CODIGO",cQNC)
Local cMemoAcao
Local dDataPrev := CtoD("  /  /  ")
Local cResponsavel := CriaVar("ICM_MAT")
Local cNomeResp := CriaVar("QAA_NOME")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro := STR0058+STR0062
Local oDlgAcao

Local nHAux	:= 19

Private aMemos    := {{"ICM_CODACA","ICM_DESCRI"}} // Array resp. pela gravacao dos campos memo

DEFINE MSDIALOG oDlgAcao FROM  05,05 TO 22,95 TITLE cCadastro 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita Código e Revisao do Plano...                      	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 15+nHAux,005 SAY STR0058 OF oDlgAcao	 PIXEL SIZE 45,09	COLOR CLR_HBLUE
	@ 14+nHAux,050 MSGET oCodAcao	 VAR cCodAcao		 PICT PesqPict("ICM","ICM_CODIGO") OF oDlgAcao PIXEL SIZE 60,09 WHEN .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita descricao do plano de acao...                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 26+nHAux,005 SAY STR0059  OF oDlgAcao	PIXEL SIZE 120,09	COLOR CLR_HBLUE
	@ 34+nHAux,005 GET oMemoAcao	  VAR cMemoAcao MEMO SIZE 252,40 PIXEL OF oDlgAcao VALID oMemoAcao:Refresh()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita data prevista de implementacao do plano de acao...   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 76+nHAux,005 SAY STR0060 OF oDlgAcao		PIXEL SIZE 105,09 COLOR CLR_HBLUE
	@ 76+nHAux,070 MSGET oDataPrev VAR dDataPrev	PICT "@D" OF oDlgAcao SIZE 060,09 PIXEL 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita codigo do responsavel pelo plano de acao...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 89+nHAux,005 SAY STR0061 OF oDlgAcao		PIXEL SIZE 45,09 COLOR CLR_HBLUE
	@ 89+nHAux,040 MSGET oResp VAR cResponsavel	PICT "@!" F3 "QAA" VALID ICEA200Resp(oNomeResp,cResponsavel,@cNomeResp,@oDlgAcao) OF oDlgAcao SIZE 060,09 PIXEL ON CHANGE ICEA200Resp(oNomeResp,cResponsavel,@cNomeResp,@oDlgAcao)

	@ 89+nHAux,108 MSGET oNomeResp VAR cNomeResp	PICT "@!" OF oDlgAcao SIZE 151,09 PIXEL WHEN .F.

ACTIVATE MSDIALOG oDlgAcao ON INIT EnchoiceBar(oDlgAcao,{||nOpcA:=1,If(ICEA200POk(cMemoAcao,dDataPrev,cResponsavel),oDlgAcao:End(),nOpcA:=0)},(nOpcA:=0,{||oDlgAcao:End()})) CENTERED

If 	nOpcA == 1
	DbSelectArea("ICM")
	DbSetOrder(1)
	If ! DbSeek(xFilial("ICM")+cCodAcao+"00")
		RecLock("ICM",.T.)
		Replace ICM_FILIAL		With xFilial("ICM")
		Replace ICM_CODIGO		With cCodAcao
		Replace ICM_REV			With "00"
		Replace ICM_DTPREV   	With dDataPrev
		Replace ICM_ABERTU		With dDataBase
		Replace ICM_MAT			With cResponsavel
		Replace ICM_STATUS		With "1"	//Registrada...
		MsUnLock()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza descricao do plano de acao atraves de MEMO. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSMM(ICM->ICM_CODACA,,,cMemoAcao,1,,,"ICM","ICM_CODACA") 

		ConfirmSX8()
		MsUnLock()
	EndIf
EndIf
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200PE  |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcular Perda Esperada com base no Impacto/Probabilidade. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200PE(ExpN1,ExpN2,ExpN3,ExpO1)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 := Valor do Impacto Financeiro.                      ³±±
±±³          ³ ExpN2 := Percentual da Probabilidade.                      ³±±
±±³          ³ ExpN3 := Perda Esperada (Passagem por Referencia)          ³±± 
±±³          ³ ExpO1 := Objeto oPerda                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200PE(nImpFin,nImpPb,nPerda,oPerda)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcular Perda Esperada:                                      ³
//³ PE := (Impacto Financeirto * Probabilidade )            	  ³
//³ Onde: Impacto Financeiro (Definido pelo Gestor de Riscos)     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPerda := nImpFin * nImpPb
oPerda:Refresh()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA200Resp|Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Responsavel                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200Resp(ExpO,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Objeto oNomeResp                                  ³±± 
±±³          ³ ExpC1 := Variavel com Nome do Responsavel                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200Resp(oNomeResp,cResp,cNomeResp,oDlgAcao)
Local lRet := .T.
QAA->(dbSetOrder(1))
QAA->(dbGotop())
If QAA->(dbSeek(xFilial("QAA")+cResp))
	cNomeResp := QAA->QAA_NOME
Else
	cNomeResp := ""
EndIf
oNomeResp:Refresh()                 
oDlgAcao:Refresh()
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA200POk |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar Dialogo do Plano de Acao.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200POk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA200POk(cMemoAcao,dDataPrev,cResponsavel)

Local lRet	:= .T.
Local cMemo	:= cMemoAcao

cMemo := StrTran(cMemo,CHR(10),"")
cMemo := StrTran(cMemo,CHR(13),"")
cMemo := Alltrim(cMemo)

If Empty(cMemo) .Or. Empty(dDataPrev) .Or. Empty(cResponsavel)
	Help("",1,"OBRIGAT")		
	lRet := .F.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GravaICJ   |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gravacao das tabelas ICJ/ICK/ICL.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GravaICJ  ()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaICJ()
Local aArea := GetArea()

DbSelectArea("ICI")
DbSetOrder(1)
DbGoTop()
While !Eof()
	DbSelectArea("ICJ")
	RecLock("ICJ",.T.)
	Replace ICJ_FILIAL	With xFilial("ICJ")
	Replace ICJ_EVENTO	With ICI->ICI_EVENTO
	Replace ICJ_ITEM   With ICI->ICI_ITEM
	Replace ICJ_DESC	With ICI->ICI_DESC
	MsUnLock()
	
	DbSelectArea("ICK")
	RecLock("ICK",.T.)
	Replace ICK_FILIAL	With xFilial("ICJ")
	Replace ICK_EVENTO	With ICI->ICI_EVENTO
	Replace ICK_ITEM   With ICI->ICI_ITEM
	Replace ICK_DESC	With ICI->ICI_DESC
	MsUnLock()
	
	DbSelectArea("ICL")
	RecLock("ICL",.T.)
	Replace ICL_FILIAL	With xFilial("ICJ")
	Replace ICL_EVENTO	With ICI->ICI_EVENTO
	Replace ICL_ITEM   With ICI->ICI_ITEM
	Replace ICL_DESC	With ICI->ICI_DESC
	MsUnLock()
	DbSelectArea("ICI")
	DbSkip()
End
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA200PP³ Autor ³ Lucas                 ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara coordenadas para plotagem do pontos no grafico.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200PP(ExpO1,ExpA1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Revisao do Produto                                  ³±±
±±³          ³ ExpA1: Indica se montou o browse para escolha dos ensaios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA200PP(oPanel,aMatriz)
Local aLin := { 116,  90,  66,  43,  17 }
Local aCol := {  22,  77, 129, 182, 236 }

aEval(aMatriz,{|e| ICEA200Ploter(e,oPanel,aMatriz)})

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA200Ploter ³ Autor ³ Lucas            ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Plotar os pontos no grafico de Riscos (GR_RISCO.BMP).      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA200Ploter(ExpA1,ExpO1,ExpA2)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1:= Array usado no metood o Code Block.                ³±±
±±³          ³ ExpO1:= Objeto do Dialogo oDlgGraph.                       ³±±
±±³          ³ ExpA2:= Array com os pontos da matriz de riscos.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA200Ploter(e,oDlgGraph,aMatriz)
//Local aLin := { 134, 108,  84,  60,  33 } 
//Local aCol := {  32,  87, 140, 192, 247 }
Local aLin := { 114, 088,  64,  40,  13 } 
Local aCol := {  16,  72, 125, 177, 232 }
Local oBmp
Local cBmp   
Local nAuxPB  := 0
Local nAuxIMP := 0
Local Y := 0  //Probabilidade
Local X := 0  //Impactos
Local Z := e[1]
Local lRep := .F.

nAuxPB := aCol[e[2]]
nAuxIMP:= aLin[e[3]]   
// Plota  os  pontos coincidentes (Maximo 5 pontos) em volta  do primeiro ponto
X := Ascan(aGraphAux,{|x| x[2] == nAuxPB .AND. x[3] == nAuxIMP } ) 
Y := 0
While !( X == 0)
	If aGraphAux[X,4] == 0
		nAuxPB  := nAuxPB  + 13 
		Y := 1
	EndIf
	If aGraphAux[X,4] == 1                      
		nAuxPB  := nAuxPB  - 06
		nAuxIMP := nAuxIMP - 12
		Y := 2
	EndIf  
	If aGraphAux[X,4] == 2   
		nAuxPB  := nAuxPB  - 14  //-15
		Y := 3
	EndIf
	If aGraphAux[X,4] == 3     
		nAuxPB  := nAuxPB  - 6
		nAuxIMP := nAuxIMP + 12
		Y := 0
	EndIf  
	X := Ascan(aGraphAux,{|x| x[2] == nAuxPB .AND. x[3] == nAuxIMP } ) 
	If Y==0
		X := 0 //Para  mais de 5 pontos eu saio
	EndIf
EndDo
aAdd(aGraphAux,{Z,nAuxPB,nAuxIMP,Y})

Y := nAuxPB		//Probabilidade
X := nAuxIMP	//Impactos

if AllTrim(StrZero(Val(e[1]),2)) $ "23|24|25"
	cBmp := "GR_BUE"+AllTrim(StrZero(Val(e[1]),2))+".BMP"
Else
	cBmp := "GR_BLUE"+AllTrim(StrZero(Val(e[1]),2))+".BMP"
Endif

if Val(e[1]) <= 25
	@ X, Y BITMAP oBmp RESOURCE cBmp SIZE 16, 16 OF oDlgGraph PIXEL NOBORDER
	oBmp:LTRANSPARENT := .T. 
//Else
	// Possibilita plotar mais que 25 pontos
//	If ExistBlock("ICE200PLO")
//		aAlter := ExecBlock("ICE200PLO",.F.,.F.,{@oDlgGraph,@oBmp}) 
//		@ X, Y BITMAP oBmp RESOURCE cBmp SIZE 16, 16 OF oDlgGraph PIXEL NOBORDER
//		oBmp:LTRANSPARENT := .T. 
//	EndIf
EndIf
//oBmp:= tBitmap():New( 0,0,100,100,"APLOGO",,.T.,oPanel,,,,,,,,,.T.)

Return


Function XXX()
Local oDlg
Local oBmp
Local oBmpx

DEFINE MSDIALOG oDlg TITLE "" FROM 000,000 TO 200,300 PIXEL


@ 000, 000 BITMAP oBmpx RESNAME "ProjetoAP" oF oDlg SIZE 50, 250 NOBORDER WHEN .F. PIXEL

@ 1, 1 BITMAP oBmp RESOURCE "GR_BLUE01" SIZE 16, 16 OF oBmpx PIXEL NOBORDER
oBmp:LTRANSPARENT := .T.

ACTIVATE MSDIALOG oDLG CENTERED

Return


Function ICESaveGraphic(oDlgGraphic,oPanel,cMethod)
Local aArea := GetArea()
Local cDir	   := GetMv("MV_QDIRGRA")
//Local cStartPath := GetSrvProfString("Startpath","")
Local cNameGraphic := "" 	//cDir+AllTrim(ICH_EVENTO)+".bmp"
Local lChange := If(lVisual,.F.,.T.)

If lChange
	RecLock("ICH",.F.) 
	Replace ICH_FCS With cFCS
	If cMethod == "SOX"
		cNameGraphic := cDir+"ICE"+AllTrim(ICH_EVENTO)+".bmp"
		Replace ICH_BITMAP		With "ICE"+ICH_EVENTO
	ElseIf cMethod == "MOSLER"
		cNameGraphic := cDir+"MOS"+AllTrim(ICH_EVENTO)+".bmp"
		Replace ICH_BMPMOS		With "MOS"+ICH_EVENTO
	ElseIf cMethod == "WT-FINE"
		cNameGraphic := cDir+"TFI"+AllTrim(ICH_EVENTO)+".bmp"
		Replace ICH_BMPTFI		With "TFI"+ICH_EVENTO
	ElseIf cMethod == "STATISC"
		cNameGraphic := cDir+"STA"+AllTrim(ICH_EVENTO)+".bmp"
		Replace ICH_BMPSTA		With "STA"+ICH_EVENTO
	EndIf
	MsUnLock()
	oPanel:SaveAsBmp( cNameGraphic ) 
EndIf	
oDlgGraphic:End()
RestArea(aArea)
Return


Function ICEInvProb(nProbab)
Local cProbab := ""

If nProbab == 1
	nProbab := 5
ElseIf nProbab == 2
	nProbab := 4
ElseIf nProbab == 4
	nProbab := 2
ElseIf nProbab == 5
	nProbab := 1
EndIf

cProbab := StrZero(nProbab,2)
Return cProbab
