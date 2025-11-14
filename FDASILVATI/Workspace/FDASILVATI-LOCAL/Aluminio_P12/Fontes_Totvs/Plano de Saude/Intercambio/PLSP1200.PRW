#include "PLSMGER.CH"
#include "PROTHEUS.CH"

STATIC cArquivo   := ""
STATIC cPerg      := "PLS1200    "
STATIC aCriticas  := {}
STATIC cCodLayPLS := ""
STATIC nLine      := 1
STATIC lImpPTU    := .T.
STATIC a1200Pos   := {}

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSP1200
Importacao A1200 
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Function PLSP1200()

LOCAL aCores 	  := {}
dbSelectArea('B3T')
If B3T->(FieldPos('B3T_STATUS')) < 0
	MsgInfo('Para Importação do PTUA1200 é necessario a aplicação do Update: UPDPLSHA  Verifique sua Documentação!')
	Return() 
EndIf
PRIVATE nRecno	  := 0
PRIVATE cNumero	  := ""
PRIVATE aCdCores  := {}
PRIVATE cCadastro := "Importacao PTU 1200"
PRIVATE aDadRda   :={}       
PRIVATE aDadUsr   :={}

PRIVATE aRotina   := {{ "Pesquisar"		 ,'AxPesqui'	, 0 , K_Pesquisar  },;
		              { "Visualizar"	 ,'PLSED1200'	, 0 , K_Visualizar },;
                      { "Importar"		 ,'PLSED1200IM'	, 0 , K_Incluir    },;
                      { "Canc.Importacao",'PLSED1200CN'	, 0 , K_Alterar    },;
                      { "Legenda"    	 ,'PLSP1200LEG'	, 0 , K_Incluir    }}

aCores   := {{ "B3T->B3T_STATUS='2'", 'BR_VERMELHO' }}
aCdCores := {{ 'BR_VERMELHO' ,'Não Importado' }}
aCores   := {{ "B3T->B3T_STATUS='1'", 'BR_VERDE' }}
aCdCores := {{ 'BR_VERDE' ,'Importado' }}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama mBrowse padrao...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwB3T := FWmBrowse():New()
oBrwB3T:SetAlias( 'B3T' )
oBrwB3T:SetDescription( cCadastro ) 
  
oBrwB3T:AddLegend( "B3T->B3T_STATUS == '1'",	'BR_VERDE',	'Importado' )      
oBrwB3T:AddLegend( "B3T->B3T_STATUS == '2'",	'BR_VERMELHO',	'Não Importado' )

oBrwB3T:Activate()

B3T->(dbCloseArea())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSED1200IM
Importacao A1200 
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
Function PLSED1200IM()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aSays     := {}
LOCAL aButtons  := {}
LOCAL aRetPri   := {}
LOCAL aArea     := {}
LOCAL cCadastro := "Efetua a importacao do Layout A-1200"
LOCAL nFor
LOCAL nPos
LOCAL aNotas    := {}
LOCAL lFatal	:= .F.
LOCAL lImport	:= .F.
LOCAL lAnalisar := .F.   
LOCAL lProc     := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregas as criticas em memoria e cria o SX1 			                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSX1(cPerg)
AjustaSXB()
CarregaCrit()

aCritReal := {}
aResumo   := {}
aCritNota := {}
aNotas	  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados para exibicao da tela de perguntas/processamento             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Efetua a importacao do Layout A-1200")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 5,.T.,{|| aCriticas := {},  CarregaCrit(), Pergunte(cPerg,.T. ) } } )
aadd(aButtons, { 1,.T.,{|| Proc2BarGauge({|| aRetPri := ProcA1200() }, cCadastro) , lProc := .T.,FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 160 )

If lProc .AND. Len(aCritReal) > 0
	
	DbSelectArea("B3T")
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
	aCab01  := { {"Codigo","@C",040} , {"Critica","@C",200 }  }
	aCritRea:= {}	
	
	DEFINE MSDIALOG oDialog TITLE cCadastro FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()
	
	@ 014,003 FOLDER oFolder SIZE 350,185 OF oDialog PIXEL PROMPTS  OemtoAnsi("Criticas do arquivo")	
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
	
	Aadd(aBut, {"RELATORIO",{ || ImpCriT(aCritRea,aCab01/*,aResum,aCab02,aCritNot,aCab03,aNota,aCab04*/,"Criticas","M",132) },"Imprimir"} )
	
	ACTIVATE MSDIALOG oDialog  ON INIT EnchoiceBar(oDialog,bOK,bCancel,.F.,aBut) CENTER
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} ProcA1200
Processamento 
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function ProcA1200()

    
LOCAL nQtd202   := 0
LOCAL nQtd203   := 0
LOCAL nQtd204   := 0
LOCAL nRSeqIni  := 0 
LOCAL lImportar := .T.
LOCAL aStruc	:= { {"CAMPO","C",300,0}}
Local cTipCarga 	:= ""
Local cTipInf 	:= ""
Local lFlgPrin 	:= .F.
Local dVigIni		
Local dVigFim	
Local cPrinc		:= ""
Local cCodRDA		:= ""
Local cTpTbPad 	:= ""
Local nQtServ := 1
PRIVATE lAbortPrint := .F. // Controle para abortar (sempre como esta aqui)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Private utilizadas no PLSTRTPTU_SCS2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aDados   := {}
PRIVATE aItens   := {}            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa as variaveis                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lImpPTU    := .T.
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

cLayPLS     	:= AllTrim(mv_par01)
cArquivo    	:= AllTrim(mv_par02)
cTabTax 		:= AllTrim(mv_par03)
cTabDia	 		:= AllTrim(mv_par04)
cTabGases	 	:= AllTrim(mv_par05)
cTabMat	 		:= AllTrim(mv_par06)
cTabMed	 		:= AllTrim(mv_par07)
cTabProc		:= AllTrim(mv_par08)
cTabPacote		:= AllTrim(mv_par09)
cTabOpme	 	:= AllTrim(mv_par10)

dbSelectArea('BF8')
BF8->(dbSetOrder(1))
BF8->(dbSeek(xFilial('BF8')+cTabPacote))
cTbPadPac := BF8->BF8_CODPAD


If !ProcPerImp(cLayPLS,cArquivo)
	lFatal := .t.
	lImportar:= .f.
	Return()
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
		
		aRetFun    := PLSA1200GPF(AllTrim(DE0->DE0_CODREG),"TP_REG")
		_nPosITREG := aRetFun[1]
		_nPosFTREG := 3
		
		If _nPosITREG == 0 .Or. _nPosFTREG == 0
			AnalisaCrit("03","")
			lImportar := .F.
		Endif
		
		aRetFun   := PLSA1200GPF(AllTrim(DE0->DE0_CODREG),"NR_SEQ")
		_nPosISEQ := aRetFun[1]
		_nPosFSEQ := aRetFun[2]
		
		If _nPosISEQ == 0 .Or. _nPosFSEQ == 0
			AnalisaCrit("04","")
			lImportar := .F.
		Endif
	Else
		AnalisaCrit("05","")
		lImportar := .F.
	Endif
	
	If Subs(Trb->Campo,_nPosITREG,_nPosFTREG) <> "201"
		AnalisaCrit("07","")
	   	lImportar := .F.
	   	MsgStop("O arquivo A1200 inválido, verifique o arquivo.")
	   	Trb->(DbCloseArea())
	   	Return
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validar estrutura fisica do arquivo...                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ! Trb->(Eof()) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe mensagem de processamento...                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProcG1("Analisando estrutura do arquivo [ "+Subs(Trb->Campo,_nPosISEQ,_nPosFSEQ)+" ]")
		ProcessMessage()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Regras registro R201                								     		|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "201"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Operadora de Destino                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ! BA0->(MsSeek(xFilial("BA0")+("R201","CD_UNI")))
				cTipCarga 	:= PLSA1200GCF("R201","TP_CARGA")  
				cTipInf	:= PLSA1200GCF("R201","TP_INF")
				cCodInt 	:= PLSA1200GCF("R201","CD_UNI_ORI")
				cTipCarga 	:= PLSA1200GCF("R201","TP_CARGA") 
			Endif
			
			BAU->(dbSetOrder(7))
		   If !BAU->(dbSeek(xFilial('BAU')+cCodInt))
		   		AnalisaCrit("10","")
		   		lImportar := .F.
		   	Else
		   		cCodRDA := BAU->BAU_CODIGO		    	
		   	EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Regras registro R202                								     		|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "202"
			If cTipCarga == '2' .AND. Empty(SubStr(Trb->Campo,140,8))
				AnalisaCrit("2","")
				lImportar := .F.
			EndIf
			lFlgPrin := .F.
			    		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Regras registro R204								     							|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "204"
						
			If SubStr(Trb->Campo,22,1) == '1'
				lFlgPrin := .T.
			ElseIf SubStr(Trb->Campo,22,1) == '1' .AND. lFlgPrin
				AnalisaCrit("8","")	
				lImportar := .F.
			EndIf
			
			cTipo := PLSA1200GCF("R204","TP_ITEM")
		    Do Case
				Case cTipo == '6'
					cTipo := '0'  //Procedimentos
					BF8->(dbSetOrder(1))
					BF8->(dbSeek(xFilial('BF8')+cTabProc))
					cTpTbPad := BF8->BF8_CODPAD
				Case cTipo == '4'        
					cTipo := '1' //Materiais
					BF8->(dbSetOrder(1))
					BF8->(dbSeek(xFilial('BF8')+cTabMat))
					cTpTbPad := BF8->BF8_CODPAD
				Case cTipo == '5'          
					cTipo := '2' //Medicamentos
					BF8->(dbSetOrder(1))
					BF8->(dbSeek(xFilial('BF8')+cTabMed))
					cTpTbPad := BF8->BF8_CODPAD
				Case cTipo == '1'           
					cTipo := '3' //Taxas
					BF8->(dbSetOrder(1))
					BF8->(dbSeek(xFilial('BF8')+cTabTax))
					cTpTbPad := BF8->BF8_CODPAD
				Case cTipo ==  '2'          
				 	cTipo := '4' //Diarias
				 	BF8->(dbSetOrder(1))
					BF8->(dbSeek(xFilial('BF8')+cTabDia))
					cTpTbPad := BF8->BF8_CODPAD
				Case cTipo ==  '3'             
					cTipo := '7' //Gases
					BF8->(dbSetOrder(1))
					BF8->(dbSeek(xFilial('BF8')+cTabGases))
					cTpTbPad := BF8->BF8_CODPAD
				Case cTipo ==  '7'             
					cTipo := '5' //OPME
					BF8->(dbSetOrder(1))
					BF8->(dbSeek(xFilial('BF8')+cTabOpme))
					cTpTbPad := BF8->BF8_CODPAD
			EndCase 
			
			If 	!BR8->(dbSeek(xFilial('BR8') + cTpTbPad + PLSA1200GCF("R204","CD_SERVICO") )) 
				  AnalisaCrit("11", PLSA1200GCF("R204","CD_SERVICO"))
				  lImportar := .F.	
			EndIf     
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Regras registro R210								     							|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "210"
			If cTipCarga == '2' .AND. Empty(SubStr(Trb->Campo,72,8))
				AnalisaCrit("9","")	
				lImportar := .F.
			EndIf
		EndIf		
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
	If  lImportar
		lOK := .T.
		nTot := 0
		
				
		While ! Trb->(Eof()) 
			IncProcG2("	["+AllTrim(Str(nTot))+" ] De [ "+AllTrim(Str(nRSeqIni))+" ] "+AllTrim(Str((nTot*100)/nRSeqIni,3))+"% Concluido ")
			
			ProcessMessage()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ R201 - HEADER                                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "201"
				nTot++
				
				Trb->(DbSkip())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ R202 - PACOTE				                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "202"
				nTot++
				nQtd202++
				
				cCodPro := PLSA1200GCF("R202","CD_PACOTE")
				cDesPro := PLSA1200GCF("R202","NM_PACOTE")
				dVigIni := STOD(PLSA1200GCF("R202","DT_INI_VIG"))
				dVigFim := STOD(PLSA1200GCF("R202","DT_FIM_VIG"))
				BA8->(RecLock('BA8', .T.))
					BA8->BA8_FILIAL := xFilial('BA8')
					BA8->BA8_CODPRO := cCodPro
					BA8->BA8_DESCRI := cDesPro
					BA8->BA8_ANASIN := '1'
					BA8->BA8_NIVEL  := '3'
					BA8->BA8_CDPADP := cTbPadPac
					BA8->BA8_CODPAD := cTbPadPac
					BA8->BA8_CODTAB := cTabPacote
				BA8->(MsUnLock())
				
				BD4->(RecLock('BD4', .T.))
					BD4->BD4_FILIAL 	:= xFilial('BD4')
					BD4->BD4_CODTAB	:= cTabPacote
					BD4->BD4_CODPRO 	:= cCodPro
					BD4->BD4_CODIGO 	:= 'REA'
					BD4->BD4_VALREF 	:= 0
					BD4->BD4_CODTAB	:= cTabPacote
					BD4->BD4_CDPADP	:= cTbPadPac
					BD4->BD4_VIGINI	:= dVigIni
					BD4->BD4_VIGFIM	:= dVigFim					
					If PLSA1200GCF("R202","VL_TOT_TAX") <> '00000000000000'
						BD4->BD4_VALREF	:= Val(PLSA1200GCF("R202","VL_TOT_TAX"))
					ElseIf PLSA1200GCF("R202","VL_TOT_DIA") <> '00000000000000'
						BD4->BD4_VALREF	:= Val(PLSA1200GCF("R202","VL_TOT_DIA"))
					ElseIf PLSA1200GCF("R202","VL_TOT_GAS") <> '00000000000000'
						BD4->BD4_VALREF	:= Val(PLSA1200GCF("R202","VL_TOT_GAS"))
					ElseIf PLSA1200GCF("R202","VL_TOT_MAT") <> '00000000000000'
						BD4->BD4_VALREF	:= Val(PLSA1200GCF("R202","VL_TOT_MAT"))
					ElseIf PLSA1200GCF("R202","VL_TOT_MED") <> '00000000000000'
						BD4->BD4_VALREF	:= Val(PLSA1200GCF("R202","VL_TOT_MED"))
					ElseIf PLSA1200GCF("R202","VL_TOT_PRO") <> '00000000000000'
						BD4->BD4_VALREF	:= Val(PLSA1200GCF("R202","VL_TOT_PRO"))
					Else
						BD4->BD4_VALREF := 0
					EndIf
				BD4->(MsUnLock())
				
				BR8->(RecLock('BR8', .T.))
					BR8->BR8_FILIAL 	:= xFilial('BR8')
					BR8->BR8_CODPSA 	:= cCodPro
					BR8->BR8_DESCRI 	:= cDesPro
					BR8->BR8_CODPAD 	:= cTbPadPac
					BR8->BR8_NIVEL  	:= '3'
					BR8->BR8_ANASIN		:= '1'
					BR8->BR8_BENUTL 	:= '1'
					BR8->BR8_TPPROC 	:= '6'
				BR8->(MsUnLock())
					
				BLZ->(RecLock('BLZ', .T.))
					BLZ->BLZ_FILIAL := xFilial('BLZ')
					BLZ->BLZ_CODINT := PlsIntPad()
					BLZ->BLZ_CDEDI 	:= PLSA1200GCF("R202","CD_PREST")
					BLZ->BLZ_NMEDI 	:= PLSA1200GCF("R202","NM_PREST")
					BLZ->BLZ_IMPORT := '1'
					BLZ->BLZ_TPCARG := cTipCarga
					BLZ->BLZ_CODRDA := cCodRDA
					BLZ->BLZ_CODPRO := cCodPro
					BLZ->BLZ_CODPAD := cTbPadPac
					BLZ->BLZ_DTNEGO := STOD(PLSA1200GCF("R202","DT_NEGOCIA"))
					BLZ->BLZ_DTPUBL := STOD(PLSA1200GCF("R202","DT_PUBLICA"))
				BLZ->(MsUnLock())
				
				BLD->(RecLock('BLD', .T.))
					BLD->BLD_FILIAL 	:= xFilial('BLZ')
					BLD->BLD_CODINT 	:= PlsIntPad()					
					BLD->BLD_CODPRO 	:= cCodPro
					BLD->BLD_CODPAD 	:= cTbPadPac
					BLD->BLD_DESPRO 	:= cDesPro
					BLD->BLD_OPERES 	:= cCodInt
				BLD->(MsUnLock())
				
				Trb->(DbSkip())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ R203 - Observacao                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "203"  
			    nTot++
			    nQtd203 ++
		        Trb->(DbSkip())
			  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ R204 - Servicos do Pacote                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "204"  
		    	nTot++
		    	nQtd204++
		    	cTipo := PLSA1200GCF("R204","TP_ITEM")
		    	If PLSA1200GCF("R204","ID_SERV") == '2' .or. PLSA1200GCF("R204","ID_SERV") == '3'
		    		cPrinc := '0'
		    	Else
		    		cPrinc := PLSA1200GCF("R204","ID_SERV")
		    	EndIf
		    	Do Case
					Case cTipo == '6'
						cTipo := '0'  //Procedimentos
						BF8->(dbSetOrder(1))
						BF8->(dbSeek(xFilial('BF8')+cTabProc))
						cTpTbPad := BF8->BF8_CODPAD
					Case cTipo == '4'        
						cTipo := '1' //Materiais
						BF8->(dbSetOrder(1))
						BF8->(dbSeek(xFilial('BF8')+cTabMat))
						cTpTbPad := BF8->BF8_CODPAD
					Case cTipo == '5'          
						cTipo := '2' //Medicamentos
						BF8->(dbSetOrder(1))
						BF8->(dbSeek(xFilial('BF8')+cTabMed))
						cTpTbPad := BF8->BF8_CODPAD
					Case cTipo == '1'           
						cTipo := '3' //Taxas
						BF8->(dbSetOrder(1))
						BF8->(dbSeek(xFilial('BF8')+cTabTax))
						cTpTbPad := BF8->BF8_CODPAD
					Case cTipo ==  '2'          
					 	cTipo := '4' //Diarias
					 	BF8->(dbSetOrder(1))
						BF8->(dbSeek(xFilial('BF8')+cTabDia))
						cTpTbPad := BF8->BF8_CODPAD
					Case cTipo ==  '3'             
						cTipo := '7' //Gases
						BF8->(dbSetOrder(1))
						BF8->(dbSeek(xFilial('BF8')+cTabGases))
						cTpTbPad := BF8->BF8_CODPAD
					Case cTipo ==  '7'             
						cTipo := '5' //OPME
						BF8->(dbSetOrder(1))
						BF8->(dbSeek(xFilial('BF8')+cTabOpme))
						cTpTbPad := BF8->BF8_CODPAD
				EndCase  
				    
				For nQtServ := 1 To Val(PLSA1200GCF("R204","QT_SERV"))										    	
			    	BLY->(RecLock('BLY', .T.))
			    		BLY->BLY_FILIAL 	:= xFilial('BLY')
						BLY->BLY_CODINT 	:= PlsIntPad()
			    		BLY->BLY_CODOPC 	:= PLSA1200GCF("R204","CD_SERVICO")
			    		BLY->BLY_TIPO 		:= cTipo
			    		BLY->BLY_PRINCI		:= cPrinc
			    		BLY->BLY_ATIVO		:= '1'
			    		BLY->BLY_CODPRO		:= cCodPro
			    		BLY->BLY_CODRDA		:= cCodRDA
			    		BLY->BLY_VIGDE		:= dVigIni
						BLY->BLY_VIGATE		:= dVigFim
						BLY->BLY_CPADOC 	:= cTpTbPad
						BLY->BLY_CODPAD 	:= cTbPadPac
						If PLSA1200GCF("R202","ID_HONOR") == 'S'
							BLY->BLY_VALCH	:= Val(PLSA1200GCF("R204","VL_SERV"))
						Else
							BLY->BLY_VALFIX	:= Val(PLSA1200GCF("R204","VL_SERV"))
						EndIf 
			    	BLY->(MsUnLock())
		    	
		    	BLE->(RecLock('BLE', .T.))
		    		BLE->BLE_FILIAL 	:= xFilial('BLE')
					BLE->BLE_CODINT 	:= PlsIntPad()
		    		BLE->BLE_CODOPC 	:= PLSA1200GCF("R204","CD_SERVICO")
		    		BLE->BLE_TIPO 		:= cTipo
		    		BLE->BLE_PRINCI		:= cPrinc
		    		BLE->BLE_ATIVO		:= '1'
		    		BLE->BLE_CODPRO		:= cCodPro
		    		BLE->BLE_VIGDE		:= dVigIni
					BLE->BLE_VIGATE		:= dVigFim
					BLE->BLE_CPADOC 	:= cTpTbPad
					BLE->BLE_CODPAD 	:= cTbPadPac
					If PLSA1200GCF("R202","ID_HONOR") == 'S'
						BLE->BLE_VALCH	:= Val(PLSA1200GCF("R204","VL_SERV"))
					Else
						BLE->BLE_VALFIX	:= Val(PLSA1200GCF("R204","VL_SERV"))
					EndIf 
		    	BLE->(MsUnLock())
		    	Next
		    	Trb->(DbSkip())
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ R215 - Trailer	                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf Subs(Trb->Campo,_nPosITREG,_nPosFTREG) == "215"  
			    nTot++
		        Trb->(DbSkip())	
		    Else	
		    	Trb->(DbSkip())
			Endif
		EndDo 
		
		 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Registro na tabela B3T                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CriaB3T()
      		
	Else
		If lImportar
			MsgStop("O arquivo nao foi importado devido a criticas fatais.")
		Endif
		
		lFatal := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha o arquivo de trabalho...                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Trb->(DbCloseArea())
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a transacao												     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA1200GCF
Retorna um determinado dado a partir do layout/arq. de trab.
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function PLSA1200GCF(cTipReg,cDado,cSeq)
LOCAL nPos
LOCAL cRet   := ""
DEFAULT cSeq := ""

nPos := Ascan( a1200Pos , {  | x | x[1] == cTipReg .And. (x[2] == cDado .or. alltrim(x[6]) == alltrim(cSeq)) } )
If nPos > 0
	cRet := Subs(Trb->Campo,a1200Pos[nPos,3],(a1200Pos[nPos,4]-a1200Pos[nPos,3])+1)
Else
	cRet :=""
Endif

Return(cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} MonLayout
Monta matriz de apoio com todos os layouts do respectivo EDI
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function MonLayout(cLayPLS)

DE1->(DbSetOrder(1))
If DE1->(MsSeek(xFilial("DE1")+cLayPLS))
	While ! DE1->(Eof()) .And. DE1->DE1_FILIAL == xFilial("DE1") .And. AllTrim(DE1->DE1_CODLAY) == cLayPLS
		aadd(a1200Pos,{AllTrim(DE1->DE1_CODREG),AllTrim(DE1->DE1_CAMPO),Val(DE1->DE1_POSINI),Val(DE1->DE1_POSFIM), Val(DE1->DE1_POSFIM)-Val(DE1->DE1_POSINI)+1,DE1->DE1_SEQUEN})
		DE1->(DbSkip())
	Enddo
Endif

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaB3T
Grava o histórico da importação na tabela B3T 
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function CriaB3T()
	nHB3T := PLSAbreSem("PLSB3T.SMF")
	B3T->(RecLock("B3T",.T.))
		B3T->B3T_FILIAL := xFilial("B3T")
		B3T->B3T_CODIGO := GetSx8Num("B3T","B3T_CODIGO")
		B3T->B3T_DATA   := dDataBase
		B3T->B3T_CDPACO := cCodPro
		B3T->B3T_ARQUIV := cArquivo				
		B3T->B3T_OPEORI := cCodInt
		B3T->B3T_NOMORI := BA0->(Posicione("BA0",1,xFilial("BA0")+cCodInt,"BA0_NOMINT"))
		B3T->B3T_STATUS := "1"
		B3T->B3T_CODPAD := cTbPadPac
		B3T->B3T_TABPAC := cTabPacote
	
	B3T->(MsUnLock())
	B3T->(ConfirmSX8())
	nRecB3T    := B3T->(Recno())
	cCodSeq    := B3T->B3T_CODIGO
	PLSFechaSem(nHB3T,"PLSB3T.SMF")  
	
Return	

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSED1200
Consulta da Improtacao
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
Function PLSED1200
PLSED1200GN("1",.T.)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSED1200CN
Trata a exclusão de uma importacao
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Function PLSED1200CN
LOCAL cChave    	:= B3T->B3T_CODIGO
LOCAL cSql 		:= ""
Local cCodRDA 	:= ""

If !MsgYesNo("Confirma a exclusão de todos os itens importados do Pacote: " + AllTrim(B3T->B3T_CDPACO) + " ? ")
	Return()
EndIf

cSql := " SELECT COUNT(*) TOTAL FROM "+RetSqlName("BD6")
cSql += " WHERE BD6_FILIAL = '"+xFilial("BD6")+"'"
cSql += " AND BD6_CODPRO = '"+ B3T->(B3T_CODPAD) +"'  "
cSql += " AND BD6_CODPAD = '" + B3T->(B3T_CODPAD) + "'"
cSql += " AND D_E_L_E_T_ = ' '"
PLSQuery(cSql,"Trb")
If Trb->TOTAL > 0
	Trb->(DbCloseArea())
	MsgInfo("Não será possível a exclusão. Existem guias que utilizam este pacote!.")
	Return
Endif
Trb->(DbCloseArea())

Begin Transaction

BA8->(DbSetOrder(3)) // BA8_FILIAL, BA8_CODPAD, BA8_CODPRO, R_E_C_N_O_, D_E_L_E_T_
BD4->(DbSetOrder(1)) // BD4_FILIAL, BD4_CODTAB, BD4_CDPADP, BD4_CODPRO, BD4_CODIGO, BD4_VIGINI, R_E_C_N_O_, D_E_L_E_T_
BR8->(DbSetOrder(1)) // BR8_FILIAL, BR8_CODPAD, BR8_CODPSA, BR8_ANASIN, R_E_C_N_O_, D_E_L_E_T_
BLZ->(DbSetOrder(1)) // BLZ_FILIAL, BLZ_CODINT, BLZ_CODRDA, BLZ_CODPAD, BLZ_CODPRO, R_E_C_N_O_, D_E_L_E_T_
BLD->(DbSetOrder(1)) // BLD_FILIAL, BLD_CODINT, BLD_CODPAD, BLD_CODPRO, R_E_C_N_O_, D_E_L_E_T_
BLE->(DbSetOrder(1)) // BLE_FILIAL, BLE_CODINT, BLE_CODPAD, BLE_CODPRO, BLE_TIPO, BLE_CPADOC, BLE_CODOPC, R_E_C_N_O_, D_E_L_E_T_
BLY->(DbSetOrder(1)) // BLY_FILIAL, BLY_CODINT, BLY_CODRDA, BLY_CODPAD, BLY_CODPRO, BLY_TIPO, BLY_CPADOC, BLY_CODOPC, R_E_C_N_O_, D_E_L_E_T_
B3T->(DbSetOrder(1)) // B3T_FILIAL, B3T_CDPACO, R_E_C_D_E_L_
BAU->(dbSetOrder(7)) // BAU_FILIAL, BAU_CODOPE, R_E_C_N_O_, D_E_L_E_T_

If 	BA8->(dbSeek(xFilial('BA8') + B3T->(B3T_CODPAD + B3T_CDPACO)) )
	BA8->(RecLock("BA8",.F.))
	BA8->(DbDelete())
	BA8->(MsUnLock())
EndIf

While BD4->(dbSeek(xFilial('BD4') + B3T->(B3T_TABPAC + B3T_CODPAD + B3T_CDPACO)))
	BD4->(RecLock("BD4",.F.))
	BD4->(DbDelete())
	BD4->(MsUnLock())
EndDo

If 	BR8->(dbSeek(xFilial('BR8') + B3T->(B3T_CODPAD + B3T_CDPACO))) 
	BR8->(RecLock("BR8",.F.))
	BR8->(DbDelete())
	BR8->(MsUnLock())
EndIf

If BAU->(dbSeek(xFilial('BAU')+B3T->B3T_OPEORI))
 	cCodRDA := BAU->BAU_CODIGO		    	
EndIf

If 	BLZ->(dbSeek(xFilial('BLZ') + PlsIntPad() + cCodRDA + B3T->(B3T_CODPAD + B3T_CDPACO) ))
	BLZ->(RecLock("BLZ",.F.))
	BLZ->(DbDelete())
	BLZ->(MsUnLock())
EndIf

If 	BLD->(dbSeek(xFilial('BLD') + PlsIntPad() + B3T->(B3T_CODPAD + B3T_CDPACO) ))
	BLD->(RecLock("BLD",.F.))
	BLD->(DbDelete())
	BLD->(MsUnLock())
EndIf

While 	BLE->(dbSeek(xFilial('BLE') + PlsIntPad() + B3T->(B3T_CODPAD + B3T_CDPACO) ))
	BLE->(RecLock("BLE",.F.))
	BLE->(DbDelete())
	BLE->(MsUnLock())
EndDo

While 	BLY->(dbSeek(xFilial('BLY') + PlsIntPad() + cCodRDA + B3T->(B3T_CODPAD + B3T_CDPACO) ))
	BLY->(RecLock("BLY",.F.))
	BLY->(DbDelete())
	BLY->(MsUnLock())
EndDo

While B3T->(DbSeek(xFilial("B3T")+cChave))
	B3T->(RecLock("B3T",.F.))
	B3T->(DbDelete())
	B3T->(MsUnLock())
Enddo

End Transaction




Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSP1200LEG
Exibe a legenda
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Function PLSP1200LEG()

BrwLegenda(cCadastro,"Status" ,aCdCores)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AnalisaCrit
Analisa Criticas
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function AnalisaCrit(cCodigo,cDado)
LOCAL nPos
LOCAL lFlag := .T.
LOCAL cCritica
DEFAULT cDado := ""

nPos := Ascan(aCriticas,{|x| x[1] == cCodigo})

If nPos > 0
	If Empty(cDado)
		cCritica := aCriticas[nPos,2]
	Else
		cCritica := AllTrim(aCriticas[nPos,2])+"   ["+AllTrim(cDado)+"]"
	Endif
	
	
	aadd(aCritReal,{aCriticas[nPos,1],cCritica,alltrim(str(nLine)),cDado})
	
	
	lFlag := aCriticas[nPos,3]=="1"
Else
	
	aadd(aCritReal,{cCodigo,"Codigo da Critica nao localizado",alltrim(str(nLine)),cDado})
	
	
	lFlag := .F.
Endif

If ! lFlag .And. lImpPTU
	lImpPTU := .F.
Endif

Return(lFlag)

//-------------------------------------------------------------------
/*/{Protheus.doc} AppFromTXT
append from txt que funciona no linux 
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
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

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaX1
Cria grupo de perguntas. 
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function CriaSX1()

PutSx1(cPerg,"01","Layout EDI","","","mv_ch1","C",06,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","", {"Informar o Layout do EDI para importação"}, {}, {}, "")
PutSx1(cPerg,"02","Arquivo","","","mv_ch2","C",50,0,0,"G","","BYRPLS","","","mv_par02","","","","","","","","","","","","","","","","", {"Nome do arquivo a ser importado"}, {}, {}, "")
PutSx1(cPerg,"03","Cod Tab Especifica Taxas","","","mv_ch3","C",50,0,0,"G","","B68PLS","","","mv_par03","","","","","","","","","","","","","","","","", {"Codigo da Tabela Especifica de Taxas"}, {}, {}, "")
PutSx1(cPerg,"04","Cod Tab Especifica Diarias","","","mv_ch4","C",50,0,0,"G","","B68PLS","","","mv_par04","","","","","","","","","","","","","","","","", {"Codigo da Tabela Especifica de Diarias"}, {}, {}, "")
PutSx1(cPerg,"05","Cod Tab Especifica Gases","","","mv_ch5","C",50,0,0,"G","","B68PLS","","","mv_par05","","","","","","","","","","","","","","","","", {"Codigo da Tabela Especifica de Gases"}, {}, {}, "")
PutSx1(cPerg,"06","Cod Tab Especifica Materiais","","","mv_ch6","C",50,0,0,"G","","B68PLS","","","mv_par06","","","","","","","","","","","","","","","","", {"Codigo da Tabela Especifica de Materiais"}, {}, {}, "")
PutSx1(cPerg,"07","Cod Tab Especifica Medicamentos","","","mv_ch7","C",50,0,0,"G","","B68PLS","","","mv_par07","","","","","","","","","","","","","","","","", {"Codigo da Tabela Especifica de Medicamentos"}, {}, {}, "")
PutSx1(cPerg,"08","Cod Tab Especifica Procedimentos","","","mv_ch8","C",50,0,0,"G","","B68PLS","","","mv_par08","","","","","","","","","","","","","","","","", {"Codigo da Tabela Especifica de Procedimentos"}, {}, {}, "")
PutSx1(cPerg,"09","Cod Tab Especifica Pacote","","","mv_ch9","C",50,0,0,"G","","B68PLS","","","mv_par09","","","","","","","","","","","","","","","","", {"Codigo da Tabela Especifica onde serão importados os Pacotes"}, {}, {}, "")
PutSx1(cPerg,"10","Cod Tab Especifica Ortese/Protese","","","mv_cha","C",50,0,0,"G","","B68PLS","","","mv_par10","","","","","","","","","","","","","","","","", {"Codigo da Tabela Especifica de Ortese/Protese"}, {}, {}, "")

AjustaSX1()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1
Ajusta grupo de perguntas. 
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function AjustaSX1()

	SX1->(DbSetOrder(1)) // X1_GRUPO+X1_ORDEM
	If SX1->(DbSeek('PLS1200   01'))
		RecLock('SX1',.F.)
		SX1->X1_VALID := "EXISTCPO('DE0',MV_PAR01)"
		SX1->(MsUnlock())
	EndIf	
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CarregaCrit
Carrega criticas padroes
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function CarregaCrit()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| ATENCAO !!! nao excluir nenhum destes aadd e sempre que for adicionar, adiciona-los ao final da funca|
//| ATENCAO !!! nao excluir nenhum destes aadd e sempre que for adicionar, adiciona-los ao final da funca|
//| ATENCAO !!! nao excluir nenhum destes aadd e sempre que for adicionar, adiciona-los ao final da funca|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aCriticas,{"01","Arquivo de importacao nao encontrado.","0"})
aadd(aCriticas,{"02","Data de Publicação não Informada para tipo de carga","0"})
aadd(aCriticas,{"03","Falha ao buscar posicao do tipo de registro.","0"})
aadd(aCriticas,{"04","Falha ao buscar posicao do numero sequencial. Verifique se o arquivo ja foi importado anteriormente.","0"})
aadd(aCriticas,{"05","Nao encontrado nenhum tipo de registro para o layout informado.","0"})
aadd(aCriticas,{"06","Layout definido na operadora origem nao disponivel para utilizacao.","0"})
aadd(aCriticas,{"07","Campo do tipo de registro nao encontrado no layout.","1"})
aadd(aCriticas,{"08","O arquivo ja foi importado!","1"})
aadd(aCriticas,{"09","Tipo de carga 2 sem data de publicação informada","1"})
aadd(aCriticas,{"10","Não encontrado rda da operadora origem","1"})
aadd(aCriticas,{"11","Procedimento não encontrado","1"})
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} JaImportado
Verifica se o arquivo ja foi importado
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function JaImportado(cArquivo)
LOCAL lFound     := .F.
LOCAL aDirArq    := DIRECTORY(cArquivo)
LOCAL cArqBusca  := ""
If Len(aDirArq) > 0
	cArqBusca := aDirArq[1,1]
Endif

B3T->(DbSetOrder(1))
If B3T->(DbSeek(xFilial("B3T")))
	While ! B3T->(Eof()) .And. B3T->B3T_FILIAL == xFilial("B3T")
		
		If UPPER(cArqBusca) $ UPPER(B3T->B3T_ARQUIVO)
			lFound := .T.
			Exit
		Endif
		
		B3T->(DbSkip())
	Enddo
Endif
Return(lFound)


//-------------------------------------------------------------------
/*/{Protheus.doc} ProcPerImp
Verifica se pode ocorrer a importacao
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function ProcPerImp(cLayPLS,cArquivo)

LOCAL lRet 		:= .T.
LOCAL aRet 		:= {}

If JaImportado(cArquivo)
	CarregaCrit()
	aadd(aRet,{aCriticas[48,1],aCriticas[48,2]})
	lRet := .F.
Endif

If Len(aRet) <> 0
	PLSCRIGEN(aRet,{ {"Codigo","@C",040},{"Descricao","@C",080} }, "Falhas que impossibilitam a importacao.",NIL,NIL,NIL,NIL, NIL,NIL,"G",220)
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpCriT
Imprime criticas
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function ImpCriT(aCritRea,aCab01,aResum,/*aCab02,aCritNot,aCab03,aNota,aCab04,*/cTitulo,cTpRel,nTmRel)
LOCAL aPrints := {}
LOCAL nI := 0

If Len(aCritRea) > 0
	aadd(aPrints,{"criticas do arquivo",aCritRea,aCab01})
Endif

For nI:=1 To Len(aPrints)
	If MsgYesNo("Imprimir "+aPrints[nI][1]+" ?")
		RImpCriT(aPrints[nI][2],aPrints[nI][3],aPrints[nI][1],cTpRel,nTmRel)
	Endif
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RImpCriT
Imprime criticas
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------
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

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA1200GPF
Retorna a posicao de um determinado campo no layout.
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function PLSA1200GPF(cTipReg,cDado)
LOCAL nPos
LOCAL nPosIni := 0
LOCAL nPosFin := 0

nPos := Ascan( a1200Pos , {  | x | x[1] == cTipReg .And. x[2] == cDado } )
If nPos > 0
	nPosIni := a1200Pos[nPos,3]
	nPosFin := a1200Pos[nPos,4]
Else
	AnalisaCrit("7","Campo "+cDado+" Tipo de Registro "+cTipReg)
Endif

Return({nPosIni,nPosFin})

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSED1200GN
@author Lucas Nonato
@since 11/05/2016
@version P11
/*/
//-------------------------------------------------------------------

Function PLSED1200GN(cTipo,lMsg)
LOCAL aDados   := {}
LOCAL lRet     := .F.
LOCAL cChave   := B3T->B3T_CODIGO
LOCAL nRecno   := B3T->(Recno())
LOCAL nOrdem   := B3T->(IndexOrd())
      

DEFAULT lMsg := .F.

BAU->(dbSetOrder(7))
BAU->(MsSeek(xFilial("BAU")+B3T->B3T_OPEORI))

aadd(aDados,{"Data da Importacao",dtoc(B3T->B3T_DATA)})
aadd(aDados,{"Arquivo de Importacao",AllTrim(B3T->B3T_ARQUIV)})
aadd(aDados,{"Operadora Origem",B3T->B3T_OPEORI+" - "+Alltrim(B3T->B3T_NOMORI)})   
aadd(aDados,{"Pacote Gerado",B3T->B3T_CDPACO})

DbSelectArea("B3T")
B3T->(DbClearFilter())
B3T->(DbSetOrder(1))
B3T->(MsSeek(xFilial("B3T")+cChave))
While ! B3T->(Eof()) .And. B3T->B3T_CODIGO == cChave   
	BD6->(DbSetOrder(14))//BD6_FILIAL+BD6_SEQIMP+BD6_INCAUT
	If BD6->(DbSeek(xFilial("BD6")+B3T->B3T_CODIGO))
		While xFilial("BD6")+BD6->BD6_SEQIMP == xFilial("BD6")+B3T->B3T_CODIGO .And. !BD6->(Eof())
			
			BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
				If BEA->(DbSeek(xFilial("BEA")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
			    IF Ascan(aGuias,{|x| x[1] == BEA->(BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)}) = 0 
			    	aadd(aDados,{"",BEA->(BEA_OPEMOV+"."+BEA_ANOAUT+"."+BEA_MESAUT+"."+BEA_NUMAUT)})
					aadd(aGuias,{BEA->(BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)})
			    EndIf
			EndIf
			
			BD6->(DbSkip())		
		EndDo
	Endif

	B3T->(DbSkip())
Enddo

If Len(aDados) > 0 .And. lMsg
	lRet := PLSCRIGEN(aDados,{ {"Campo","@C",80} , {"Conteudo","@C",80 } },IF(cTipo=="1","Dados da Importacao - Arquivo "+AllTrim(cArquivo),"Confirma Cancelamento da Importacao - Arquivo "+AllTrim(cArquivo)),NIL,NIL,NIL,NIL, NIL,NIL,"G",220)[1]
Endif

B3T->(DbGoTo(nRecno))
B3T->(DbSetOrder(nOrdem))



Return(If(cTipo=="1",lRet,{lRet,aGuias}))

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