#include "PROTHEUS.CH"
#include "ICEA120.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120    ³Autor  ³ Lucas				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para apontamento das Respostas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef()

Local aRotina := {{STR0001, "AxPesqui"        , 0, 1 },; //"Pesquisar" 
			     {STR0002, "ICEA120ATU"      , 0, 2 },; //"Visualizar"
		         {STR0003, "ICEA120ATU"      , 0, 4 },; //"Resultados"
		         {STR0016, "ICEA120ATU" 	    , 0, 5 },; //"Excluir"
			     {STR0004, "ICEA120Legenda"  , 0, 6,,.F. }}  //"Legenda"   

Return aRotina

Function ICEA120(aRotAuto,nOpc)
                                             
Local aCores  := {}
Local cFiltro := ""
Local nTam    := 0
Local cUsrLogin := ""
Local cUsrMatri := ""    

QA_TRAVAICE()

Private nFolder
Private cCadastro  := OemToAnsi(STR0005) //"Atualizacao de Respostas"
Private aCheckList := {}
Private aTopico    := {}
Private aRiscoAnswer := {}
Private aPontosAnswer := {}
Private aEvideAnswer := {} 
Private oBtnPlan
Private oSayPlan
Private oScrollBox

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis para rotina de inclusao automatica    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private l110Auto   := (aRotAuto <> NIL)
nOpc := Iif(nOpc == Nil, 3, nOpc)

Private aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetuar Selects para que os arquivos sejam criados.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("ICC")
DbSelectArea("ICD")
SX3->(DbSetOrder(2))
If SX3->(DbSeek("ICP_RISCO"))
	DbSelectArea("ICP")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varrer aqruivo de pesquisa, observar Regra...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Se usuario contida na regra, gerar
aCores:=	{{'ICC->ICC_FINALI == "2"','ENABLE'    },;
			 {'ICC->ICC_FINALI == "1"','DISABLE'   }}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for administrador nao processar filtro.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ICEXIsAdmin(__cUserId) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtrar respostas por Usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cUsrLogin := ICEXUser(__cUserId,2)
	cUsrMatri := ICEXMat(cUsrLogin)
	nTam := TamSX3("ICC_MAT")[1]
	cFiltro := "ICC_MAT='"+Subs(cUsrMatri,1,nTam)+"'"

	DbSelectArea("ICC")
	#IFDEF TOP
		MSFilter(cFiltro)
	#ELSE
		DbSetFilter( {|| &cFiltro},cFiltro )
	#ENDIF
	
	mBrowse( 6, 1,22,75,"ICC",,,,,,aCores)
Else
	MsgStop(OemtoAnsi(STR0020))	   // "Usuario administrador sem acesso para responder pesquisas!"
EndIf

Return(NIL)
                                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA120Atu³ Autor ³ Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Respostas - Atualização/Gravação               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA120Atu(cAlias,nReg,nOpcx)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA120Atu(cAlias,nReg,nOpcx)

Local lRet
Local lRetQ130
Local lEncAud  :=.F.
Local cRespPQ   := CriaVar("ICC_RESPPQ")
Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local aButtons
Local nNotaAlt := 0
Local cTxtEvi  := ''

Local aRadio  := {}
Local aMemo   := {}
Local aLimite := {}

Local oRadio
Local oLimite
Local oMemo
Local nRadio := 1
Local nLimite := 150
Local cMemo := Space(nLimite)
Local nPosProces := 0

Local aRow := { 05, 23, 41, 59 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aTitulos := {}
Local aPaginas := {}
Local nControl := 0

Local aQuestion   := {} //Array com Processos
Local aProcesso   := {} //Array com Sub-Processos

Local aFieldQT    := {}
Local aFieldPro	  := {}
	
Local oMemoPQ
Local cMemoPQ     := ""

Local lInverte    := .F.
Local oOk		  := LoadBitMap(GetResources(), "LBOK")
Local oNo		  := LoadBitMap(GetResources(), "LBNO")

Local oMarkQT
Local oMarkPro

Local aSizes      := {05,19,40,90}
Local aPergs	  := {}
Local nOpcA 	  := 0
Local bCampo
Local cPanel      := " "
Local cObjetivo   := " "

DbSelectArea("ICI")
DbSelectArea("ICJ")
DbSelectArea("ICK")
DbSelectArea("ICL")
DbSelectArea("ICP")
DbSelectArea("ICD")
DbSelectArea("ICC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a pesquisa esta VENCIDA                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 3 .And. ICEA120INAT()
	MsgStop(Subs(OemToAnsi(STR0039),1,9)+ICC->ICC_CODPQ+Subs(OemToAnsi(STR0039),9),Upper(OemToAnsi(STR0040)))
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se esta' na filial correta                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 3 .and. ICC->ICC_FINALI == "1"
	Help(" ",1,"ICEA120_01")	//Pesquisa ja respondida
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se esta' na filial correta                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If xFilial("ICC") != ICC_FILIAL
	Help(" ",1,"A000FI")
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bCampo    := {|nCPO|Field(nCPO)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aTela[0][0]
PRIVATE aGets[0]
PRIVATE aHeader   := {}
PRIVATE lContinua
PRIVATE nUsado    := 0 
PRIVATE lTab      := .F.

DbSelectArea(cAlias)
RegToMemory("ICC",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de definição da tela                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize	  := MsAdvSize()
Private aObjects  := {}
Private aPosObj   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializar data e hora inicial da respostas...      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(ICC->ICC_DATINI) .AND. Empty(ICC->ICC_HORINI)
	If X3Usado("ICC_DATINI")
		M->ICC_DATINI := dDataBase
	EndIf
	If X3Usado("ICC_HORINI")	
		M->ICC_HORINI := Subs(Time(),1,5)
	EndIf	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar e inicializar dados da Pesquisa.   				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC5")
DbSetOrder(1)
DbSeek(xFilial("IC5")+ICC->ICC_CODPQ)
cMemoPQ := MSMM(IC5->IC5_CODOBJ)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar e inicializar dados da Grupo.					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC7")
DbSetOrder(1)
DbSeek(xFilial("IC7")+IC6->IC6_CODQT)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializar Array com Processos.  						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nQuantQT := 0
DbSelectArea("IC6")
DbSetOrder(1)
If DbSeek(xFilial("IC6")+ICC->ICC_CODPQ)

	nQuantPro := 0

	While !Eof() .AND. IC6_FILIAL==xFilial("IC6") .AND. IC6_CODPQ == ICC->ICC_CODPQ

		DbSelectArea("IC4")	
		DbSetOrder(1)
		If DbSeek(xFilial("IC4")+IC6->IC6_CODQT)

			While !Eof() .AND. IC4_FILIAL == xFilial("IC4") .AND. IC4_CODQT == IC6->IC6_CODQT

				DbSelectArea("ICS")	
				DbSetOrder(1)
				If DbSeek(xFilial("ICS")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES)

					While !Eof() .AND. ICS_FILIAL == xFilial("ICS") .AND. ICS_CODPQ == ICC->ICC_CODPQ .AND.;
					                   ICS_CODQT == IC6->IC6_CODQT .AND. ICS_PROCES == IC4->IC4_PROCES
            
						nQuantPro++
						cObjetivo := Subs(MSMM(ICS->ICS_CODDES),1,50)+"... "
		    
						If nQuantPro == 1
							AADD(aProcesso,{ 1,IC6->IC6_CODQT,IC4->IC4_PROCES,IC4->IC4_DESCRI,ICS->ICS_OBJCON,cObjetivo})
						Else	
							AADD(aProcesso,{-1,IC6->IC6_CODQT,IC4->IC4_PROCES,IC4->IC4_DESCRI,ICS->ICS_OBJCON,cObjetivo})
						EndIf
					
						DbSelectArea("ICS")
						DbSkip()
					End  	
					DbSelectArea("IC4")
					DbSkip()
				EndIf	
			End	
		EndIf	
		DbSelectArea("IC6")
		DbSkip()
	End
EndIf
If Len(aProcesso) == 0
	MsgStop(STR0007) // "Nao existem Processos para a pesquisa"
	Return(lRet)
Endif

DbSelectArea("SX3")
DbSetOrder(2)

aCposPro  := {"OK","PROCESSO","SUBPROCES","DESCPRO","OBJCONT","DESCOBJ"}
aFieldPro := {}
AADD(aFieldPro,"  ")
AADD(aFieldPro,"PROCESSO")
AADD(aFieldPro,"SUB-PROCESSO")
AADD(aFieldPro,"DESCRICAO SUB-PROCESSO")
AADD(aFieldPro,"OBJETIVO")
AADD(aFieldPro,"DESCR. OBJETIVO DE CONTROLE")

aGets := {}
aTela := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao da rotina automatica ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("l120Auto") == "U" .Or. !l120Auto
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aObjects, { 050, 050, .T., .T. } ) //160,160
	AAdd( aObjects, { 100, 100, .T., .T. } )
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ] , 0 , 0 }
	aPosObj := MsObjSize( aInfo, aObjects , .T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo Tela                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

 		//EnChoice("ICC",nReg,5,,,,,aPosObj[1],,3,,,,,,.T.)
  	    oGet := MSMGet():New("ICC",nReg,5,,,,,aPosObj[1],,3,,,,,,.T.)
  	    oGet:oBox:Align:=CONTROL_ALIGN_TOP
  	    
		lTab  := .T.

		@ aPosObj[2][1], aPosObj[2][2] MSPANEL oPanel PROMPT cPanel OF oDlg CENTERED ;
	  	COLOR  CLR_WHITE,CLR_WHITE  SIZE aPosObj[2][3],aPosObj[2][4]	RAISED		//205,395 RAISED
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chamada do Browse com os Processos (Tabela IC4).   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//@ 000, 000 	TO aPosObj[2][3],aPosObj[2][4] LABEL OF oPanel PIXEL  
		
		@ 005, 001 	SAY STR0010 OF oPanel PIXEL SIZE 145,09 
		
		oMarkPro:=TWBrowse():New(015,000,aPosObj[2][4],aPosObj[2][1]+30,,aFieldPro,aSizes,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,)   //497
		oMarkPro:SetArray(aProcesso)
		oMarkPro:bLDblClick := { || nPosProces := ICEA120Click(oMarkPro:nAt,aProcesso,oMarkPro) }
		oMarkPro:bLine 	 := { || IIf(Len(aProcesso)>0,{If(aProcesso[oMarkPro:nAt,1]>0,oOk,oNo),aProcesso[oMarkPro:nAt][2],aProcesso[oMarkPro:nAt][3],aProcesso[oMarkPro:nAt][4],aProcesso[oMarkPro:nAt][5],aProcesso[oMarkPro:nAt][6]},{"","","","","",""})}
		
		@ aPosObj[2][1] + 48,aPosObj[2][4]-70 BUTTON OemtoAnsi(STR0021) SIZE 55,11 FONT oPanel:oFont ;   
				ACTION ( aPergs := ICEA120Resp(aPergs,aProcesso,nPosProces,nOpcx,oMarkPro) ) OF oPanel PIXEL   //"Responder >>..."

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA := 1,If(If(nOpcx == 4,ICEA120DEL(aProcesso),ICEA120Ok(@aProcesso,nOpcx)),If(!Obrigatorio(aGets,aTela),nOpcA:=0,oDlg:End()),nOpcA:=0)},{||oDlg:End()})

EndIf
//If nOpcx == 3 .and. nOpcA == 1 .AND. Len(aPergs) > 0
    //	Begin Transaction
	//	If __lSX8
	//		If cRespPq == M->ICC_RESPPQ
	//			ConfirmSX8()
	//		Else
	//	      RollBackSX8()
	//		Endif
	//	EndIf
	//	ICEA120GRV(cAlias,nOpcx,aPergs,aProcesso)
	//	EvalTrigger()
	//End Transaction
//EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA120Grv    ³ Autor ³ Lucas	  			³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa gravacao das respostas por sub-processo.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA120Grv(ExpA1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com perguntas e respostas por sub-processo.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA120Grv(cAlias,nOpcX,aPergs,aProcesso,nPosProces)

Local nI        := 0
Local nX        := 0
Local nA        := 0
Local nC        := 0
Local cRespPQ   := CriaVar("ICC_RESPPQ")
Local aArea     := GetArea()   
Local cSeek     := 0
Local bCampo    
Local cEvento   := ""
Local nPesos    := 0
Local nQtdeRisk := 0
Local nTotalRisk := 0
Local nPosSep   := 0
Local cMemoRisk := ""
Local aMemoRisk := {}
Local cCodCRO   := CriaVar("ICC_MAT")
Local nNaoGrvTodos := 0
Local nHdlArq := 0
Local cProcesso := ""
Local nPosDel := 0    
Local lGravou := .F.

Default nPosProces := 0

cProcesso := aProcesso[IF(nPosProces==0,1,nPosProces)][4]

bCampo := {|nCPO| Field(nCPO)}
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava arquivo ICD, Itens das Respostas...           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("ICD")
DbSetOrder(1)	//RESPOSTA PQ + SUB-PROCESSO + OBJETO DE CONTROLE + QUESTAO + ALTERNATIVA

For nI := 1 To Len(aPergs)
    
	If aPergs[nI][2] == "3" //IC9_TIPQST == "3" Dissertativa
	   	aPergs[nI][12] := {"01"}
	EndIf   		
	
	For nA := 1 To Len(aPergs[nI][12])
	    
		If DbSeek( xFilial("ICD")+ICC->ICC_RESPPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICS->ICS_OBJCON+aPergs[nI][1])
			lAppend := .F.
		Else 
			lAppend := .T.
		EndIf
		RecLock("ICD",lAppend)
		Replace ICD_FILIAL	With xFilial("ICD")
		Replace ICD_RESPPQ	With ICC->ICC_RESPPQ
		If ICD->(FieldPos("ICD_CODQT")) > 0
			Replace ICD_CODQT	With IC6->IC6_CODQT
		EndIf	
		Replace ICD_PROCES	With IC4->IC4_PROCES
		Replace ICD_CODQST	With aPergs[nI][1]
		If ICS->(FieldPos("ICS_OBJCON")) > 0
			Replace ICD_OBJCON	With ICS->ICS_OBJCON
		EndIf	
		If ICD->(FieldPos("ICD_CODACA")) > 0
			Replace ICD_CODACA	With QI3->QI3_CODIGO
		EndIf	
		If ICD->(FieldPos("ICD_REV")) > 0
			Replace ICD_REV   	With QI3->QI3_REV   
		EndIf	
		If aPergs[nI][2] != "3"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava Alternativas...                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (aPergs[nI][3] == "2") .and. (aPergs[nI][2] == "2") // Multipla Escolha - RadioBox
				Replace ICD_CODALT	With aPergs[nI][12][nA]
			Else                     
		    	Replace ICD_CODALT	With IF(VALTYPE(aPergs[nI][12][nA]) == "N",StrZero(aPergs[nI][12][nA],2),aPergs[nI][12][nA])
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava Colunas da respostas qdo exibicao for Linha ou Coluna. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If aPergs[nI][2] == "2" .AND. aPergs[nI][3] != "1"
				Replace ICD_CODCOL	With aPergs[nI][13][nA]
			EndIf	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava complemento da alternativa...                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aPergs[nI][14]) .AND. Val(ICD_CODALT) > 0
				If !Empty(aPergs[nI][14][Val(ICD_CODALT)])
					Replace ICD_COMALT	With aPergs[nI][14][Val(ICD_CODALT)]
				EndIf	
			EndIf
			
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava dados na tabela relacionada de riscos...      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IC9->(DbSetOrder(1))
		IC9->(DbSeek(xFilial("IC9")+ICD->ICD_CODQT+aPergs[nI][1]))
		
		If IC5->IC5_GESTAO == "2" .and. IC9->IC9_TEMTAB == "1"
			If IC9->IC9_TABELA == "ICP"  
				If Len(aRiscoAnswer) > 0     
					nPosDel := Len(aRiscoAnswer[1]) 
				EndIf
				DbSelectArea("ICP")	
				For nC := 1 To Len(aRiscoAnswer)
					If !aRiscoAnswer[nC][nPosDel]
						DbSelectArea("ICP")	
					   	DbSetOrder(1)
				   		If DbSeek(xFilial("ICP")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICS->ICS_OBJCON+aPergs[nI][1]+ICC->ICC_MAT+aRiscoAnswer[nC][2])
				        	lAppend := .F.
					    Else
				       		lAppend := .T.
						EndIf	     
  					    RecLock("ICP",lAppend)	
					   	Replace ICP_FILIAL With xFilial("ICP")
					   	Replace ICP_CODPQ  With ICC->ICC_CODPQ
					   	Replace ICP_CODQT  With IC6->IC6_CODQT
					   	Replace ICP_PROCES With IC4->IC4_PROCES
					   	If ICP->(FieldPos("ICP_OBJCON")) > 0
						   	Replace ICP_OBJCON With ICS->ICS_OBJCON
						EndIf			   	
					   	Replace ICP_CODQST With aPergs[nI][1]
					   	Replace ICP_MAT    With ICC->ICC_MAT  
					   	Replace ICP_RISCO  With aRiscoAnswer[nC][2]
				   		Replace ICP_DESCRI With aRiscoAnswer[nC][3]
					   	MsUnLock()
	                EndIf
				Next nC
			ElseIf IC9->IC9_TABELA == "ICR"	
				If Len(aPontosAnswer) > 0 
					nPosDel := Len(aPontosAnswer[1]) 
	            EndIf
				DbSelectArea("ICR")	
				For nC := 1 To Len(aPontosAnswer)
					If !aPontosAnswer[nC][nPosDel]
						DbSelectArea("ICR")	
					   	DbSetOrder(1)
				   		If DbSeek(xFilial("ICR")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICS->ICS_OBJCON+aPergs[nI][1]+ICC->ICC_MAT+aPontosAnswer[nC][2])
				        	lAppend := .F.
					    Else
			       		lAppend := .T.
						EndIf	     
					   	RecLock("ICR",lAppend)	
					   	Replace ICR_FILIAL With xFilial("ICR")
					   	Replace ICR_CODPQ  With ICC->ICC_CODPQ
					   	Replace ICR_CODQT  With IC6->IC6_CODQT
				   		Replace ICR_PROCES With IC4->IC4_PROCES
					   	If ICR->(FieldPos("ICR_OBJCON")) > 0
						   	Replace ICR_OBJCON With ICS->ICS_OBJCON
						EndIf			   	
					   	Replace ICR_CODQST With aPergs[nI][1]
					   	Replace ICR_MAT    With ICC->ICC_MAT  
				   		Replace ICR_PONTO  With aPontosAnswer[nC][1]
					   	Replace ICR_DESC   With aPontosAnswer[nC][2]
					   	Replace ICR_APLICA With aPontosAnswer[nC][3]
					   	Replace ICR_NOTA   With aPontosAnswer[nC][4]
					   	MsUnLock()
					Endif
				Next nC				
			ElseIf IC9->IC9_TABELA == "ICU"	
				If Len(aEvideAnswer) > 0
					nPosDel := Len(aEvideAnswer[1]) 
				EndIf
				DbSelectArea("ICU")	
				For nC := 1 To Len(aEvideAnswer)
					If !aEvideAnswer[nC][nPosDel]
						DbSelectArea("ICU")	
					   	DbSetOrder(1)
				   		If DbSeek(xFilial("ICU")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICS->ICS_OBJCON+aPergs[nI][1]+ICC->ICC_MAT+aEvideAnswer[nC][2])
				        	lAppend := .F.
					    Else
			       			lAppend := .T.
						EndIf	     
					   	RecLock("ICU",lAppend)	
					   	Replace ICU_FILIAL With xFilial("ICU")
					   	Replace ICU_CODPQ  With ICC->ICC_CODPQ
					   	Replace ICU_CODQT  With IC6->IC6_CODQT
					   	Replace ICU_PROCES With IC4->IC4_PROCES
					   	If ICU->(FieldPos("ICU_OBJCON")) > 0
						   	Replace ICU_OBJCON With ICS->ICS_OBJCON
						EndIf			   	
					   	Replace ICU_CODQST With aPergs[nI][1]
					   	Replace ICU_MAT    With ICC->ICC_MAT  
					   	Replace ICU_FUNCAO With aEvideAnswer[nC][1]
					   	Replace ICU_DESCRI With aEvideAnswer[nC][2]
					   	MsUnLock()
	                EndIf
				Next nC				
			EndIf	
        
        EndIf
		If !Empty(aPergs[nI][16]) 
			MSMM(ICD->ICD_CODISS,,,aPergs[nI][16],1,,,"ICD","ICD_CODISS")
			ConfirmSX8()		
		EndIf
		MsUnLock()
		lGravou := .T.
	Next nA		
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravar alguns campos em ICC...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("ICC",.F.)
For nI := 1 To FCount()
	If "FILIAL" $ Field(nI)
		FieldPut(nI,xFilial("IC1"))
	Else
		FieldPut(nI,M->&(Eval(bCampo,nI)))
	EndIf
Next nI
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava Data e Hora de finalização das respostas...   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGravou
	// Verificar se a pesquisa  ja  foi  toda respondida no array
	nNaoGrvTodos := 0
	For nI := 1 To Len(aProcesso)
		If aProcesso[nI][1] == -1
			nNaoGrvTodos ++
		EndIf	
	Next nI	
	If nNaoGrvTodos > 0
		Replace ICC_DATFIM		With CTOD("")
		Replace ICC_HORFIM	With " "
		Replace ICC_FINALI		With "2"
	Else	
		Replace ICC_DATFIM		With dDataBase
		Replace ICC_HORFIM  	With SubStr(Time(),1,5)
		Replace ICC_FINALI		With "1"
	EndIf 
EndIf
MsUnLock()	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia email ao Gestor de Riscos informando que o Usuario/Participante  ³
//³ respondeu processo da Pesquisa.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IC5->(DbSetOrder(1))
IC5->(DbSeek(xFilial("IC5")+ICC->ICC_CODPQ))
If ICC->ICC_FINALI == "1" .AND. IC5->IC5_MIDIA == "2"   
	MsgRun(OemtoAnsi(STR0022),"",{|| ICEWF120()})   //   "Atualizando o repositório de objetos. aguarde..."  
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravar os arquivos para a Avaliacao de Riscos, somente a Matricula do CRO sera usada para atualizar o           ³
//³ ICH_MAT no arquivo de Eventos...                                                                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ICEA120Ava(ICC->ICC_CODPQ,cProcesso)

RestArea(aArea)
Return    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA120Click  ³ Autor ³ Lucas	  			³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controle MarkBrowse.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEA120Click(ExpC1,ExpA2)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com perguntas e respostas por sub-processo.  ³±±
±±³          ³ ExpC1 = Numero do sub-processo                             ³±±
±±³          ³ ExpA1 = Array com perguntas.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA120Click(nPosElem,aProcesso,oMarkPro)

Local nI := 0
Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")
Local aQTPro := {}        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Permitir marcar apenas um Sub-Processo por vez.  		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aProcesso)
   If aProcesso[nI][1] == 1
		aProcesso[nI][1] := -1
   EndIf
Next nI
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inverter a Marca do elemento do Objeto oMark.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aProcesso[nPosElem][1] == 1 
	aProcesso[nPosElem][1] := -1
Else
	aProcesso[nPosElem][1] := 1		     
EndIf
                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Resfresh no array e objeto oMark...               			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkPro:SetArray(aProcesso)
oMarkPro:bLine 	 := { || IIf(Len(aProcesso)>0,{If(aProcesso[oMarkPro:nAt,1]>0,oOk,oNo),aProcesso[oMarkPro:nAt][2],aProcesso[oMarkPro:nAt][3],aProcesso[oMarkPro:nAt][4],aProcesso[oMarkPro:nAt][5],aProcesso[oMarkPro:nAt][6]},{"","","","","",""})}
oMarkPro:Refresh() 

Return( nPosElem )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA120Resp   ³ Autor ³ Lucas	  			³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa respostas das perguntas.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEA120Resp(ExpC1,ExpA2)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com perguntas e respostas por sub-processo.  ³±±
±±³          ³ ExpC1 = Numero do sub-processo                             ³±±
±±³          ³ ExpA1 = Array com perguntas.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA120Resp(aPergs,aProcesso,nPosProces,nOpcx,oMarkPro)

Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0
Local cPrompt := ""
Local cCompl := ""
Local nOpcA  := 0

Local aCombo  := {}
Local aRadio  := {}
Local aMemo   := {}
Local aLimite := {} 
Local aLimCom := {} 
Local aCompl  := {}
Local aVarCompl := {}

Local aComboLin := {}
Local aCheckBox := {}
Local aRadioCol := {}
Local aResposta := {"01","01"}    //Codigo da Alternativa, Codigo da Coluna

Local oCombo
Local oRadio
Local oMemo 
Local oLimite
Local oLimCom

Local oComboLin
Local oCheckBox
Local oRadioCol

Local cCombo := ""
Local nRadio := 1
Local nLimite := 150
Local nLimCom := 80

Local cMemo := Space(nLimite)

Local cComboLin := ""
Local cCheckBox := ""
Local nRadioCol := 1

Local oMemoOC
Local cMemoOC := Space(nLimite)
Local cMemoPerg := ""

Local aRow := { 05, 23, 41, 59 }

Local aOpcLin := {}
Local aAltLin := {}
Local aAltCol := {}
Local nQTRadio := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aTitulos := {}
Local aPaginas := {}
Local aRiskAnswer := {}
Local nControl := 0
Local cCodQT := CriaVar("IC6_CODQT")
Local cProcesso := CriaVar("IC4_PROCES")
Local cObjCon := CriaVar("ICS_OBJCON")

Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")
Local cRespPq := M->ICC_RESPPQ

If nPosProces > 0
	cCodQT := aProcesso[nPosProces][2]
	cProcesso := aProcesso[nPosProces][3]
	cObjCon := aProcesso[nPosProces][5]
Else
	cCodQT := aProcesso[1][2]
	cProcesso := aProcesso[1][3]
	cObjCon := aProcesso[1][5]
EndIf

PRIVATE lChange := .T.
PRIVATE nQtdClick := 0 
PRIVATE oObjGet
PRIVATE lCancelQt := .F.

ICS->(DbSetOrder(1))
If ICS->(DbSeek(xFilial("ICS")+ICC->ICC_CODPQ+cCodQT+cProcesso+cObjCon))
   cMemoOC := MSMM(ICS->ICS_CODDES)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Array de Perguntas e Respostas...	    		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPergs := {}
   
aHeadPergs := {"IC9_CODQST","IC9_TIPQST","IC9_TIPEXI","IC9_REPETE",;
	           "IC9_CODCOM","IC9_OBSERV","IC9_LIMCOM","IC9_LIMSEL",;
	           "IC9_LIMRES","IC9_PONTO","ICD_CODALT","ICD_CODCOL",;
	           "ICD_COMALT","ICD_CODISS","ICD_DISSER","RESPOK"}

nPergs := 0
aPergs := {}
aCheck := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar no arquivo de Processo.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC6")
DbSetOrder(3)	//PROCESSO
DbSeek(xFilial("IC6")+cCodQT )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar no arquivo de Sub-Processo.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC4")
DbSetOrder(1)	//PROCESSO + SUB-PROCESSO
DbSeek(xFilial("IC4")+cCodQT+cProcesso )

//cMemoOC := MSMM(IC4->IC4_CODOBJ)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao proceguir Visualizacao ou Exclusao se nao houver respostas.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx != 3
	DbSelectArea("ICD")
	DbSetOrder(1)
	If !DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ+IC4->IC4_CODQT+IC4->IC4_PROCES)
		Help("",1,"ICEA120_02")	//Nao existe respostas para o Sub-Processo!
		Return
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorrer arquivo de perguntas, inicializando array aPergs.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC9")
DbSetOrder(1)		//PROCESSO + QUESTAO
If DbSeek(xFilial("IC9")+IC6->IC6_CODQT )	//+cProcesso)       
	ICD->(DbSetOrder(1))   
	ICD->(DbGoTop())
	If ICD->(DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ+IC6->IC6_CODQT+cProcesso+cObjCon+IC9->IC9_CODQST))     
	    MsgStop(OemToAnsi(STR0030) ) // "Processo Respondido! Tente o proximo ..."
		RestArea(aArea)
		Return(aPergs)
	EndIf

	While !Eof() .AND. IC9_FILIAL == xFilial("IC9") .AND.;
		IC9_CODQT == IC6->IC6_CODQT 		//.AND. IC9_PROCES == cProcesso
	
		nPergs++

		AADD(aRadio,{"","",{},{}})	
		AADD(aCombo,{"","",{},{}})
	    AADD(aCheckBox,{{},"",{}})
 	    AADD(aComboLin,{"","",{},{}})
	    AADD(aRadioCol,{"","",{},{}})
		AADD(aMemo,{"",""})              
	    AADD(aLimite,{"",0})
	    AADD(aLimCom,{"",0})		    

		ICD->(DbSetOrder(1))
		ICD->(DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ+IC9->IC9_PROCES+cObjCon+IC9->IC9_CODQST))

		cMemoPerg := MSMM(IC9->IC9_CODCOM)
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Definindo array com perguntas e respostas por sub-processo.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! ICD->(Eof())
			cDisser := MSMM(ICD->ICD_CODISS)
			AADD(aPergs,{IC9_CODQST,IC9_TIPQST,IC9_TIPEXI,IC9_REPETE,cMemoPerg,;
		             IC9_CODCOM,IC9_OBSERV,IC9_LIMCOM,IC9_LIMSEL,IC9_LIMRES,;
	    	         IC9_PONTO,ICD->ICD_CODALT,ICD->ICD_CODCOL,ICD->ICD_COMALT,;
	    	         ICD->ICD_CODISS,cDisser,IC9_SHWCOM,.F.})
		Else
			AADD(aPergs,{IC9_CODQST,IC9_TIPQST,IC9_TIPEXI,IC9_REPETE,cMemoPerg,;
		             IC9_CODCOM,IC9_OBSERV,IC9_LIMCOM,IC9_LIMSEL,IC9_LIMRES,;
	    	         IC9_PONTO,{},{},"","      ","",IC9_SHWCOM,.F.})
	    EndIf	         

		aLinhas  := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,3)
		aComple  := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,1)
		aColunas := ICEA120GCol(IC9->IC9_CODQT,IC9->IC9_CODQST,1)
		aHabil   := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,2)

		If nOpcx == 3 
			lChange := .T.
			nRadio  := Ascan(aHabil,"1") 						
			cCompl  := If(IC9->IC9_LIMCOM>0,Space(IC9->IC9_LIMCOM),"")
			nCombo  := 1
			If Len(aLinhas) > 0
				cCombo  := aLinhas[If(nCombo>0,nCombo,1)]
			EndIf							
		Else
			lChange := .F. 
			aResp   := ICEA120GResp(IC9->IC9_CODQT,cProcesso,IC9->IC9_CODQST,cObjCon) 
			nRadio  := aResp[1]
			cCombo  := aLinhas[aResp[2]]
			cCompl  := aResp[3]
			cMemo   := aResp[4]			
		EndIf	
		          
		aVarCompl := {}
		For nC := 1 To Len(aComple)
			AADD(aVarCompl,cCompl)
		Next nC	
		AADD(aCompl,{AClone(aComple),AClone(aVarCompl)})
		
		If IC9->IC9_TIPQST == "1"
			If IC9->IC9_TIPEXI == "1" .AND. Len(aLinhas) > 0
			    aRadio[nPergs] := {oRadio,nRadio,AClone(aLinhas),AClone(aColunas),AClone(aResposta)}
			ElseIf IC9->IC9_TIPEXI == "2" .AND. Len(aLinhas) > 0    
			    aRadio[nPergs] := {oRadio,nRadio,AClone(aLinhas),AClone(aColunas),AClone(aResposta)}		    
			ElseIf IC9->IC9_TIPEXI == "3" .AND. Len(aLinhas) > 0
			    aCombo[nPergs] := {oCombo,cCombo,AClone(aLinhas),{},AClone(aResposta)}
			EndIf
		EndIf
		
		If IC9->IC9_TIPQST == "2"			    
			If IC9->IC9_TIPEXI == "1" .AND. Len(aLinhas) > 0
				aCheck := {{},{},{},{}}
				For nC := 1 To Len(aLinhas)
					AADD(aCheck[1],oCheckBox)					//Objeto
					AADD(aCheck[2],If(aHabil[nC]=="1",.T.,.F.))	//Variavel
					AADD(aCheck[3],"  ")						//Alternativa
					AADD(aCheck[4],"  ")						//Colunas
				Next nC							
			    aCheckBox[nPergs] := {AClone(aCheck[1]),AClone(aCheck[2]),AClone(aLinhas),{},AClone(aCheck[3]),AClone(aCheck[4])}
			ElseIf IC9->IC9_TIPEXI == "2" .AND. Len(aLinhas) > 0
				aMRadio := {{},{},{},{}}
				For nC := 1 To Len(aLinhas)
					AADD(aMRadio[1],oRadioCol)			//Objeto
					AADD(aMRadio[2],aHabil[nC])			//Variavel
					AADD(aMRadio[3],StrZero(nC,2))		//Alternativa
					AADD(aMRadio[4],"01")				//Colunas
				Next nC						
			    aRadioCol[nPergs] := {AClone(aMRadio[1]),AClone(aMRadio[2]),AClone(aLinhas),AClone(aColunas),AClone(aMRadio[3]),AClone(aMRadio[4])}
			ElseIf IC9->IC9_TIPEXI == "3" .AND. Len(aLinhas) > 0 .AND. Len(aColunas) > 0    
				aMCombo := {{},{},{},{}}
				For nC := 1 To Len(aLinhas)
					AADD(aMCombo[1],oComboLin)					//Objeto
					AADD(aMCombo[2],If(aHabil[nC]=="1",aLinhas[nC],""))	//Variavel
					AADD(aMCombo[3],StrZero(nC,2))				//Alternativa
					AADD(aMCombo[4],"01")						//Colunas
				Next nC							
		 	    aComboLin[nPergs] := {AClone(aMCombo[1]),AClone(aMCombo[2]),AClone(aLinhas),AClone(aColunas),AClone(aMCombo[3]),AClone(aMCombo[4])}
			EndIf
		EndIf
		
		If IC9->IC9_TIPQST == "3" .OR. !Empty(IC9->IC9_OBSERV)
			aMemo[nPergs]   := {oMemo,cMemo}             
			aLimite[nPergs] := {oLimite,IC9->IC9_LIMRES}
			aLimCom[nPergs] := {oLimite,IC9->IC9_LIMCOM}
		EndIf
		
 		DbSelectArea("IC9")
 		DbSkip()
	End	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso não existe perguntas encerra Dialogo...				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aPergs) == 0
	Help(" ",1,"ICEA120_03")	//Nao ha questoes para o sub-processo ou questinario.
	Return
EndIf	             	

AADD(aTitulos,STR0005)		//Perguntas
AADD(aPaginas,"PERGUNTA")	//Pagina

nFolder := 1                          
nI      := 1
nOption := 1 
nUsado  := 0

DEFINE FONT oFont NAME "Arial" SIZE 10,12 BOLD

DEFINE MSDIALOG oDlgProx TITLE cCadastro FROM 80,80 TO 500,714 PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe Dados da Pesquisa (Codigo,Descricao e objetivo).        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 16,002 SAY STR0012 OF oDlgProx PIXEL SIZE 45,09 
	@ 16,039 MSGET IC4->IC4_PROCES PICT "@!" F3 "IC4" OF oDlgProx PIXEL SIZE 38,09 	WHEN .F.	
	@ 16,090 MSGET IC4->IC4_DESCRI PICT "@!" PIXEL SIZE 205,09 	WHEN .F.	
	 		
	@ 28,002 SAY STR0013 OF oDlgProx PIXEL SIZE 45,18 
	@ 28,039 GET oMemoOC VAR cMemoOC MEMO SIZE 252,40 PIXEL OF oDlgProx VALID oMemoOC:Refresh() WHEN .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define botoes para navegacao das perguntas.					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 186, 238 BUTTON STR0014   SIZE 35,10 FONT oDlgProx:oFont ;
						ACTION (nI := ICEA120Ant(nI,aPergs,aCombo,aComboLin,aRadio,aRadioCol,aCheckBox,aMemo,aLimite,oCombo,oComboLin,oRadio,oRadioCol,oCheckBox,oMemo,aCompl,oDlgProx));
						OF oDlgProx PIXEL   WHEN (nI != 1 .And. !lCancelQT) //"<<Anterior"
						
	@ 186, 278 BUTTON STR0015	SIZE 35,10 FONT oDlgProx:oFont ;
						ACTION (nI := ICEA120Prx(nI,aPergs,aCombo,aComboLin,aRadio,aRadioCol,aCheckBox,aMemo,aLimite,oCombo,oComboLin,oRadio,oRadioCol,oCheckBox,oMemo,aCompl,oDlgProx));
						OF oDlgProx PIXEL   WHEN (nI != Len(aPergs).And. !lCancelQT)	//"Proxima>>"
	                                        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do Folder											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder := TFolder():New(72,03,aTitulos,aPaginas,oDlgProx,,,,.T., .T.,310,110,)
  	For nX := 1 to Len(oFolder:aDialogs)
      	DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
  	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza o Scrool para refresh  da  tela toda                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oScrollBox         := TScrollBox():New(oFolder:aDialogs[1],.1,.1, 114,309.9,.T.,.T.,.T.)
	oFolder:bSetOption := {|nDlg|nFolder:=nDlg,oDlgProx:CommitControls(),FolderChange(nFolder),oFolder:SetFocus()}                                   

//  Monto o Botão para  registro de Plano de Ação
	ICEA120MontaPlan()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posicionar em IC9...                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IC9->(DbSetOrder(1))
	IC9->(DbSeek(xFilial("IC9")+cCodQT+aPergs[nI][1]))	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe descricao da pergunta. [Folder 1].                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 05,05 SAY aPergs[nI][1]+". "+aPergs[nI][5] OF oScrollBox;
				PIXEL SIZE 300,18 FONT oFont

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Tipo da Pergunta.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aPergs[nI][2] == "1" 		//IC9_TIPQST == "1" Unica Escolha 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica forma de exibiçao da pergunta.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ RadioBox para definir forma de exibicao da pergunta.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aPergs[nI][3] == "1"		//Exibicao Sequencial

				RadioBox(aPergs,nI,aRadio,oRadio,oFolder,aCompl,oDlgProx)
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Get do Complemento da Resposta.                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				If aPergs[nI][17] == "1"
					GetCompl(aPergs,nI,aRadio,oRadio,oFolder,aCompl,"1")	
				EndIf
			
		Else 	//Exibicao em Linha
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ComboBox para definir forma de exibicao da pergunta.              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ 17,005 	COMBOBOX oCombo VAR aCombo[nI][2] ITEMS aCombo[nI][3] SIZE 71, 50 ;
						OF oFolder:aDialogs[1] PIXEL ON CHANGE ComboOk(aCombo,nFolder) WHEN .T.									
		EndIf
				
	   	If !Empty(aPergs[nI][7])	//Verifica se existe Observacao para a resposta.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime titulo do complemento. 									  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ 52,005	SAY aPergs[nI][7] OF oScrollBox PIXEL SIZE 80,09 FONT oFont
			@ 60,005	GET oMemo VAR aMemo[nI][2] MEMO SIZE 250,30 PIXEL OF oScrollBox;
					    VALID oMemo:Refresh()

			oMemo:brClicked := {||AllwaysTrue()}	
			oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	    	//@ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
			//@ 81,45 MSGET aLimite[nI][1] VAR aLimite[nI][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
	   	EndIf

	ElseIf aPergs[nI][2] == "2" //IC9_TIPQST == "2" Multipla Escolha

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica forma de exibiçao da pergunta.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aPergs[nI][3] == "1"	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CheckBox (Exibicao Sequencial).                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MultiCheckBox(aPergs,nI,aCheckBox,oCheckBox,oFolder)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Get do Complemento da Resposta.                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			GetCompl(aPergs,nI,aCheckBox,oCheckBox,oFolder,aCompl,"2")
		
		ElseIf aPergs[nI][3] == "2" 							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ RadioBox (Exibicao em Colunas).                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MultiRadioBox(aPergs,nI,aRadioCol,oRadioCol,oFolder)
		Else 							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ComboBox (Exibicao em Linhas).                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MultiComboBox(aPergs,nI,aComboLin,oComboLin,oFolder)		
		EndIf
		/*/		
		If !Empty(aPergs[nI][7])	//Verifica se existe observacao para a resposta.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime titulo do complemento. 									  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ 52,005	SAY aPergs[nI][7] OF oFolder:aDialogs[1] PIXEL SIZE 30,10 FONT oFont
			@ 60,005	GET oMemo VAR aMemo[nI][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
					    VALID oMemo:Refresh()

			oMemo:brClicked := {||AllwaysTrue()}	
			oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
		    //@ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
			//@ 81,45 MSGET aLimite[nI][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
	   	EndIf
		/*/   					 
	ElseIf aPergs[nI][2] == "3" //IC9_TIPQST == "3" Dissertativa
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre caixa para digitacao da pergunta dissertativa.  			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 17,005	GET oMemo VAR aMemo[nI][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
		//@ 52,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		//@ 48,45 MSGET aLimite[nI][1] VAR aLimite[nI][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativando a Tela                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlgProx ON INIT EnchoiceBar(oDlgProx,{||nOpcA := 1,;
		If(ICEA120ROK(aPergs,aCombo,aComboLin,aRadio,aRadioCol,aCheckBox,aMemo,;
		aLimite,aCompl,nI),oDlgProx:End(),nOpcA:=0)},{||oDlgProx:End()})

If 	nOpcA != 1
	aPergs := {}	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizar objeto oMark dos sub-processos respondidos... 		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosElem := Ascan(aProcesso,{ |x| AllTrim(x[3]) == cProcesso})
	If nPosElem > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ 	Inverter a Marca do elemento do Objeto oMark.			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ICEA120ROk(aPergs)
			oMarkPro:SetArray(aProcesso)
			oMarkPro:bLine := { || IIf(Len(aProcesso)>0,{If(aProcesso[oMarkPro:nAt,1]>0,oOk,oNo),aProcesso[oMarkPro:nAt][2],aProcesso[oMarkPro:nAt][3],aProcesso[oMarkPro:nAt][4],aProcesso[oMarkPro:nAt][5],aProcesso[oMarkPro:nAt][6]},{"","","","","",""})}
			oMarkPro:Refresh()
		EndIf
		If nOpcx == 3 .and. nOpcA == 1 .AND. Len(aPergs) > 0
			Begin Transaction
			If __lSX8
				If cRespPq == M->ICC_RESPPQ
					ConfirmSX8()
				Else
			      RollBackSX8()
				Endif
			EndIf
			ICEA120GRV("ICC",nOpcx,aPergs,aProcesso)
			aRiscoAnswer := {}
			aPontoSAnswer := {}
			aEvideAnswer := {}
			EvalTrigger()
			End Transaction
		EndIf			
	EndIf	
EndIf	

RestArea(aArea)
Return(aPergs)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120ANT³ Autor ³Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar e finalizar Dialogo das Respostas.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110ANT()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120Ant(nFolder,aPergs,aCombo,aComboLin,aRadio,aRadioCol,;
	aCheckBox,aMemo,aLimite,oCombo,oComboLin,oRadio,oRadioCol,oCheckBox,oMemo,aCompl,oDlgProx)
	
Local nC := 1
Local nLin := 10

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizar Array aPergs com as repostas						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aPergs[nFolder][2] == "1"
	If aPergs[nFolder][3] == "1"		//RadioBox
		aPergs[nFolder][12] := { aRadio[nFolder][2],2 }
		aPergs[nFolder][Len(aPergs[nFolder])]:= .T. //Atualizar Flag com questao respondida
	Else
		nPosCBox := Ascan(aCombo[nFolder][3],aCombo[nFolder][2])
		aPergs[nFolder][12] := { StrZero(nPosCBox,2) }
		aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
	EndIf
ElseIf aPergs[nFolder][2] == "2"
	If aPergs[nFolder][3] == "1"		//MCheckBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aCheckBox[nFolder][5])
			If !Empty(aCheckBox[nFolder][5][nC])
				AADD(aPergs[nFolder][12],aCheckBox[nFolder][5][nC])
				aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
			EndIf	
		Next nC
	ElseIf 	aPergs[nFolder][3] == "2"	//MRadioBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aRadioCol[nFolder][5])
			AADD(aPergs[nFolder][12],aRadioCol[nFolder][5][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
		aPergs[nFolder][13] := {}
		For nC := 1 To Len(aRadioCol[nFolder][6])
			AADD(aPergs[nFolder][13],aRadioCol[nFolder][6][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
	Else       							//MComboBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aComboLin[nFolder][5])
			AADD(aPergs[nFolder][12],aComboLin[nFolder][5][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
		aPergs[nFolder][13] := {}
		For nC := 1 To Len(aComboLin[nFolder][6])
			AADD(aPergs[nFolder][13],aComboLin[nFolder][6][nC])
		Next nC
	EndIf
ElseIf aPergs[nFolder][2] == "3"
	aPergs[nFolder][16] := aMemo[nFolder][2]   			
	aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
EndIf
If !Empty(aCompl[nFolder][2])
	aPergs[nFolder][14] := aCompl[nFolder][2]
EndIf
If !Empty(aMemo[nFolder][2])
	aPergs[nFolder][16] := aMemo[nFolder][2]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Subtrai o valor das perguntas...							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nFolder--                                                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar em IC9...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IC9->(DbSetOrder(1))
IC9->(DbSeek(xFilial("IC9")+IC6->IC6_CODQT+aPergs[nFolder][1]))	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o Scrool na tela das nao-conformidades				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oScrollBox := TScrollBox():New(oFolder:aDialogs[1],.1,.1, 114,309.9,.T.,.T.,.T.)
oFolder:bSetOption := {|nDlg|nFolder:=nDlg,oDlgProx:CommitControls(),FolderChange(nFolder),oFolder:SetFocus()}                                   

//  Monto o Botão para  registro de Plano de Ação
	ICEA120MontaPlan()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe descricao da pergunta. [Folder 1].                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,05 SAY aPergs[nFolder][1]+". "+aPergs[nFolder][5] OF oScrollBox;
					PIXEL SIZE 300,18 FONT oFont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o Tipo da Pergunta.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aPergs[nFolder][2] == "1" 		//IC9_TIPQST == "1" Unica Escolha 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica forma de exibiçao da pergunta.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aPergs[nFolder][3] == "1"		//Exibicao Sequencial
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ RadioBox para definir forma de exibicao da pergunta.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQtdClick := 0
		RadioBox(aPergs,nFolder,aRadio,oRadio,oFolder,aCompl,oDlgProx)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Get do Complemento da Resposta.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If aPergs[nFolder][17] == "1"
			GetCompl(aPergs,nFolder,aRadio,oRadio,oFolder,aCompl,"1")	
		EndIf
					
	Else 	//Exibicao em Linha
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ComboBox para definir forma de exibicao da pergunta.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 17,005 	COMBOBOX oCombo VAR aCombo[nFolder][2] ITEMS aCombo[nFolder][3] SIZE 71, 50 ;
					OF oFolder:aDialogs[1] PIXEL ON CHANGE ComboOk(aCombo,nFolder) WHEN .T.									
	EndIf
				
	If !Empty(aPergs[nFolder][7])	//Verifica se existe observacao para resposta.

		If !Empty(aPergs[nFolder][7])	//Verifica se existe Observacao para a resposta.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime titulo do complemento. 									  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ 52,005	SAY aPergs[nFolder][7] OF oScrollBox PIXEL SIZE 80,09 FONT oFont
			@ 60,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oScrollBox;
					    VALID oMemo:Refresh()

			oMemo:brClicked := {||AllwaysTrue()}	
			oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	    	//@ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
			//@ 81,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
	   	EndIf
   	EndIf

ElseIf aPergs[nFolder][2] == "2" //IC9_TIPQST == "2" Multipla Escolha
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica forma de exibiçao da pergunta.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aPergs[nFolder][3] == "1"	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CheckBox (Exibicao Sequencial).                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MultiCheckBox(aPergs,nFolder,aCheckBox,oCheckBox,oFolder)		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Get do Complemento da Resposta.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		GetCompl(aPergs,nFolder,aCheckBox,oCheckBox,oFolder,aCompl,"2")

	ElseIf aPergs[nFolder][3] == "2" 							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ RadioBox (Exibicao em Colunas).                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MultiRadioBox(aPergs,nFolder,aRadioCol,oRadioCol,oFolder)
	Else 							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ComboBox (Exibicao em Linhas).                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MultiComboBox(aPergs,nFolder,aComboLin,oComboLin,oFolder)		
	EndIf
	/*/		
	If !Empty(aPergs[nFolder][7])	//Verifica se existe observacao resposta.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime titulo do complemento. 									  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 52,005	SAY aPergs[nFolder][7] OF oFolder:aDialogs[1] PIXEL SIZE 30,10 FONT oFont
		@ 60,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	    @ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		@ 81,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
   	EndIf
	/*/   					 
ElseIf aPergs[nFolder][2] == "3" //IC9_TIPQST == "3" Dissertativa
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre caixa para digitacao da pergunta dissertativa.  			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 17,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
			    VALID oMemo:Refresh()

	oMemo:brClicked := {||AllwaysTrue()}	
	oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	//@ 52,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
	//@ 48,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
EndIf
Return( nFolder )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120PRX³ Autor ³Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar e finalizar Dialogo das Respostas.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110Prx()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120Prx(nFolder,aPergs,aCombo,aComboLin,aRadio,aRadioCol,;
	aCheckBox,aMemo,aLimite,oCombo,oComboLin,oRadio,oRadioCol,oCheckBox,oMemo,aCompl,oDlgProx)
	 
Local nC := 1
Local nLin := 10
Local nPosCBox := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizar Array aPergs com as repostas						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aPergs[nFolder][2] == "1"
	If aPergs[nFolder][3] == "1"		//RadioBox
		//aPergs[nFolder][12] := { StrZero(aRadio[nFolder][2],2) }
		aPergs[nFolder][12] := { aRadio[nFolder][2] }
		aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
	Else
		nPosCBox := Ascan(aCombo[nFolder][3],aCombo[nFolder][2])
		aPergs[nFolder][12] := { StrZero(nPosCBox,2) }
		aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
	EndIf
ElseIf aPergs[nFolder][2] == "2"
	If aPergs[nFolder][3] == "1"		//MCheckBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aCheckBox[nFolder][5])
			If !Empty(aCheckBox[nFolder][5][nC])
				AADD(aPergs[nFolder][12],aCheckBox[nFolder][5][nC])
				aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
			EndIf	
		Next nC
	ElseIf 	aPergs[nFolder][3] == "2"	//MRadioBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aRadioCol[nFolder][5])
			AADD(aPergs[nFolder][12],aRadioCol[nFolder][5][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
		aPergs[nFolder][13] := {}
		For nC := 1 To Len(aRadioCol[nFolder][6])
			AADD(aPergs[nFolder][13],aRadioCol[nFolder][6][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
	Else       							//MComboBox
		aPergs[nFolder][12] := {}
		For nC := 1 To Len(aComboLin[nFolder][5])
			AADD(aPergs[nFolder][12],aComboLin[nFolder][5][nC])
			aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
		Next nC
		aPergs[nFolder][13] := {}
		For nC := 1 To Len(aComboLin[nFolder][6])
			AADD(aPergs[nFolder][13],aComboLin[nFolder][6][nC])
		Next nC
	EndIf
ElseIf aPergs[nFolder][2] == "3"
	aPergs[nFolder][16] := aMemo[nFolder][2]   			
	aPergs[nFolder][Len(aPergs[nFolder])] := .T. 
EndIf
If !Empty(aCompl[nFolder][2])
	aPergs[nFolder][14] := aCompl[nFolder][2]
EndIf
If !Empty(aMemo[nFolder][2])
	aPergs[nFolder][16] := aMemo[nFolder][2]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incrementa o valor das perguntas...							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nFolder++
lCancelQT := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar em IC9...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IC9->(DbSetOrder(1))
IC9->(DbSeek(xFilial("IC9")+IC6->IC6_CODQT+aPergs[nFolder][1]))	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o Scrool na tela das nao-conformidades				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oScrollBox := TScrollBox():New(oFolder:aDialogs[1],.1,.1, 114,309.9,.T.,.T.,.T.)
oFolder:bSetOption := {|nDlg|nFolder:=nDlg,oDlgProx:CommitControls(),FolderChange(nFolder),oFolder:SetFocus()}                                   

//  Monto o Botão para  registro de Plano de Ação
	ICEA120MontaPlan()
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe descricao da pergunta. [Folder 1].                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,05 SAY aPergs[nFolder][1]+". "+aPergs[nFolder][5] OF oScrollBox ;
			PIXEL SIZE 300,18 FONT oFont                                                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o Tipo da Pergunta.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aPergs[nFolder][2] == "1" 		//IC9_TIPQST == "1" Unica Escolha 
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica forma de exibiçao da pergunta.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aPergs[nFolder][3] == "1"		//Exibicao Sequencial
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ RadioBox para definir forma de exibicao da pergunta.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RadioBox(aPergs,nFolder,aRadio,oRadio,oFolder,aCompl,oDlgProx)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Get do Complemento da Resposta.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If aPergs[nFolder][17] == "1"
			GetCompl(aPergs,nFolder,aRadio,oRadio,oFolder,aCompl,"1")	
		EndIf
							
	Else 	//Exibicao em Linha
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ComboBox para definir forma de exibicao da pergunta.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 17,005 	COMBOBOX oCombo VAR aCombo[nFolder][2] ITEMS aCombo[nFolder][3] SIZE 71, 50 ;
					OF oFolder:aDialogs[1] PIXEL ON CHANGE ComboOk(aCombo,nFolder) WHEN .T.									
	EndIf
				
	If !Empty(aPergs[nFolder][7])	//Verifica se existe observacao  justicando resposta.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime titulo do complemento. 									  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 52,005	SAY aPergs[nFolder][7] OF oScrollBox PIXEL SIZE 80,09 FONT oFont 
		@ 60,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oScrollBox;
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	    //@ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		//@ 81,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
   	EndIf

ElseIf aPergs[nFolder][2] == "2" //IC9_TIPQST == "2" Multipla Escolha
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica forma de exibiçao da pergunta.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aPergs[nFolder][3] == "1"	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CheckBox (Exibicao Sequencial).                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MultiCheckBox(aPergs,nFolder,aCheckBox,oCheckBox,oFolder)		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Get do Complemento da Resposta.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		GetCompl(aPergs,nFolder,aCheckBox,oCheckBox,oFolder,aCompl,"2")

	ElseIf aPergs[nFolder][3] == "2" 							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ RadioBox (Exibicao em Colunas).                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MultiRadioBox(aPergs,nFolder,aRadioCol,oRadioCol,oFolder)
	Else 							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ComboBox (Exibicao em Linhas).                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MultiComboBox(aPergs,nFolder,aComboLin,oComboLin,oFolder)		
	EndIf
	/*/		
	If !Empty(aPergs[nFolder][7])	//Verifica se existe observacao  justicando resposta.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime titulo do complemento. 									  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 52,005	SAY aPergs[nFolder][7] OF oFolder:aDialogs[1] PIXEL SIZE 30,10 FONT oFont
		@ 60,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	    //@ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		//@ 81,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
   	EndIf
	/*/   					 
ElseIf aPergs[nFolder][2] == "3" //IC9_TIPQST == "3" Dissertativa	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre caixa para digitacao da pergunta dissertativa.  			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 17,005	GET oMemo VAR aMemo[nFolder][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
			    VALID oMemo:Refresh()

	oMemo:brClicked := {||AllwaysTrue()}	
	oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	//@ 52,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
	//@ 48,45 MSGET aLimite[nFolder][1] VAR aLimite[nFolder][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
EndIf
Return( nFolder )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120BUT³ Autor ³Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Habilitar e desabilitar botoes considerando conteudo do    ³±±
±±³          ³ do Folder.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110But()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120BUT(nBotao,nLen,nElemento)
Local lRet := .T.
Return( lRet )   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120PALT³ Autor ³Lucas					 ³Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Montar array com alternativas da questao.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEA110But(ExpC1,ExpC2,ExpC3)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Numero do Processo.                           ³±±
±±³          ³ ExpC2 := Codigo do Sub-Processo.                           ³±±
±±³          ³ ExpC3 := Codigo da Questao.                                ³±±
±±³          ³ ExpC4 := Tipo de Pesquisa. 								  ³±±
±±³          ³          1- Alternativa                                    ³±±
±±³          ³          2- Alternativa                                    ³±±
±±³          ³          3- Alternativa                                    ³±±
±±³          ³          4- Alternativa                                    ³±±
±±³          ³ ExpC4 := Tipo de Pesquisa. 1- Alternativa, 2- Colunas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120GALT(cCodQT,cCodQst,nTipo)
Local aArea := GetArea()
Local aPergOpcoes := {}

DbSelectArea("ICA")
DbSetOrder(1)		//PROCESSO QUESTAO
If DbSeek(xFilial("ICA")+cCodQt+cCodQst)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr arquivo e compor array com alternativas.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                        
	While !Eof() .AND. ICA_FILIAL == xFilial("ICA") .AND.;
		ICA_CODQT == cCodQt .AND. ICA_CODQST == cCodQst
		If nTipo == 1
			AADD(aPergOpcoes,ICA->ICA_POSCOM)
		ElseIf nTipo == 2	
			AADD(aPergOpcoes,ICA->ICA_HABILI)
		ElseIf nTipo == 3	
			AADD(aPergOpcoes,ICA->ICA_DESC)
		Else
			AADD(aPergOpcoes,ICA->ICA_PONTO)
		EndIf	
		DbSkip()
	End
EndIf
RestArea(aArea)
Return( aPergOpcoes )		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120GCOL³ Autor ³Lucas					 ³Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Montar array com colunas da questao.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEA110GCol(ExpC1,ExpC2,ExpC3)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Numero do Processo.                           ³±±
±±³          ³ ExpC2 := Codigo do Sub-Processo.                               ³±±
±±³          ³ ExpC3 := Codigo da Questao.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120GCOL(cCodQT,cCodQst)
Local aArea := GetArea()
Local aPergOpcoes := {}

DbSelectArea("ICB")
DbSetOrder(1)		//PROCESSO + QUESTAO
If DbSeek(xFilial("ICB")+cCodQT+cCodQst)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr arquivo e compor array com alternativas.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                        
	While !Eof() .AND. ICB_FILIAL == xFilial("ICB") .AND.;
		ICB_CODQT == cCodQt .AND. ICB_CODQST == cCodQst

		AADD(aPergOpcoes,ICB->ICB_DESC)
		DbSkip()
	End
EndIf
RestArea(aArea)
Return( aPergOpcoes )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120GResp ³ Autor ³Lucas 				 ³Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pegar as respostas para a Questao.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEA120GResp(ExpC1,ExpC2,ExpC3)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Numero do Processo.                           ³±±
±±³          ³ ExpC2 := Codigo do Sub-Processo.                           ³±±
±±³          ³ ExpC3 := Codigo da Questao.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120GResp(cCodQT,cProcesso,cCodQst,cObjCon)
Local aArea := GetArea()
Local aResp := {"nRadio","cCombo","cCompl","cMemo"}

DbSelectArea("IC6")
DbSetOrder(3)		//PROCESSO
DbSeek(xFilial("IC6")+cCodQT)

DbSelectArea("ICC")
DbSetOrder(2)		//PESQUISA
If DbSeek(xFilial("ICC")+IC6->IC6_CODPQ)
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr Itens das e respostas...                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                        
	DbSelectArea("ICD")
	DbSetOrder(1)		//PESQUISA
	If DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ+cProcesso+cObjCon+cCodQst)
		nRadio   := Val(ICD->ICD_CODALT)
		nPosCbox := Val(ICD->ICD_CODALT)
		cCompl   := ICD->ICD_COMALT
		cMemo    := MSMM(ICD->ICD_CODISS)
		aResp := {nRadio,nPosCBox,cCompl,cMemo}    
	Else                                            
		aResp := {1,1,"",""}    
	End
EndIf
RestArea(aArea)
Return( aResp )  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120OK ³ Autor ³Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar e finalizar Dialogo das Respostas.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110Ok()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120Ok(aProcesso,nOpcx)
Local lRet := .T.  
Local nGrvTodos := 0
Local nI
// Verificar se as pesquisas  ja  foi  toda respondida na base
RecLock("ICC",.F.)
For nI := 1 To Len(aProcesso)
	ICD->(DbSetOrder(1))      
//	AADD(aProcesso,{9,IC6->IC6_CODQT,IC4->IC4_PROCES,IC4->IC4_DESCRI,ICS->ICS_OBJCON,cObjetivo})
	If ICD->(DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ+aProcesso[nI,2]+aProcesso[nI,3]+aProcesso[nI,5]))     
	    nGrvTodos ++
	EndIf
Next nI	
If nGrvTodos == Len(aProcesso)
	Replace ICC_FINALI		With "1"
	Replace ICC_DATFIM		With dDataBase
	Replace ICC_HORFIM  	With SubStr(Time(),1,5)
Else	
	Replace ICC_FINALI		With "2"
EndIf  
MsUnLock()
Return( lRet )	



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120DEL ³ Autor ³				           ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar e finalizar Dialogo das Respostas.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA120DEL                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120DEL(aProcesso)
Local lRet := .F.  
Local nDelet := 0
Local nI := 0
Local nX := 0
Local cEvento:= ''


For Nx := 1 To Len(aProcesso)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtenho informações da tabela IC6 para conseguir    ³
	//| posicionar na ICH corretamente ...                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IC6->(DbSetOrder(3))
	IC6->(DbSeek(xFilial("IC6")+aProcesso[Nx,2]))
	ICH->(DbSetOrder(2))
	If ICH->(DbSeek(xFilial("ICH")+IC6->IC6_CODPQ+IC6->IC6_CODQT+aProcesso[Nx,3]))
		cEvento := ICH->ICH_EVENTO
		RecLock("ICH",.F.)
		ICH->(dbDelete())
		ICH->(MsUnLock())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Limpa a ICI                                         |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ICI->(DbSetOrder(1))
		If ICI->(DbSeek(xFilial("ICI")+cEvento))
			RecLock("ICI",.F.)
			While !ICI->(EOF()) .And. ICI->ICI_EVENTO == cEvento
				ICI->(dbDelete())
				ICI->(DbSkip())
			EndDo
			ICI->(MsUnLock())
		EndIf
	EndIf
Next Nx

For nI := 1 To Len(aProcesso)
	ICD->(DbSetOrder(1))      
	If ICD->(DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ+aProcesso[nI,2]+aProcesso[nI,3]+aProcesso[nI,5]))
		RecLock("ICD",.F.)
		ICD->(dbDelete())
		nDelet ++
		ICD->(MsUnLock())
	EndIf
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Atualiza Status da ICC                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nDelet > 0
	RecLock("ICC",.F.)	
	Replace ICC_FINALI		With "2" // Nao Finalizado.
	MsUnLock()
	lRet := .T.
EndIf

Return( lRet )	



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120GPro³ Autor ³Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornar array com sub-processos para cada processo.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEA120GPro(ExpN1,ExpA2)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 := Array aProcesso atualizado.                       ³±±
±±³          ³ ExpN1 := Posicao do elemento selecionado (aQuestionario).  ³±±
±±³          ³ ExpA2 := Array aQuestionario                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120GPro(nPosElem,aQuestion,oMarkQT,oMarkPro)

Local nI := 0
Local nQuantPro :=0
Local cDescPro := 0
Local cSN := ""
Local aProcesso := {}
Local aArea := GetArea()

Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Permitir marcar apenas um Questionario por vez.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aQuestion)
   If aQuestion[nI][1] == 1
		aQuestion[nI][1] := -1
   EndIf
Next nI
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inverter a Marca do elemento do Objeto oMark.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aQuestion[nPosElem][1] == 1 
	aQuestion[nPosElem][1] := -1
Else
	aQuestion[nPosElem][1] := 1		     

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializar Array com sub-processos.							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("IC6")
	DbSetOrder(1)
	If DbSeek(xFilial("IC6")+IC5->IC5_CODPQ+aQuestion[nPosElem][2])

		DbSelectArea("IC4")	
		DbSetOrder(2)
		If DbSeek(xFilial("IC4")+IC6->IC6_CODQT)

			nQuantPro := 0	
			While !Eof() .AND. IC4_FILIAL =xFilial("IC4");
				.AND. IC4_CODQT == IC6->IC6_CODQT
           
				nQuantPro++
				cDescPro := Subs(MSMM(IC4->IC4_PROCES),80)+"... "	
				cSN := If(IC4->IC4_STATUS=="2",STR0017,STR0018)	//Sim#Nao
		    
				If nQuantPro == 1
					AADD(aProcesso,{ 1,cSN,IC4->IC4_PROCES,cDescPro})
				Else	
					AADD(aProcesso,{-1,cSN,IC4->IC4_PROCES,cDescPro})
				EndIf
					
				DbSelectArea("IC4")
				DbSkip()
			End	
		EndIf
	EndIf
	oMarkPro:SetArray(aProcesso)
	oMarkPro:bLine 	 := { || IIf(Len(aProcesso)>0,{If(aProcesso[oMarkPro:nAt,1]>0,oOk,oNo),aProcesso[oMarkPro:nAt][2],aProcesso[oMarkPro:nAt][3],aProcesso[oMarkPro:nAt][4],aProcesso[oMarkPro:nAt][5],aProcesso[oMarkPro:nAt][6]},{"","","","","",""})}
	oMarkPro:Refresh()
EndIf	
oMarkQT:Refresh()
	
RestArea(aArea)
Return(aProcesso) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120ROk ³ Autor ³Lucas					³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizar resposta a ultima pergunta e verificar se todas  ³±±
±±³          ³ as perguntas forma respondidas...                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1:=ICEA120ROk(ExpN1,ExpA2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 										                      ³±±
±±³          ³   														  ³±±
±±³          ³                            								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120ROk(aPergs,aCombo,aComboLin,aRadio,aRadioCol,aCheckBox,aMemo,aLimite,aCompl,nPerg)

Local nC := 0
Local lRespOk := .F.
Local lRet := .T.

If PCount() > 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizar resposta da pergunta atual (nI)... 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aPergs[nPerg][2] == "1"
		If aPergs[nPerg][3] == "1"		//RadioBox
			If aRadio[nPerg][2] <> 0			
//				aPergs[nPerg][12] := { StrZero(aRadio[nPerg][2],2) }
				aPergs[nPerg][12]     := { aRadio[nPerg][2] }
				aPergs[nPerg][Len(aPergs[nPerg])] := .T. //Atualizar Flag com questao respondida
			EndIf	
		Else
			nPosCBox := Ascan(aCombo[nPerg][3],aCombo[nPerg][2])
			aPergs[nPerg][12] := { StrZero(nPosCBox,2) }
			aPergs[nPerg][Len(aPergs[nPerg])] := .T. 
		EndIf
	ElseIf aPergs[nPerg][2] == "2"
		If aPergs[nPerg][3] == "1"		//MCheckBox
			aPergs[nPerg][12] := {}
			For nC := 1 To Len(aCheckBox[nPerg][5])
				If !Empty(aCheckBox[nPerg][5][nC])
					AADD(aPergs[nPerg][12],aCheckBox[nPerg][5][nC])
					aPergs[nPerg][Len(aPergs[nPerg])] := .T. 
				EndIf	
			Next nC
		ElseIf 	aPergs[nPerg][3] == "2"	//MRadioBox
			aPergs[nPerg][12] := {}
			For nC := 1 To Len(aRadioCol[nPerg][5])
				AADD(aPergs[nPerg][12],aRadioCol[nPerg][5][nC])
				aPergs[nPerg][Len(aPergs[nPerg])] := .T.
			Next nC
			aPergs[nPerg][13] := {}
			For nC := 1 To Len(aRadioCol[nPerg][6])
				AADD(aPergs[nPerg][13],aRadioCol[nPerg][6][nC])
			Next nC
		Else       							//MComboBox
			aPergs[nPerg][12] := {}
			For nC := 1 To Len(aComboLin[nPerg][5])
				AADD(aPergs[nPerg][12],aComboLin[nPerg][5][nC])
				aPergs[nPerg][Len(aPergs[nPerg])] := .T.
			Next nC
			aPergs[nPerg][13] := {}
			For nC := 1 To Len(aComboLin[nPerg][6])
				AADD(aPergs[nPerg][13],aComboLin[nPerg][6][nC])
			Next nC
		EndIf
	ElseIf aPergs[nPerg][2] == "3"
		aPergs[nPerg][16] := aMemo[nPerg][2]   			
		aPergs[nPerg][Len(aPergs[nPerg])] := .T. //Atualizar Flag com questao respondida
	EndIf
	If !Empty(aCompl[nPerg][2])
		aPergs[nPerg][14] := aCompl[nPerg][2]
	EndIf
	If !Empty(aMemo[nFolder][2])
		aPergs[nPerg][16] := aMemo[nPerg][2]
	EndIf
EndIf
lRespOk := .T.
For nC := 1 To Len(aPergs)
	If ! aPergs[nC][Len(aPergs[nC])]
		 lRespOk := .F.
	EndIf
Next nC
If ! lRespOk		 	                           
//Help(" ",1,"ICEA120_04")	//As perguntas não foram respondidas totalmente!
//Ret := .F.
EndIf
Return( lRet )	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEASW001  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Codigo do Item.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEA120LstRisk(ExpN1,ExpA2)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RISKITEM()
Local cVar := &(ReadVar())
Local lRet := .T.
Local nPosItem := Ascan(aCols,{ |x| (x[1])==cVar})

If nPosItem != n .and. nPosItem > 0
   MsgStop(OemtoAnsi(STR0024)) // "Item ja cadastrado!"
   lRet := .F.
EndIf   
Return( lRet )   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEASW002  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Codigo do Item.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEA120LstRisk(ExpN1,ExpA2)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEARISK()
Local cVar := &(ReadVar())
Local aArea := GetArea()
Local nPosRisco := 0
Local nPosDescri := 0

SX3->(DbSetOrder(2))
If SX3->(DbSeek("ICP_RISCO")) .AND. ICP->(FieldPos("ICP_RISCO")) > 0
	nPosRisco  := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_RISCO"})
	nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_DESCRI"})

	ICG->(DbSetOrder(1))
	ICG->(DbSeek(xFilial("ICG")+cVar))

	If nPosRisco > 0
		aCols[n][nPosDescri] := ICG->ICG_DESC
	EndIf
Else
	nPosRisco  := Ascan(aHeader,{|x| AllTrim(x[2])== "ICI_RISCO"})
	nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICI_DESCRI"})

	ICG->(DbSetOrder(1))
	ICG->(DbSeek(xFilial("ICG")+cVar))

	If nPosRisco > 0
		aCols[n][nPosDescri] := MSMM(ICG->ICG_CODOBJ)
	EndIf
EndIf	
RestArea(aArea)	
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEASW003  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Codigo do Descricao.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEASW003()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DESCRISK()
Local lRet := .F.
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ASWLinOk  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Linha Ok do Browse de Erros...                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ASWLinOk()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RISKLinOk()
Local aArea := GetArea() 
Local lRet := .T.
Local nPosItem := 0
Local nPosRisco := 0
Local nPosDescri := 0
Local nCont := 0
Local nPosDel := Len(aHeader) + 1

// Impede o click  no  OK sem que  seja  inserido campos
If Empty(aCols[n][2])
	Help(" ",1,"RISCO")
	lRet :=.F.
EndIf	 

SX3->(DbSetOrder(2))
If SX3->(DbSeek("ICP_RISCO")) .AND. ICP->(FieldPos("ICP_RISCO")) > 0
	nPosItem := Ascan(aHeader,{|x| AllTrim(x[2])== "ICI_ITEM"})
	nPosRisco := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_RISCO"})
	nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_DESCRI"})
Else
	nPosItem := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_ITEM"})
	nPosRisco := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_RISCO"})
	nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_DESCRI"})
EndIf

aEval( aCols, { |x| Iif(x[nPosDel] == .F. .and. x[nPosRisco] == aCols[n, nPosRisco], nCont++, nCont)})
If nCont > 1
	MsgAlert(OemToAnsi(STR0031)) // "Informacao ja cadastrada"
	lRet := .F.
Endif	

RestArea(aArea)	
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ASWTudOk   ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Linha Ok do Browse de Erros...                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ASWTudOk()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RISKTudOk()
Local aArea := GetArea() 
Local lRet := .T.
Local nI := 0
Local nPosItem := 0
Local nPosRisco := 0
Local nPosDescri := 0
Local nCont := 0
Local nPosDel := Len(aHeader) + 1

SX3->(DbSetOrder(2))
If SX3->(DbSeek("ICP_RISCO")) .AND. ICP->(FieldPos("ICP_RISCO")) > 0
	nPosItem := Ascan(aHeader,{|x| AllTrim(x[2])== "ICI_ITEM"})
	nPosRisco := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_RISCO"})
	nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICP_DESCRI"})
Else
	nPosItem := Ascan(aHeader,{|x| AllTrim(x[2])== "ICI_ITEM"})
	nPosRisco := Ascan(aHeader,{|x| AllTrim(x[2])== "ICI_RISCO"})
	nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICI_DESCRI"})
EndIf

For nI := 1 To Len(aCols)
	If Empty(aCols[nI][2])
		Help(" ",1,OemtoAnsi(STR0025))// "RISCO"
		lRet :=.F.
	EndIf	 
	If Empty(aCols[nI][nPosDescri])
		Help(" ",1,OemtoAnsi(STR0026))// "DESC"
		lRet :=.F.
	EndIf	
Next nI

For nI := 1 To Len(aCols)
	aEval( aCols, { |x| Iif(x[nPosDel] == .F. .and. x[nPosRisco] == aCols[nI, nPosRisco], nCont++, nCont)})
	If nCont > 1
		MsgAlert(oemtoansi(STR0032)) // "Informacoes duplicadas"
		lRet := .F.
		nI := Len(aCols)
	Else
		nCont := 0
	Endif	 
Next nI

RestArea(aArea)	
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120Risk³ Autor ³Lucas	    			³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executar ASWTudOk() e finalizar dialogo                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1:=ICEA120Risk(ExpO1)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 										                      ³±±
±±³          ³   														  ³±±
±±³          ³                            								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120Risk(oDlgAnswer)
Local aArea := GetArea()
Local lRet  := RISKTudOk()
If lRet
	oDlgAnswer:End()
EndIf	
RestArea(aArea)
Return(lRet)

Function ICEA120Point(oDlgAnswer)
Local aArea := GetArea()
Local lRet  := PTOTudOk()
If lRet
	oDlgAnswer:End()
EndIf	
RestArea(aArea)
Return(lRet)

Function ICEA120Evid(oDlgAnswer)
Local aArea := GetArea()
Local lRet  := EVITudOk()
If lRet
	oDlgAnswer:End()
EndIf	
RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120Cro ³ Autor ³Lucas	    			³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornar o CRO (Codigo do Gestor de Risco)...              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1:=ICEA120Cro(ExpC2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 										                      ³±±
±±³          ³   														  ³±±
±±³          ³                            								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120CRO(cCodPQ)
Local aArea := GetArea()
Local cCodCRO := ""

/*/
DbSelectArea("ICE")
DbSetOrder(1)
If DbSeek(xFilial("ICE")+cCodPQ)
	If AllTrim(ICE->ICE_CAMPO)=="TODOS(*)"
		DbSelectArea("IC2")
		DbSetOrder(1)
		DbSeek(xFilial("IC2"),.T.)
		While !Eof() .AND. IC2_FILIAL == xFilial("IC2")
			If IC2->IC2_NIVEL =="3"
				cCodCRO := IC2->IC2_MAT
			EndIf
			DbSkip()
		End
	EndIf	
EndIf
/*/

DbSelectArea("IC2")
DbSetOrder(1)
DbSeek(xFilial("IC2"),.T.)
While !Eof() .AND. IC2_FILIAL == xFilial("IC2")
	If IC2->IC2_NIVEL =="3"
		cCodCRO := IC2->IC2_MAT
	EndIf
	DbSkip()
End
If Empty(cCodCRO)
	cCodCRO := ICC->ICC_MAT
EndIf			
RestArea(aArea)
Return( cCodCRO )		
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120AVA    ³Autor  ³ Lucas				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicia gravacao dos dados para futura avaliacao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA120AVA(cCodPQ, cProcesso)
Local aArea := GetArea()
Local nUsrNoResp := 0
Local aUsersPesq := {}
Local nK := 0
Local cCodCRO := CriaVar("IC2_MAT")"
Local cEvento := CriaVar("ICH_EVENTO")
Local nRisco := 0
Local cRisco := ""
Local nPesos := 0
Local aPesos := {}
Local lAppend := .F.
Local cKeyICH := ""
Local cUsrLogin := ICEXUser(__cUserId,2)
Local cUsrMatri

cUsrMatri := ICEXMat(cUsrLogin)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pegar todos os destinatarios executaroes do Pesquisa           													
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aUsersPesq := ICEXDestPQ(cCodPQ)

nUsrNoResp := 0
For nK := 1 To Len(aUsersPesq)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha algum usuario/participante que nao respondeu a pesquisa...                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    DbSelectArea("ICC")
    DbSetOrder(2)
    If DbSeek(xFilial("ICC")+cCodPQ+aUsersPesq[nK][1])
       DbSelectArea("ICD")
	   DbSetOrder(1)
	   If ! DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ)  
	          nUsrNoResp ++
	   EndIf
	EndIf   
Next nK

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Todos responderam a Pesquisa, iniciar gravacao dos Eventos para Avalicao...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nUsrNoResp == 0	 
	     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar cabecalho do Evento...                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodCRO := ICEA120Cro(cCodPQ)       
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posicionar na resposta da Pesquisa, Processo e Sub-Processos...                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    ICC->(DbSetOrder(2))
    ICC->(DbSeek(xFilial("ICC")+cCodPQ))

    ICD->(DbSetOrder(1))
    ICD->(DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criar campo ICD_CODQT e incluir campo no chave do indice 1 da tabeka ICD. ³
	//³ Apos criacao subsitituir indice abaixo por: 							  ³ 
	//³   DbSetOrder(1) 														  ³ 
	//³   DbSeek(xFilial("IC4")+ICD->ICD_CODQT+ICD->ICD_PROCES)                   ³      
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If ICD->(FieldPos("ICD_CODQT")) > 0
	    IC4->(DbSetOrder(1))
    	IC4->(DbSeek(xFilial("IC4")+ICD->ICD_CODQT+ICD->ICD_PROCES))
	Else
	    IC4->(DbSetOrder(2))
    	IC4->(DbSeek(xFilial("IC4")+ICD->ICD_PROCES))
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicio da Transacao                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	BEGIN TRANSACTION	
	
	DbSelectArea("ICH")
	DbSetOrder(2)		//FILIAL+PESQUISA+PROCESSO+SUB-PROCESSO
	If ICD->(FieldPos("ICD_CODQT")) > 0
		cKeyICH := xFilial("ICH")+cCodPQ+ICD->ICD_CODQT+ICD->ICD_PROCES
	Else
		cKeyICH := xFilial("ICH")+cCodPQ+IC4->IC4_CODQT+ICD->ICD_PROCES
	EndIf
		
	If DbSeek(cKeyICH)
		cEvento := ICH->ICH_EVENTO
	Else
		cEvento := GetSxeNum("ICH","ICH_EVENTO")
	EndIf


	DbSelectArea("ICH")
	DbSetOrder(2)
	If ! DbSeek(cKeyICH)
   		lAppend := .T.
	Else
   		lAppend := .F.
	EndIf
	RecLock("ICH",lAppend)
	Replace ICH_FILIAL		With xFilial("ICH")
	Replace ICH_EVENTO 		With cEvento
	Replace ICH_CODPQ		With ICC->ICC_CODPQ
	Replace ICH_CODQT		With IC4->IC4_CODQT
	Replace ICH_PROCES		With IC4->IC4_PROCES
	Replace ICH_OBJCON		With ICS->ICS_OBJCON
	Replace ICH_MAT   		With cCodCRO
	
	ConfirmSX8()
	MsUnlock()
  	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar Itens dos Eventos...		                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("ICD")
	DbSetOrder(1)
	DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ)

	nRisco := 0

	While !Eof() .AND. ICD_FILIAL == xFilial("ICD") .AND. ICD_RESPPQ == ICC->ICC_RESPPQ

	    nRisco ++
	    cRisco := StrZero(nRisco,2)

	    IC5->(DbSetOrder(1))
    	IC5->(DbSeek(xFilial("IC5")+ICC->ICC_CODPQ))
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar Eventos de Riscos com base no conceito e respostas... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If IC5->IC5_GESTAO == "1" //Projetos...

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posicionar no aqruivo de perguntas para pegar alguns dados...    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IC9->(DbSetOrder(1))
			IC9->(DbSeek(xFilial("IC9")+ICH->ICH_CODQT+ICD->ICD_CODQST))
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pegar descricao das alternativas e colunas da pergunta.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aLinhas := ICEA120GAlt(IC9->IC9_CODQT,ICD->ICD_CODQST,3)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pegar pontuacao da pergunta.                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aPesos  := ICEA120GAlt(IC9->IC9_CODQT,ICD->ICD_CODQST,4)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pegar descricao da pergunta.                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aColunas := ICEA120GCol(IC9->IC9_CODQT,IC9->IC9_CODQST)

			cMemo := MSMM(IC9->IC9_CODCOM)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravando Metodo conforme Gestao Definida...                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("ICI")
			DbSetOrder(4)
			If ! DbSeek(xFilial("ICI")+ICH->ICH_EVENTO+cRisco)
			   	lAppend := .T.
			Else
				lAppend := .F.
			EndIf	
			RecLock("ICI",lAppend)
			Replace ICI_FILIAL	With xFilial("ICI")
			Replace ICI_EVENTO	With ICH->ICH_EVENTO
			Replace ICI_ITEM	With cRisco
			Replace ICI_DESC 	With Subs(cMemo,1,80)
			Replace ICI_CODALT	With ICD->ICD_CODALT
			Replace ICI_COMALT	With ICD->ICD_COMALT
			Replace ICI_CODCOL	With ICD->ICD_CODCOL
			If Len(aLinhas) > 0 .and. !Empty(ICI_CODALT)
				Replace ICI_DESALT	With aLinhas[Val(ICI_CODALT)]
				If aPesos[Val(ICI_CODALT)] >= 1 .AND. aPesos[Val(ICI_CODALT)] <= 6
					Replace ICI_PESO	With aPesos[Val(ICI_CODALT)]
				Else
					Replace ICI_VALOR	With aPesos[Val(ICI_CODALT)]
				EndIf
			EndIf		
			If Len(aColunas) > 0 .and. !Empty(ICI_CODCOL)
				Replace ICI_DESCOL	With aLinhas[Val(ICI_CODCOL)]
			EndIf
		    MsUnLock()
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Soma os pesos para obter a pontuacao...                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    nPesos := nPesos + ICI->ICI_PESO
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pto de entrada apos gravacao do gestao definida...           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 		If ExistBlock("ICE12001")
	 			ExecBlock("ICE12001",.F.,.F.)
		 	EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar Eventos de Riscos com base no conceito Sarbanes-Oxley...³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf IC5->IC5_GESTAO == "2" 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posicionar no aqruivo de perguntas para pegar alguns dados...    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			IC9->(DbSetOrder(1))
			IC9->(DbSeek(xFilial("IC9")+ICH->ICH_CODQT+ICD->ICD_CODQST))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pegar descricao das alternativas e colunas da pergunta.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aLinhas := ICEA120GAlt(IC9->IC9_CODQT,ICD->ICD_CODQST,3)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pegar pontuacao da pergunta.                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aPesos  := ICEA120GAlt(IC9->IC9_CODQT,ICD->ICD_CODQST,4)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar eventos de riscos somente para a pergunta 1 (Risk?)...    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	           
            If IC9->IC9_TEMTAB == "1" .and. IC9->IC9_TABELA == "ICP"			
  
  				nItem := 0
					
				// Verifica o ultimo item do evento
				ICI->(DbSetOrder(1))
				ICI->(DbSeek(xFilial("ICI")+ICH->ICH_EVENTO+"99",.T.))
				ICI->(DbSkip(-1))
			    If ICI->ICI_EVENTO == ICH->ICH_EVENTO  
				    nItem := val(ICI->ICI_ITEM)
				Else                                 
				    nItem := 0
				EndIf
		
				DbSelectArea("ICP")	
				DbSetOrder(1)
				DbSeek(xFilial("ICP")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICH->ICH_OBJCON+ICD->ICD_CODQST)
				While !Eof() .AND. ICP_FILIAL == xFilial("ICP") .AND.;
					ICP_CODPQ == ICC->ICC_CODPQ .AND. ICP_CODQT == ICD->ICD_CODQT .AND.;
					ICP_PROCES == IC4->IC4_PROCES .AND.;
					ICP_CODQST == ICD->ICD_CODQST 
					nItem ++					              
					cItem := StrZero(nItem,2)
					DbSelectArea("ICI")
							DbSetOrder(4)		
					If ! DbSeek(xFilial("ICI")+ICH->ICH_EVENTO+ICP->ICP_RISCO)
					   	lAppend := .T.
					Else
						lAppend := .F.                       
						nItem -- //Volta item  nao ultilizado
					EndIf
	                If lAppend
						RecLock("ICI",lAppend)
						Replace ICI_FILIAL	With xFilial("ICI")
						Replace ICI_EVENTO	With ICH->ICH_EVENTO
						Replace ICI_RISCO	With ICP->ICP_RISCO
						Replace ICI_ITEM	With cItem
						Replace ICI_DESC	With ICP->ICP_DESCRI
						MsUnLock()
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pto de entrada apos gravacao da Gestao Sarbanes-Oxley...     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 				If ExistBlock("ICE12002")
	 					ExecBlock("ICE12002",.F.,.F.)
					EndIf

 			        DbSelectArea("ICP")
			        DbSkip()
				End
		    EndIf
			       
 			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Correr tabela de Risco Standard-ICI e gravar demais metodos... ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("ICI")
			DbSetOrder(1)
			If DbSeek(xFilial("ICI")+ICH->ICH_EVENTO)

		   	While !Eof() .and. ICI_FILIAL == xFilial("ICI");
		   		 .and. ICI_EVENTO == ICH->ICH_EVENTO

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravar Metodo Mosler...                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   		DbSelectArea("ICJ")
				DbSetOrder(1)
				If ! DbSeek(xFilial("ICJ")+ICI->ICI_EVENTO+ICI->ICI_ITEM)
				   	lAppend := .T.
				Else
					lAppend := .F.
				EndIf		
				RecLock("ICJ",lAppend)
				Replace ICJ_FILIAL	With xFilial("ICJ")
				Replace ICJ_EVENTO	With ICI->ICI_EVENTO
				Replace ICJ_ITEM	With ICI->ICI_ITEM
				Replace ICJ_RISCO 	With ICI->ICI_RISCO
				If ICJ->(FieldPos("ICJ_DESC")) > 0
					Replace ICJ_DESC 	With ICI->ICI_DESC
				EndIf	
				MsUnLock()
			 		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pto de entrada apos gravacao do conceito Metodologia Mosler... ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 			If ExistBlock("ICE12005")
			 		ExecBlock("ICE12005",.F.,.F.)
	 			EndIf
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravando Metodo Willian T. Fine...                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("ICK")
				DbSetOrder(1)
				If ! DbSeek(xFilial("ICK")+ICI->ICI_EVENTO+ICI->ICI_ITEM)
				   	lAppend := .T.
				Else
					lAppend := .F.
				EndIf
				RecLock("ICK",lAppend)
				Replace ICK_FILIAL	With xFilial("ICK")
				Replace ICK_EVENTO	With ICI->ICI_EVENTO
				Replace ICK_ITEM	With ICI->ICI_ITEM
				Replace ICK_RISCO 	With ICI->ICI_RISCO
				If ICK->(FieldPos("ICK_DESC")) > 0
					Replace ICK_DESC 	With ICI->ICI_DESC
				EndIf
				MsUnLock()
			 		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pto de entrada apos gravacao do conceito Metodologia T Fine... ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 			If ExistBlock("ICE12006")
			 		ExecBlock("ICE12006",.F.,.F.)
	 			EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravando Metodo Estatistico...                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("ICL")
				DbSetOrder(1)
				If ! DbSeek(xFilial("ICL")+ICI->ICI_EVENTO+ICI->ICI_ITEM)
				   	lAppend := .T.
				Else
					lAppend := .F.
				EndIf
				RecLock("ICL",lAppend)
				Replace ICL_FILIAL	With xFilial("ICL")
				Replace ICL_EVENTO	With ICI->ICI_EVENTO
				Replace ICL_ITEM	With ICI->ICI_ITEM 
				Replace ICL_RISCO 	With ICI->ICI_RISCO
				If ICL->(FieldPos("ICL_DESC")) > 0
					Replace ICL_DESC 	With ICI->ICI_DESC
				EndIf	
				MsUnLock()
			 		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pto de entrada apos gravacao do conceito Metodologia T Fine... ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 	If ExistBlock("ICE12007")
	 				ExecBlock("ICE12007",.F.,.F.)
			 	EndIf
				ConfirmSX8()
				
				DbSelectArea("ICI")
				DbSkip()
        	End
        EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar Eventos de Riscos com base no Gestao Basileia II...     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf IC5->IC5_GESTAO == "3" 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pto de entrada apos gravacao do conceito Basileia II...      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 		If ExistBlock("ICE12003")
	 			ExecBlock("ICE12003",.F.,.F.)
		 	EndIf
  	    Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar Eventos de Riscos com base no conceito definido pelo    ³
			//³ Usuario...                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pto de entrada apos gravacao do conceito do Usuario...         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 	If ExistBlock("ICE12004")
		 		ExecBlock("ICE12004",.F.,.F.)
	 		EndIf
		EndIf 
	
		DbSelectArea("ICD")
	 	DbSkip()
  	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava pontuacao e Classe para o Eventp/Sub-Processo...           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPesos > 0
		RecLock("ICH",.F.)
		Replace ICH_PONTOS	With nPesos
		Replace ICH_CLASSE	With ICEXClasse(ICH_PONTOS)[1]
		MsUnLock()
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fim da Transacao                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	END TRANSACTION	

EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120Legenda ³Autor  ³ Lucas                ³ Data ³ 20/10/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta a Legenda das Questoes                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA120Legenda()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA090                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA120Legenda()

Local aLegenda := {	{"BR_VERMELHO",	STR0027},; 	//"Processo Respondido"
{"BR_VERDE",	STR0028}} 	//"Processo Pendente"

BrwLegenda(STR0029,STR0004,aLegenda) //"Respostas"###"Legenda"

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEASW002  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Codigo do Item.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEA120LstRisk(ExpN1,ExpA2)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEAPTO()
Local cVar := &(ReadVar())
Local aArea := GetArea()
Local nPosPonto := 0
Local nPosDescri := 0

SX3->(DbSetOrder(2))

nPosPonto  := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_PONTO"})
nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_DESC"})

ICQ->(DbSetOrder(1))
ICQ->(DbSeek(xFilial("ICQ")+cVar))

If nPosPonto > 0
	aCols[n][nPosDescri] := ICQ->ICQ_DESC          
EndIf
	
RestArea(aArea)	
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEASW003  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Codigo do Descricao.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEASW003()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DESCPTO()
Local lRet := .F.
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ASWLinOk  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Linha Ok do Browse de Erros...                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ASWLinOk()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PTOLinOk()
Local aArea := GetArea() 
Local lRet := .T.
Local nPosPonto := 0
Local nPosDesc  := 0
Local nPosAplic := 0
Local nPosNota  := 0
Local nCont := 0
Local nPosDel := Len(aHeader) + 1

If Empty(aCols[n][2])
	Help(" ",1,"PONTO")
	lRet :=.F.
EndIf	 

nPosPonto := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_PONTO"})
nPosDesc  := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_DESC"})
nPosAplic := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_APLICA"})
nPosNota  := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_NOTA"})   

If (Empty(aCols[n][nPosAplic]) .or. Empty(aCols[n][nPosNota])) .and. !aCols[n][nPosDel]
	MsgAlert(OemToAnsi(STR0033)) 
	lRet :=.F.
EndIf

aEval( aCols, { |x| Iif(x[nPosDel] == .F. .and. x[nPosPonto] == aCols[n, nPosPonto], nCont++, nCont)})
If nCont > 1
	MsgAlert(OemToAnsi(STR0031)) // "Informacao ja cadastrada"
	lRet := .F.
Endif

RestArea(aArea)	
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ASWTudOk   ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Linha Ok do Browse de Erros...                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ASWTudOk()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PTOTudOk()
Local aArea := GetArea() 
Local lRet := .T.
Local nI := 0
Local nPosPonto := 0
Local nPosDesc  := 0
Local nPosAplic := 0
Local nPosNota  := 0
Local nCont := 0
Local nPosDel := Len(aHeader) + 1

nPosPonto := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_PONTO"})
nPosDesc  := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_DESC"})
nPosAplic := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_APLICA"})
nPosNota  := Ascan(aHeader,{|x| AllTrim(x[2])== "ICR_NOTA"})  



For nI := 1 To Len(aCols)
	If Empty(aCols[nI][nPosPonto])
		Help(" ",1,OemtoAnsi("PONTO"))
		lRet :=.F.
	EndIf	 
	If (Empty(aCols[nI][nPosAplic]) .or. Empty(aCols[nI][nPosNota])) .and. !aCols[nI][nPosDel]
		MsgAlert(OemToAnsi(STR0033)) 
		lRet :=.F.
	EndIf	 

//	If Empty(aCols[nI][nPosDesc])
//		Help(" ",1,OemtoAnsi("DESC"))
//		lRet :=.F.
//	EndIf	
Next nI	 

For nI := 1 To Len(aCols)
	aEval( aCols, { |x| Iif(x[nPosDel] == .F. .and. x[nPosPonto] == aCols[n, nPosPonto], nCont++, nCont)})
	If nCont > 1
		MsgAlert(OemToAnsi(STR0031)) // "Informacao ja cadastrada"
		lRet := .F.
		nI := Len(aCols)
	Else
		nCont := 0
	Endif	 
Next nI

RestArea(aArea)	
Return(lRet) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEAEVI    ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Codigo do Item.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEAEVI(ExpN1,ExpA2)			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEAEVI()
Local cVar := &(ReadVar())
Local aArea := GetArea()
Local nPosFuncao := 0
Local nPosDescri := 0

SX3->(DbSetOrder(2))

nPosFuncao := Ascan(aHeader,{|x| AllTrim(x[2])== "ICU_FUNCAO"})
nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICU_DESCRI"})

ICT->(DbSetOrder(1))
ICT->(DbSeek(xFilial("ICT")+cVar))

If nPosFuncao > 0
	aCols[n][nPosDescri] := ICT->ICT_DESCRI          
EndIf
	
RestArea(aArea)	
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEASW003  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Codigo do Descricao.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEASW003()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DESCEVI()
Local lRet := .F.
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ASWLinOk  ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Linha Ok do Browse de Erros...                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ASWLinOk()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function EVILinOk()
Local aArea := GetArea() 
Local lRet := .T.
Local nPosFuncao := 0
Local nPosDescri := 0
Local nCont := 0
Local nPosDel := Len(aHeader) + 1

If Empty(aCols[n][2])
	Help(" ",1,"EVIDENCIA")
	lRet :=.F.
EndIf	 

nPosFuncao := Ascan(aHeader,{|x| AllTrim(x[2])== "ICU_FUNCAO"})
nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICU_DESCRI"})  

aEval( aCols, { |x| Iif(x[nPosDel] == .F. .and. x[nPosFuncao] == aCols[n, nPosFuncao], nCont++, nCont)})
If nCont > 1
	MsgAlert(OemToAnsi(STR0031)) // "Informacao ja cadastrada"
	lRet := .F.
Endif	 

RestArea(aArea)	
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ASWTudOk   ³ Autor ³Lucas	  				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Linha Ok do Browse de Erros...                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ASWTudOk()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function EVITudOk()
Local aArea := GetArea() 
Local lRet := .T.
Local nI := 0
Local nPosFuncao := 0
Local nPosDescri := 0
Local nCont := 0
Local nPosDel := Len(aHeader) + 1

nPosFuncao := Ascan(aHeader,{|x| AllTrim(x[2])== "ICU_FUNCAO"})
nPosDescri := Ascan(aHeader,{|x| AllTrim(x[2])== "ICU_DESCRI"})

For nI := 1 To Len(aCols)
	If Empty(aCols[nI][nPosFuncao])
		Help(" ",1,OemtoAnsi("EVIDENCE"))
		lRet :=.F.
	EndIf	 
	If Empty(aCols[nI][nPosDescri])
		Help(" ",1,OemtoAnsi("DESCRI"))
		lRet :=.F.
	EndIf	
Next nI	   

For nI := 1 To Len(aCols)
	aEval( aCols, { |x| Iif(x[nPosDel] == .F. .and. x[nPosFuncao] == aCols[n, nPosFuncao], nCont++, nCont)})
	If nCont > 1
		MsgAlert(OemToAnsi(STR0031)) // "Informacao ja cadastrada"
		lRet := .F.
		nI := Len(aCols)
	Else
		nCont := 0
	Endif	 
Next nI

RestArea(aArea)	
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA120LstRisk ³ Autor ³Lucas				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizar resposta a ultima pergunta e verificar se todas  ³±±
±±³          ³ as perguntas forma respondidas...                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1:=ICEA120LstRisk(ExpN1,ExpA2)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 										                      ³±±
±±³          ³   														  ³±±
±±³          ³                            								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA120/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA120BrwTab(cTabela)
Local aArea := GetArea()
Local nC := 0
Local lTab := .T.
Local xBuffer
Local nTamArq := 0
Local nHdlArq := 0
Local cFile := IC5->IC5_CODPQ
Local nOpca := 0
Local lRet  := .F.
//Local aRiscoAnswer := {}       
Local oGetd, oDlgAnswer //, oScrollBox

PRIVATE aHeader := {}
PRIVATE aCols :=  {} 

If cTabela == "ICP"	//Riscos relacionados as perguntas
	lRet := .T.
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("ICI_ITEM"))
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"RISKITEM()",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
	SX3->(DbSeek("ICP_RISCO"))                                                          
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
	SX3->(DbSeek("ICP_DESCRI"))
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	DbSelectArea("ICP")
	DbSetOrder(1)
	If DbSeek(xFilial("ICP")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICS->ICS_OBJCON+IC9->IC9_CODQST+ICC->ICC_MAT)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quantas membros ha no Comite.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSavRegICP := Recno()
		nCnt := 0
		While !Eof() .And. ICP_FILIAL == xFilial("ICP") .AND. ICP_CODPQ == ICC->ICC_CODPQ .AND.;
			ICP_CODQT == IC6->IC6_CODQT .AND. ICP_PROCESS == IC4->IC4_PROCES .AND.;
			ICP_OBJCON == ICS->ICS_OBJCON .AND.;
			ICP_CODQST == IC9->IC9_CODQST .AND. ICP_MAT == ICC->ICC_MAT
			nCnt++			
			DbSkip()
		End
   
		If nCnt == 0
			Help(" ",1,"NOREC")                                
			Return (.T.)
		Endif
   
		aCols := Array(nCnt,4)
   
		DbSelectArea("SX3")
		DbSeek("ICP")
		nSavRegSX3 := Recno()
   
		DbSelectArea("ICP")
		If DbSetOrder(1)
			DbGoTo(nSavRegICP)
			nCnt := 0
			While !Eof() .and. ICP_FILIAL == xFilial("ICP") .AND. ICP_CODPQ == ICC->ICC_CODPQ .AND.;
				ICP_CODQT == IC6->IC6_CODQT .AND. ICP_PROCES == IC4->IC4_PROCES .AND.;
				ICP_OBJCON == ICS->ICS_OBJCON .AND.;
				ICP_CODQST == IC9->IC9_CODQST .AND. ICP_MAT == ICC->ICC_MAT
		
				nRegAnt := Recno()
				nCnt++
				nUsado  := 0
				DbSelectArea("SX3")
				DbGoTo(nSavRegSX3)
				While !Eof() .And. (X3_ARQUIVO == "ICP")
					If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
						nUsado++
						If X3_CONTEXT # "V"
							cCampAux := "ICP" + "->" + X3_CAMPO
							aCols[nCnt][nUsado] := &cCampAux
						ElseIf X3_CONTEXT == "V"
							aCols[nCnt][nUsado] := CriaVar(AllTrim(x3_campo))
						Endif
					Endif
					DbSkip()                
				End
				DbSelectArea("ICP")
				DbSkip()
			End
		EndIf	
		If Len(aRiscoAnswer)==0
			aCols := {}
			AADD(aCols,{"01",CriaVar("ICI_RISCO"),CriaVar("ICI_DESC"),.F.})		
		Else
			aCols := {}
			For nC := 1 to Len(aRiscoAnswer)
				AADD(aCols,{aRiscoAnswer[nC][1],aRiscoAnswer[nC][2],aRiscoAnswer[nC][3],aRiscoAnswer[nC][4]})		
			Next nC
		EndIf	
	Else
		bCampo   := {|nCPO|Field(nCPO)} 
		If Len(aRiscoAnswer)==0
			AADD(aCols,{"01",CriaVar("ICI_RISCO"),CriaVar("ICI_DESC"),.F.})		
		Else
			aCols := {}
			For nC := 1 to Len(aRiscoAnswer)
				AADD(aCols,{aRiscoAnswer[nC][1],aRiscoAnswer[nC][2],aRiscoAnswer[nC][3],aRiscoAnswer[nC][4]})		
			Next nC
		EndIf
	EndIf	

	DEFINE MSDIALOG oDlgAnswer TITLE OemtoAnsi(STR0023) FROM 000,000 TO 187,600 Pixel // "Descricao dos riscos"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              

		DEFINE SBUTTON FROM 080, 160 TYPE 1 ACTION ( nOpcA := 1, ICEA120Risk(oDlgAnswer)) ENABLE OF oDlgAnswer PIXEL
		DEFINE SBUTTON FROM 080, 200 TYPE 2 ACTION ( nOpcA := 2, oDlgAnswer:End()) ENABLE OF oDlgAnswer PIXEL

		lTab := .T.
//                  MSGetDados():New(.1,.1,114,309,nOpcx,"QADA130LOk","QADA130TOk","+QUG_ITESEQ",.T., , , , , , , , ,oFolder:aDialogs[2])		
		oGetd := 	MSGetDados():New(.5,.5,075,301,003  ,"RISKLinOk" ,"RISKTudOk" ,"+ICI_ITEM"  ,.T., , , , , , , , ,oDlgAnswer) 
		oGetd:ForceRefresh()                                                                                                 
		
	ACTIVATE MSDIALOG oDlgAnswer CENTERED

ElseIf cTabela == "ICR"	//Pontos de Controle relacionados as perguntas
	lRet := .T.
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("ICR_PONTO"))
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
	SX3->(DbSeek("ICR_DESC"))
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
	SX3->(DbSeek("ICR_APLICA"))
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
	SX3->(DbSeek("ICR_NOTA"))
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	DbSelectArea("ICR")
	DbSetOrder(1)
	If DbSeek(xFilial("ICR")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICS->ICS_OBJCON+IC9->IC9_CODQST+ICC->ICC_MAT)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quantas membros ha no Comite.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSavRegICR := Recno()
		nCnt := 0
		While !Eof() .And. ICR_FILIAL == xFilial("ICR") .AND. ICR_CODPQ == ICC->ICC_CODPQ .AND.;
			ICR_CODQT == IC6->IC6_CODQT .AND. ICR_PROCES == IC4->IC4_PROCES .AND.;
			ICR_OBJCON == ICS->ICS_OBJCON .AND.;
			ICR_CODQST == IC9->IC9_CODQST .AND. ICR_MAT == ICC->ICC_MAT
			nCnt++			
			DbSkip()
		End
   
		If nCnt == 0
			Help(" ",1,"NOREC")                                
			Return (.T.)
		Endif
   
		aCols := Array(nCnt,4)
   
		DbSelectArea("SX3")
		DbSeek("ICR")
		nSavRegSX3 := Recno()
   
		DbSelectArea("ICR")
		If DbSetOrder(1)
			DbGoTo(nSavRegICR)
			nCnt := 0
			While !Eof() .and. ICR_FILIAL == xFilial("ICR") .AND. ICR_CODPQ == ICC->ICC_CODPQ .AND.;
				ICR_CODQT == IC6->IC6_CODQT .AND. ICR_PROCESS == IC4->IC4_PROCES .AND.;
				ICR_OBJCON == ICS->ICS_OBJCON .AND.;
				ICR_CODQST == IC9->IC9_CODQST .AND. ICR_MAT == ICC->ICC_MAT
		
				nRegAnt := Recno()
				nCnt++
				nUsado  := 0
				DbSelectArea("SX3")
				DbGoTo(nSavRegSX3)
				While !Eof() .And. (X3_ARQUIVO == "ICR")
					If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
						nUsado++
						If X3_CONTEXT # "V"
							cCampAux := "ICP" + "->" + X3_CAMPO
							aCols[nCnt][nUsado] := &cCampAux
						ElseIf X3_CONTEXT == "V"
							aCols[nCnt][nUsado] := CriaVar(AllTrim(x3_campo))
						Endif
					Endif
					DbSkip()                
				End
				DbSelectArea("ICR")
				DbSkip()
			End
		EndIf	
		If Len(aPontosAnswer)==0
			aCols := {}
			AADD(aCols,{CriaVar("ICR_PONTO"),CriaVar("ICR_DESC"),CriaVar("ICR_APLICA"),CriaVar("ICR_NOTA"),.F.})		
		Else
			aCols := {}
			For nC := 1 to Len(aPontosAnswer)
				AADD(aCols,{aPontosAnswer[nC][1],aPontosAnswer[nC][2],aPontosAnswer[nC][3],aPontosAnswer[nC][4],aPontosAnswer[nC][5]})		
			Next nC
		EndIf	
	Else
		bCampo   := {|nCPO|Field(nCPO)} 
		If Len(aPontosAnswer)==0
			AADD(aCols,{CriaVar("ICR_PONTO"),CriaVar("ICR_DESC"),CriaVar("ICR_APLICA"),CriaVar("ICR_NOTA"),.F.})		
		Else
			aCols := {}
			For nC := 1 to Len(aPontosAnswer)
				AADD(aCols,{aPontosAnswer[nC][1],aPontosAnswer[nC][2],aPontosAnswer[nC][3],aPontosAnswer[nC][4],aPontosAnswer[nC][5]})		
			Next nC
		EndIf
	EndIf

	DEFINE MSDIALOG oDlgAnswer TITLE OemtoAnsi(STR0034) FROM 000,000 TO 187,600 Pixel // "Descricao dos riscos"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              

		DEFINE SBUTTON FROM 080, 160 TYPE 1 ACTION ( nOpcA := 1, ICEA120Point(oDlgAnswer)) ENABLE OF oDlgAnswer PIXEL
		DEFINE SBUTTON FROM 080, 200 TYPE 2 ACTION ( nOpcA := 2, oDlgAnswer:End()) ENABLE OF oDlgAnswer PIXEL

		lTab := .T.
		oGetd := 	MSGetDados():New(.5,.5,075,301,003,"PTOLinOk","PTOTudOk",,.T.,,,,,,,,,oDlgAnswer) 
		oGetd:ForceRefresh() 
		
	ACTIVATE MSDIALOG oDlgAnswer CENTERED
ElseIf cTabela == "ICU"	//Evidencias
	lRet := .T.
	SX3->(DbSetOrder(2))
	SX3->(DbSeek("ICU_FUNCAO"))
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
	SX3->(DbSeek("ICU_DESCRI"))
	AADD(aHeader,{TRIM(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	DbSelectArea("ICU")
	DbSetOrder(1)
	If DbSeek(xFilial("ICU")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICS->ICS_OBJCON+IC9->IC9_CODQST+ICC->ICC_MAT)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quantas membros ha no Comite.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSavRegICR := Recno()
		nCnt := 0
		While !Eof() .And. ICU_FILIAL == xFilial("ICU") .AND. ICU_CODPQ == ICC->ICC_CODPQ .AND.;
			ICU_CODQT == IC6->IC6_CODQT .AND. ICU_PROCES == IC4->IC4_PROCES .AND.;
			ICU_OBJCON == ICS->ICS_OBJCON .AND.;
			ICU_CODQST == IC9->IC9_CODQST .AND. ICU_MAT == ICC->ICC_MAT
			nCnt++			
			DbSkip()
		End
   
		If nCnt == 0
			Help(" ",1,"NOREC")                                
			Return (.T.)
		Endif
   
		aCols := Array(nCnt,3)
   
		DbSelectArea("SX3")
		DbSeek("ICU")
		nSavRegSX3 := Recno()
   
		DbSelectArea("ICU")
		If DbSetOrder(1)
			DbGoTo(nSavRegICU)
			nCnt := 0
			While !Eof() .and. ICU_FILIAL == xFilial("ICT") .AND. ICU_CODPQ == ICC->ICC_CODPQ .AND.;
				ICU_CODQT == IC6->IC6_CODQT .AND. ICU_PROCESS == IC4->IC4_PROCES .AND.;
				ICU_OBJCON == ICS->ICS_OBJCON .AND.;
				ICU_CODQST == IC9->IC9_CODQST .AND. ICU_MAT == ICC->ICC_MAT
		
				nRegAnt := Recno()
				nCnt++
				nUsado  := 0
				DbSelectArea("SX3")
				DbGoTo(nSavRegSX3)
				While !Eof() .And. (X3_ARQUIVO == "ICU")
					If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
						nUsado++
						If X3_CONTEXT # "V"
							cCampAux := "ICU" + "->" + X3_CAMPO
							aCols[nCnt][nUsado] := &cCampAux
						ElseIf X3_CONTEXT == "V"
							aCols[nCnt][nUsado] := CriaVar(AllTrim(x3_campo))
						Endif
					Endif
					DbSkip()                
				End
				DbSelectArea("ICU")
				DbSkip()
			End
		EndIf	
		If Len(aEvideAnswer)==0
			aCols := {}
			AADD(aCols,{CriaVar("ICU_FUNCAO"),CriaVar("ICU_DESCRI"),.F.})		
		Else
			aCols := {}
			For nC := 1 to Len(aEvideAnswer)
				AADD(aCols,{aEvideAnswer[nC][1],aEvideAnswer[nC][2],aEvideAnswer[nC][3]})		
			Next nC
		EndIf	
	Else
		bCampo   := {|nCPO|Field(nCPO)} 
		If Len(aEvideAnswer)==0
			AADD(aCols,{CriaVar("ICU_FUNCAO"),CriaVar("ICU_DESCRI"),.F.})		
		Else
			aCols := {}
			For nC := 1 to Len(aPontosAnswer)
				AADD(aCols,{aEvideAnswer[nC][1],aEvideAnswer[nC][2],aEvideAnswer[nC][3]})		
			Next nC
		EndIf
	EndIf

	DEFINE MSDIALOG oDlgAnswer TITLE OemtoAnsi(STR0035) FROM 000,000 TO 187,600 Pixel // "Descricao dos riscos"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              

		DEFINE SBUTTON FROM 080, 160 TYPE 1 ACTION ( nOpcA := 1, ICEA120Evid(oDlgAnswer)) ENABLE OF oDlgAnswer PIXEL
		DEFINE SBUTTON FROM 080, 200 TYPE 2 ACTION ( nOpcA := 2, oDlgAnswer:End()) ENABLE OF oDlgAnswer PIXEL

		lTab := .T.
		oGetd := 	MSGetDados():New(.5,.5,075,301,003,"EVILinOk","EVITudOk",,.T.,,,,,,,,,oDlgAnswer) 
		oGetd:ForceRefresh() 
		
	ACTIVATE MSDIALOG oDlgAnswer CENTERED
EndIf  

If nOpcA == 1        
	If cTabela == "ICP"
		aRiscoAnswer := {}
		aRiscoAnswer := Aclone(aCols)
		aCols:={}		
	ElseIf cTabela == "ICR"
		aPontosAnswer := {}
		aPontosAnswer := Aclone(aCols)
		aCols:={}
	Else
		aEvideAnswer := {}
		aEvideAnswer := Aclone(aCols)
		aCols := {}
	EndIf
EndIf		
RestArea(aArea)         
Return( If(cTabela=="ICP",aRiscoAnswer,If(cTabela=="ICR",aPontosAnswer,aEvideAnswer)) )

Function ICEA120MontaPlan(cTabela)  
Local lIntQNC := SuperGetMV("MV_ICEXQNC")=="1"

		@ 032,070 Say oSayPlan VAR OemToAnsi(STR0036) OF oScrollBox PIXEL SIZE 90,09 	//"Plano de Acao"
		If lIntQNC 
			@ 030, 115 BUTTON oBtnPlan PROMPT OemToAnsi(STR0037)   SIZE 55,11 FONT  oFolder:oFont ;
				ACTION ( If(ICE200IsPlano(.T.),QNC030Alt("QI3",0,3),MsgStop(OemToAnsi(STR0038)))); 
				OF oScrollBox PIXEL   //"Registra..."###"Plano de Acao>>"	
				//		ACTION ( If(ICE200IsPlano(.T.),QNC040ALT("QI2",0,3),MsgStop("Ficha Nao-Conformidade>>")));
		Else
				@ 030, 115 BUTTON oBtnPlan PROMPT  OemToAnsi(STR0037)   SIZE 55,11 FONT oFolder:oFont ;
				ACTION ( If(ICE200IsPlano(.F.),ICEA200Plano(),MsgStop(OemToAnsi(STR0038))));
				OF oScrollBox PIXEL   //"Plano de Acao>>"
		EndIf
oSayPlan:Hide()
oBtnPlan:Hide()
Return

Function ICEA120QUE()
Local aArea := GetArea()
Local lRet := .T.

DbSelectArea("IC6")
DbSetOrder(3)
If !DbSeek(xFilial("IC6")+M->IC9_CODQT)
	HELP("",1,"ICEA120_22")	// Questionario nao existe!
	lRet := .F.
EndIf
RestArea( aArea )
Return( lRet )		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA120INAT³ Autor ³ Sergio S. Fuzinaka   ³ Data ³ 28.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se a Pesquisa esta VENCIDA                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ICEA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ICEA120INAT()

Local aArea	:= GetArea()
Local lRet	:= .F.
Local nHor1 := 0
Local nHor2 := (Val(Left(Time(),2))*60)+Val(Substr(Time(),4,2))

IC5->(dbSelectArea("IC5"))
IC5->(dbSetOrder(1))
If IC5->(dbSeek(xFilial("IC5")+ICC->ICC_CODPQ))
	If !Empty(IC5->IC5_DTATE) .And. IC5->IC5_DTATE <= dDataBase
		If IC5->IC5_DTATE < dDataBase
			lRet := .T.
		Else
			nHor1 := (Val(Left(IC5->IC5_FINAL,2))*60)+Val(Right(IC5->IC5_FINAL,2))
			If nHor1 <= nHor2
				lRet := .T.
			Endif
		Endif
	Endif
Endif

RestArea(aArea)

Return(lRet)

