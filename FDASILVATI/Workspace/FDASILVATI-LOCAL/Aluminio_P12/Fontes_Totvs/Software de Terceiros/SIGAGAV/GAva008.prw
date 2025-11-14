#INCLUDE "GAVA008.CH"
#INCLUDE "PROTHEUS.CH"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

#DEFINE _OPVISUAL 	nOpc == 2 //Visualização
#DEFINE _OPINCLUI 	nOpc == 3 //Inclusão
#DEFINE _OPALTERA 	nOpc == 4 //Alteração
#DEFINE _OPDELETA 	nOpc == 5 //Exclusão
#DEFINE _OPCOPIA	nOpc == 6 //Cópia
#DEFINE _OPSTATUS	nOpc == 7 //Manutencao de Status

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVA008  ³ Autor ³ Ricardo Camargo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de Assuntos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GAVA008()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVA008(aRotAuto, nOpcAuto,aCabEAuto,aItemEAuto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {	{ "FSB_STATUS == '1'", "BR_VERDE_OCEAN"  	 },;
					 	{ "FSB_STATUS == '2'", "BR_BRANCO_OCEAN" },;
					 	{ "FSB_STATUS == '3'", "BR_AMARELO_OCEAN" },;
					 	{ "FSB_STATUS == '4'", "BR_VERMELHO_OCEAN" },;
					 	{ "FSB_STATUS == '5'", "BR_CINZA_OCEAN" },;
					 	{ "FSB_STATUS == '6'", "BR_PRETO_OCEAN" } }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define rotinas a serem executadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := MenuDef()	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos memos padrao do sistema.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
Private aMemosGAV 	:= {{"FSB_CODOBS","FSB_OBSERV","FTZ"}}
Private aMemosGGAV	:= {{"FTB_CODOBS","FTB_OBSERV","FTZ"}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := STR0001  //"Atualização de Assuntos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lógico para definição de chamada de rotina automática        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lG008Auto := ( aRotAuto <> NIL )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T., SetMDIChild() )  // Define e utilização de janela padrão Microsiga

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! AmIIn(65)
	Return .F.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lG008Auto
	DEFAULT nOpcAuto := 3
	If nOpcAuto == 4 
		If !GVA008VLEA(aRotAuto, nOpcAuto,aCabEAuto,aItemEAuto) //Faz Validacoes preliminares a do execauto
			Return Nil	
		Endif                                                 		
	Endif
	_SetOwnerPrvt("aCabEAuto",aClone(aCabEAuto))
	_SetOwnerPrvt("aItemEAuto",aClone(aItemEAuto))
	_SetOwnerPrvt("aRotAuto",aClone(aRotAuto))		
	If nOpcAuto==4 //RECUPERADO: ESTA NO RPO DEMAREST
		MBrowseAuto(nOpcAuto, aRotAuto , "FSB")
    Else //RECUPERADO: ESTA NO RPO DEMAREST
		MsRotAuto(nOpcAuto, aRotAuto , "FSB") //RECUPERADO: ESTA NO RPO DEMAREST
	EndIf
Else
	
	mbrowse(,,,,"FSB",,,,,,aCores)
	
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA008Man ³ Autor ³ Ricardo Camargo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para exclusao de Assuntos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA008Man()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA008Man(cAlias,nReg,nOpc)

Local aVldExc	:= {}
Local lRet		:= .T.

Local nOpca    	:= 0
Local nSaveSx8 	:= GetSx8Len()
Local aArea		:= BMKArea()

Local cStatus	:= if(_OPALTERA, FSB->FSB_STATUS, " ") // Para verificar alteração de status
//Local aStatus	:= {dDataBase,"","",""} // Array com os dados para gravação do status

Local oDlg
Local oFolder
Local oEncFSB
Local oCpoEnc	:= {}
Local nLoop		:= 0
Local cMemo		:= ""
Local aHeaderFTB := {}
Local aRecnosFTB := {} // array com os recnos do arquivo de controle de status
Local aStatusAtu := GavStatAss(FSB->FSB_CONTRA,FSB->FSB_CODIGO,dDataBase) // Array com o status atual (só para alt./excl.)
Local bGrava	 := { || .T. } // Bloco para gravação 

Local aButtons	:= {}
Local lNovoStat	:= .T.

// Tipo da GetDados de Status
Local nTipoGD	:= If(_OPSTATUS,GD_DELETE + GD_UPDATE,0)
Local nLinFTB	:= 0

// Variaveis para ponto de entrada de botoes da enchoicebar
Local lGVA008BT	:= ExistBlock('GVA008BT')
Local aBotoesPE	:= {}
Local lBlkAntesGrv := ExistBlock('GVA008AGr')
Private aTela[0][0]
Private aGets[0]										

// acols original e objeto da newgetdados devem ser private por causa da chamda do cfieldok
Private aColsFTB := {}
Private oListFTB   

Private lDelOk  := .T. // Private utilizada para controle de validacao de exclusao na modificacao de status
Private aStatus := {dDataBase,"","",""} // Array com os dados para gravação do status
	                                          
Do Case                   

	Case _OPVISUAL
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o conteúdo dos campos em variáveis para Enchoice FSB ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		RegToMemory( "FSB" )	

	Case _OPINCLUI
	
		if lG008Auto
	        
	        If AllTrim(FunName())=='GAVM007' // Rotina de Importacao de Cadastros (Obs. Nao Retirar AxIncluiAuto)
	        
				AxIncluiAuto( cAlias , "GVA008VCli()" ) // RECUPERADO: ESTA NO RPO DA DEMAREST
		   		lRet := .F. //RECUPERADO: ESTA NO RPO DA DEMAREST
		   	
		   	Else 	   		   
	 			RegToMemory("FSB")
				If lG008Auto
					EnchAuto ( "FSB" , aRotAuto ,{||GVA008VCli()}, nOPC )
				Endif
			
			EndIf
			
		Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o conteúdo dos campos em variáveis para Enchoice FSB ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
			RegToMemory( "FSB",.T.,,.T. )		
		Endif

	Case _OPALTERA
	
		If aStatusAtu[1] == "5" .and. aStatusAtu[2] == "2" // Encerrado e não pode reabrir
			If !lG008Auto
				MsgAlert(STR0028+STR0009) //"Este assunto está encerrado."###". Não é permitida nenhuma alteração no mesmo."
			Else
				AutoGRLog(STR0053+Dtoc(MsDate())+' '+Time() ) // "Tabela FSB -  "
				AutoGRLog(STR0054+ FSB->FSB_CODIGO)  // "Campo FSB_CODIGO: "
				AutoGRLog(STR0028+STR0009) //"Este assunto está encerrado."###". Não é permitida nenhuma alteração no mesmo."
			Endif

			lRet := .F.

		ElseIf aStatusAtu[1] == '6' //!Empty(FSB->FSB_TRANSF) .And. (Subs(FSB->FSB_TRANSF,1,1) == "1")   //Primeira posição == "1" define que o assunto foi transferido.

			If !lG008Auto
				MsgAlert(STR0008+Right(FSB->FSB_TRANSF,11)+STR0009) //"Esse assunto foi transferido para o assunto "###". Não é permitida nenhuma alteração no mesmo."
			Else
				AutoGRLog(STR0053+Dtoc(MsDate())+' '+Time() )	// "Tabela FSB -  "
				AutoGRLog(STR0054+ FSB->FSB_CODIGO)  	// "Campo FSB_CODIGO: "
				AutoGRLog(STR0008+Right(FSB->FSB_TRANSF,11)+STR0009)//"Esse assunto foi transferido para o assunto "###". Não é permitida nenhuma alteração no mesmo."
			Endif
                                                  
			lRet := .F.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o conteúdo dos campos em variáveis para Enchoice FSB ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		RegToMemory( "FSB" )
		If lG008Auto
			EnchAuto ( "FSB" , aRotAuto , {||.t.} , nOPC )
		Endif
	Case _OPDELETA

		AAdd(aVldExc,{"FSL", 3 , xFilial("FSL")+FSB->FSB_CODIGO}) 
		AAdd(aVldExc,{"FSI", 3 , xFilial("FSI")+FSB->FSB_CODIGO}) 
		AAdd(aVldExc,{"FSR", 4 , xFilial("FSR")+FSB->FSB_CODIGO}) 
		
		If GavPesqChav(aVldExc, lG008Auto)
		
			lRet := .F.
			
		ElseIf aStatusAtu[1] == "5" .and. aStatusAtu[2] == "2" // Encerrado e não pode reabrir

			MsgAlert(STR0028+STR0009) //"Este assunto está encerrado."###". Não é permitida nenhuma alteração no mesmo."

			lRet := .F.

		ElseIf aStatusAtu[1] == '6'//!Empty(FSB->FSB_TRANSF) .And. (Subs(FSB->FSB_TRANSF,1,1) == "1")   //Primeira posição == "1" define que o assunto foi transferido

			MsgAlert(STR0008+Right(FSB->FSB_TRANSF,11)+STR0009) //"Esse assunto foi transferido para o assunto "###". Não é permitida nenhuma alteração no mesmo."
			
			lRet := .F.

		ElseIf lG008Auto

			AxDeleta(cAlias,nReg,nOpc,,,,,aRotAuto)
			
			lRet := .F.
				
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o conteúdo dos campos em variáveis para Enchoice FSB ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		RegToMemory( "FSB" )

	Case _OPCOPIA

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos que serão eliminados da cópia        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCpoVar  := { "FSB_CONTRA", "FSB_CODIGO", "FSB_DESCRI", "FSB_CODCLI", "FSB_LOJA", ;
					   	"FSB_DTABER", "FSB_JUNCAO", "FSB_DESJUN", "FSB_TRANSF", "FSB_CONTAT" }
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Rotina para geracao de variaveis de memoria.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GAVMemory(cAlias, aCpoVar, "MV_GAVA008")
		M->FSB_NOMCON := "" // Elimina descrição do contato
		
		INCLUI := .T.
		ALTERA := .F.
		
		nOpc := 3
		
	Case _OPSTATUS

		If aStatusAtu[1] == "6" //.And. !Empty(FSB->FSB_TRANSF) .And. (Subs(FSB->FSB_TRANSF,1,1) == "1")   //Primeira posição == "1" define que o assunto foi transferido

			MsgAlert(STR0008+Right(FSB->FSB_TRANSF,11)+STR0009) //"Esse assunto foi transferido para o assunto "###". Não é permitida nenhuma alteração no mesmo."
			
			lRet := .F.

		EndIf
		
		RegToMemory( "FSB" )

		INCLUI := .F.
		ALTERA := .T.

EndCase                                                              

If lRet

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona botão para visualizacao de controle de etapas       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType(&("M->FSB_CODETA")) != "U" .and. !_OPDELETA .and. !_OPCOPIA
	
		aAdd(aButtons, { 'relacionamento_direita', { || GavEtapas("4",M->FSB_CODIGO,nOpc,; 
								STR0039,"M->FSB_CODETA",; // "Etapas do Assunto"
				  				If(ValType(&("M->FSB_DSCETA")) != "U","M->FSB_DSCETA",Nil)) },;
								STR0040,STR0041 } ) // "Controle de Etapas"###"Etapas"
	
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis para campos Memos Virtuais		             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lG008Auto 
		If Type("aMemosGAV")=="A"
			For nLoop := 1 to Len( aMemosGAV )
				cMemo := aMemosGAV[nLoop][2]
				If ExistIni(cMemo)
					&cMemo := InitPad(SX3->X3_RELACAO)
				Else
					&cMemo := ""
				EndIf
			Next nX
		EndIf
	Endif		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos que devem ser mostrados na Enchoice. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCpoEnch := GAVMAHEAD( "FSB", NIL, .T. )[3]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dados das alteracoes de Status                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

	FillGetDados( nOpc, 'FTB', 1, xFilial('FTB')+M->FSB_CONTRA+M->FSB_CODIGO, ;
						{ || FTB->FTB_FILIAL + FTB->FTB_CONTRA + FTB->FTB_ASSUNT },;
						 Nil, {'FTB_ASSUNT'}, Nil, Nil, Nil, Nil, nOpc==3,aHeaderFTB,aColsFTB )


	If !Empty(aColsFTB[1][1])
	
		aEval(aColsFTB, { | _aCol | aAdd(aRecnosFTB,_aCol[Len(_aCol)-1]) } )

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog.                                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lG008Auto
		DEFINE MSDIALOG oDlg TITLE cCadastro From _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
	
		oEncFSB := MsMGet():New("FSB", nReg, If(_OPSTATUS,2,nOpc),,,, aCpoEnch,,,,,,,,, .T.)  
	
		oFolder := TFolder():New(,,{STR0018},{"HEADER"},oDlg,,,, .T., .F.,1,316,)
	Endif	
	
	If Len(aRecnosFTB) == 0
	
		For nLoop := 1 To Len(aHeaderFTB)
	
			If AllTrim(aHeaderFTB[nLoop][2]) == 'FTB_ALI_WT'
			
				aAdd(aColsFTB[Len(aColsFTB)],'FTB')
				
			ElseIf AllTrim(aHeaderFTB[nLoop][2]) == 'FTB_REC_WT'
			
				aAdd(aColsFTB[Len(aColsFTB)],FTB->(Recno()))
				
			Else
		
				aAdd(aColsFTB[Len(aColsFTB)],FTB->(FieldGet(FieldPos(aHeaderFTB[nLoop][2]))))
			
			EndIf
			
		Next nLoop
				
			aAdd( aColsFTB[ 1 ], .F.)

   	EndIf
   
	If !lG008Auto
		oListFTB := MsNewGetDados():New(1,2,3,200,nTipoGD,,,"",,,9999,,,,oFolder:aDialogs[1],aHeaderFTB,aColsFTB)
	Else
		oListFTB := ClsSimNwGet():New(aHeaderFTB,aColsFTB) //Instancia uma Simulacao da GetDados	
	Endif
	oListFTB:oBrowse:nAt	:= Len(aColsFTB)	
	// Apenas modificacao de status permite deletar linhas
	If _OPSTATUS .And. !lG008Auto
		nLinFTB := Len(aRecnosFTB)
		oListFTB:BDelOk := { || GVA08DELOK(oListFTB,@nLinFTB,aColsFTB) }
		oListFTB:cFieldOk := "GVA008FOK()"
	EndIf
	If !lG008Auto		
		AlignObject(oDlg,{oEncFSB:oBox,oFolder },1,1,{180,150})
		AlignObject(oFolder,{oListFTB:oBrowse},1,1,{100,10})
	
		// Ponto de entrada para abuttons
		If (_OPVISUAL .Or. _OPALTERA) .And. lGVA008BT .And. ValType(aBotoesPE := ExecBlock('GVA008BT',.F.,.F.)) == 'A'
		
			aEval(aBotoesPE, { | _aBt | aAdd(aButtons,aClone(_aBt)) } )
			
		EndIf
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{ || If(GVA008TOk(nOpc,cStatus,aColsFTB,aHeaderFTB,aStatus), ;
																						(nOpca := 1, oDlg:End()), ;
																						nOpca := 0) },;
																		{ || oDlg:End() },,aButtons)
	Else//Automatica
		If !lMSErroAuto .And. GVA008TOk(nOpc,cStatus,aColsFTB,aHeaderFTB,aStatus,aRotAuto,lG008Auto)
			nOpca := 1
			If aCabEAuto <> Nil		   
			   GavEtapas("4",M->FSB_CODIGO,nOpc,; 
								STR0039,"M->FSB_CODETA",; // "Etapas do Assunto"
								If(ValType(&("M->FSB_DSCETA")) != "U","M->FSB_DSCETA",Nil),aCabEAuto,aItemEAuto)
				If lMSErroAuto 
					nOpca := 0			
				Endif
			Endif			
		Else
			nOpca := 0
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Confirmou a Gravação                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpca == 1 .and. ! _OPVISUAL
	
		Begin Transaction

			If _OPALTERA .and. M->FSB_STATUS != cStatus // Alterou status, alimenta arquivo de controle de status
			                             
				If Len(aRecnosFTB) > 0
				
					FTB->(DbGoTo(aRecnosFTB[Len(aRecnosFTB)]))
					lNovoStat := FTB->FTB_DTSTAT != dDataBase
					
				EndIf

				FTB->(RecLock("FTB",lNovoStat))

				// Se for na mesma data e voltar ao status inicial, apaga a movimentacao
				If !lNovoStat .And. FTB->FTB_STANTE == M->FSB_STATUS 

					FTB->(DbDelete())

				Else // Atualiza status

					FTB->FTB_FILIAL := xFilial("FTB")
					FTB->FTB_CONTRA	:= FSB->FSB_CONTRA
					FTB->FTB_ASSUNT	:= FSB->FSB_CODIGO
					FTB->FTB_DTSTAT	:= aStatus[1]
					FTB->FTB_STANTE	:= If(lNovoStat,cStatus,FTB->FTB_STANTE) // Se for na mesma data, mantem o status original
					FTB->FTB_STNOVO	:= M->FSB_STATUS
					FTB->FTB_CODENC	:= aStatus[2]
					FTB->FTB_REABRE	:= aStatus[4]
	
					MSMM( Nil ,TamSx3( aMemosGGAV[1][2])[1] ,,aStatus[3],1,,,"FTB",aMemosGGAV[1][1],aMemosGGAV[1][3])				
					
				EndIf
									
				FTB->(MsUnlock())
				
			ElseIf _OPSTATUS // Modificou Status
			
				cStatus		:= ""
				
				For nLoop := Len(aRecnosFTB) To 1 Step -1
				
					FTB->(DbGoTo(aRecnosFTB[nLoop]))
					FTB->(RecLock("FTB",.F.))

					If aTail(aColsFTB[nLoop]) // Linha deletada

						cStatus := aColsFTB[nLoop][GDFieldPos("FTB_STANTE",aHeaderFTB)]
						MSMM( FTB->FTB_CODOBS,,,,2,,,,,"FTZ" ) // Apaga memo 
						FTB->(DbDelete())
						
					Else
					
						FTB->FTB_DTSTAT := aColsFTB[nLoop][GDFieldPos("FTB_DTSTAT",aHeaderFTB)]
					
					EndIf

					FTB->(MsUnlock())

				Next nLoop
				
				If !Empty(cStatus) // Limpou o status
				
					M->FSB_STATUS := cStatus
					
				EndIf
				

			ElseIf _OPDELETA // Excluiu o assunto
			
				GavEtapas("4",FSB->FSB_CODIGO,nOpc)
				aEval(aRecnosFTB, { | _nRec | ; // Varre array de controle de alterações de status
											FTB->(DbGoTo(_nRec)), ; // Posiciona registro
											FTB->(RecLock("FTB",.F.)), ; // Bloqueia para uso
											MSMM( FTB->FTB_CODOBS,,,,2,,,,,"FTZ" ), ; // Apaga memo 
											FTB->(DbDelete()), ; // Exclui
											FTB->(MsUnlock()) } )// Libera bloqueio
					
			EndIf
			
			If _OPALTERA
			
				bGrava := { || FSB->FSB_DTMOD := dDataBase }
				
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava tabelas                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lBlkAntesGrv
				ExecBlock('GVA008AGr',.F.,.F.,{FSB->FSB_CODIGO,nOPc})
			Endif		
			GavGrvEnc( "FSB", nOpc, bGrava )
			While GetSX8Len() > nSaveSx8
				ConfirmSX8()
			EndDo	

		End Transaction
	
	Else
	
		While GetSX8Len() > nSaveSx8
			RollBackSx8()
		EndDo
		
	EndIf

	If nOpca!=1 .and. _OPINCLUI // Cancelou inclusao
	
		GavEtapas("4",M->FSB_CODIGO,5) // Chama a função de etapas com opção de exclusão
		
	EndIf

EndIf  // lRet    

BMKArea(aArea)
				
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA008FOk  | Autor ³ Alexandre B. Silva  ³ Data ³23/02/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação de alteracao de campos de status                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA008FOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
As variaveis oListFTB e aColsFTB sao privates da rotina principal de manutencao
*/
Function GVA008FOk

Local lRet		:= .T.
Local nLinAtu	:= oListFTB:oBrowse:nAt
Local cCampo	:= ReadVar()
Local cMensagem := ""
Local nPosStat	:= GDFieldPos("FTB_DTSTAT",oListFTB:aHeader)

If cCampo == "M->FTB_DTSTAT"

	Do Case

		Case nLinAtu > 1 .And. &cCampo <= oListFTB:aCols[nLinAtu-1][nPosStat] // Alterando datas com alteracoes anteriores
			
			cMensagem := STR0047 // "A Data de Encerramento deve ser posterior à última alteração de Status."
	
		Case nLinAtu == 1 .And. &cCampo <= M->FSB_DTABER

			cMensagem := STR0046 // "A data de alteração deve ser posterior à data de abertura"
			
		Case nLinAtu < Len(oListFTB:aCols) .And. !aTail(oListFTB:aCols[nLinAtu+1]) .And. &cCampo >= oListFTB:aCols[nLinAtu+1][nPosStat]
		
			cMensagem := STR0049 // "A data de alteracao deve ser inferior à próxma alteração de Status."

	EndCase

EndIf

If !(lRet := Empty(cMensagem))

	MsgStop(cMensagem)
	
Else

	aColsFTB[nLinAtu][nPosStat] := &cCampo
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA08DelOk | Autor ³ Alexandre B. Silva  ³ Data ³23/02/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação de delecao de linha de status                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA08DelOk(oGet,nLinFTB,aColsFTB)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
A variavel lDelOk e private da rotina principal de manutencao
*/
Static Function GVA08DelOk(oGet,nLinFTB,aColsFTB)

Local lRet		:= .T.
Local nLinAtu	:= oGet:oBrowse:nAt
Local nPosStat	:= GDFieldPos("FTB_DTSTAT",oGet:aHeader)
Local cMensagem := ""

If lRet := lDelOk // Verifica se e primeira passagem

	If aTail(oGet:aCols[nLinAtu]) // Linha ja deletada
	
		If nLinAtu == nLinFTB+1
		
			If nLinAtu > 1 .And. ;// Verifica se nao e a primeira linha
				oGet:aCols[nLinAtu-1][nPosStat] >= oGet:aCols[nLinAtu][nPosStat] // Verifica a data do status anterior
					
				cMensagem := STR0052 // "Não é possível reverter a exclusão, pois a data do Status é menor que a modificação anterior."
					
			Else

				nLinFTB++
				aColsFTB[nLinAtu][Len(aColsFTB[nLinAtu])] := .F. // Limpa flag de exclusao no acols original
					
			EndIf
			
		Else
		
			cMensagem := STR0050 	// "É necessário reverter as exclusões por ordem crescente de data."
		
		EndIf
	
	ElseIf nLinAtu == nLinFTB
	
		nLinFTB--
		aColsFTB[nLinAtu][Len(aColsFTB[nLinAtu])] := .T. // Ativa flag de exclusao no acols original
		
	Else
	
		cMensagem := STR0051 	//"Só é permitido excluir a última alteração de status ativa."
		
	EndIf
	
EndIf

// Inverte controle de validacao
lDelOk := !lDelOk

If !(lRet := Empty(cMensagem))

	MsgStop(cMensagem)
	
EndIf

oGet:oBrowse:SetFocus()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA008TOk  | Autor ³ Alexandre B. Silva  ³ Data ³08/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação geral do assunto                                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA008TOk(nOpc,cStatus,aColsFTB,aHeaderFTB,aStatus)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA008TOk(nOpc,cStatus,aColsFTB,aHeaderFTB,aStatus,aRotAuto,lG008Auto)

Local lRet		:= .T.             

Local oDlgEnc
Local dDtEnc	:= aStatus[1]
Local cCodEnc	:= Space(TamSX3("FSM_CODIGO")[1])
Local cDescEnc	:= Space(TamSX3("FSM_DESCRI")[1])
Local oDescEnc		
Local nOpcx		:= 0
Local cObs		:= ""
Local aArea		:= BMKArea("FSC")

Local lGVA008Ok	:= ExistBlock("GVA008Ok") // Verifica ponto de entrada de validação
Local lRetPE	:= .T. // Variável auxiliar para verificação do retorno do P.E.

Local bAtuDesc	:= { || cDescEnc := Posicione("FSM",1,xFilial("FSM")+cCodEnc,"FSM_DESCRI"),oDescEnc:Refresh() }

Local nPosAuto
Default lG008Auto := .F.
If _OPALTERA .or. _OPINCLUI

	lRet	:= Obrigatorio(aGets,aTela)
	
EndIf

If lRet .and. _OPINCLUI
	lRet := !GAVTEMCHAV("FSB",M->FSB_CODIGO,"FSB_CODIGO",!lG008Auto,.F.)

EndIf

If lRet .and. _OPALTERA .and. M->FSB_STATUS != cStatus 

	If cStatus == "5" // Assunto estava encerrado, verifica status do contrato para permitir reabertura
	
		FSC->(DbOrderNickName("FSC_CODIGO"))
		FSC->(DbSeek(xFilial("FSC")+M->FSB_CONTRA))
		If FSC->FSC_STATUS == "4" // Encerrado
			If lG008Auto
				AutoGRLog(STR0055+Dtoc(MsDate())+' '+Time() )		   
				AutoGRLog(STR0056 + M->FSB_CONTRA)
				AutoGRLog(STR0038)		
		Else		
				MsgStop(STR0038) // "Não é possível reabrir o assunto pois o contrato ao qual pertence está encerrado."
		Endif

		lRet := .F.
		EndIf
			
	EndIf

	If lRet 
	
		If M->FSB_STATUS == "5" // Encerrou o assunto
			If !lG008Auto
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Dialog.                                                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DEFINE MSDIALOG oDlgEnc TITLE STR0019 From 100, 100 TO 350, 500 of oMainWnd PIXEL // "Encerramento de Assunto"
				
				@ 23,10 Say STR0023 OF oDlgEnc PIXEL // "Data :"
				@ 20,30 MsGet dDtEnc PICTURE "@D" VALID GVA008VDtE(dDtEnc,aColsFTB,aHeaderFTB) OF oDlgEnc PIXEL
				@ 43,10 Say STR0024 OF oDlgEnc PIXEL // "Código :"
				@ 40,30 MsGet cCodEnc PICTURE "@!" F3 "FSM" ;
							Valid If(ExistCpo("FSM",cCodEnc),(Eval(bAtuDesc),.T.),.F.) OF oDlgEnc PIXEL
				@ 43,60 Say oDescEnc VAR cDescEnc OF oDlgEnc PIXEL             
				
				@ 060,10 SAY STR0025 Of oDlgEnc PIXEL //"Observações :"
				@ 070,10 Get cObs Of oDlgEnc MEMO HSCROLL SIZE 180,050 PIXEL
				
				ACTIVATE MSDIALOG oDlgEnc ON INIT EnchoiceBar(oDlgEnc,{ || if(GVA008VEnc(cCodEnc,cObs), ;
																									(nOpcx := 1, oDlgEnc:End()), ;
																										nOpcx := 0) },;
																						{ || oDlgEnc:End() },)	CENTERED
			Else			
				nPosAuto:= aScan(aRotAuto, { |x| AllTrim(x[1]) == "AUT_DATAENC"} )
				If nPosAuto > 0 
					dDtEnc  := aRotAuto[nPosAuto][2]
				Endif     
				nPosAuto:= aScan(aRotAuto, { |x| AllTrim(x[1]) == "AUT_CODENCER"} )
				If nPosAuto >0
					cCodEnc := aRotAuto[nPosAuto][2]
				Endif
				nPosAuto:= aScan(aRotAuto, { |x| AllTrim(x[1]) == "AUT_OBS"} )
				If nPosAuto >0
					cObs    := aRotAuto[nPosAuto][2]
				Endif
				If GVA008VDtE(dDtEnc,aColsFTB,aHeaderFTB,,lG008Auto) .And. GVA008VEnc(cCodEnc,cObs,aRotAuto,lG008Auto)
					nOpcx := 1
				Else
					nOpcx := 0
				Endif
			Endif																				
			If lRet := nOpcx == 1 // Confirmou a data
			   
			   aStatus[1] := dDtEnc // Atualiza a data de encerramento com a data informada
			   aStatus[2] := cCodEnc // Atualiza codigo de encerramento
			   aStatus[3] := cObs	// Atualiza observações
			   aStatus[4] := Posicione("FSM",1,xFilial("FSM")+cCodEnc,"FSM_REABRE")
			   	
			EndIf
			
		Else
		
			lRet := GVA008VDtE(dDataBase,aColsFTB,aHeaderFTB,M->FSB_STATUS,,lG008Auto)
		
		EndIf
		
	EndIf

EndIf

If lRet .and. (_OPALTERA .or. _OPINCLUI) .and. lGVA008Ok

	lRetPE := ExecBlock("GVA008OK",.F.,.F., { M->FSB_STATUS, dDtEnc, cCodEnc, cObs, aStatus } )
	
	If ValType(lRetPE) == "L"
	
		lRet := lRetPE
		
	EndIf
	
EndIf

BMKArea(aArea)

Return lRet                                                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA008VDtE | Autor ³ Alexandre B. Silva  ³ Data ³08/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação da data informada como encerramento              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA008VDtE(dDtEnc,aColsFTB,aHeaderFTB)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVA008TOk (valid do get de data de encerramento)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA008VDtE(dDtEnc,aColsFTB,aHeaderFTB,cStatNovo,lG008Auto)

Local lRet	:= .T.

Local dDtUltSt	:= aColsFTB[Len(aColsFTB)][GDFieldPos("FTB_DTSTAT",aHeaderFTB)]
Local cMensagem	:= ""

DEFAULT cStatNovo := "5" // Encerramento por padrão
Default lG008Auto := .F.
If cStatNovo == "5" // Encerramento

	If Empty(dDtEnc) // Não é permitida data vazia
			
		cMensagem := STR0020 // "Informe a Data de Encerramento."                                        
		
	ElseIf dDtEnc <= M->FSB_DTABER  // Data de encerramento maior que abertura
	
		cMensagem := STR0021 // "A Data de Encerramento deve ser posterior à Data de Abertura."
				
	ElseIf !Empty(dDtUltSt) .and. dDtEnc < dDtUltSt // Verifica data do último status
				
		cMensagem := STR0022 // "A Data de Encerramento deve ser posterior à última alteração de Status."
				
	EndIf
	
Else

	If dDtEnc < M->FSB_DTABER
	
		cMensagem := STR0046 // "A data de alteração deve ser igual ou posterior à data de abertura"

	ElseIf dDtEnc < dDtUltSt

		cMensagem := STR0047 // "A data de alteração deve ser igual ou posterior à última alteração de Status."
		
	EndIf

EndIf
		
If !Empty(cMensagem) // Houve erros
	If !lG008Auto
	  	MsgStop(cMensagem)
	Else
		AutoGRLog("Tabela FTB - "+Dtoc(MsDate())+' '+Time() )		   
		AutoGRLog("FTB_DTSTAT:" + DtoC(dDtEnc))
		AutoGRLog(cMensagem)			
	Endif
  	lRet	:= .F.		   	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA008VEnc | Autor ³ Alexandre B. Silva  ³ Data ³10/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação dos dados de encerramento do contrato            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA008VEnc(cCodEnc,cObs)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVA008TOk                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA008VEnc(cCodEnc,cObs,aRotAuto,lG008Auto)

Local lRet		:= .T.
Local aAreaFSM	:= BMKArea("FSM")
Local cMensagem	:= ""

Default lG008Auto := .F.

FSM->(DbOrderNickName("FSM_CODIGO"))
If FSM->(DbSeek(xFilial("FSM")+cCodEnc))

	If FSM->FSM_OBSERV == "1" .and. Empty(cObs)// Observação obrigatória
	
		cMensagem := STR0026 // "Para este Código de Encerramento é necessário preencher o campo Observações"
		
	EndIf
	
Else              

	cMensagem := STR0027 // "Código de Encerramento não cadastrado."
	
EndIf

If !Empty(cMensagem)
	If !lG008Auto
		MsgStop(cMensagem)
	Else
		AutoGRLog(STR0057+Dtoc(MsDate())+' '+Time() )		   
		AutoGRLog("FSM_OBSERV")
		AutoGRLog(cMensagem)				
	Endif
	lRet	:= .F.
	
EndIf                        

BMKArea(aAreaFSM)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA008LEG  | Autor ³ Ricardo Camargo     ³ Data ³11/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos assuntos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA008LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA008LEG()

Local aLegenda := { 	{"BR_VERDE_OCEAN", 	STR0010	},; //"Aberto para todos apontamentos."
							{"BR_BRANCO_OCEAN", 	STR0011	},; //"Aberto para apontam. de horas."
							{"BR_AMARELO_OCEAN", 	STR0012},; //"Aberto para apontam. de despesas."
							{"BR_VERMELHO_OCEAN",	STR0013	},; //"Fechado todos apontam. Só fatura."
							{"BR_CINZA_OCEAN",	STR0014	},; //"Encerrado (faturas e apontam.)"
							{"BR_PRETO_OCEAN", 	STR0015			} } //"Transferido (encerrado)"

BrwLegenda( STR0017, STR0016, aLegenda )	 //"Status de Assuntos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVA008CPadºAutor  ³Alexandre B. Silva  º Data ³  08/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seleciona consulta padrão para contatos                    º±±
±±º          ³ SXB = CTTFSB                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVA008                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA008CPad(cCodCli)

Local lRet

lRet := ConPad1(,,,if(Empty(cCodCli) .and. AllTrim(FunName())=='GAVM005','SU5','GVAC83'),,,.F.)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVA008FiltºAutor  ³Fernando Salvatori  º Data ³  06/16/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Filtro dos contatos.                                       º±±
±±º          ³ SXB = GVAC83                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVA008                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA008Filt(nFilt)
Local cRet := ""

AC8->( dbSetOrder(2) )
If nFilt == 1
	cRet := xFilial("AC8") + "SA1" + xFilial("SA1") + M->FSB_CODCLI + M->FSB_LOJA + "      "
Else
	cRet := xFilial("AC8") + "SA1" + xFilial("SA1") + M->FSB_CODCLI + M->FSB_LOJA + "zzzzzz"
EndIf

Return cRet                                                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVA008VCliºAutor  ³Alexandre B. Silva  º Data ³  13/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para validação do código do cliente quando o        º±±
±±º          ³ assunto estiver sendo incluído via execauto                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVA008                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function GVA008VCli

Local lRet	:= .T.
Local aArea	:= BMKArea("FSC")

FSC->(DbOrderNickName("FSC_CODIGO"))
FSC->(DbSeek(xFilial("FSC")+M->FSB_CONTRA)) // Posiciona tabela de contrato

If FSC->FSC_CODCLI + FSC->FSC_LOJA != M->FSB_CODCLI + M->FSB_LOJA // Cliente diferente do contrato?

	// Grava Log
	AutoGRLog(" ")
	AutoGRLog(STR0029) // "Código do cliente diferente do cadastrado no contrato."
	AutoGRLog(STR0030 + M->FSB_CODIGO + STR0031 + M->FSB_CONTRA) // "Assunto: " #### " - Contrato: "
	AutoGRLog(STR0032 + FSC->FSC_CODCLI + " " + FSC->FSC_LOJA) // "Cliente do Contrato: "
	AutoGRLog(STR0033 + M->FSB_CODCLI + " " + M->FSB_LOJA) // "Cliente do Assunto : "
	AutoGRLog(Replicate("-",80))
	
	lRet	:= .F.
	
EndIf

BMKArea(aArea)

Return lRet           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVA008VCtoºAutor  ³Alexandre B. Silva  º Data ³  09/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para validação do código do contato                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_VALID DO CAMPO FSB_CONTAT                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function GVA008VCto

Local lRet	:= .T.

If Empty(M->FSB_CODCLI) .and. AllTrim(FunName())=='GAVM005'

	lRet := GavTemChav("SU5",M->FSB_CONTAT,1)
	
Else

	lRet := GavTemChav("AC8",M->FSB_CONTAT+"SA1"+"  "+M->FSB_CODCLI+M->FSB_LOJA,1)
	
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVA008VConºAutor  ³Alexandre B. Silva  º Data ³  26/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para validação do código do contrato                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_VALID DO CAMPO FSB_CONTRA                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function GVA008VCon

Local lRet	:= .T.
Local aArea	:= BMKArea("FSC")

FSC->(DbOrderNickName("FSC_CODIGO"))
FSC->(DbSeek(xFilial("FSC")+M->FSB_CONTRA)) // Posiciona tabela de contrato

If FSC->FSC_STATUS $ "3|4" // Contrato suspenso ou encerrado?

	If lG008Auto

		// Grava Log
		AutoGRLog(" ")
		AutoGRLog(STR0034) // "Contrato suspenso ou encerrado."
		AutoGRLog(STR0031 + M->FSB_CONTRA) // " - Contrato: "
		AutoGRLog(Replicate("-",80))
		
	Else

		MsgStop(STR0034) // "Contrato suspenso ou encerrado"
		
	EndIf
	
	lRet	:= .F.
	
EndIf

BMKArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GV008VLDTA³ Autor ³ Adilson Gomes         ³ Data ³ 16/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a data de abertura do assunto conforme ³±±
±±³          ³ a data de Vigencia do contrato.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GV008VLDTA()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV/FSB_DTABERT                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GV008VLDTA(cNumContr)
Local lRetFun	:= .t.
Local aGetArea	:= GetArea()
Local aGetFSC	:= FSC->( GetArea() )

If cNumContr == Nil .or. ValType(cNumContr) != "C"
	return lRetFun
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona tabela de contrato ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FSC->( dbOrderNickName("FSC_CODIGO") )
FSC->( dbSeek(xFilial("FSC")+cNumContr) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a data de vigencia do contrato com a data informada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FSC->FSC_DTVIG > &(ReadVar())
	msgStop(STR0042+; // "Não é permitida a abertura de assuntos para esse contrato, "
	 		STR0043+; // "pois a data de vigência do contrato é maior que a data de abertura "
			 STR0044,STR0045) // "informada."##"Atenção"
			 
	lRetFun := .f.
endif

RestArea( aGetFSC )
RestArea( aGetArea )
Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA008VTmk³ Autor ³ Alexandre B. Silva    ³ Data ³ 17/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar os Timekeepers indicados no assunto    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA008VTmk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV/FSB_TMKRES, FSB_TMKREV, FSB_TMKIND                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA008VTmk(cTimek)

Local lRet		:= .T.
Local aArea		:= BMKArea("FSA")
Local cMensagem	:= ""

Local lMsAuto	:= Type("aRotAuto") == "A"

If lRet := GavTemChav("FSA",cTimek,"FSA_CODIGO",.F.,!lMsAuto) // Verifica existência do código no cadastro de tmk.

	FSA->(DbOrderNickName("FSA_CODIGO"))
	FSA->(DbSeek(xFilial("FSA")+cTimek))
	
	If !Empty(FSA->FSA_DTSAI)
	
		cMensagem := STR0035 // "Timekeeper Desligado"

	ElseIf FSA->FSA_PERCUS == "4" // Timekeeper suspenso?
	
		cMensagem := STR0036 // "Timekeeper Suspenso"
		
	EndIf
	
EndIf

If !Empty(cMensagem)

	If !lMsAuto
	
	MsgStop(cMensagem)
		
	EndIf
	
	lRet := .F.
	
EndIf

BMKArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA008Stat³ Autor ³ Alexandre B. Silva    ³ Data ³ 10/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para alteração do status do assunto por outras      ³±±
±±³          ³ rotinas.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA008Stat(cAssunto,cStatus,cCodEnc,cObserv,dDtStatus)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros: cAssunto => código do assunto a ser alterado (obrigatório)
				cStatus	=> status para o qual o assunto será alterado (obrigatório e na faixa '1|2|3|4|5')
				cCodEnc	=> código de encerramento (obrigatório para encerramento)
				cObserv	=> observações da alteração
								Default: "Alteração de status automática via Função GVA008Stat()"
								Atenção: o Default também será utilizado quando o paramentro for passado em branco
				dDtStatus => Data de alteração de status
								Default: dDataBase
Retorno	: 	0 => Alteração Efetuada
				1 => Parâmetro(s) Inválido(s)
				2 => Assunto não encontrado
				3 => Status igual ao status atual do assunto
				4 => Código de encerramento não cadastrado
				5 => Data informada é anterior à abertura do assunto
				6 => Assunto encerrado com código de encerramento que não permite reabertura (qdo. status != '5')
				7 => Data informada é anterior à ultima alteração do assunto
				8 => Assunto Transferido
/*/
Function GVA008Stat(cAssunto,cStatus,cCodEnc,cObserv,dDtStatus)

Local nRet		 := 0
Local aArea		 := BmkArea("FSB,FTB,FSM")
Local dDtUltSt	 := ctod("  /  /  ") // Data de ultima alteração de status, se houver
Local cUltEnc	 := "" // Ultimo codigo de encerramento, se houver, para verificacao de reabertura
Local nRecAssunt := 0

DEFAULT cAssunto	:= ""
DEFAULT cStatus 	:= ""
DEFAULT dDtStatus	:= dDataBase
DEFAULT cCodEnc		:= ""
DEFAULT cObserv		:= ""

// Posiciona indices
FSB->(DbOrderNickName("FSB_CODIGO"))
FTB->(DbOrderNickName("FTB_ASSUNT"))
FSM->(DbOrderNickName("FSM_CODIGO"))

// Ajusta parametros
cAssunto := PadR(cAssunto,TamSX3("FSB_CODIGO")[1]," ")
cCodEnc  := PadR(cCodEnc,TamSX3("FSM_CODIGO")[1]," ")
cObserv	 := If(Empty(cObserv),STR0037,cObserv) // "Alteração de status automática via Função GVA008Stat()"

// Código do assunto e status são parâmetros obrigatórios. Caso o Status seja 5 (encerramento), o 
// código de encerramento também é obrigatório
If (cAssunto == "" .or. cStatus == "") .or. (!cStatus$"1|2|3|4|5") .or. (cStatus == "5" .and. cCodEnc == "")

	nRet := 1
	
ElseIf (nRecAssunt := GAVRecAssu(cAssunto,dDtStatus)[1]) > 0 // Verifica Assunto válido

	FSB->(DbGoTo(nRecAssunt)) 
	
	Do Case

		Case FSB->FSB_STATUS == "6" // Assunto Transferido
		
			nRet := 8

		Case FSB->FSB_STATUS == cStatus // Mesmo Status
	
			nRet := 3
		
		Case cStatus == "5" .and. !FSM->(DbSeek(xFilial("FSM")+cCodEnc)) // Verifica se código de encerramento existe
	
			nRet := 4
		
		Case dDtStatus <= FSB->FSB_DTABER
	
			nRet := 5
	
		Otherwise
	
			If FTB->(DbSeek(xFilial("FTB")+FSB->FSB_CONTRA+FSB->FSB_CODIGO)) // Já possui alteraçõe de status
			
				FTB->(DbEval( 	{ || dDtUltSt := FTB->FTB_DTSTAT, cUltEnc := FTB->FTB_CODENC }, Nil, ;
									{ || FTB->FTB_FILIAL+FTB->FTB_CONTRA+FTB->FTB_ASSUNT == ;
											xFilial("FTB")+FSB->FSB_CONTRA+FSB->FSB_CODIGO }, ;
									Nil,Nil,.T.))
									
			EndIf

			If !Empty(dDtUltSt)

				// Verifica se o assunto está encerrado e não pode ser reaberto		
				If cStatus != '5' .and. FSB->FSB_STATUS == "5" .and. ;
						Posicione("FSM",1,xFilial("FSM")+cUltEnc,"FSM_REABRE") == "2"
						
					nRet := 6
	
				ElseIf dDtStatus <= dDtUltSt // Verifica data do último status
							
					nRet := 7
					
				EndIf
											
			EndIf
			
	EndCase

	If nRet == 0 // Não houve inconsistências

		Begin Transaction

			FTB->(RecLock("FTB",.T.)) 
				
			FTB->FTB_FILIAL := xFilial("FTB")
			FTB->FTB_CONTRA	:= FSB->FSB_CONTRA
			FTB->FTB_ASSUNT	:= FSB->FSB_CODIGO
			FTB->FTB_DTSTAT	:= dDtStatus
			FTB->FTB_STANTE	:= FSB->FSB_STATUS
			FTB->FTB_STNOVO	:= cStatus
			FTB->FTB_CODENC	:= cCodEnc
			FTB->FTB_REABRE	:= FSM->FSM_REABRE

			MSMM( Nil ,TamSx3("FTB_OBSERV")[1] ,,cObserv,1,,,"FTB","FTB_CODOBS","FTZ")				
								
			FTB->(MsUnlock())

			FSB->(RecLock("FSB",.F.))

			FSB->FSB_STATUS := cStatus

			FSB->(MsUnlock())
			
		End Transaction
		
	EndIf
		
Else 
	
	nRet := 2
	
EndIf
                  
BmkArea(aArea)

Return nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA008VLEA³ Autor ³ Rodrigo Antonio       ³ Data ³ 23/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida e Posicona a Tabela de Assuntos para o ExecAuto de  ³±±
±±³          ³ Alteracao.											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA008VLEA(aRotAuto, nOpcAuto,aCabEAuto,aItemEAuto)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVA008VLEA(aRotAuto, nOpcAuto,aCabEAuto,aItemEAuto)
Local nPosStatus 
Local nPosCodEnc 
Local nPosObsEnc 
Local nPosAuto,nPosFilial,nPosCodigoFSB
Local cFil
Local lValidaEncerrado := .F.
nPosStatus := aScan(aRotAuto, { |x| AllTrim(x[1]) == "FSB_STATUS"} )
nPosCodEnc := aScan(aRotAuto, { |x| AllTrim(x[1]) == "AUT_CODENCER"} )
nPosObsEnc := aScan(aRotAuto, { |x| AllTrim(x[1]) == "AUT_OBS"} )

If nPosStatus >0
	If Alltrim(aRotAuto[nPosStatus][2]) == "6" 
		AutoGRLog(STR0053+Dtoc(MsDate())+' '+Time() ) // "Tabela FSB -  "
		AutoGRLog(STR0058) // "Campo FSB_STATUS = 6 <--- nao é possível encerrar assunto por transferência por essa rotina."
		Return .F.
	ElseIf Alltrim(aRotAuto[nPosStatus][2]) == "5"
		If nPosCodEnc == 0
			AutoGRLog(STR0053+Dtoc(MsDate())+' '+Time() ) // "Tabela FSB -  "
			AutoGRLog(STR0059) // "Campo FSB_STATUS = 5 <--- nao é possível encerrar assunto."
			AutoGRLog(STR0060) // "Por favor informar o campo AUT_CODENCER, com o codigo correspondente ao encerramento."
			AutoGRLog(STR0061) // "Caso o mesmo exija uma observação, Informar o campo AUT_OBS também."
			Return .F.    
		Else
			lValidaEncerrado := .T.
		Endif	
	Endif
Endif
/*
nPosContrato := aScan(aRotAuto, { |x| AllTrim(x[1]) == "FSB_CONTRA"} )	
If nPosContrato == 0
		AutoGRLog("Tabela FSB -  "+Dtoc(MsDate())+' '+Time() )		   
		AutoGRLog("Campo FSB_CONTRA não informado.")	
		Return .F.
Endif    */    
nPosFilial :=  aScan(aRotAuto, { |x| AllTrim(x[1]) == "FSB_FILIAL"} )	
If nPosFilial == 0
	cFil := xFilial("FSB")
Else
	cFil := aRotAuto[cFilial][2]
Endif
nPosCodigoFSB := aScan(aRotAuto, { |x| AllTrim(x[1]) == "FSB_CODIGO"} )	
If nPosCodigoFSB  == 0
		AutoGRLog(STR0053+Dtoc(MsDate())+' '+Time() )	// "Tabela FSB -  "
		AutoGRLog(STR0062) // "Campo FSB_CODIGO não informado."
		Return .F.
Endif   
DbSelectArea("FSB")
FSB->(DbSetOrder(1))//FSB_FILIAL+FSB_CODIGO
If FSB->(DbSeek(cFil + aRotAuto[nPosCodigoFSB][2]))
	If lValidaEncerrado //RECUPERADO: NAO ESTA NO RPO DEMAREST Linha 1457 a 1463
		If FSB->FSB_STATUS $ "56"
				AutoGRLog(STR0053+Dtoc(MsDate())+' '+Time() ) // "Tabela FSB -  "
			   AutoGRLog(STR0063 + aRotAuto[nPosCodigoFSB][2])			
			  Return .F.                                             	
		Endif	
	Endif   
	Return .T.
Else //RECUPERADO: NAO ESTA NO RPO DEMAREST Linha 1465 a 1467
		AutoGRLog(STR0053+Dtoc(MsDate())+' '+Time() )	// "Tabela FSB - "
		AutoGRLog(STR0064 + aRotAuto[nPosCodigoFSB][2])	 // 
Endif

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Joeudo Santana		 º Data ³ 31/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para que seja possível                    º±±
±±º          ³ identificar o menu funcional                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVA008                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Static Function MenuDef()

Local aRotina := { 	{ STR0002, "AxPesqui",    0,	1,   0 },;		// "Pesquisar"
							{ STR0003, "GVA008Man",   0,	2,   0 },;		// "Visualizar"
							{ STR0004, "GVA008Man",   0,	3,	 0 },;		// "Incluir" // Ver opção de cópia
							{ STR0005, "GVA008Man",   0,	4,	 0 },;		// "Alterar"
							{ STR0006, "GVA008Man",   0,	5,	 0 },;		// "Excluir"
							{ STR0007, "GVA008Man",   0,	4,	 0 } }		// "Copiar"  // Ver opção de incluir
						
					
// Se for gestor de faturamento, abre opcao de manutencao de status
If VerSenha(135)
	aAdd(aRotina,{ STR0048, "GVA008Man", 0, 4 , 0 } ) // "Manut. Status"
EndIf

// Inclui botao de Legenda
aAdd(aRotina,{ STR0016, "GVA008Leg",   0 ,   8,   0, .F. } )  	// "Legenda"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina := BmkInsOpc( "GVA008MNU", aRotina )
		
Return aRotina	
