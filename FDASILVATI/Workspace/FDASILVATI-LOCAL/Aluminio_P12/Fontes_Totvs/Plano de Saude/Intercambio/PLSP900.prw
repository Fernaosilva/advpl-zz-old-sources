#include "PLSMGER.CH"
#include "PROTHEUS.CH"

#define aLayouts {"1.0","6.3","7.0"}

STATIC cArquivo   	:= ""
STATIC cPerg      	:= "PLS900"
STATIC a900Pos    	:= {}
STATIC aCriticas  	:= {}
STATIC aCritReal  	:= {}
STATIC aResumo    	:= {}
STATIC aCritNota  	:= {}
STATIC lOK        	:= .F.
STATIC _nPosITREG 	:= 0
STATIC _nPosFTREG 	:= 0
STATIC _nPosISEQ  	:= 0
STATIC _nPosFSEQ  	:= 0
STATIC cUniDes    	:= ""
STATIC cUniOri    	:= ""
STATIC cAnoMes    	:= ""
STATIC aDadRda    	:= {}
STATIC nLine      	:= 1
STATIC cAliasPLS  	:= ""
STATIC aRecnosGer 	:= {}
STATIC cPLSFiltro
STATIC cCodSeq	 	:= ""
STATIC _tp_carga
STATIC _DT_VEM_FAT
STATIC _NR_FATURA
STATIC lConverProc
STATIC lImpPTU    	:= .T.
STATIC cCodPadCon  	:= ""
STATIC aGuiaNaoExi 	:= {}
STATIC cDes099    	:= ""
STATIC lMaiorTrez 	:= .F.
STATIC nNVerTra
STATIC aCodEdi	  	:= {}
STATIC cCodLayPLS 	:= ""
STATIC dVIGINI
STATIC dVIGFIM
STATIC cDescr		:="" 
//STATIC cOrigem		:=""
STATIC cAnvisa		:=""
STATIC cMotivo		:=""
STATIC ccnpj	
STATIC cdesFabri	:=""
STATIC cdesImport	:="" 
STATIC cDSPROD		:="" 
STATIC cDESESP		:="" 
STATIC cDSCLAS		:=""
STATIC cDSAPRES     :=""
STATIC cDSOBSERVACAO:=""
STATIC cDSFOR905 :=""
STATIC nValFab
//STATIC nValFabM  
STATIC cSituacao	:=""
STATIC cRegAnvisa := ""
STATIC cCodProGen	:=""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ !!!!!!!!!!! ATENCAO !!!!!!!!										     		³
//³ !!!!!!!!!!! ATENCAO !!!!!!!!											 		³
//³ !!!!!!!!!!! ATENCAO !!!!!!!!											 		³
//|																			 			³
//| CASO SEJA CRIADA MAIS UMA VARIAVEL STATICA LEMBRAR DE LIMPA-LA NA FUNCAO |
//| ProcA900																	 		|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSED900MV ³ Autor ³             		³ Data ³ 07.12.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Importacao a900                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSED900MV()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aSays     	:= {}
LOCAL aButtons  	:= {}
LOCAL aRetPri   	:= {}
LOCAL aArea     	:= {}
LOCAL cCadastro 	:= "Efetua a importacao do Layout A-900"
LOCAL aAmbiente
LOCAL nFor
LOCAL nPos
LOCAL aNotas    	:= {}
LOCAL lFatal		:= .F.
LOCAL lImport		:= .F.
LOCAL lAnalisar 	:= .F.
Private cCodTab 	:=""
Private cCodpad 	:=""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregas as criticas em memoria e cria o SX1 On Demand...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
a900CriaX1(cPerg)
AjustaSXB()
CarregaCrit()

aCritReal := {}
aResumo   := {}
aCritNota := {}
aNotas	  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa ambiente para verificar se a rotina pode ser executada...        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//cAMPAG := ""
aAmbiente := AnalisaAmb()

If ! aAmbiente[1]
	PLSCRIGEN(aAmbiente[2],{ {"Descricao","@C",200} }, "  Falha no ambiente ",NIL,NIL,NIL,NIL, NIL,NIL,"G",220)
	Return
Else
	cUniDes := PLSINTPAD()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados para exibicao da tela de perguntas/processamento             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Efetua a importacao do Layout A-900")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 5,.T.,{|| aCriticas := {},  CarregaCrit(), Pergunte(cPerg,.T. ) } } )
aadd(aButtons, { 1,.T.,{|| Proc2BarGauge({|| aRetPri := ProcA90() }, cCadastro) , FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 160 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NOVO MECANISMO DE CRITICAS DO PTU 900									 ³
//| 																		 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aRetPri) >= 2
	lFatal   := aRetPri[2]
	lImport  := aRetPri[3]
	If Len(aRetPri) >= 4
		lAnalisar := aRetPri[4]
	Endif
Endif

If Len(aCritReal) > 0 .or. Len(aCritNota) > 0 .or. Len(aResumo) > 0 .or. Len(aNotas) > 0
	
	DbSelectArea("BRJ")
	oDialog   := nil
	aArea     := GetArea()
	cCadastro := "Resumo do processamento"
	oFolder := nil
	bOK     := {|| RestArea(aArea) , nOpca :=1 , oDialog:End()}
	bCancel := {|| RestArea(aArea) , nOpca :=2 , oDialog:End()}
	oCriti01:= nil
	oCriti02:= nil
	oCriti03:= nil
	nFor	:= 1
	bBlock  := {|| }
	aBut	:= {}
	aCab01  := { {"Codigo","@C",040} , {"Critica","@C",200 } , {"Linha","@C",040 } , {"Descricao","@C",300 } }
	aCab02  := { {"Guia","@C",080} , {"Status","@C",100 },{"Alias","@C",60 }, {"Numero do Registro","99999999",60 },{"Loc.Dig/PEG/Nota","@C",100 } }
	aCab03  := { {"Guia","@C",080} , {"Critica","@C",200 } , {"Descricao","@C",150 },{"Dado","@C",100 }}
	aCab04  := { {"Tipo de Critica","@C",080},{"Numero da Guia","@C",080} , {"Matricula","@C",060}, {"Nome do Usuario","@C",080} ,{"Impresso","@C",040 } , {"Codigo do Evento","@C",040 } }
	aCritRea:= {}
	aResum  := {}
	aCritNot:= {}
	aNota	:= {}
	
	DEFINE MSDIALOG oDialog TITLE cCadastro FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()
	
	@ 014,003 FOLDER oFolder SIZE 350,185 OF oDialog PIXEL PROMPTS  OemtoAnsi("Criticas do arquivo"),OemtoAnsi("Outras criticas PTU")
	
	
	If Len(aCritReal) > 0
		
		oCriti01 := TcBrowse():New( 012, 005, 340, 140,,,, oFolder:aDialogs[1],,,,,,,,,,,, .F.,, .T.,, .F., )
		aCritRea := aClone(aCritReal)
		For nFor := 1 To Len(aCab01)
			bBlock := "{ || aCritRea[oCriti01:nAt, "+Str(nFor,4)+"] }"
			bBlock := &bBlock
			oCriti01:AddColumn(TcColumn():New(aCab01[nFor,1],bBlock,aCab01[nFor,2],nil,nil,nil,aCab01[nFor,3],.F.,.F.,nil,nil,nil,.F.,nil))
		Next
		oCriti01:SetArray(aCritRea)
		aCritReal := {}
	Endif
	
	If Len(aResumo) > 0
		
		oCriti02 := TcBrowse():New( 012, 005, 340, 140,,,, oFolder:aDialogs[2],,,,,,,,,,,, .F.,, .T.,, .F., )
		aResum	 := aClone(aResumo)
		For nFor := 1 To Len(aCab02)
			bBlock := "{ || aResum[oCriti02:nAt, "+Str(nFor,4)+"] }"
			bBlock := &bBlock
			oCriti02:AddColumn(TcColumn():New(aCab02[nFor,1],bBlock,aCab02[nFor,2],nil,nil,nil,aCab02[nFor,3],.F.,.F.,nil,nil,nil,.F.,nil))
		Next
		oCriti02:SetArray(aResum)
		aResumo := {}
	Endif
	
	If Len(aCritNota) > 0
		
		oCriti03 := TcBrowse():New( 012, 005, 340, 140,,,, oFolder:aDialogs[3],,,,,,,,,,,, .F.,, .T.,, .F., )
		For nFor := 1 To Len(aCritNota)
			nPos := Ascan(aCriticas,{|x| x[1] == aCritNota[nFor,2]})
			If nPos > 0
				aCritNota[nFor,2] := aCritNota[nFor,2]+" - "+aCriticas[nPos,2]
			Endif
		Next
		aCritNot := aClone(aCritNota)
		For nFor := 1 To Len(aCab03)
			bBlock := "{ || aCritNot[oCriti03:nAt, "+Str(nFor,4)+"] }"
			bBlock := &bBlock
			oCriti03:AddColumn(TcColumn():New(aCab03[nFor,1],bBlock,aCab03[nFor,2],nil,nil,nil,aCab03[nFor,3],.F.,.F.,nil,nil,nil,.F.,nil))
		Next
		oCriti03:SetArray(aCritNot)
		aCritNota := {}
	Endif
	
	If Len(aNotas) > 0
		
		oCriti04 := TcBrowse():New( 012, 005, 340, 140,,,, oFolder:aDialogs[4],,,,,,,,,,,, .F.,, .T.,, .F., )
		aNota := aClone(aNotas)
		For nFor := 1 To Len(aCab04)
			bBlock := "{ || aNota[oCriti04:nAt, "+Str(nFor,4)+"] }"
			bBlock := &bBlock
			oCriti04:AddColumn(TcColumn():New(aCab04[nFor,1],bBlock,aCab04[nFor,2],nil,nil,nil,aCab04[nFor,3],.F.,.F.,nil,nil,nil,.F.,nil))
		Next
		oCriti04:SetArray(aNota)
		aNotas := {}
	Endif
	
	Aadd(aBut, {"RELATORIO",{ || ImpCriT(aCritRea,aCab01,aResum,aCab02,aCritNot,aCab03,aNota,aCab04,"Criticas","M",132) },"Imprimir"} )
	
	ACTIVATE MSDIALOG oDialog  ON INIT EnchoiceBar(oDialog,bOK,bCancel,.F.,aBut) CENTER
	
Elseif Len(aCritReal)+Len(aCritReal)+Len(aResumo)+Len(aNotas) == 0  .and. (lAnalisar .or. lImport)
	MsgInfo("Nao foram encontradas criticas no arquivo.")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³  ProcA90   ³ Autor ³                    ³ Data ³ 07.12.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Processamento da Importacao a900                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcA90()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cLayPLS
LOCAL cArquivo
LOCAL lImportar
LOCAL lGerarLog
LOCAL cCodLDP
LOCAL bRet       := { || {lOK,lFatal,lImportar,lAnalisar} }
LOCAL lFileOpen
LOCAL aStruc     := { {"CAMPO","C",300,0}}
LOCAL cTrb
LOCAL aRetFun
LOCAL nRSeqIni    := 0
LOCAL nFor
LOCAL nPos
LOCAL nRecno
LOCAL cLote		  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 901																		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL dDatGer
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 902																		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nQtd902  := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 903																		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL lOnApR903:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 904																		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nFilesTat
LOCAL nTot	:= 0
LOCAL nVlrTot  := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 905																		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//LOCAL cChave905 := ""
LOCAL aChav905 := {}
LOCAL nQtd905  := 0
LOCAL lFatal   := .F.
LOCAL cTpNota
LOCAL lAnalisar:= .F.
Local lDmat:=.F.
Local lDmatOK:=.F.
Local lDmet:=.F.
Local lDmetOK  :=.F.
Local nLin	:=0
Local nValFb:=0
Local nvalCon:=0
Local nQtd906:= 0 
Local cTipo_Prod  := "" 
Local cTipo_Codif := ""

PRIVATE lAbortPrint := .F. // Controle para abortar (sempre como esta aqui)
PRIVATE nRecBRJ		:= 0
Private ntamProd:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa variaveis estaticas                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTpPart     := {}
aCriticas   := {}
aCritReal   := {}
aResumo     := {}
aCritNota   := {}
aNotas		:= {}
lOK         := .F.
_nPosITREG  := 0
_nPosFTREG  := 0
_nPosISEQ   := 0
_nPosFSEQ   := 0
cUniOri     := ""
aDadRda     := {}
//aDadUsr     := {}
nLine       := 1
cAliasPLS   := ""
aRecnosGer  := {}
cCodSeq	   := ""
_TP_CARGA := nil
_DT_VEM_FAT := nil
_NR_FATURA  := nil
lConverProc := nil
lImpPTU     := .T.
cCodPadCon  := ""
aGuiaNaoExi := {}
cDes099     := ""
nImpBD6    := GetNewPar("MV_P900BD6",'0')
lMaiorTrez  := .F.
nNVerTra	:= 0
aCodEdi		:= {}
cCodLayPLS  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagem ao usuario...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProcG1("Preparando importacao.")
ProcessMessage()
CarregaCrit()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca parametros...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

cLayPLS      := mv_par01
cArquivo     := AllTrim(mv_par02)

lImpPTU := .T.

If !ProcPerImp(cLayPLS,cArquivo)
	lFatal := .t.
	lImportar:= .f.
	Return(Eval(bRet))
Endif

IncProcG1("Iniciando Transacao.")
ProcessMessage()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a transacao														 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se layout existe...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DE9->(DbSetOrder(1))
If ! DE9->(MsSeek(xFilial("DE9")+cLayPLS))
	AnalisaCrit("01","")
	lFileOpen := .F.
Else
	cCodLayPLS := AllTrim(DE9->DE9_VERLAY)
Endif

lMaiorTrez := alltrim(cCodLayPLS) $ "3.0#3.1#3.2#3.3#3.4#3.5#3.8#6.2#6.3"
//lCrit099   := PLSPOSGLO(PLSINTPAD(),__aCdCri099[1],__aCdCri099[2],cLocalExec)
cDes099    := PLSBCTDESC()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Regra - Testa existencia do arquivo...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! File(cArquivo)
	AnalisaCrit("01","")
	lFileOpen := .F.
Else
	IncProcG1("Abrindo arquivo de origem.")
	ProcessMessage()
	
	cTrb := CriaTrab(aStruc,.T.)
	Use &cTrb Alias Trb EXCLUSIVE NEW
	DbSelectArea("Trb")
	nFileStat := AppFromTXT(cArquivo)
	
	If nFileStat = 0 // OK
		lFileOpen := .T.
		Trb->(DbGoBottom())
		If Empty(Trb->Campo)
			Trb->(RecLock("Trb",.F.))
			Trb->(DbDelete())
			Trb->(MsUnLock())
		Endif
		Trb->(DbGoTop())
	ElseIf nFileStat = -1
		// Falha de abertura
		lFileOpen := .F.
		MsgStop("Falha na Abertura do Arquivo. Codigo do erro -1")
		Trb->(DbCloseArea())
	elseIF nFileStat = -2
		// Falha de abertura
		lFileOpen := .F.
		MsgStop("Falha na Abertura do Arquivo. Codigo do erro -2")
		Trb->(DbCloseArea())
	elseIF nFileStat = -3
		// Falha de abertura
		lFileOpen := .F.
		MsgStop("Falha na Abertura do Arquivo. Codigo do erro -3")
		Trb->(DbCloseArea())
	Endif
Endif

cCodSeq := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se arquivo de importacao foi lido inicia checagem de regras...           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFileOpen
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mensagem ao usuario...                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BarGauge1Set(Trb->(RecCount()))
	IncProcG1("Preparando ambiente de processamento.")
	ProcessMessage()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta layout para matriz de apoio...                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MonLayout(cLayPLS)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Regra - Buscar em qual posicao fica o tipo de registro no layout...      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DE0->(DbSetOrder(1))
	If DE0->(MsSeek(xFilial("DE0")+cLayPLS))
		
		aRetFun    := PLSa900GPF(AllTrim(DE0->DE0_CODREG),"TP_REG")
		_nPosITREG := aRetFun[1]
		_nPosFTREG := aRetFun[2]
		
		If _nPosITREG == 0 .Or. _nPosFTREG == 0
			AnalisaCrit("03","")
		Endif
		
		aRetFun   := PLSa900GPF(AllTrim(DE0->DE0_CODREG),"NR_SEQ")
		_nPosISEQ := aRetFun[1]
		_nPosFSEQ := aRetFun[2]
		
		If _nPosISEQ == 0 .Or. _nPosFSEQ == 0
			AnalisaCrit("04","")
		Endif
	Else
		AnalisaCrit("05","")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Regra - Testa se layout definido ja esta suportado...                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Ascan(aLayouts,cCodLayPLS) == 0
		AnalisaCrit("06","")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validar estrutura fisica do arquivo...                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	While ! Trb->(Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe mensagem de processamento...                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProcG1("Analisando estrutura do arquivo [ "+Subs(Trb->Campo,_nPosISEQ,_nPosFSEQ)+" ]")
		ProcessMessage()
		
		If Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "901"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra - Testa se a data de geracao eh valida					            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dDatGer := stod(PLSa900GCF("R901","DT_GERACAO"))
			If ((Year(dDatGer) > Year(dDataBase)) .OR. (Month(dDatGer) < 1 .OR. Month(dDatGer) > 12))
				AnalisaCrit("11",PL5GetCo("R901","DT_GERACAO"),PLSa900GCF("R901","DT_GERACAO"))
			Endif
			
			If  !(PLSa900GCF("R901","TP_CARGA")) $'1,2,3'
				AnalisaCrit("72",PL5GetCo("R901","TP_CARGA"),PLSa900GCF("R901","TP_CARGA"))
			Endif
			
			nNVerTra	:= val(PLSa900GCF("R901","NR_VER_TRA"))
			
		ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "902"
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra - Quantidade total de registros									|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nQtd902 ++
		ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "905"
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra - Quantidade total de registros									|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nQtd905 ++			
		ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "906"
			
			nQtd906 ++
		ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "909"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra - Que trata o valor total das notas								 |
			//| QT_TOT_R902	Quantidade total de registros do tipo 902.                   |
			//| QT_TOT_R905	Quantidade total de registros do tipo 905.                   |
			// |                                                                          |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If val(PLSa900GCF("R909","QTTOT_R902")) != nQtd902
				AnalisaCrit("33","Quantidade no campo QTTOT_R902 ["+PLSa900GCF("R909","QTTOT_R905")+"], quantidade no arquivo ["+STRZERO(nQtd902 ,5)+"]")
			Endif
			If val(PLSa900GCF("R909","QTTOT_R905")) != nQtd905
				AnalisaCrit("36","Quantidade no campo QTTOT_R905 ["+PLSa900GCF("R909","QTTOT_R905")+"], quantidade no arquivo ["+STRZERO(nQtd905 ,5)+"]")
			Endif
			
		Endif
		
		Trb->(DbSkip())
		nRSeqIni ++
		nLine ++
	Enddo
	
	IncProcG1("Analise finalizada com sucesso.")
	Trb->(DbGoTop())
	aRecnosGer := {}
	BarGauge2Set(nRSeqIni)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ INICIO DO PROCESSAMENTO... Somente se tudo foi validado [lImpPTU]        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lImpPTU
		lOK := .T.
		nTot := 0
		While ! Trb->(Eof())
			IncProcG2("["+AllTrim(Str(nTot))+" ] De [ "+AllTrim(Str(nRSeqIni))+" ] "+AllTrim(Str((nTot*100)/nRSeqIni,3))+"% Concluido ")
			
			ProcessMessage()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ R901 - HEADER                                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If     Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "901"
				nTot++
				
				_TP_CARGA  := PLSa900GCF("R901","TP_CARGA")
				
				nNVerTra	:= val(PLSa900GCF("R901","NR_VER_TRA"))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³  Cria BF8 para a Operadora                                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				FS_GRAVABF8()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ R902 - MATERIAIS                                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "902" .or. lDmat // Variavel de Controle para Buscar a descricao do Produto proxima Linha
				
				If Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "902"
					nTot++
					cCodProGen:=PLSa900GCF("R902","CD_MATERIA")
					//ntamProd:=len(cCodProGen)
					nValFb:=(Val(Subs(PLSa900GCF("R902","VL_FABRICA"),1,12)+"."+Subs(PLSa900GCF("R902","VL_FABRICA"),13,2)))
					nvalCon:=(Val(Subs(PLSa900GCF("R902","VL_MAX_CON"),1,12)+"."+Subs(PLSa900GCF("R902","VL_MAX_CON"),13,2)))
					nValFab:= Iif(nValFb>0,nValFb, nvalCon)
					
					//IF PLSa900GCF("R902","TP_SITUACA")=="2"
						dVIGINI:= stod(Iif(!EMPTY(PLSa900GCF("R902","DT_INI_VIG")),PLSa900GCF("R902","DT_INI_VIG"), dtos(dDataBase)))
						dVIGFIM:= stod(Iif(!EMPTY(PLSa900GCF("R902","DT_FIM_VIG")),PLSa900GCF("R902","DT_FIM_VIG"),""))
						
					//Else
					//dVIGINI:= stod(PLSa900GCF("R902","DT_INI_VIG"))
					//dVIGFIM:= stod(PLSa900GCF("R902","DT_FIM_VIG"))
					//Endif
					
					//cOrigem		:=PLSa900GCF("R902","DS_ORIGEM")
					cAnvisa		:=PLSa900GCF("R902","NR_REGISTR")
					cMotivo		:=PLSa900GCF("R902","DS_MOTIVO")
					ccnpj		:=PLSa900GCF("R902","NR_CNPJ")
					//cdesFabri	:=PLSa900GCF("R902","NM_FABRICA")
					//cdesImport	:=PLSa900GCF("R902","NM_IMPORTA")			
				    cSituacao	:= cValToChar(mv_par03)
				    cRegAnvisa  :=PLSa900GCF("R902","NR_REGISTR") 
				    //1 – Material de consumo hospitalar 2 – Órteses 3 – Próteses 4 – Material Especial 
				    cTipo_Prod 	:=PLSa900GCF("R902","TP_PRODUTO") 
				    // 1 – TNUMM 2 – TUSS 
				    cTipo_Codif	:=PLSa900GCF("R902","TP_CODIFIC")			
					lDmat:=.T.
				
				Else 
					nLin+=1
					If nLin==1
						cDescr:= Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==2  
						cDSPROD:=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==3 
						cDESESP:=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==4
						cDSCLAS	:=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])  
					ElseIf nLin==5
						cDSAPRES:=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==6
						cDSOBSERVACAO:=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					Else 
						lDmatOK:=.T.
						nLin:=0	
					Endif

					IF lDmatOK .Or. nLin==6
					  //	cDescr:= Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
						FS_GRAVAMAT()
						lDmat:=.F.
						nLin:=0
					Endif
					
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ R905 - Medicamentos                                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "905"  .or. lDmet  
							
				If Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "905"
					nTot++
					cCodProGen:=PLSa900GCF("R905","CD_MEDICAM")
					//ntamProd:=len(cCodProGen)
					//nValFabM:=(Val(Subs(PLSa900GCF("R905","VL_FATOR"),1,12)+"."+Subs(PLSa900GCF("R905","VL_FATOR"),13,2)))
					
					//IF PLSa900GCF("R905","TP_SITUACA")=="2"
						dVIGINI:= stod(Iif(!EMPTY(PLSa900GCF("R905","DT_INI_VIG")),PLSa900GCF("R905","DT_INI_VIG"), dtos(dDataBase)))
						dVIGFIM:= stod(Iif(!EMPTY(PLSa900GCF("R905","DT_FIM_VIG")),PLSa900GCF("R905","DT_FIM_VIG"),""))
						
					//Else
					//dVIGINI:= stod(PLSa900GCF("R905","DT_INI_VIG"))
					//dVIGFIM:= stod(PLSa900GCF("R905","DT_FIM_VIG"))
					//Endif
	                
					//cOrigem		:=PLSa900GCF("R905","DS_ORIGEM")
					cAnvisa		:=PLSa900GCF("R905","NR_REGISTR")
					cMotivo		:=PLSa900GCF("R905","DS_MOTIVO")
					ccnpj		:=PLSa900GCF("R905","NR_CNPJ")
				   	cSituacao	:= cValToChar(mv_par03)
				    // 1 – TNUMM 2 – TUSS 
				    cTipo_Codif	:=PLSa900GCF("R905","TP_CODIFIC")	
					lDmet:=.T.		
	
				Else          
					nLin+=1			
					If nLin==1
						cDescr905:= Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==2  
						cDSPROD905:=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==3 
						cDESESP905:=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==4
						cDSCLAS905	:=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==5
						cDSFOR905 :=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					ElseIf nLin==6
						cDETVISA905 :=Subs(Trb->Campo,1,TAMSX3("BA8_DESCRI")[1])
					Else   
						lDmetOK:=.T.
						nLin:=0		
					Endif

					IF lDmetOK .Or. nLin==6 
						FS_GRAVAMED()
						lDmet:=.F.
						nLin:=0	
					Endif
					
				Endif
				
				lOnApR903 := .T.
			   //	nTot++
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ R904 - Valores ICMS                                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "906"
				
				
				lOnApR903 := .F.
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ R909 - TRAILER                                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "909"
				nTot++
			Endif
			
			If Interrupcao(lAbortPrint)
				lImpPTU := .F.
				Exit
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acessa proximo registro do arquivo de importacao...       .              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Trb->(DbSkip())
		Enddo
	Else
		If lImportar
			MsgStop("O arquivo nao foi importado devido a criticas fatais.")
		Endif
		
		lFatal := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha o arquivo de trabalho...                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Trb->(DbGoBottom())
	Trb->(DbCloseArea())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a transacao												     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(Eval(bRet))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSa900GCF ³ Autor ³                    ³ Data ³ 07.12.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna um determinado dado a partir do layout/arq. de trab.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSa900GCF(cTipReg,cDado,cSeq)
LOCAL nPos
LOCAL cRet   := ""
DEFAULT cSeq := ""

nPos := Ascan( a900Pos , {  | x | x[1] == cTipReg .And. (x[2] == cDado .or. alltrim(x[6]) == alltrim(cSeq)) } )
If nPos > 0
	cRet := Subs(Trb->Campo,a900Pos[nPos,3],(a900Pos[nPos,4]-a900Pos[nPos,3])+1)
Else
	
	AnalisaCrit("43","Campo "+cDado+" Tipo de Registro "+cTipReg)
Endif

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PL5GetCo   ³ Autor ³    		        ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna o intervalo de colunas 								³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PL5GetCo(cTipReg,cDado)
LOCAL nPos
LOCAL cRet := ""

nPos := Ascan( a900Pos , {  | x | x[1] == cTipReg .And. x[2] == cDado } )
If nPos > 0
	cRet := "Posicao no arquivo ["+alltrim(str(a900Pos[nPos,3])) + "] -> [" + alltrim(str(a900Pos[nPos,4]))+"] "
else
	cRet := "ERRO"
Endif

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSa900GPF ³ Autor ³                    ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna a posicao de um determinado campo no layout.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSa900GPF(cTipReg,cDado)
LOCAL nPos
LOCAL nPosIni := 0
LOCAL nPosFin := 0

nPos := Ascan( a900Pos , {  | x | x[1] == cTipReg .And. x[2] == cDado } )
If nPos > 0
	nPosIni := a900Pos[nPos,3]
	nPosFin := (a900Pos[nPos,4]-a900Pos[nPos,3])+1
Else
	AnalisaCrit("44","Campo "+cDado+" Tipo de Registro "+cTipReg)
Endif

Return({nPosIni,nPosFin})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ MonLayout  ³ Autor ³                    ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Monta matriz de apoio com todos os layouts do respectivo EDI³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MonLayout(cLayPLS)


DE1->(DbSetOrder(1))
If DE1->(MsSeek(xFilial("DE1")+cLayPLS))
	While ! DE1->(Eof()) .And. DE1->DE1_FILIAL == xFilial("DE1") .And. DE1->DE1_CODLAY == cLayPLS
		aadd(a900Pos,{AllTrim(DE1->DE1_CODREG),AllTrim(DE1->DE1_CAMPO),Val(DE1->DE1_POSINI),Val(DE1->DE1_POSFIM), Val(DE1->DE1_POSFIM)-Val(DE1->DE1_POSINI)+1,DE1->DE1_SEQUEN})
		DE1->(DbSkip())
	Enddo
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSP900LEG ³ Autor ³                     ³ Data ³ 05.05.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe a legenda...                                         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSP900Leg()

BrwLegenda(cCadastro,"Status" ,aCdCores)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ AnalisaCrit³ Autor ³     	              ³ Data ³ 05.05.0³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ 										                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function AnalisaCrit(cCodigo,cDado,cDadoAux,cTipo,cLote,cNota)
LOCAL nPos
LOCAL lFlag := .T.
LOCAL cCritica
DEFAULT cDadoAux := ""
DEFAULT cTipo    := "1"

nPos := Ascan(aCriticas,{|x| x[1] == cCodigo})

If nPos > 0
	If Empty(cDadoAux)
		cCritica := aCriticas[nPos,2]
	Else
		cCritica := AllTrim(aCriticas[nPos,2])+"   ["+AllTrim(cDadoAux)+"]"
	Endif
	
	If cTipo == "1"
		aadd(aCritReal,{aCriticas[nPos,1],cCritica,alltrim(str(nLine)),cDado})
	Elseif cTipo == "2"
		aadd(aGuiaNaoExi,{aCriticas[nPos,1],cCritica,cLote,cNota,cDado })
	Endif
	
	lFlag := aCriticas[nPos,3]=="1"
Else
	If cTipo == "1"
		aadd(aCritReal,{cCodigo,"Codigo da Critica nao localizado",alltrim(str(nLine)),cDado})
	Elseif cTipo == "2"
		aadd(aGuiaNaoExi,{cCodigo,"Codigo da Critica nao localizado",cLote,cNota,"","","","" })
	Endif
	
	lFlag := .F.
Endif

If ! lFlag .And. lImpPTU
	lImpPTU := .F.
Endif

Return(lFlag)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSLSC900  ³ Autor ³                   ³ Data ³ 01.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ F3 da listagem das criticas do ptu 900                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ F3 BYP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLSC900(cDado1,cDado2,lTela,cDado3)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL bOK       := { || nOpca := K_OK, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }
LOCAL oCritica
LOCAL cSQL
LOCAL aLista    := {}
LOCAL nInd
LOCAL nPos
DEFAULT lTela := .T.
DEFAULT cDado3:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ coloca virgula no comeco (caso tenha inicializador padrao)               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDado1  := AllTrim(cDado1)
cDado2  := AllTrim(cDado2)
cDado3  := AllTrim(cDado3)

if subs(cDado1,len(cDado1),1) != "," .AND. cDado1 != ""
	cDado1 += ","
endif

aCriticas := {}
CarregaCrit()
For nInd := 1 To Len(aCriticas)
	If aCriticas[nInd,3] == "1"
		aadd(aLista,{aCriticas[nInd,1],aCriticas[nInd,2],If(aCriticas[nInd,1]$cDado1+cDado2+cDado3,.T.,.F.)})
	Endif
Next

If lTela
	
	DEFINE MSDIALOG oDlg TITLE "Criticas" FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()
	
	@ 020,012 SAY oSay PROMPT "Selecione a(s) criticas(s) que podem(rao) impedir a importacao" SIZE 300,010 OF oDlg PIXEL COLOR CLR_HBLUE
	
	oCritica := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
	
	oCritica:AddColumn(TcColumn():New(" ",{ || IF(aLista[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
	"@c",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))
	
	oCritica:AddColumn(TcColumn():New("Codigo",{ || OemToAnsi(aLista[oCritica:nAt,1]) },;
	"@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))
	
	oCritica:AddColumn(TcColumn():New("Descricao",{ || OemToAnsi(aLista[oCritica:nAt,2]) },;
	"@C",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))
	
	oCritica:SetArray(aLista)
	oCritica:bLDblClick := { || aLista[oCritica:nAt,3] := IF(aLista[oCritica:nAt,3],.F.,.T.) }
	
	ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})
	
Else
	nOpca := K_OK
Endif

If nOpca == K_OK
	
	cDado1 := ""
	cDado2 := ""
	cDado3 := ""
	For nInd := 1 To Len(aLista)
		
		If aLista[nInd,3]
			If nInd <= 20
				cDado1 += aLista[nInd,1]+","
			Elseif nInd > 20 .and. nInd <= 40
				cDado2 += aLista[nInd,1]+","
			Else
				cDado3 += aLista[nInd,1]+","
			Endif
			
			nPos := Ascan(aCriticas,{|x| x[1] == aLista[nInd,1]})
			If nPos > 0
				aCriticas[nPos,3] := "0"
			Endif
		Endif
	Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ tira a virgula do final                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if subs(cDado1,len(cDado1),1) == ","
	cDado1 := subs(cDado1,1,len(cDado1)-1)
endif

if subs(cDado2,len(cDado2),1) == ","
	cDado2 := subs(cDado2,1,len(cDado2)-1)
endif

if subs(cDado3,len(cDado3),1) == ","
	cDado3 := subs(cDado3,1,len(cDado3)-1)
endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSLSC900  ³ Autor ³                   ³ Data ³ 01.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ F3 da listagem das criticas do ptu 900                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ F3 BYP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLAR900(cArqImp)
LOCAL cSalvo := cArqImp

cArqImp := cGetFile("*.*","Selecione o Arquivo",0,"SERVIDOR\",.T.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE)

If Empty(cArqImp)
	cArqImp := cSalvo
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ appfromtxt ³ Autor ³ SP                ³ Data ³ 01.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ apend from txt que funciona no linux                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/* ===========================================================================
Função de Importação de TXT para alias exclusivo TRB
Identifica linhas com CRLF e apenas LF ( formatos windows e Linux )
=========================================================================== */
Static Function AppFromTXT(cTXTFile)
Local nH , nTam , nBuff , cBuff , cTXTBuff := ""
nH := fopen(cTXTFile)
if nH == -1
	Return -1 // Falha de abertura
Endif
nTam := fseek(nH,0,2)
fseek(nH,0)
If nTam <= 0
	fclose(nH)
	Return -2 // Tamanho do arquivo invalido
Endif
While nTam > 0 .or. !empty(cTXTBuff)
	
	If len(cTXTBuff) < 10000 .and. nTam > 0
		// Mantem um buffer minimo de 10K do arquivo em memória
		nBuff := min(10000,nTam)
		cBuff := space(nBuff)
		nRead := fread(nH,@cBuff,nBuff)
		If nRead<>nBuff
			fclose(nH)
			Return -3 // Falha de Leitura
		Endif
		cTXTBuff += left(cBuff,nBuff)
		nTam := nTam - nBuff
	Endif
	
	// Identifica linhas do arquivo com CRLF e LF
	nPos := at(chr(10),cTXTBuff)
	If nPos > 0
		IF substr(cTXTBuff,nPos-1,1) == chr(13)
			cLine := substr(cTXTBuff,1,nPos-2)
		Else
			cLine := substr(cTXTBuff,1,nPos-1)
		Endif
		cTXTBuff := substr(cTXTBuff,nPos+1)
		
		// Alimenta campo com a linha
		TRB->(dbappend(.T.))
		TRB->CAMPO := cLine
		
	Else
		
		cLine := cTXTBuff
		cTXTBuff := ''
		
		If !empty(cLine)
			// Alimenta campo com a ultima linha
			// Apenas se tiver conteudo
			Trb->(dbappend(.T.))
			Trb->CAMPO := cLine
		Endif
		
	Endif
	
Enddo

fclose(nH)

// Reposiciona no topo a tabela
TRB->(dbCommit())
Trb->(DbGoTop())

Return 0 // Append Ok

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ AnalisaAmb ³ Autor ³ Daher        ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Analisa ambiente para verificar se rotina pode ser executada³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AnalisaAmb()
LOCAL lRet := .T.
LOCAL aCri := {}




If ! PLSALIASEX("DE1")
	aadd(aCri,{"Arquivo DE1 nao encontrado no SX3"+cEmpAnt})
Endif

If ! PLSALIASEX("DE9")
	aadd(aCri,{"Arquivo DE9 nao encontrado no SX3"+cEmpAnt})
Endif

If ! PLSALIASEX("DE0")
	aadd(aCri,{"Arquivo DE0 nao encontrado no SX3"+cEmpAnt})
Endif

Return({lRet,aCri})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ a900CriaX1 ³ Autor ³ Daher        ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Cria grupo de perguntas.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function a900CriaX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                      					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRegs
Local aHelpPor,aHelpEsp,aHelpEng

aRegs	:=	{}
aadd(aRegs,{"PLS900    ","01","LayOut "	 		  	     ,"","","mv_ch1","C",06,0,0,"G",""				  ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""	    ,""})
aadd(aRegs,{"PLS900    ","02","Arquivo"	 			     ,"","","mv_ch2","C",60,0,0,"G",""				  ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BYRPLS","BYR"),""})
aadd(aRegs,{"PLS900    ","03","Situação"	 			     ,"","","mv_ch3","N",1,0,0,"C",""				  ,"mv_par03","1=Ativo","1=Ativo","1=Ativo","2=Inativo","2=Inativo","2=Inativo","","","","","","","","","","","","","","","","","","","",""})


//				"1234567890123456789012345678901234567890"
aHelpPor :=	{	"Informe o Layout para A Geração do ",;
				"Arquivo."}
				
aHelpEsp :=	{	"Informe o Layout para A Geração do ",;
				"Arquivo."}
					
aHelpEng :=	{	"Informe o Layout para A Geração do ",;
				"Arquivo."}

PutSX1Help("P."+cPerg+"01.",aHelpPor,aHelpEng,aHelpEsp)

//				"1234567890123456789012345678901234567890"
aHelpPor :=	{	"Informe o Local do Arquivo ",;
				"Para a importação"}
				
aHelpEsp  :=	{	"Informe o Local do Arquivo ",;
				"Para a importação"}
					
aHelpEng := 	{	"Informe o Local do Arquivo ",;
				"Para a importação"}


PutSX1Help("P."+cPerg+"02.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{	"Informe a Situação dos Produtos ",;
				"Para a importação"}
				
aHelpEsp  :=	{	"Informe a Situação dos Produtos ",;
				"Para a importação"}
					
aHelpEng := 	{	"Informe a Situação dos Produtos ",;
				"Para a importação"}


PutSX1Help("P."+cPerg+"03.",aHelpPor,aHelpEng,aHelpEsp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX1                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsVldPerg(aRegs)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ CarregaCrit³ Autor ³ Tulio		        ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Carrega criticas padroes				                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CarregaCrit()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| ATENCAO !!! nao excluir nenhum destes aadd e sempre que for adicionar, adiciona-los ao final da funca|
//| ATENCAO !!! nao excluir nenhum destes aadd e sempre que for adicionar, adiciona-los ao final da funca|
//| ATENCAO !!! nao excluir nenhum destes aadd e sempre que for adicionar, adiciona-los ao final da funca|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aCriticas,{"01","Arquivo de importacao nao encontrado.","0"})
aadd(aCriticas,{"03","Falha ao buscar posicao do tipo de registro.","0"})
aadd(aCriticas,{"04","Falha ao buscar posicao do numero sequencial.","0"})
aadd(aCriticas,{"05","Nao encontrado nenhum tipo de registro para o layout informado.","0"})
aadd(aCriticas,{"06","Layout definido na operadora origem nao disponivel para utilizacao.","0"})
aadd(aCriticas,{"08","Operadora origem nao encontrada.","0"})
aadd(aCriticas,{"09","Operadora origem cadastrada como RDA nao encontrada.","0"})
aadd(aCriticas,{"10","Operadora origem cadastrada como RDA invalida.","0"})
aadd(aCriticas,{"11","Data de geracao invalida.","1"})
aadd(aCriticas,{"15","Operadora destino nao encontrada.","1"})
aadd(aCriticas,{"24","Codigo do tipo de admissao nao encontrado no cadastro de tipos de admissao.","1"})
aadd(aCriticas,{"27","Data do servico invalida.","1"})
aadd(aCriticas,{"33","Quantidade de registros do tipo 902 invalida.","1"})
aadd(aCriticas,{"34","Quantidade de registros do tipo 903 invalida.","1"})
aadd(aCriticas,{"35","Quantidade de registros do tipo 904 invalida.","1"})
aadd(aCriticas,{"36","Quantidade de registros do tipo 905 invalida.","1"})
aadd(aCriticas,{"37","Quantidade de registros, com excecao diferente de zero, invalida.","1"})
aadd(aCriticas,{"43","Campo do tipo de registro nao encontrado no layout.","1"})
aadd(aCriticas,{"44","Campo do tipo de registro nao encontrado no layout.","1"})
aadd(aCriticas,{"45","Codigo do servico nao encontrado.","1"})
aadd(aCriticas,{"52","Valor total apresentado pela unimed diferente do total importado.","0"})
aadd(aCriticas,{"53","Guia do arquivo PTU nao encontrada como importada.","0"})
aadd(aCriticas,{"54","Nao localizado nro. do imp. no arquivo, verif. a regra de gravacao do impresso.","0"})
aadd(aCriticas,{"55","Nao localizado nro. do imp. no sistema, verif. a regra de gravacao do impresso.","0"})
aadd(aCriticas,{"56","Nao existe registro 904 para o registro 902 no arquivo informado.","1"})
aadd(aCriticas,{"58","Quantidade de valores apresentados no registro 904 maior que a composicao do procedimento.","1"})
aadd(aCriticas,{"60","Ao menos um dos campos das sequencias 017 a 021 devem ser preenchidos.","1"})
aadd(aCriticas,{"71","O campo CD_CNES_PREST deve ser informado para prestadores do tipo hospital.","1"})
aadd(aCriticas,{"72","O campo TP_Carga Não Foi Informado.","1"})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ ProcPerImp ³ Autor ³ Daher		        ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Verifica se pode ocorrer a importacao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcPerImp(cLayPLS,cArquivo)

LOCAL lRet 		:= .T.
LOCAL aRet 		:= {}

If lConverProc
	BR4->(DbSetOrder(1))
	If ! BR4->(DbSeek(xFilial("BR4")+cCodPadCon))
		aadd(aRet,{aCriticas[46,1],aCriticas[46,2]})
		lRet := .F.
	Endif
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ImpCriT   ³ Autor ³ Daher		        ³ Data ³ 17/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime uma critica						   			      ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpCriT(aCritRea,aCab01,aResum,aCab02,aCritNot,aCab03,aNota,aCab04,cTitulo,cTpRel,nTmRel)
LOCAL aPrints := {}
LOCAL nI := 0

If Len(aCritRea) > 0
	aadd(aPrints,{"criticas do arquivo",aCritRea,aCab01})
Endif
If Len(aResum) > 0
	aadd(aPrints,{"guias geradas",aResum,aCab02})
Endif
If Len(aCritNot) > 0
	aadd(aPrints,{"criticas das guias",aCritNot,aCab03})
Endif
If Len(aNota) > 0
	aadd(aPrints,{"outras criticas",aNota,aCab04})
Endif

For nI:=1 To Len(aPrints)
	If MsgYesNo("Imprimir "+aPrints[nI][1]+" ?")
		RImpCriT(aPrints[nI][2],aPrints[nI][3],aPrints[nI][1],cTpRel,nTmRel)
	Endif
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RImpCriT  ³ Autor ³ Daher		        ³ Data ³ 17/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime uma critica						   			      ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RImpCriT(aDados,aCabec,cTit,cTpRel,nTmRel)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nFor
LOCAL nFor2
LOCAL cDado
LOCAL uDado
LOCAL cPerg       := nil // Pergunta padrao (SX1) dos parametros
PRIVATE nQtdLin     := 58       // Qtd de Linhas Por Pagina
PRIVATE nLimite     := 132       // Limite de Colunas
PRIVATE cTamanho    := "M"       // P=Pequeno;M=Medio;G=Grande -> P=80;M=132;G=220 (colunas)
PRIVATE cTitulo     := cTit // Titulo do Relatorio
PRIVATE cDesc1      := cTitulo // Descritivo para o usuario
PRIVATE cDesc2      := "" // Descritivo para o usuario
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA1" // Alias
PRIVATE cRel        := "IMPCRIGEN" // Nome do Relatorio
PRIVATE nli         := 01   // Variavel padrao para controlar numero de linha
PRIVATE nQtdini     := nli  // Variavel para controlar numero de linha inicial
PRIVATE m_pag       := 1    // Variavel padrao para contar numero da pagina
PRIVATE lCompres    := .F. // nao mude e padrao
PRIVATE lDicion     := .F. // nao mude e padrao
PRIVATE lFiltro     := .F. // Habilitar o filtro ou nao
PRIVATE lCrystal    := .F. // nao mudar controle do crystal reports
PRIVATE aOrderns    := {}
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } // padrao nao mude
PRIVATE lAbortPrint := .F. // Controle para abortar (sempre como esta aqui)
PRIVATE cCabec1     := "" // Primeira linha do cabecalho ;
PRIVATE cCabec2     := "" // utilizado pela funcao cabec...
PRIVATE nColuna     := 03 // Numero da coluna que sera impresso as colunas

DEFAULT cTpRel     := "M"
DEFAULT nTmRel     := 132

nLimite     := nTmRel
cTamanho    := cTpRel
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint (padrao)                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRel  := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao (padrao)                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey  == 27 // Verifica o cancelamento...
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora (padrao)                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)

@ ++nLi, nColuna pSay "**** "+cTit+" ****"

@ ++nLi, nColuna pSay Replicate("*",nLimite-nColuna)
cDado := ""
For nFor := 1 To Len(aCabec)
	cDado += aCabec[nFor,1]+Space(10)
Next
@ ++nLi, nColuna pSay cDado
@ ++nLi, nColuna pSay Replicate("*",nLimite-nColuna)

For nFor := 1 To Len(aDados)
	cDado := ""
	For nFor2 := 1 To Len(aCabec)
		uDado := aDados[nFor,nFor2]
		If     ValType(uDado) == "C"
			cDado += uDado+Space(02)
		ElseIf ValType(uDado) == "D"
			cDado += dtoc(uDado)+Space(02)
		ElseIf ValType(uDado) == "N"
			cDado += str(uDado,17,4)+Space(02)
		Endif
	Next
	@ ++nLi, nColuna pSay cDado
Next

@ ++nLi, nColuna pSay Replicate("*",nLimite-nColuna)
@ ++nLi, nColuna pSay StrZero(Len(aDados),2)+" Registro(s) Listado(s)"
@ ++nLi, nColuna pSay Replicate("*",nLimite-nColuna)

If  aReturn[5] == 1
	Set Printer To
	Ourspool(cRel)
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FS_GRAVABF8³ Autor ³ Saude		        ³ Data ³ 14/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se Existe a Tabela na TDE 						  ³±±
±±³				conforme Parametro MV_CDTP900	      					  ³±±
±±³          ³ Senão tiver é realizada a criacao da mesma				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FS_GRAVABF8()
Local  lRet:=.T.
Local  cCodTPtu :=GetNewPar("MV_CDTP900",'99') //Parametro que define qual a Tabela do TDE a importar a Tabela do PTU
Local  cCodigo	:=""
Local cCodMasc	:=""
Local cDcrMasc	:="TABELA MAT/MED UNIMED INTERCAMBIO"

cCodigo:=PLSA390Cod(cUniDes)
cCodMasc  := PLS950VAL()

If !BR4->(dbSeek(xFilial("BR4")+cCodTPtu))
    BR4->(RecLock("BR4",.T.))
	BR4->BR4_CODPAD  := cCodMasc
	BR4->BR4_FILIAL	  := xFilial()
	BR4->BR4_DESCRI	  := cDcrMasc
	BR4->BR4_SEGMEN	  := "01"
	BR4->BR4_CODNIV	  := "1"
					
	BR4->(MsUnlock())
	cCodTPtu:=cCodMasc
	AtuSX6(cCodTPtu)
Endif
 
BF8->(DbSetOrder(2))
If ! BF8->(DbSeek(xFilial("BF8")+cCodTPtu+cUniDes))	
	BF8->(RecLock("BF8",.T.))
	BF8->BF8_FILIAL := xFilial("BF8")
	BF8->BF8_CODINT := cUniDes
	BF8->BF8_CODIGO := cCodigo
	BF8->BF8_DESCM := cDcrMasc
	BF8->BF8_CODPAD := cCodTPtu
	BF8->BF8_ESPTPD := "1"
	BF8->BF8_TPPROC := "1"	
	BF8->(MsUnLock())
Endif

cCodTab   := BF8->(BF8_CODINT+BF8_CODIGO)
cCodpad   :=BF8->BF8_CODPAD  

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ FS_GRAVAMAT³ Autor ³ Daher		        ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Verifica se pode ocorrer a importacao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GRAVAMAT()

LOCAL lRet 		:= .T.
LOCAL aRet 		:= {}
LOCAL aUnidPad  := {{"VMT",1}} //[1]unidade [2]referencia
LOCAL aUnidUsr  := {}
LOCAL nI		:= 1
LOCAL cCodPro   := ""
LOCAL cCdPaDp   := ""

IF _TP_CARGA == "1"
	
	BA8->(DbSetOrder(1))
	If !BA8->(MsSeek(xFilial("BA8")+cCodTab+cCodpad+cCodProGen))
		BA8->(RecLock("BA8",.T.))
		BA8->BA8_FILIAL := xFilial("BA8")
		BA8->BA8_CDPADP := cCodpad
		BA8->BA8_CODPRO := cCodProGen
		BA8->BA8_DESCRI := cDescr
		BA8->BA8_NIVEL  := "3"
		BA8->BA8_ANASIN := "1"
		BA8->BA8_CODPAD := cCodpad
		BA8->BA8_CODTAB := cCodTab
		//BA8->BA8_ORIGEM := cOrigem
		BA8->BA8_RGANVI 	:= cAnvisa
		BA8->BA8_DSAINA 	:= cMotivo
		BA8->BA8_CNPJ		:= ccnpj
		BA8->BA8_NMFABR 	:= cdesFabri
		BA8->BA8_NMIMPO	:= cdesImport
		BA8->BA8_DSPROD	:= cDSPROD
        BA8->BA8_DESESP	:= cDESESP
		BA8->BA8_DSCLAS	:= cDSCLAS
		//BA8->BA8_DCFARM := cDSCLAS
		//BA8->BA8_DGRUFA := cDESESP
		BA8->BA8_SITUAC	:= cSituacao
		BA8->BA8_RGANVI := cRegAnvisa 				
		BA8->(MsUnLock())                  
	Endif
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Espelho na tabela padrão												 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Verifica se ja existe na Tabela Padrao                              ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    BR8->(DBSetOrder(1))
    If !BR8->(DBSeek(xFilial("BR8")+cCodPad+cCodProGen))
         BR8->(RecLock("BR8",.T.))
         BR8->BR8_FILIAL := xFilial("BR8")
         BR7->(DBGoTop())
         While ! BR7->(Eof())
               If BR7->BR7_PROCES == "3"
                  cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
                  cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
                  &cCampo := cDado
               Else
                  If BR7->BR7_PROCES == "1"
                     cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
                     cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
                     &cCampo := cDado
                  Endif
               Endif
         BR7->(DbSkip())
         Enddo
	     BR8->BR8_BENUTL := "0"
         BR8->(MsUnLock())
    Endif
		
	cCodPro := BA8->BA8_CODPRO // esse aqui eh o codigo do proc generico
	cCodTab := BA8->BA8_CODTAB
	cCdPaDp := BA8->BA8_CDPADP
	
	BD4->(DbSetOrder(2))
	If !BD4->(MsSeek(xFilial("BD4")+cCodPro+cCodTab))
		For nI:=1 to len(aUnidPad) //todo proc. generico tem q ter essas unidades, se nao tiver eu crio
				BD4->(Reclock("BD4",.T.))
				BD4->BD4_FILIAL := xFilial("BD4")
				BD4->BD4_CODPRO := cCodPro
				BD4->BD4_CODTAB := cCodTab
				BD4->BD4_CDPADP := cCdPaDp
				BD4->BD4_CODIGO := aUnidPad[nI][1]
				BD4->BD4_VALREF := iif(nValFab>0,nValFab,aUnidPad[nI][2])
				BD4->BD4_VIGINI:= IIF(Empty(dVIGINI),dDataBase,dVIGINI)
				BD4->BD4_VIGFIM:=IIF(Empty(dVIGFIM),Stod(""),dVIGFIM)
			BD4->(MsUnlock())
		Next
	Endif
	 	
ElseIf  _TP_CARGA $"23"
	
	BA8->(DbSetOrder(1))
	If BA8->(MsSeek(xFilial("BA8")+cCodTab+cCodpad+cCodProGen))
		BA8->(RecLock("BA8",.F.))
		BA8->BA8_CDPADP := cCodpad
		BA8->BA8_CODPRO := cCodProGen
		BA8->BA8_DESCRI := cDescr
		BA8->BA8_NIVEL  := "3"
		BA8->BA8_ANASIN := "1"
		BA8->BA8_CODPAD := cCodpad		
		BA8->BA8_CODTAB := cCodTab
		BA8->BA8_RGANVI := cAnvisa
		BA8->BA8_DSAINA := cMotivo
		BA8->BA8_CNPJ	:= ccnpj
		BA8->BA8_NMFABR := cdesFabri
		BA8->BA8_NMIMPO := cdesImport
		BA8->BA8_DSPROD := cDSPROD
       BA8->BA8_DESESP := cDESESP
		BA8->BA8_DSCLAS := cDSCLAS
		BA8->BA8_SITUAC := cSituacao	
		BA8->BA8_RGANVI := cRegAnvisa 
		BA8->(MsUnLock())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Espelho na tabela padrão												 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Verifica se ja existe na Tabela Padrao                              ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    BR8->(DBSetOrder(1))
	    If !BR8->(DBSeek(xFilial("BR8")+cCodPad+cCodProGen))
	    	BR8->(RecLock("BR8",.F.))
	        BR8->BR8_FILIAL := xFilial("BR8")
	        BR7->(DBGoTop())
	        While ! BR7->(Eof())
	        	If BR7->BR7_PROCES == "3"
	            	cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
	                cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
	                &cCampo := cDado
	         	Else
	            	If BR7->BR7_PROCES == "1"
	                	cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
	                    cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
	                    &cCampo := cDado
	             	Endif
	          	Endif
	         	BR7->(DbSkip())
	        Enddo
	
	        BR8->BR8_BENUTL := "0"
	        BR8->(MsUnLock())
		Endif
		
		BD4->(DbSetOrder(2))
		If BD4->(MsSeek(xFilial("BD4")+cCodProGen+cCodTab))
			BD4->(Reclock("BD4",.F.))
			BD4->BD4_VIGINI:= IIF(Empty(dVIGINI),dDataBase,dVIGINI)
			BD4->BD4_VIGFIM:=IIF(Empty(dVIGFIM),Stod(""),dVIGFIM)
			BD4->(MsUnlock())
		Else
			cCodPro := BA8->BA8_CODPRO // esse aqui eh o codigo do proc generico
			cCodTab := BA8->BA8_CODTAB
			cCdPaDp := BA8->BA8_CDPADP
		
			If !BD4->(MsSeek(xFilial("BD4")+cCodPro+cCodTab))
				For nI:=1 to len(aUnidPad) //todo proc. generico tem q ter essas unidades, se nao tiver eu crio
						BD4->(Reclock("BD4",.T.))
						BD4->BD4_FILIAL := xFilial("BD4")
						BD4->BD4_CODPRO := cCodPro
						BD4->BD4_CODTAB := cCodTab
						BD4->BD4_CDPADP := cCdPaDp
						BD4->BD4_CODIGO := aUnidPad[nI][1]
						BD4->BD4_VALREF := iif(nValFab>0,nValFab,aUnidPad[nI][2])
						BD4->BD4_VIGINI:= IIF(Empty(dVIGINI),dDataBase,dVIGINI)
						BD4->BD4_VIGFIM:=IIF(Empty(dVIGFIM),Stod(""),dVIGFIM)
					BD4->(MsUnlock())
				Next
			Endif
		Endif
	Endif
Endif

If Len(aRet) <> 0
	PLSCRIGEN(aRet,{ {"Codigo","@C",040},{"Descricao","@C",080} }, "Falhas que impossibilitam a importacao.",NIL,NIL,NIL,NIL, NIL,NIL,"G",220)
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ FS_GRAVAMED ³ Autor ³ Daher		        ³ Data ³ 17.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Verifica se pode ocorrer a importacao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FS_GRAVAMED()

LOCAL lRet 		:= .T.
LOCAL aRet 		:= {}
LOCAL aUnidPad  := {{"VMD",1}} //[1]unidade [2]referencia
LOCAL aUnidUsr  := {}
LOCAL nI		:= 1
LOCAL cCodPro   := ""
LOCAL cCdPaDp   := ""

IF _TP_CARGA == "1"
	
	BA8->(DbSetOrder(1))
	If !BA8->(MsSeek(xFilial("BA8")+cCodTab+cCodpad+cCodProGen))
		BA8->(RecLock("BA8",.T.))
        BA8->BA8_FILIAL := xFilial("BA8")
		BA8->BA8_CDPADP := cCodpad
		BA8->BA8_CODPRO := cCodProGen
		BA8->BA8_DESCRI := cDSPROD905
		BA8->BA8_NIVEL  := "3"
		BA8->BA8_ANASIN := "1"
		BA8->BA8_CODPAD := cCodpad		
		BA8->BA8_CODTAB := cCodTab
		//BA8->BA8_ORIGEM := cOrigem
		BA8->BA8_RGANVI := cAnvisa
		BA8->BA8_DSAINA := cMotivo
		BA8->BA8_CNPJ	:= ccnpj
		BA8->BA8_NMFABR := cdesFabri
		BA8->BA8_NMIMPO	:= cdesImport
		BA8->BA8_DPRINC	:= cDescr905
       BA8->BA8_DGRUFA	:= cDESESP905
		BA8->BA8_DCFARM	:= cDSCLAS905
		BA8->BA8_DFORMA := cDSFOR905
		BA8->BA8_SITUAC	:= cSituacao	
		//BA8->BA8_RGANVI := cRegAnvisa 
		BA8->(MsUnLock())
	Endif	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Espelho na tabela padrão												 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	//³ Verifica se ja existe na Tabela Padrao                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	BR8->(DBSetOrder(1))
    If !BR8->(DBSeek(xFilial("BR8")+cCodPad+cCodProGen))
    	BR8->(RecLock("BR8",.T.))
        BR8->BR8_FILIAL := xFilial("BR8")
        BR7->(DBGoTop())
        While ! BR7->(Eof())
        	If BR7->BR7_PROCES == "3"
            	cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
                cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
                &cCampo := cDado
         	Else
            	If BR7->BR7_PROCES == "1"
                	cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
                    cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
                    &cCampo := cDado
             	Endif
          	Endif
         	BR7->(DbSkip())
        Enddo
		BR8->BR8_BENUTL := "0"
        BR8->(MsUnLock())
  	Endif
	
	BD4->(DbSetOrder(2))
	If BD4->(MsSeek(xFilial("BD4")+cCodProGen+cCodTab))
		BD4->(Reclock("BD4",.F.))
		BD4->BD4_VIGINI:=IIF(Empty(dVIGINI),dDataBase,dVIGINI)
		BD4->BD4_VIGFIM:=IIF(Empty(dVIGFIM),Stod(""),dVIGFIM)
		BD4->(MsUnlock())
	Else
		cCodPro := BA8->BA8_CODPRO // codigo Produto atualizar BD4
		cCodTab := BA8->BA8_CODTAB
		cCdPaDp := BA8->BA8_CDPADP
		
		If !BD4->(MsSeek(xFilial("BD4")+cCodPro+cCodTab)) 
			For nI:=1 to len(aUnidPad) //todo proc. generico tem q ter essas unidades, se nao tiver eu crio
				BD4->(Reclock("BD4",.T.))
	        	BD4->BD4_FILIAL := xFilial("BD4")
				BD4->BD4_CODPRO := cCodPro
				BD4->BD4_CODTAB := cCodTab
				BD4->BD4_CDPADP := cCdPaDp
				BD4->BD4_CODIGO := aUnidPad[nI][1]
				//BD4->BD4_VALREF := iif (nValFabM>0,nValFabM,aUnidPad[nI][2])
				BD4->BD4_VIGINI:=IIF(Empty(dVIGINI),dDataBase,dVIGINI)
				BD4->BD4_VIGFIM:=IIF(Empty(dVIGFIM),Stod(""),dVIGFIM)
				
				BD4->(MsUnlock())
			Next
		Endif
	Endif

ElseIf  _TP_CARGA $"23"
	
	BA8->(DbSetOrder(1))
	If BA8->(MsSeek(xFilial("BA8")+cCodTab+cCodpad+cCodProGen))
		BA8->(RecLock("BA8",.F.))
		BA8->BA8_CDPADP := cCodpad
		BA8->BA8_CODPRO := cCodProGen
		BA8->BA8_DESCRI := cDSPROD905
		BA8->BA8_NIVEL  := "3"
		BA8->BA8_ANASIN := "1"
		BA8->BA8_CODPAD := cCodpad		
		BA8->BA8_CODTAB := cCodTab
		//BA8->BA8_ORIGEM := cOrigem
		BA8->BA8_RGANVI := cAnvisa
		BA8->BA8_DSAINA := cMotivo
		BA8->BA8_CNPJ	:= ccnpj
		BA8->BA8_NMFABR := cdesFabri
		BA8->BA8_NMIMPO	:= cdesImport
		BA8->BA8_DPRINC	:= cDescr905
       BA8->BA8_DGRUFA	:= cDESESP905
		BA8->BA8_DCFARM	:= cDSCLAS905
		BA8->BA8_DFORMA := cDSFOR905
		BA8->BA8_SITUAC	:= cSituacao	
		//BA8->BA8_RGANVI := cRegAnvisa 
		BA8->(MsUnLock())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Espelho na tabela padrão												 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Verifica se ja existe na Tabela Padrao                              ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    BR8->(DBSetOrder(1))
	    If !BR8->(DBSeek(xFilial("BR8")+cCodPad+cCodProGen))
	    	BR8->(RecLock("BR8",.F.))
	        BR8->BR8_FILIAL := xFilial("BR8")
	        BR7->(DBGoTop())
	        While ! BR7->(Eof())
	        	If BR7->BR7_PROCES == "3"
	            	cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
	                cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
	                &cCampo := cDado
	             Else
	             	If BR7->BR7_PROCES == "1"
	                	cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
	                    cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
	                    &cCampo := cDado
	                 Endif
	             Endif
	         	BR7->(DbSkip())
	         Enddo
	
	         BR8->BR8_BENUTL := "0"
	         BR8->(MsUnLock())
	    Endif
	    
    	BD4->(DbSetOrder(2))
		If BD4->(MsSeek(xFilial("BD4")+cCodProGen+cCodTab))
			BD4->(Reclock("BD4",.F.))
			BD4->BD4_VIGINI:= IIF(Empty(dVIGINI),dDataBase,dVIGINI)
			BD4->BD4_VIGFIM:=IIF(Empty(dVIGFIM),Stod(""),dVIGFIM)
			BD4->(MsUnlock())
		Else
			cCodPro := BA8->BA8_CODPRO // esse aqui eh o codigo do proc generico
			cCodTab := BA8->BA8_CODTAB
			cCdPaDp := BA8->BA8_CDPADP
		
			If !BD4->(MsSeek(xFilial("BD4")+cCodPro+cCodTab))
				For nI:=1 to len(aUnidPad) //todo proc. generico tem q ter essas unidades, se nao tiver eu crio
						BD4->(Reclock("BD4",.T.))
						BD4->BD4_FILIAL := xFilial("BD4")
						BD4->BD4_CODPRO := cCodPro
						BD4->BD4_CODTAB := cCodTab
						BD4->BD4_CDPADP := cCdPaDp
						BD4->BD4_CODIGO := aUnidPad[nI][1]
						//BD4->BD4_VALREF := iif(nValFab>0,nValFab,aUnidPad[nI][2])
						BD4->BD4_VIGINI:= IIF(Empty(dVIGINI),dDataBase,dVIGINI)
						BD4->BD4_VIGFIM:=IIF(Empty(dVIGFIM),Stod(""),dVIGFIM)
					BD4->(MsUnlock())
				Next
			Endif
		Endif
	Endif
Endif
If Len(aRet) <> 0
	PLSCRIGEN(aRet,{ {"Codigo","@C",040},{"Descricao","@C",080} }, "Falhas que impossibilitam a importacao.",NIL,NIL,NIL,NIL, NIL,NIL,"G",220)
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜaÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX6³ Autor ³ VENDAS CRM			³ Data ³ 25/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza Sx6							                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 			                        				  |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuSX6(cCodMasc)
Local aArea 	:= GetArea()
dbSelectArea("SX6")
dbSetOrder(1)          

If dbSeek(xFilial("SX6")+"MV_CDTP900")
	If cCodMasc <> X6_CONTEUD
	RecLock("SX6",.F.)
	X6_CONTEUD 	:= cCodMasc
	MsUnlock()
	Endif
EndIf

RestArea(aArea)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³AJUSTASXB ³ Autor ³                    ³ Data ³ 23.11.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ 															³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|			  | 															|±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AJUSTASXB()
Local nJ 	:= 0, nI := 0
Local aSXB 	:= {}      
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
                             
dbSelectArea("SXB")
SXB->(DbSetOrder(1))

If SXB->(MsSeek("BYRPLS"+"5"+"01"+"01")) .and. Alltrim(SXB->XB_CONTEM) <> "M->&(READVAR())"
	RecLock("SXB")
	SXB->XB_CONTEM := "M->&(READVAR())"
	MsUnLock()
Endif  

Return()