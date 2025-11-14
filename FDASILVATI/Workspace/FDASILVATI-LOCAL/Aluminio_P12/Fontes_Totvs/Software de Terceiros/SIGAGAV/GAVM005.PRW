#INCLUDE "PROTHEUS.CH"
#INCLUDE "GAVM005.CH"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM005	³ Autor ³ Jose Lucas			³ Data ³ 14/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacoes multiplas(globais) de assuntos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GAVM005()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM005

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {	{ "FSB_STATUS == '1'", "BR_VERDE"  	 },;
					 	{ "FSB_STATUS == '2'", "BR_BRANCO" },;
					 	{ "FSB_STATUS == '3'", "BR_AMARELO" },;
					 	{ "FSB_STATUS == '4'", "BR_VERMELHO" },;
					 	{ "FSB_STATUS == '5'", "BR_CINZA" },;
					 	{ "FSB_STATUS == '6'", "BR_PRETO" } }

Private cFiltro	:= ""
Private bFiltro	:= { || FilBrowse( "FSB", @aIndFil, @cFiltro ) }
Private aIndFil	:= {} 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro 	:= STR0001				//"Alterações Global de Assuntos"  
PRIVATE cTitulo 	:= STR0001				//"Alterações Global de Assuntos" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := 	MenuDef()

Private aRecFSB	:= {}

Private aSize := MsAdvSize( .T. , SetMDIChild())  // Define e utilização de janela padrão Microsiga					 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos memos padrao do sistema.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
Private aMemosGAV 	:= {{"FSB_CODOBS","FSB_OBSERV","FTZ"}}
Private aMemosGGAV	:= {{"FTB_CODOBS","FTB_OBSERV","FTZ"}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! AmIIn(65)
	Return .F.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(,,,,"FSB",,,,,,aCores,,,,,.T.)

If !Empty(cFiltro)

	EndFilBrw("FSB",aIndFil)

EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM005Man ³ Autor ³ Jose Lucas            ³ Data ³08/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para alterações multiplas na tabela de assuntos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM005Man()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM005Man(cAlias,nReg,nOpc)

Local aButtons := {	{ 'RELATORIO' , { || U_GVMCodErr() },STR0008, STR0009 }} 		//"Códigos de Erro"###"Erros"

Do Case

	Case nOpc == 2
	
		AxVisual(cAlias,nReg,nOpc,,,,,aButtons)

	Case nOpc == 3
	
		GVM005Alt(cAlias,nReg,nOpc,,,,,,,,aButtons)
		
	Case nOpc == 4
	
		GVM005All(cAlias,nReg,nOpc,,,aButtons)

	Case nOpc == 5
	
		GVM005Fil(cAlias,nReg,nOpc,,,aButtons)
					
	Case nOpc == 6
	
		GVM005Leg()
			
EndCase

Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM005Alt ³ Autor ³ Jose Lucas       		³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alterar o registro baseados nos dados informados na        ³±±
±±³          ³ Enchoice. 											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM005Altl()           									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM005Alt(cAlias,nReg,nOpc)

Local oDlgAlt
Local oEncFSB
Local oBox
Local nOpca		:= 0
Local aCposMod	:= {}
Local nLoop		:= 0
Local nLoopAux	:= 0
Local xCodObs	

Local aCposEnc	:= {"FSB_CONTAT","FSB_NOMCON","FSB_TMKRES","FSB_NTKRES","FSB_LOCAL","FSB_DEPTO","FSB_AREAPR",;
							 "FSB_TMKIND","FSB_NTKIND","FSB_TMKREV","FSB_NTKREV","FSB_CLASER","FSB_LINGUA"}//"FSB_STATUS",

Local aCposAlt	:= {"FSB_CONTAT","FSB_TMKRES","FSB_LOCAL","FSB_DEPTO","FSB_AREAPR",;
						"FSB_TMKIND","FSB_TMKREV","FSB_CLASER","FSB_LINGUA"}//"FSB_STATUS",

Local aStatus		:= {dDataBase,"","",""} // Array com os dados para gravação do status
//Local cStatus := FSB->FSB_STATUS
Local cMemo			:= ""
Local aHeaderFTB	:= {}
Local aColsFTB		:= {}
Local aRecnosFTB	:= {} // array com os recnos do arquivo de controle de status
Local aStatusAtu	:= GavStatAss(FSB->FSB_CONTRA,FSB->FSB_CODIGO,dDataBase) // Array com o status atual (só para alt./excl.)
Local aTemp := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados das alteracoes de Status                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

If FSB->FSB_STATUS $ '5|6'
	MsgStop(STR0033) // "Não é permitido utilizar esta rotina para alterar assunto encerrado."
	Return Nil
EndIf

aHeaderFTB	:= aClone(ApBuildHeader("FTB",{"FTB_ASSUNT"}))
	
aTemp := GAVMACOLS( "FTB", aHeaderFTB, nOpc, "FTB_ASSUNT", xFilial("FTB") + FSB->FSB_CONTRA + FSB->FSB_CODIGO, ;
					{ || 	FTB->FTB_FILIAL == xFilial("FTB") .and. ;
							FTB->FTB_CONTRA == FSB->FSB_CONTRA .and. ;
						 	FTB->FTB_ASSUNT == FSB->FSB_CODIGO} )
						 
aColsFTB	:= aClone(aTemp[1])
aRecnosFTB	:= aClone(aTemp[2])

RegToMemory("FSB",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlgAlt TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
              
oEncFSB := Msmget():New( "FSB" , 1, nOpc, NIL, NIL, NIL, aCposEnc, NIL, aCposAlt,,,, oDlgAlt,,,.T.)

ACTIVATE MSDIALOG oDlgAlt ON INIT EnchoiceBar( oDlgAlt, { || If(GVM005TOk(nOpc,cStatus,aColsFTB,aStatus),;
	 													(nOpca := 1, oDlgAlt:End()), nOpca := 0) },;
														{ || oDlgAlt:End()   },  AlignObject( oDlgAlt, { oEncFSB:oBox }, , , {} ) )
														
If nOpca == 1 // Confirmou a alteração

	aEval(aCposAlt, { |_x| if(!empty(&("M->"+_x)),aAdd(aCposMod,_x),nil)}) // Carrega array com campos que foram preenchidos
	
	Begin Transaction
	
		FSB->(RecLock("FSB",.F.))
			
		For nLoopAux	:= 1 to Len(aCposMod)
								
			FSB->(FieldPut(FieldPos(aCposMod[nLoopAux]),&("M->"+aCposMod[nLoopAux])))
			
		Next nLoopAux

	 	FSB->(MsUnLock())
/*
   	If	M->FSB_STATUS != cStatus		// Alterou status, alimenta arquivo de controle de status
			                             
				FTB->(RecLock("FTB",.T.)) 
					
				FTB->FTB_FILIAL 	:= xFilial("FTB")
				FTB->FTB_CONTRA	:= FSB->FSB_CONTRA
				FTB->FTB_ASSUNT	:= FSB->FSB_CODIGO
				FTB->FTB_DTSTAT	:= aStatus[1]
				FTB->FTB_STANTE	:= cStatus
				FTB->FTB_STNOVO	:= M->FSB_STATUS
				FTB->FTB_CODENC	:= aStatus[2]
				FTB->FTB_REABRE	:= aStatus[4]

			  	MSMM( Nil ,TamSx3( aMemosGGAV[1][2])[1] ,,aStatus[3],1,,,"FTB",aMemosGGAV[1][1],aMemosGGAV[1][3])				
									
				FTB->(MsUnlock())	
				
		EndIf					 */
		
	End Transaction
	
endif

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM005All ³ Autor ³ Jose Lucas       		³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alterar todos os registros baseados nos dados informados na³±±
±±³          ³ Enchoice e também na expressão de filtro.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM005All()           									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM005All(cAlias,nReg,nOpc)

Local oEncFSB
Local oDlgAlt
Local oBox

Local lAlterou	:= .F.

Local aCposEnc	:= {"FSB_CONTAT","FSB_NOMCON","FSB_TMKRES","FSB_NTKRES","FSB_LOCAL","FSB_DEPTO","FSB_AREAPR",;
							 "FSB_TMKIND","FSB_NTKIND","FSB_TMKREV","FSB_NTKREV","FSB_CLASER","FSB_LINGUA"}//"FSB_STATUS",

Local aCposAlt	:= {"FSB_CONTAT","FSB_TMKRES","FSB_LOCAL","FSB_DEPTO","FSB_AREAPR",;
						"FSB_TMKIND","FSB_TMKREV","FSB_CLASER","FSB_LINGUA"}//"FSB_STATUS",

Local aStatus	:= {dDataBase,"","",""} // Array com os dados para gravação do status
Local nOpca		:= 0
Local nLoop		:= 0
Local nLoopAux	:= 0
Local nLenRec	:= Len(aRecFSB)
Local nLenFSB	:= If(Len(aCposAlt)>0,Len(aCposAlt),FSB->(FCount()))
Local cCampo	:= ""
Local cStatus   := ""
Local cMemo			:= ""
Local aHeaderFTB	:= {}
Local aColsFTB		:= {}
Local aRecnosFTB	:= {} // array com os recnos do arquivo de controle de status
Local aStatusAtu	:= GavStatAss(FSB->FSB_CONTRA,FSB->FSB_CODIGO,dDataBase) // Array com o status atual (só para alt./excl.)
Local aTemp 		:= {}
Local dUltStat 		:= CTOD("")
Local lCriaCont		:= SuperGetMV("MV_GAVNWCT",.F.,"2") == "1" // Variável que define se irá criar novo contato caso não exista
Local lGrava		:= .F. // Variável de controle de gravação do novo registro
Local nSemCont		:= 0 // Variável de controle de contatos não vinculados a clientes

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados das alteracoes de Status                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

aHeaderFTB	:= aClone(ApBuildHeader("FTB",{"FTB_ASSUNT"}))
	
aTemp := GAVMACOLS( "FTB", aHeaderFTB, nOpc, "FTB_ASSUNT", xFilial("FTB") + FSB->FSB_CONTRA + FSB->FSB_CODIGO, ;
					{ || 	FTB->FTB_FILIAL == xFilial("FTB") .and. ;
							FTB->FTB_CONTRA == FSB->FSB_CONTRA .and. ;
						 	FTB->FTB_ASSUNT == FSB->FSB_CODIGO})
						 
aColsFTB	:= aClone(aTemp[1])
aRecnosFTB	:= aClone(aTemp[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona em registro "fantasma" para inclusão       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

FSB->(DbGoto(0))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Variaveis de Memoria da Enchoice                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RegToMemory("FSB",.T.)

//M->FSB_STATUS := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlgAlt TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
              
oEncFSB := Msmget():New( "FSB" , 1, 3, NIL, NIL, NIL, aCposEnc, NIL, aCposAlt,,,, oDlgAlt,,,.T.)

AlignObject( oDlgAlt, { oEncFSB:oBox }, , , {} )

ACTIVATE MSDIALOG oDlgAlt ON INIT EnchoiceBar( oDlgAlt, { || If(GVM005TOk(nOpc,cStatus,aColsFTB,aStatus),;
	 													(nOpca := 1, oDlgAlt:End()), nOpca := 0) },;
														{ || oDlgAlt:End()   },  AlignObject( oDlgAlt, { oEncFSB:oBox }, , , {} ) )
														
If nOpca == 1

	AC8->( dbSetOrder(1) )

	FSB->(DbGoTop())
	
	While !FSB->(Eof())
	
		If FSB->FSB_STATUS $ '5|6'
			FSB->(DbSkip())
			Loop
		EndIf

		lAlterou	:= .F.
//		cStatus := FSB->FSB_STATUS
		
		lGrava := .T.
		
		If ValType(M->FSB_CONTAT) != "U" .and. !Empty(M->FSB_CONTAT)
		
			If !AC8->(DbSeek(xFilial("AC8")+M->FSB_CONTAT+"SA1"+xFilial("SA1")+FSB->FSB_CODCLI+FSB->FSB_LOJA))
			
				If lCriaCont
				
					AC8->(RecLock("AC8",.T.))
					
					AC8->AC8_FILIAL := xFilial("AC8")
					AC8->AC8_CODCON := M->FSB_CONTAT
					AC8->AC8_ENTIDA := "SA1"
					AC8->AC8_FILENT := xFilial("SA1")
					AC8->AC8_CODENT := FSB->FSB_CODCLI+FSB->FSB_LOJA
					
					AC8->(MsUnlock())
				
				Else
				
					nSemCont++
					lGrava := .F.
					
				EndIf
				
			EndIf
			
		EndIf

		If lGrava

			FSB->(RecLock("FSB",.F.))
			
			For nLoopAux := 1 to nLenFSB                                                
			
				cCampo := aCposAlt[nLoopAux]	
			
				If ValType(&("M->"+cCampo)) != "U"
				
					If !Empty(&("M->"+cCampo))
	
						FSB->(FieldPut(FieldPos(aCposAlt[nLoopAux]),&("M->"+aCposAlt[nLoopAux])))
						lAlterou	:= .T.
						
					EndIf
				
				EndIf
			
	    	Next nLoopAux
	
			FSB->(MsUnLock())
	/*
			If lAlterou 	
			
		    	If !Empty(M->FSB_STATUS) .and. cStatus != M->FSB_STATUS 	// Alterou status, alimenta arquivo de controle de status
	        
					If FSB->FSB_DTABER <= aStatus[1]	 // Data de encerramento maior que abertura e data do último status
					    
						dUltStat := GAVMPegStat(FSB->FSB_CODIGO)
						
						If aStatus[1] >= dUltStat  	// Data de encerramento maior que data do último status
				                             
							FTB->(RecLock("FTB",.T.))                  
						
							FTB->FTB_FILIAL := xFilial("FTB")
							FTB->FTB_CONTRA	:= FSB->FSB_CONTRA
							FTB->FTB_ASSUNT	:= FSB->FSB_CODIGO
							FTB->FTB_DTSTAT	:= aStatus[1]
							FTB->FTB_STANTE	:= cStatus
							FTB->FTB_STNOVO	:= M->FSB_STATUS
							FTB->FTB_CODENC	:= aStatus[2]
							FTB->FTB_REABRE	:= aStatus[4]
	
							MSMM( Nil ,TamSx3( aMemosGGAV[1][2])[1] ,,aStatus[3],1,,,"FTB",aMemosGGAV[1][1],aMemosGGAV[1][3])				
										
							FTB->(MsUnlock())
							
						EndIf	
	
					EndIf	

				EndIf		

			EndIf	
			*/
		EndIf

	   FSB->(DbSkip())
   	
 	EndDo

EndIf

If nSemCont > 0

	MsgAlert(STR0031 + ; // "Atenção. Não foram alterado(s) "
				AllTrim(Str(nSemCont)) + ;
				STR0032) // " registro(s), pois não possuíam vínculos entre cliente e contato."
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM005Fil  | Autor ³ Jose Lucas  		³ Data ³08/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtro de registros                                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM005Fil()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM005                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM005Fil(cAlias,nReg,nOpc)

cFiltro := BuildExpr('FSB',NIL,cFiltro,.F.)

If !Empty(cFiltro)

	Eval(bFiltro)
	
Else

	EndFilBrw("FSB",aIndFil)
	
EndIf	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM005Leg  | Autor ³ Jose Lucas  		³ Data ³08/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ registros de importação de apontamentos.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM005Leg()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM005                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM005Leg()

Local aLegenda := { 		{"BR_VERDE", 		STR0010	},; 	//"Aberto para todos apontamentos."
							{"BR_BRANCO", 		STR0011	},; 	//"Aberto para apontam. de horas."
							{"BR_AMARELO",  	STR0012	},; 	//"Aberto para apontam. de despesas."
							{"BR_VERMELHO",		STR0013	},; 	//"Fechado todos apontam. Só fatura."
							{"BR_CINZA",		STR0014	},; 	//"Encerrado (faturas e apontam.)"
							{"BR_PRETO", 		STR0015	} } 	//"Transferido (encerrado)"

BrwLegenda( STR0016, STR0007, aLegenda )	 //"Status de Assuntos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM005TOk  | Autor ³ Alexandre B. Silva  ³ Data ³08/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação geral do assunto                                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM005TOk(nOpc,cStatus,aColsFTB,aStatus)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM005                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM005TOk(nOpc,cStatus,aColsFTB,aStatus)

Local lRet		:= .T.             

Local oDlgEnc
Local dDtEnc	:= aStatus[1]
Local cCodEnc	:= Space(TamSX3("FSM_CODIGO")[1])
Local cDescEnc	:= Space(TamSX3("FSM_DESCRI")[1])
Local oDescEnc		
Local nOpcx		:= 0
Local cObs		:= ""

If ( M->FSB_STATUS != cStatus .and. M->FSB_STATUS == "5") .or. (nOpc ==4 .and. M->FSB_STATUS == "5")	 // Encerrou o assunto

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog.                                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgEnc TITLE STR0022 From 100, 100 TO 350, 500 of oMainWnd PIXEL // "Encerramento de Assunto"
	
	@ 23,10 Say STR0023 OF oDlgEnc PIXEL // "Data :"
	If nOpc = 3
		@ 20,30 MsGet dDtEnc PICTURE "@D" VALID GVA008VDtE(dDtEnc,aColsFTB) OF oDlgEnc PIXEL
	Else
		@ 20,30 MsGet dDtEnc PICTURE "@D" VALID GVM005VDtE(dDtEnc) OF oDlgEnc PIXEL
	EndIf	
	@ 43,10 Say STR0024 OF oDlgEnc PIXEL // "Código :"
	@ 40,30 MsGet cCodEnc PICTURE "@!" F3 "FSM" ;
				ON CHANGE (cDescEnc := Posicione("FSM",1,xFilial("FSM")+cCodEnc,"FSM_DESCRI"),oDescEnc:Refresh());
				Valid ExistCpo("FSM",cCodEnc) OF oDlgEnc PIXEL
				
	@ 43,60 Say oDescEnc VAR cDescEnc OF oDlgEnc PIXEL             
	
	@ 060,10 SAY STR0025 Of oDlgEnc PIXEL //"Observações :"
	@ 070,10 Get cObs Of oDlgEnc MEMO HSCROLL SIZE 180,050 PIXEL
	
	ACTIVATE MSDIALOG oDlgEnc ON INIT EnchoiceBar(oDlgEnc,{ || if(GVM005VEnc(cCodEnc,cObs), ;
																						(nOpcx := 1, oDlgEnc:End()), ;
																							nOpcx := 0) },;
																			{ || oDlgEnc:End() },)	CENTERED
																	
	If lRet := nOpcx == 1 // Confirmou a data
	   
	   aStatus[1]	:= dDtEnc 		// Atualiza a data de encerramento com a data informada
	   aStatus[2]	:= cCodEnc 	// Atualiza codigo de encerramento
	   aStatus[3]	:= cObs			// Atualiza observações
	   aStatus[4]	:= Posicione("FSM",1,xFilial("FSM")+cCodEnc,"FSM_REABRE")
	   	
	EndIf

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM005VEnc | Autor ³ Alexandre B. Silva  ³ Data ³10/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação dos dados de encerramento do contrato            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM005VEnc(cCodEnc,cObs)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVM005TOk                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM005VEnc(cCodEnc,cObs)

Local lRet		:= .T.
Local aAreaFSM	:= BMKArea("FSM")
Local cMensagem	:= ""

FSM->(DbOrderNickName("FSM_CODIGO"))
If FSM->(DbSeek(xFilial("FSM")+cCodEnc))

	If FSM->FSM_OBSERV == "1" .and. Empty(cObs)// Observação obrigatória
	
		cMensagem	:= STR0026 // "Para este Código de Encerramento é necessário preencher o campo Observações"
		
	EndIf
	
Else              

	cMensagem	:= STR0027 // "Código de Encerramento não cadastrado."
	
EndIf

If !Empty(cMensagem)

	MsgStop(cMensagem)
	lRet	:= .F.
	
EndIf                        

BMKArea(aAreaFSM)

Return lRet
                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM005VDtE | Autor ³ Jose Lucas  ³ Data ³ 13/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação da data informada como encerramento              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM005VDtE(dDtEnc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVM005TOk (valid do get de data de encerramento)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM005VDtE(dDtEnc)

Local lRet		:= .T.
Local cMensagem	:= ""

If Empty(dDtEnc) // Não é permitida data vazia
		
	cMensagem := STR0028 // "Informe a Data de Encerramento."                                        

EndIf
		
If !Empty(cMensagem) // Houve erros
	   
  	MsgStop(cMensagem)
  	lRet	:= .F.
		   	
EndIf
Return lRet           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVMPegStat| Autor ³ Jose Lucas  		³ Data ³13/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pegar data da ultima alteração de status em FTB            ³±±
±±³          ³ com base no codigo do assunto                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVMPegStat(cAssunto)        		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVM005All	          								      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVMPegStat(cAssunto)

Local aArea 	:= GetArea()
Local cQuery 	:= ""
Local dUltdata  := CTOD("")
Local cAliasFTB := ""

cAliasFTB := "QRYFTB"
		
cQuery := "SELECT FTB_DTSTAT "
cQuery += "FROM "+RetSqlName("FTB")+" FTB "
cQuery += "WHERE FTB_FILIAL='"+xFilial("FTB")+"' AND "
cQuery += "FTB_ASSUNT = '" + cAssunto + "' "
cQuery += " AND D_E_L_E_T_=' ' "
cQuery += "ORDER BY FTB_DTSTAT DESC"

cQuery := ChangeQuery(cQuery)
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFTB)

TCSetField(cAliasFTB, "FTB_DTSTAT", "D")
                   
(cAliasFTB)->( dbGoTop() )	                                          

If !(cAliasFTB)->( Eof() )

	dUltData := (cAliasFTB)->FTB_DTSTAT 

EndIf

(cAliasFTB)->(DbCloseArea())

RestArea(aArea)

Return dUltData 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Cleiton A Souza     º Data ³ 31/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para que seja possível                    º±±
±±º          ³ identificar o menu funcional                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM005                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Static Function MenuDef()

 Local aRotina := { 	{ STR0002, 		"AxPesqui",    	0,	1,},;//"Pesquisar"
							{ STR0003,		"GVM005Man",    0,	2,},;//"Visualizar"
							{ STR0004, 		"GVM005Man",   	0,	4,},;//"Alterar"
							{ STR0005,	 	"GVM005Man",   	0,	8,},;//"Alt.&Global"
							{ STR0006,		"GVM005Man",	0,	8,},;//"Filtro"										
							{ STR0007, 		"GVM005Man",  	0,	8,} }//"Legenda"
	
Return aRotina						
