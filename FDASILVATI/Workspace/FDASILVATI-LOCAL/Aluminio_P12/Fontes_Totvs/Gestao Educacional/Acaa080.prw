#INCLUDE 'APWEBEX.CH'
#INCLUDE "Acaa080.ch"
#include "PROTHEUS.CH"
#include "FOLDER.CH"



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA080  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³13.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processo Seletivo                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA080()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS ³  Motivo da Alteracao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Carlos Queiroz³17/05/05³      ³Customizacao para o cliente Salgado de  ³±±
±±³              ³        ³      ³Oliveira(enem e historico escolar).     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cesar Bianchi ³17/09/08|151907|Remocao do campo Gera Tit. Matricula    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA080()
Local aCores := {	{"JA6_STATUS == ' '", "BR_VERDE"   },;	// Nao Processado
					{"JA6_STATUS == '1'", "BR_VERMELHO"},;	// Processado
					{"JA6_STATUS == '2'", "BR_AMARELO" }} 	// Processado Fase
Private lExistJDM := TCCanOpen(RetSqlName("JDM"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro	:= STR0001 //"Processo Seletivo"
Private aFasesAux   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrige Dicionario de Dados                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

Private aRotina := MenuDef() //Implementa menu funcional                          
Private lAgenda := ACUPD32()




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JA6",,,,,,aCores )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve os indices padroes do SIGA.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("JA6")
Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC080Manut³ Autor ³ Expedito Mendonca Jr  ³ Data ³13.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao do Cadastro de Processo Seletivo                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080Manut(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080Manut( cAlias, nReg, nOpcx )
Local aAreaAnt	:= GetArea()
Local aPages	:= {}
Local aTitles	:= {}
Local nOpca		:= 0
Local nCntFor   := 0
Local cCampo	:= ""
Local cArea

Local aInfo     := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := MsAdvSize()         

Local nGd1      := 0
Local nGd2      := 0
Local nGd3      := 0
Local nGd4      := 0

Local nSaveSX8  := GetSX8Len()

Local aButtons := {}
Local aAC080But := {}   //array de botoes configurado no PE AC080But
Local nX				//Variavel utilizada no ForNext
Local lExistJDM := TCCanOpen(RetSqlName("JDM"))


Private nOpcP   := nOpcx

If nOpcx == 4 .or. nOpcx == 5
	If !SoftLock("JA6")
		Return 
	EndiF
Endif


If ( Str(nOpcx,1)$"45" .and. JA6->JA6_STATUS == "1" ) .AND. If(ExistBlock("AC080Stat"),!U_AC080STAT(),.T.)
	
	Help(" ",1,"ACAA080_10")	// "Gabarito ja processado..."
	
Else
	
	Private aTela[0][0]
	Private aGets[0]
	
	Private aHeader		:= {}
	Private aCols		:= {}
	Private aSvFolder	:= {}
	Private o1Get, o2Get, o3Get, o4Get, o5Get,o6Get
	
	Private oDlgEsp
	Private oFolder
	
	Private aCpoObrig := {	{"JA7_CODCUR","JA7_NUMVAG"}	,;										// folder 1
							{"JAI_FASE"  ,"JAI_CODGAB","JAI_DTNOR" ,"JAI_FINAL",;
							 "JAI_HRNDE" ,"JAI_HRNATE","JAI_CRIDS1","JAI_DTIGB","JAI_HRIGB"},;	// folder 2
							{"JAC_CODCHA","JAC_DATA1","JAC_DATA2"},;							// folder 3
							{"JAD_CODIDI"} }													// folder 4
	
	Private aCpoChave := {	{"JA7_CODCUR"},;	// folder 1
							{"JAI_FASE", "JAI_CODGAB", "JAI_DTNOR", "JAI_HRNDE" },;		// folder 2
							{"JAC_CODCHA"},;	// folder 3
							{"JAD_CODIDI"} }	// folder 4
	
	Private aCpoItem  := {	{"JA7_ITEM"},;	// folder 1
							{"JAI_ITEM"},;	// folder 2
							{"JAC_ITEM"},;	// folder 3
							{"JAD_ITEM"},;	// folder 4
							{"JDM_ITEM"},;	// folder 5
							{"JDM_ITEM"} }	// folder 6
							
	If nOpcx == 5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se hao existem candidados inscritos para este processo seletivo   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArea := GetArea()
		dbSelectArea("JA1")
		dbSetOrder(4)
		If dbSeek(xFilial("JA1")+JA6->JA6_CODIGO,.F.)
			Help(' ', 1, 'ACAA080_08')
			RestArea(cArea)
			Return NIL
		Endif
		RestArea(cArea)
	Endif
	      
   //****************************************************************************************************************
   //Ponto de Entrada para adicionar Botoes na EnchoiceBar
   //****************************************************************************************************************
   if ExistBlock("AC080But")
	   aAC080But := ExecBlock("AC080But",.F.,.F.)
	   for nX := 1 to len( aAC080But )
		   aAdd( aButtons, aAC080But[nX] )
	   next nX
   endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Configura variaveis da Enchoice                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//RegToMemory( "JA6", nOpcx == 3 )
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("JA6")
	While ( !Eof() .And. SX3->X3_ARQUIVO == "JA6" )
		If	x3uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			cCampo := SX3->X3_CAMPO
			If	( SX3->X3_CONTEXT == "V"  .Or. Inclui )
				M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
			Else
				M->&(cCampo) := JA6->(FieldGet(FieldPos(SX3->X3_CAMPO)))
			EndIf
		EndIf
		DbSelectArea("SX3")
		DbSkip()
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ aSvFolder[ n, 1 ] = aHeader                                               ³
	//³ aSvFolder[ n, 2 ] = aCols                                                 ³
	//³ aSvFolder[ n, 3 ] = Nr da linha da GetDados da pasta atual, variavel n    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa aSvFolder e Carrega variaveis para pasta de Cursos              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSvFolder,{{},{},1})
	AC080IniVar("JA7", xFilial("JA7")+M->JA6_CODIGO, "JA7_FILIAL+JA7_CODIGO",3,1,"JA7_CODIGO/JA7_DCODIG")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa aSvFolder e Carrega variaveis para pasta de Fases               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSvFolder,{{},{},1})
	AC080IniVar("JAI", xFilial("JAI")+M->JA6_CODIGO, "JAI_FILIAL+JAI_CODIGO",2,2,"JAI_CODIGO/JAI_DCODIG")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa aSvFolder e Carrega variaveis para pasta de Controle de Chamadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSvFolder,{{},{},1})
	AC080IniVar("JAC", xFilial("JAC")+M->JA6_CODIGO, "JAC_FILIAL+JAC_CODIGO",2,3,"JAC_CODIGO/JAC_DCODIG")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa aSvFolder e Carrega variaveis para pasta de Idiomas             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(aSvFolder,{{},{},1})
		AC080IniVar("JAD", xFilial("JAD")+M->JA6_CODIGO, "JAD_FILIAL+JAD_CODIGO",2,4,"JAD_CODIGO/JAD_DCODIG")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa aSvFolder e Carrega variaveis para pasta de ENEM                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExistJDM
		Aadd(aSvFolder,{{},{},1})
		AC080IniVar("JDM", xFilial("JDM")+M->JA6_CODIGO+ "1", "JDM_FILIAL+JDM_PROSEL+JDM_FORMA",1,5,"JDM_PROSEL")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicializa aSvFolder e Carrega variaveis para pasta de Historico Escolar   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(aSvFolder,{{},{},1})
		AC080IniVar("JDM", xFilial("JDM")+M->JA6_CODIGO+ "2", "JDM_FILIAL+JDM_PROSEL+JDM_FORMA",1,6,"JDM_PROSEL")
	Else
		DbSelectArea("SX3")
		DbSetOrder(1)
		If DbSeek("JDM")
			Aadd(aSvFolder,{{},{},1})
			AC080IniVar("JDM", xFilial("JDM")+M->JA6_CODIGO+ "1", "JDM_FILIAL+JDM_PROSEL+JDM_FORMA",1,5,"JDM_PROSEL")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicializa aSvFolder e Carrega variaveis para pasta de Historico Escolar   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aadd(aSvFolder,{{},{},1})
			AC080IniVar("JDM", xFilial("JDM")+M->JA6_CODIGO+ "2", "JDM_FILIAL+JDM_PROSEL+JDM_FORMA",1,6,"JDM_PROSEL")
		Endif
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Configura variaveis do Objeto Folder                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aTitles,STR0007) //"Cursos"
	Aadd(aTitles,STR0008) //"Fases"
	Aadd(aTitles,STR0009) //"Ctrl.Chamadas"
	Aadd(aTitles,STR0010) //"Idiomas"

	Aadd(aPages,"HEADER")
	Aadd(aPages,"HEADER")
	Aadd(aPages,"HEADER")
	Aadd(aPages,"HEADER")

	If lExistJDM
		Aadd(aTitles,STR0021) //"ENEM" //"ENEM"
		Aadd(aTitles,STR0022) //"Historico Escolar" //"Historico Escolar"
		Aadd(aPages,"HEADER")
		Aadd(aPages,"HEADER")
	Endif
	
	SETAPILHA()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define as posicoes da Getdados a partir do folder    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aObjects := {	{  60, 100, .T., .T. },;
					{ 100, 100, .T., .T. } }
	
	aInfo		:= { aSize[1], aSize[2], aSize[3], aSize[4], 3, 3 }
	
	aPosObj	:= MsObjSize( aInfo, aObjects )
	aPosObj[1][3] -= 30
	aPosObj[2][3] += 30
	
	nGd1 := 2
	nGd2 := 2
	nGd3 := aPosObj[2,3]-aPosObj[2,1] -15
	nGd4 := aPosObj[2,4]-aPosObj[2,2] -4
	
	DEFINE MSDIALOG oDlgEsp TITLE cCadastro From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a Enchoice                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EnChoice( cAlias, nReg, nOpcx,,,,, aPosObj[1], , 3, , , , , ,.T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o Objeto Folder                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder := TFolder():New(	aPosObj[2,1]-30,aPosObj[2,2],aTitles,aPages, oDlgEsp,,,,.T.,.F.,;
	aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consistencia a cada mudanca de pasta do Objeto Folder                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:bSetOption:={|nAtu| AC080Muda(nAtu,oFolder:nOption)}
	
	For nCntFor := 1 To Len(oFolder:aDialogs)
		oFolder:aDialogs[nCntFor]:oFont := oDlgEsp:oFont
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder do Historico Escolar / Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lExistJDM
		aHeader	:={}
		aCols	:={}
		aHeader	:= aClone(aSvFolder[6,1])
		aCols	:= aClone(aSvFolder[6,2])
		n		:= 1
		
		o6Get:=MsGetDados():New(nGd1,nGd2,nGd3,nGd4,nOpcx,'AC080LinOk(5)','AllWaysTrue',"+JDM_ITEM",.T.,,,,500,,,,,oFolder:aDialogs[6])
		o6Get:oBrowse:lDisablePaint := .T.
		o6Get:oBrowse:Default()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Folder do ENEM / Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aHeader	:={}
		aCols	:={}
		aHeader	:= aClone(aSvFolder[5,1])
		aCols	:= aClone(aSvFolder[5,2])
		n		:= 1
		
		o5Get:=MsGetDados():New(nGd1,nGd2,nGd3,nGd4,nOpcx,'AC080LinOk(5)','AllWaysTrue',"+JDM_ITEM",.T.,,,,500,,,,,oFolder:aDialogs[5])
		o5Get:oBrowse:lDisablePaint := .T.
		o5Get:oBrowse:Default()
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder de Idiomas                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader	:={}
	aCols	:={}
	aHeader	:= aClone(aSvFolder[4,1])
	aCols	:= aClone(aSvFolder[4,2])
	n		:= 1
	
	o4Get:=MsGetDados():New(nGd1,nGd2,nGd3,nGd4,nOpcx,'AC080LinOk(4)','AllWaysTrue',"+JAD_ITEM",.T.,,,,500,,,,,oFolder:aDialogs[4])
	o4Get:oBrowse:lDisablePaint := .T.
	o4Get:oBrowse:Default()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder de Controle de Chamadas                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader	:={}
	aCols	:={}
	aHeader	:= aClone(aSvFolder[3,1])
	aCols	:= aClone(aSvFolder[3,2])
	n		:= 1
	
	o3Get:=MsGetDados():New(nGd1,nGd2,nGd3,nGd4,nOpcx,'AC080LinOk(3)','AllWaysTrue',"+JAC_ITEM",.T.,,,,500,,,,,oFolder:aDialogs[3])
	o3Get:oBrowse:lDisablePaint := .T.
	o3Get:oBrowse:Default()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder de Fases                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader	:={}
	aCols	:={}
	aHeader	:= aClone(aSvFolder[2,1])
	aCols	:= aClone(aSvFolder[2,2])
	n		:= 1
	
	o2Get:=MsGetDados():New(nGd1,nGd2,nGd3,nGd4,nOpcx,'AC080LinOk(2)','AllWaysTrue',"+JAI_ITEM",.T.,,,,500,,,,'AC080VLDFAS(.T.)',oFolder:aDialogs[2])
 	o2Get:oBrowse:lDisablePaint := .T.
	o2Get:oBrowse:Default()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder de Cursos                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader	:={}
	aCols	:={}
	aHeader	:= aClone(aSvFolder[1,1])
	aCols	:= aClone(aSvFolder[1,2])
	n		:= 1
	
	o1Get:=MsGetDados():New(nGd1,nGd2,nGd3,nGd4,nOpcx,'AC080LinOk(1)','AllWaysTrue',"+JA7_ITEM",.T.,,,,500,,,,'AC080VLDCUR(.T.)',oFolder:aDialogs[1])
	o1Get:oBrowse:Default()


	ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||nOpca := 1,Iif(!Obrigatorio(aGets,aTela).or.!AC080TudOk(nOpcx),nOpca:=0,oDlgEsp:End())},{||oDlgEsp:End()},,aButtons)
//  ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| nOpca := 1, If(AC060VLDIS  (cMarca,nOpc)                       , p:End(), nOpca := 0)  },{|| oDlgEsp:End()},,aButtons)
	SETAPILHA()
	
	If	nOpca == 1 .And. nOpcx != 2
		AC080Grava(nOpcx, nSaveSX8)
	EndIf
	
EndIf

RestArea(aAreaAnt)
Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC080IniVar ³ Autor ³ Expedito Mendonca  ³ Data ³14.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Configura variaveis para as Pastas                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080IniVar(ExpC1,ExpC2,ExpC3,ExpN1,ExpN2,ExpC4)     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpC2 = Chave para posicionar o registro                   ³±±
±±³          ³ ExpC3 = Expressao do While                                 ³±±
±±³          ³ ExpN1 = Numero do Indice                                   ³±±
±±³          ³ ExpN2 = Numero da Pasta                                    ³±±
±±³          ³ ExpC4 = Campos que nao aparecerao no browse	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

Function AC080IniVar(cAlias,cSeek,cWhile,nIndex,nFolder,cCampos)
Local aAreaAnt	:= GetArea()
Local aHTmp		:= {}
Local aCTmp		:= {}
Local nCntFor	:= 1
Local nItem		:= 0

aHTmp := AC080Header(cAlias,cCampos)

If nFolder == 5
	If JA6->( FieldPos("JA6_CENEM") ) > 0
		if M->JA6_CENEM == "2"
			cSeek:="                      "
		endif
	Endif
elseif nFolder == 6
	If JA6->( FieldPos("JA6_CHIST") ) > 0
		if M->JA6_CHIST == "2"
			cSeek:="                      "
		endif
	Endif
EndIf

DbSelectArea(cAlias)
DbSetOrder(nIndex)
DbSeek( cSeek )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aCols                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. &( cWhile ) == cSeek
	AC080Cols(cAlias,aHTmp,@aCTmp)
	DbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se aCols vazio inicializa com uma linha em branco                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	Empty(aCTmp) .OR. nOpcP == 3 .and. cAlias=="JA7"
	if Empty(aCTmp)
		Aadd(aCTmp,Array(Len(aHTmp)+1))
	endif
	For nCntFor := 1 To Len(aHTmp)
		aCTmp[1,nCntFor] := CriaVar(aHTmp[nCntFor,2])
	Next
	//
	// Inicializa o Item da GetDados com "01"
	//
	nItem := Ascan( aHTmp, {|x| AllTrim(x[2]) == PrefixoCpo(cAlias)+"_ITEM" })
	If !Empty(nItem)
		aCTmp[1,nItem] := StrZero(1,TamSX3(PrefixoCpo(cAlias)+"_ITEM")[1])
	EndIf
	aCTmp[1,Len(aHTmp)+1] := .F.
EndIf
//verificar
aSvFolder[nFolder][1] := aClone(aHTmp)
aSvFolder[nFolder][2] := aClone(aCTmp)
aSvFolder[nFolder][3] := Len(aCTmp)

RestArea(aAreaAnt)
Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC080Header ³ Autor ³ Expedito Mendonca  ³ Data ³14.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta aHeader                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080Header(ExpC1,ExpC2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpC2 = String com campos que nao aparecerao no aHeader    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080Header(cAlias,cCampos)
Local aHTmp		:= {}

SX3->(DbSetOrder(1))
SX3->(DbSeek(cAlias))
While SX3->( !Eof() .And. SX3->X3_ARQUIVO==cAlias )
	If ( X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .And. !(AllTrim(SX3->X3_CAMPO)$cCampos)
		Aadd(aHTmp,{ alltrim( X3Titulo() ),;
		SX3->X3_CAMPO,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_ARQUIVO,;
		SX3->X3_CONTEXT } )
	EndIf
	SX3->(DbSkip())
EndDo

Return( aHTmp )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC080Cols   ³ Autor ³ Expedito Mendonca  ³ Data ³14.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta aCols                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080Cols(ExpC1,ExpA1,ExpA2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpA1 = Vetor aHeader                                      ³±±
±±³          ³ ExpA2 = Vetor aCols, passado por referencia                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080Cols(cAlias,aHTmp,aCTmp)
Local nCntFor

DbSelectArea(cAlias)

Aadd(aCTmp,Array(Len(aHTmp)+1))
For nCntFor := 1 To Len(aHTmp)
	
	If	aHTmp[nCntFor,10] != "V" // .and. aHTmp[nCntFor,2]<>JA7_CODCUR
		aCTmp[Len(aCTmp),nCntFor]:=FieldGet(FieldPos(aHTmp[nCntFor,2]))
	Else
		aCTmp[Len(aCTmp),nCntFor]:=CriaVar(aHTmp[nCntFor,2])
	EndIf
	
Next
aCTmp[Len(aCTmp),Len(aHTmp)+1]:=.F.

Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC080Muda³ Autor ³ Expedito Mendonca Jr  ³ Data ³15.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Checa a mudanca de pasta no Objeto Folder                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080Muda(ExpN1,ExpN2)                              		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Numero do Folder que se deseja ir. Se igual a zero ³±±
±±³			 ³         foi chamado da funcao AC080TudOk, apenas para      ³±±
±±³			 ³         atualizar o vetor aSvFolder.                       ³±±
±±³			 ³ ExpN2 = Numero do Folder que estou                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC080Muda(nIndo,nEstou)
Local ncpo1
Local ncpo2

If !AC080TUDOK(0)
	Return .F.
Endif

If nEstou == 1				// Se estiver no folder Cursos
	// Esconde a GetDados de Cursos
	If	!Empty(nIndo)
		o1Get:Hide()
		o1Get:oBrowse:Hide()
		o1Get:oBrowse:lDisablePaint := .T.
	EndIf

	// Atualiza matriz atraves do aCols alterado
	aSvFolder[1][1]:= Aclone(aHeader)
	aSvFolder[1][2]:= Aclone(aCols)
	aSvFolder[1][3]:= Len(aCols)
ElseIf nEstou == 2		// Se estiver no folder Fases
	// Esconde a GetDados de Fases
	If	!Empty(nIndo)
		o2Get:Hide()
		o2Get:oBrowse:Hide()
		o2Get:oBrowse:lDisablePaint := .T.
	EndIf

	// Atualiza matriz atraves do aCols alterado
	aSvFolder[2][1]:= Aclone(aHeader)
	aSvFolder[2][2]:= Aclone(aCols)
	aSvFolder[2][3]:= Len(aCols)
ElseIf nEstou == 3		// Se estiver no folder Controle de Chamadas
	// Esconde a GetDados de Controle de Chamadas
	If	!Empty(nIndo)
		o3Get:Hide()
		o3Get:oBrowse:Hide()
		o3Get:oBrowse:lDisablePaint := .T.
	EndIf
	
	// Atualiza matriz atraves do aCols alterado
	aSvFolder[3][1]:= Aclone(aHeader)
	aSvFolder[3][2]:= Aclone(aCols)
	aSvFolder[3][3]:= Len(aCols)
ElseIf nEstou == 4		// Se estiver no folder Idiomas
	// Esconde a GetDados de Fases x Idiomas
	If	!Empty(nIndo)
		
		o4Get:Hide()
		o4Get:oBrowse:Hide()
		o4Get:oBrowse:lDisablePaint := .T.
	EndIf
	
	// Atualiza matriz atraves do aCols alterado
	aSvFolder[4][1]:= Aclone(aHeader)
	aSvFolder[4][2]:= Aclone(aCols)
	aSvFolder[4][3]:= Len(aCols)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder do ENEM / Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nEstou == 5		// Se estiver no folder ENEM
	
	// Esconde a GetDados de ENEM
	If	!Empty(nIndo)
		o5Get:Hide()
		o5Get:oBrowse:Hide()
		o5Get:oBrowse:lDisablePaint := .T.
	EndIf
	
	// Atualiza matriz atraves do aCols alterado
	aSvFolder[5][1]:= Aclone(aHeader)
	aSvFolder[5][2]:= Aclone(aCols)
	aSvFolder[5][3]:= Len(aCols)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder do Historico Escolar / Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
ElseIf nEstou == 6		// Se estiver no folder Historico Escolar
	
	// Esconde a GetDados de Historico Escolar
	If	!Empty(nIndo)
		o6Get:Hide()
		o6Get:oBrowse:Hide()
		o6Get:oBrowse:lDisablePaint := .T.
	EndIf
	
	// Atualiza matriz atraves do aCols alterado
	aSvFolder[6][1]:= Aclone(aHeader)
	aSvFolder[6][2]:= Aclone(aCols)
	aSvFolder[6][3]:= Len(aCols)
	
EndIf

If	nIndo == 1			// Se estiver indo para o folder Cursos
	
	// Mostra a GetDados de Cursos
	o1Get:Show()
	o1Get:oBrowse:Show()
	o1Get:oBrowse:nAt	:= 1
	o1Get:oBrowse:lDisablePaint := .F.
	
	// Atualiza aHeader e aCols com dados de Cursos
	aHeader	:={}
	aCols	:={}
	aHeader := Aclone(aSvFolder[1,1])
	aCols	:= Aclone(aSvFolder[1,2])
	n		:= Len(aCols)
	
	// Refresh na tela Cursos
	o1Get:oBrowse:Refresh(.T.)
	o1Get:ForceRefresh()
	oDlgEsp:Refresh()
	
ElseIf nIndo == 2
	
	// Mostra a GetDados Fases
	o2Get:Show()
	o2Get:oBrowse:Show()
	o2Get:oBrowse:nAt	:= 1
	o2Get:oBrowse:lDisablePaint := .F.
	
	// Atualiza aHeader e aCols com dados de Fases
	aHeader	:={}
	aCols	:={}
	aHeader := Aclone(aSvFolder[2,1])
	aCols	:= Aclone(aSvFolder[2,2])
	n		:= Len(aCols)
	
	// Refresh na tela Fases
	o2Get:oBrowse:Refresh(.T.)
	o2Get:ForceRefresh()
	oDlgEsp:Refresh()
	
ElseIf nIndo == 3
	
	// Mostra a GetDados Controle de Chamadas
	o3Get:Show()
	o3Get:oBrowse:Show()
	o3Get:oBrowse:nAt	:= 1
	o3Get:oBrowse:lDisablePaint := .F.
	
	// Atualiza aHeader e aCols com dados de Controle de Chamadas
	aHeader	:={}
	aCols	:={}
	aHeader := Aclone(aSvFolder[3,1])
	aCols	:= Aclone(aSvFolder[3,2])
	n		:= Len(aCols)
	
	// Refresh na tela Controle de Chamadas
	o3Get:oBrowse:Refresh(.T.)
	o3Get:ForceRefresh()
	oDlgEsp:Refresh()
	
ElseIf nIndo == 4
	
	// Mostra a GetDados Idiomas
	o4Get:Show()
	o4Get:oBrowse:Show()
	o4Get:oBrowse:nAt	:= 1
	o4Get:oBrowse:lDisablePaint := .F.
	
	// Atualiza aHeader e aCols com dados de Fases x Idiomas
	aHeader	:={}
	aCols	:={}
	aHeader := Aclone(aSvFolder[4,1])
	aCols	:= Aclone(aSvFolder[4,2])
	n		:= Len(aCols)
	
	// Refresh na tela Fases x Idiomas
	o4Get:oBrowse:Refresh(.T.)
	o4Get:ForceRefresh()
	oDlgEsp:Refresh()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder do ENEM / Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
ElseIf nIndo == 5

	If JA6->( FieldPos("JA6_CENEM") ) > 0
		If M->JA6_CENEM == "1"
			// Mostra a GetDados ENEM
			o5Get:Show()
			o5Get:oBrowse:Show()
			o5Get:oBrowse:nAt	:= 1
			o5Get:oBrowse:lDisablePaint := .F.
			
			// Atualiza aHeader e aCols com dados de ENEM
			aHeader	:={}
			aCols	:={}
			aHeader := Aclone(aSvFolder[5,1])
			aCols	:= Aclone(aSvFolder[5,2])
			n		:= Len(aCols)

			For ncpo1 := 1 To Len(aHeader)
				If Trim(aHeader[ncpo1][2]) == "JDM_DISCIP"
					For ncpo2 := 1 to Len(acols)
						If !EMPTY(aCols[ncpo2][ncpo1])
							aCols[ncpo2][ncpo1+1] := Posicione("JAE",1,XFILIAL("JAE")+aCols[ncpo2][ncpo1],"JAE_DESC")
						EndIf
					next
				EndIf
			next
			For ncpo1 := 1 To Len(aHeader)
				If Trim(aHeader[ncpo1][2]) == "JDM_EQVCON"
					For ncpo2 := 1 to Len(acols)
						If !EMPTY(aCols[ncpo2][ncpo1])
							aCols[ncpo2][ncpo1+1] := Posicione("JDQ",1,XFILIAL("JDQ")+aCols[ncpo2][ncpo1],"JDQ_DESC")
						EndIf
					next
				EndIf
			next
			For ncpo1 := 1 To Len(aHeader)
				If Trim(aHeader[ncpo1][2]) == "JDM_DISREL"
					For ncpo2 := 1 to Len(acols)
						If !EMPTY(aCols[ncpo2][ncpo1])
							aCols[ncpo2][ncpo1+1] := Posicione("JAE",1,XFILIAL("JAE")+aCols[ncpo2][ncpo1],"JAE_DESC")
						EndIf
					next
				EndIf
			next
			// Refresh na tela ENEM
			o5Get:oBrowse:Refresh(.T.)
			o5Get:ForceRefresh()
			oDlgEsp:Refresh()
		Else
			msgalert(STR0023,STR0024) //"Para preencher esta pasta, escolha a opção Sim no campo ENEM na pasta Formas de Acesso."###"Aviso!"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Folder do Historico Escolar / Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if nEstou == 6
				o6Get:Show()
				o6Get:oBrowse:Show()
				o6Get:oBrowse:nAt	:= 1
				o6Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[6,1])
				aCols	:= Aclone(aSvFolder[6,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o6Get:oBrowse:Refresh(.T.)
				o6Get:ForceRefresh()
				oDlgEsp:Refresh()
				
			Elseif nEstou == 4
				o4Get:Show()
				o4Get:oBrowse:Show()
				o4Get:oBrowse:nAt	:= 1
				o4Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[4,1])
				aCols	:= Aclone(aSvFolder[4,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o4Get:oBrowse:Refresh(.T.)
				o4Get:ForceRefresh()
				oDlgEsp:Refresh()
				
			elseif nEstou == 3
				o3Get:Show()
				o3Get:oBrowse:Show()
				o3Get:oBrowse:nAt	:= 1
				o3Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[3,1])
				aCols	:= Aclone(aSvFolder[3,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o3Get:oBrowse:Refresh(.T.)
				o3Get:ForceRefresh()
				oDlgEsp:Refresh()
				
			elseif nEstou == 2
				o2Get:Show()
				o2Get:oBrowse:Show()
				o2Get:oBrowse:nAt	:= 1
				o2Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[2,1])
				aCols	:= Aclone(aSvFolder[2,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o2Get:oBrowse:Refresh(.T.)
				o2Get:ForceRefresh()
				oDlgEsp:Refresh()
				
			elseif nEstou == 1
				o1Get:Show()
				o1Get:oBrowse:Show()
				o1Get:oBrowse:nAt	:= 1
				o1Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[1,1])
				aCols	:= Aclone(aSvFolder[1,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o1Get:oBrowse:Refresh(.T.)
				o1Get:ForceRefresh()
				oDlgEsp:Refresh()
			endif
			return .f.
			
		EndIf
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder do Historico Escolar / Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
ElseIf nIndo == 6
	If JA6->( FieldPos("JA6_CHIST") ) > 0
		If M->JA6_CHIST == "1"
			// Mostra a GetDados ENEM
			o6Get:Show()
			o6Get:oBrowse:Show()
			o6Get:oBrowse:nAt	:= 1
			o6Get:oBrowse:lDisablePaint := .F.
			
			// Atualiza aHeader e aCols com dados de HISTORICO ESCOLAR
			aHeader	:={}
			aCols	:={}
			aHeader := Aclone(aSvFolder[6,1])
			aCols	:= Aclone(aSvFolder[6,2])
			n		:= Len(aCols)
			
			
			For ncpo1 := 1 To Len(aHeader)
				If Trim(aHeader[ncpo1][2]) == "JDM_DISCIP"
					For ncpo2 := 1 to Len(acols)
						If !EMPTY(aCols[ncpo2][ncpo1])
							aCols[ncpo2][ncpo1+1] := Posicione("JAE",1,XFILIAL("JAE")+aCols[ncpo2][ncpo1],"JAE_DESC")
						EndIf
					next
				EndIf
			next
			For ncpo1 := 1 To Len(aHeader)
				If Trim(aHeader[ncpo1][2]) == "JDM_EQVCON"
					For ncpo2 := 1 to Len(acols)
						If !EMPTY(aCols[ncpo2][ncpo1])
							aCols[ncpo2][ncpo1+1] := Posicione("JDQ",1,XFILIAL("JDQ")+aCols[ncpo2][ncpo1],"JDQ_DESC")
						EndIf
					next
				EndIf
			next
			For ncpo1 := 1 To Len(aHeader)
				If Trim(aHeader[ncpo1][2]) == "JDM_DISREL"
					For ncpo2 := 1 to Len(acols)
						If !EMPTY(aCols[ncpo2][ncpo1])
							aCols[ncpo2][ncpo1+1] := Posicione("JAE",1,XFILIAL("JAE")+aCols[ncpo2][ncpo1],"JAE_DESC")
						EndIf
					next
				EndIf
			next
			// Refresh na tela HISTORICO ESCOLAR
			o6Get:oBrowse:Refresh(.T.)
			o6Get:ForceRefresh()
			oDlgEsp:Refresh()
		Else
			msgalert(STR0025,STR0024) //"Para preencher esta pasta, escolha a opção Sim no campo Historico Escolar na pasta Formas de Acesso."###"Aviso!"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Folder do ENEM / Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			if nEstou == 5
				o5Get:Show()
				o5Get:oBrowse:Show()
				o5Get:oBrowse:nAt	:= 1
				o5Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[5,1])
				aCols	:= Aclone(aSvFolder[5,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o5Get:oBrowse:Refresh(.T.)
				o5Get:ForceRefresh()
				oDlgEsp:Refresh()
				
			elseif nEstou == 4
				o4Get:Show()
				o4Get:oBrowse:Show()
				o4Get:oBrowse:nAt	:= 1
				o4Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[4,1])
				aCols	:= Aclone(aSvFolder[4,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o4Get:oBrowse:Refresh(.T.)
				o4Get:ForceRefresh()
				oDlgEsp:Refresh()
				
			elseif nEstou == 3
				o3Get:Show()
				o3Get:oBrowse:Show()
				o3Get:oBrowse:nAt	:= 1
				o3Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[3,1])
				aCols	:= Aclone(aSvFolder[3,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o3Get:oBrowse:Refresh(.T.)
				o3Get:ForceRefresh()
				oDlgEsp:Refresh()
				
			elseif nEstou == 2
				o2Get:Show()
				o2Get:oBrowse:Show()
				o2Get:oBrowse:nAt	:= 1
				o2Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[2,1])
				aCols	:= Aclone(aSvFolder[2,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o2Get:oBrowse:Refresh(.T.)
				o2Get:ForceRefresh()
				oDlgEsp:Refresh()
				
			elseif nEstou == 1
				o1Get:Show()
				o1Get:oBrowse:Show()
				o1Get:oBrowse:nAt	:= 1
				o1Get:oBrowse:lDisablePaint := .F.
				
				// Atualiza aHeader e aCols com dados de Fases x Idiomas
				aHeader	:={}
				aCols	:={}
				aHeader := Aclone(aSvFolder[1,1])
				aCols	:= Aclone(aSvFolder[1,2])
				n		:= Len(aCols)
				
				// Refresh na tela Fases x Idiomas
				o1Get:oBrowse:Refresh(.T.)
				o1Get:ForceRefresh()
				oDlgEsp:Refresh()
			endif
			return .f.
			
		EndIf
	Endif
	
EndIf

oFolder:Refresh(.T.)
nEstou := nIndo

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC080Grava³ Autor ³ Expedito Mendonca Jr ³ Data ³14.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080Grava(ExpN1)                              	    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = 2. Visualizar                                      ³±±
±±³			 ³         3. Incluir                                         ³±±
±±³			 ³         4. Alterar                                         ³±±
±±³			 ³         5. Excluir                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080Grava(nOpcx, nSaveSX8)
Local bCampo	:= { |nCpo| Field(nCpo) }
Local nCntFor	:= 0
Local aFolders 	:= {{"JA7",3},;	//alias, ordem
					{"JAI",2},;
					{"JAC",2},;
					{"JAD",2}}

Local nLenExc // Linhas do Array aExclui					
Local lExistJDM := TCCanOpen(RetSqlName("JDM"))
Local aExclui := {{"JA9",2,{||JA9_FILIAL+JA9_CODIGO}},;	//Alias, Ordem, Chave
				{"JA8",3,{||JA8_FILIAL+JA8_CODIGO}},;
				{"JA7",3,{||JA7_FILIAL+JA7_CODIGO}},;
				{"JAI",2,{||JAI_FILIAL+JAI_CODIGO}},;
				{"JAD",2,{||JAD_FILIAL+JAD_CODIGO}},;
				{"JAC",2,{||JAC_FILIAL+JAC_CODIGO}} }
  
if lExistJDM
	Aadd(aExclui,{"JDM",1,{||JDM_FILIAL+JDM_PROSEL}} )
endif                     
				
nLenExc  := Len(aExclui)		

IF lExistJDM
	aadd(aFolders,{"JDM",1})
	aadd(aFolders,{"JDM",1})
	aadd(aExclui,{"JDM",1,{||JDM_FILIAL+JDM_PROSEL}})
Endif

If	nOpcx == 5				//Excluir
	
	If MsgYesNo(STR0011,STR0012) //"Ao excluir um Processo Seletivo, todos os Cursos, Fases, Controle de Chamadas, Idiomas, Disciplinas, Locais e Equipe relacionados a ele tambem serao excluidos, confirma exclusao?"###"Atencao"
		
		Begin Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui os itens dos folders	(Cursos,Fases,Controle de Chamadas, Idiomas)  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		for nCntFor := 1 to nLenExc
			dbSelectArea(aExclui[nCntFor][1])
			dbSetOrder(aExclui[nCntFor][2])
			dbSeek(xFilial(aExclui[nCntFor][1])+M->JA6_CODIGO)
			While Eval(aExclui[nCntFor][3]) == xFilial(aExclui[nCntFor][1])+M->JA6_CODIGO .and. !Eof()
				RecLock(aExclui[nCntFor][1],.F.)
				DbDelete()
				MsUnLock()
				dbSkip()
			EndDo
		next
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui o Processo Seletivo (Header)                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JA6")
		RecLock("JA6",.F.)
		DbDelete()
		MsUnLock()


		If ExistBlock( "AC080Del" )
			aRotina := U_AC080Del(JA6->JA6_CODIGO)
		EndIf

		End Transaction
		
	Endif
EndIf

If	nOpcx == 3 .Or. nOpcx == 4		// Incluir ou Alterar
	
	Begin Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o Processo Seletivo (Header)                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JA6")
	DbSetOrder(1)

	RecLock( "JA6", !DbSeek( xFilial( "JA6" ) + M->JA6_CODIGO ) )
	For nCntFor := 1 To FCount()
		If FieldName(nCntFor) # "JA6_STATUS"
			If FieldName(nCntFor) == "JA6_FILIAL"
				FieldPut(nCntFor, xFilial("JA6"))
			Else
				If TYPE("M->"+(Alltrim( Field(nCntFor) ))) != "U"
					FieldPut(nCntFor, M->&(EVAL(bCampo,nCntFor)))
				EndIf
			EndIf
		EndIf
	Next
	MsUnLock()
	
	If __lSX8 .and. nOpcx == 3		// inclusao
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
	Else
		RollBackSX8()
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os itens dos folders (Cursos,Fases,Controle de Chamadas, Idiomas)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for nCntFor := 1 to Len(aFolders)
		AC080GRVFOL(aFolders[nCntFor][1],aFolders[nCntFor][2],nCntFor,nOpcx)
	next

	EvalTrigger()
	End Transaction
EndIf
Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC080GRVFO³ Autor ³ Expedito Mendonca Jr  ³ Data ³14.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava os arquivos referentes aos folders desta tela, ou    ³±±
±±³          ³ seja, Cursos,Fases,Controle de Chamadas, Idiomas, ENEM	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080GRVFOL(ExpC1,ExpN1,ExpN2)		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo que sera gravado                  ³±±
±±³			 ³ ExpN1 = Ordem do arquivo que sera utilizada  com ExpA1     ³±±
±±³			 ³ ExpN2 = Numero do Folder que sera gravado                  ³±±
±±³			 ³ ExpN3 = Opcao atual: 3-Inclusao, 4-Alteracao ou 5-Exclusao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC080GRVFOL(cAlias,nOrdem,nFolder,nOpcx)
Local nPosVagLiv := 0
Local nPosVagPre := 0
Local nPosNumVag := 0
Local aAreax     :={}
Local nCntFor,nI,nPos
Local lExistJDM := TCCanOpen(RetSqlName("JDM"))
Local dDtAnt, dDtAtual
Local cCodigo, cFaseAnt, cFaseAtual, cHoraDeAnt, cHoraDeAtual, cHoraAteAnt, cHoraAteAtual
Local lTemHR     := .F.
Local cHoraI     := ''
Local cHoraF     := ''
Local cCodProH   := ''
Local cCodFasH   := ''

Private cMacroTmp
Private cCodPro
Private cCodGab
Private cCodFas
Private aCodGabx := {}

dbSelectArea('JAV')
lTemHr := iif(FieldPos('JAV_HIFASE')>0,.T.,.F.) 

If cAlias == "JDM"
	If !lExistJDM
		Return .T.
	Endif
Endif
aHeader	:={}
aCols	:={}
aHeader	:= Aclone(aSvFolder[nFolder,1])
aCols	:= Aclone(aSvFolder[nFolder,2])

nPos 		:= Ascan(aHeader,{|x| AllTrim(x[2]) == PrefixoCpo(cAlias)+"_ITEM" })
nPosVagLiv 	:= aScan( aHeader, { |x| AllTrim(x[2]) == "JA7_VAGLIV" } )
nPosVagPre 	:= aScan( aHeader, { |x| AllTrim(x[2]) == "JA7_VAGPRE" } )
nPosNumVag 	:= aScan( aHeader, { |x| AllTrim(x[2]) == "JA7_NUMVAG" } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Delecao ENEM / Historico Escolar - Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if nFolder == 5
	
	dbSelectArea(cAlias)
	dbSetOrder(nOrdem)
	DbSeek(xFilial(cAlias) + M->JA6_CODIGO + "1")
	while !eof()
		RecLock(cAlias,.F.)
		DbDelete()
		MsUnLock()
		dbSkip()
	Enddo
	
endif

if nFolder == 6
	
	dbSelectArea(cAlias)
	dbSetOrder(nOrdem)
	DbSeek(xFilial(cAlias) + M->JA6_CODIGO + "2")
	while !eof()
		RecLock(cAlias,.F.)
		DbDelete()
		MsUnLock()
		dbSkip()
	Enddo
	
endif

dbSelectArea(cAlias)
dbSetOrder(nOrdem)

     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a rotina de ajuste na JAV, caso o gabarito tenha sido alterado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nFolder == 2 .and. nOpcx == 4 .and. o2Get:lModified 
	For nI := 1 to len(aCols)
		if lTemHR
			cHoraI    := A080HrFas(1,nI,aHeader,aCols)
			cHoraF    := A080HrFas(2,nI,aHeader,aCols)
			cConteudo := A080HrFas(3,nI,aHeader,aCols)
			cCodProH  := M->JA6_CODIGO
			cCodFasH  := A080HrFas(4,nI,aHeader,aCols)
			dDtAnt    := A080HrFas(5,nI,aHeader,aCols)
			JAI->( DbSetOrder(1) )
			JAI->( DbSeek( xFilial("JAI") + cCodProH + cCodFasH + dtos(dDtAnt) + cConteudo + cHoraI ))
			
			If JAI->JAI_CODGAB <> cConteudo
				AC080JAV(cConteudo,cCodProH,cCodFasH,cHoraI,cHoraF,dDtAnt)
			EndIf	
		else
			cConteudo := A080HrFas(3,nI,aHeader,aCols)
			cCodProH  := M->JA6_CODIGO
			cCodFasH  := A080HrFas(4,nI,aHeader,aCols)
			dDtAnt    := A080HrFas(5,nI,aHeader,aCols)			
			JAI->( DbSetOrder(1) )
			JAI->( DbSeek( xFilial("JAI") + cCodProH + cCodFasH + dtos(dDtAnt) + cConteudo ))
			
			If JAI->JAI_CODGAB <> cConteudo
				AC080JAV(cConteudo,cCodProH,cCodFasH,,,dDtAnt)			
			EndIf	


		endif
	Next nI  
endif	

for nCntFor := 1 to Len(aCols)
	
	IF nFolder <> 5 .and. nFolder <> 6
		
		If	aCols[nCntFor,Len(aCols[nCntFor])]	   	// a linha do aCols esta deletada

			If	dbSeek(xFilial(cAlias) + M->JA6_CODIGO + aCols[nCntFor][nPos] ,.F. )
				RecLock(cAlias,.F.)
				DbDelete()
				// Exclui campo memo virtual
				MSMM("JAI_MEMO1",,,,2)
				MsUnLock()
			EndIf
		Else											// a linha do aCols nao esta deletada
			
			If cAlias == "JAI"	.AND. nOpcx == 4  // Este If foi reposicionado para que não ocorra não conformidade,
				aAreax = GetArea()                // quando varias linhas do folder fases no processo seletivo forem
				cCodPro := AllTrim(M->JA6_CODIGO) // alteradas. 11/02/08 - Otacilio. BOPS 139757
				cCodGab := GDfieldGet(cAlias+"_CODGAB",nCntFor)
				cCodFas := GDfieldGet(cAlias+"_FASE",nCntFor)
				(cAlias)->(dbSetOrder(3))
				If !(cAlias)->( DbSeek(xFilial(cAlias)+cCodPro+cCodGab) )
					AADD( aCodGabx , {cCodPro , cCodGab, cCodFas} )
					RestArea(aAreax)
				Endif
				dbSelectArea(cAlias)
				dbSetOrder(nOrdem)
			Endif
			
			RecLock( cAlias , !DbSeek(xFilial(cAlias) + M->JA6_CODIGO + aCols[nCntFor][nPos] ) )
			
			cMacroTmp:=cAlias+"_FILIAL"
			FieldPut(FieldPos(cMacroTmp),xFilial(cAlias))
			
			cMacroTmp:=cAlias+"_CODIGO"
			FieldPut(FieldPos(cMacroTmp),M->JA6_CODIGO)
			
			If nFolder == 2 .and. cAlias == "JAI"
				dDtAnt     	:=  Dtos(JAI->JAI_DTNOR)
				cFaseAnt 	:= JAI->JAI_FASE
				if lAgenda
					cHoraDeAnt  := JAI->JAI_HRNDE
					cHoraAteAnt := JAI->JAI_HRNATE
				endif
				cCodigo 	:= JAI->JAI_CODIGO
			EndIf
			
			// renumera o aCols
			aCols[nCntFor][nPos]:=GDfieldGet(cAlias+"_ITEM",nCntFor)
			IF nfolder<>5 .and. nFolder<>6
				For nI := 1 To Len(aHeader)
					If FieldPos(aHeader[nI,2]) > 0
						If nFolder == 1 .And. AllTrim(aHeader[nI,2]) == "JA7_VAGLIV" 		.And. ;
							(nPosVagLiv <> 0 .And. nPosNumVag <> 0 .And. nPosVagPre <> 0) 	.And. ;
							(aCols[nCntFor,nPosVagLiv] # (aCols[nCntFor,nPosNumVag] - aCols[nCntFor,nPosVagPre]))
							FieldPut(FieldPos(aHeader[nI,2]), aCols[nCntFor,nPosNumVag] - aCols[nCntFor,nPosVagPre])
						Else
							FieldPut(FieldPos(aHeader[nI,2]), aCols[nCntFor,nI])
							If nFolder == 2 .AND. nOpcx == 4 .AND. AllTrim(aHeader[nI,2]) == "JAI_CODGAB"
								cConteudo := aCols[nCntFor,nI]
							Endif
						EndIf
					Endif
				Next
			Else
				For nI := 1 To Len(aHeader)
					If FieldPos(aHeader[nI,2]) > 0
						FieldPut(FieldPos(aHeader[nI,2]), aCols[nCntFor,nI])
					Endif
				Next
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se for a pasta "Fases", atualiza campos memo se for inclusao ou alteracao  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nFolder == 2
				cMemo := aCols[nCntFor][GDFieldPos("JAI_MMAIL")]
				If nOpcx == 3	// Inclusao
					MSMM(,TamSx3("JAI_MMAIL")[1],,cMemo,1,,,"JAI","JAI_MEMO1")
				Else
					MSMM("JAI_MEMO1",TamSx3("JAI_MMAIL")[1],,cMemo,1,,,"JAI","JAI_MEMO1")
				EndIf
				dDtAtual:= DtoS(JAI->JAI_DTNOR)
				if lAgenda
					cHoraDeAtual  := JAI->JAI_HRNDE
					cHoraAteAtual := JAI->JAI_HRNATE
				endif
				cFaseAtual:= JAI->JAI_FASE
				
				If dDtAnt != dDtAtual .or. cFaseAnt!=cFaseAtual .or. cHoraDeAnt !=cHoraDeAtual .or. cHoraAteAnt !=cHoraAteAtual
					JA9->(dbsetOrder(5))
					JA9->(dbseek(xfilial("JA9")+JAI->JAI_CODIGO, .f.))
					While JA9->(!Eof())
						If JA9->(FieldPos("JA9_HRNDE")) > 0 .And. JA9->(FieldPos("JA9_HRNATE")) > 0
							If JA9->JA9_CODIGO == cCodigo .and. JA9->JA9_FASE == cFaseAnt .And. JA9->JA9_ITEM == JAI->JAI_ITEM .and. JA9->JA9_HRNDE == cHoraDeAnt .and.  JA9->JA9_HRNATE == cHoraAteAnt
								RecLock("JA9", .F.)
								JA9->JA9_DTNOR:= StoD(dDtAtual)
								JA9->JA9_FASE:= cFaseAtual
								JA9->JA9_ITEM:= JAI->JAI_ITEM
								JA9->JA9_HRNDE:= cHoraDeAtual
								JA9->JA9_HRNATE:= cHoraAteAtual
								JA9->( MsUnlock())
							EndIf
						Else
							If JA9->JA9_CODIGO == cCodigo .and. JA9->JA9_FASE == cFaseAnt .And. JA9->JA9_ITEM == JAI->JAI_ITEM
								RecLock("JA9", .f.)
								JA9->JA9_DTNOR:= StoD(dDtAtual)
								JA9->JA9_FASE:= cFaseAtual
								JA9->JA9_ITEM:= JAI->JAI_ITEM
								JA9->( MsUnlock())
							EndIf
						Endif
						JA9->(dbskip())
						loop
					End
				EndIf
			EndIf
			
			(cAlias)->(MsUnLock())
		endif
		
	ELSE
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao se os folders Enem ou Historico Escolar estiverem habilitados  ³
		//³ Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		
		If !GDDeleted(nCntFor) //.and. acols[ncpo5,len(aheader)+1] == .f.
			
			If nFolder ==	5  
				If JA6->( FieldPos("JA6_CENEM") ) > 0
					if M->JA6_CENEM == "1"
						RecLock(cAlias,.t.)
						cMacroTmp:=cAlias+"_FILIAL"
						FieldPut(FieldPos(cMacroTmp),xFilial(cAlias))
						
						JDM->JDM_PROSEL := M->JA6_CODIGO
						// tratar quando for incluso o sexto folder - historico escolar
						//	     if nFolder == 5
						JDM->JDM_FORMA := "1"
						
						For nI := 1 To Len(aHeader)
							If FieldPos(aHeader[nI,2]) > 0
								FieldPut(FieldPos(aHeader[nI,2]), aCols[nCntFor,nI])
							Endif
						Next
						
						MsUnLock()
					endif
				EndIf
			endif
			
			If nFolder ==	6  
				If JA6->( FieldPos("JA6_CHIST") ) > 0
					if M->JA6_CHIST == "1"
						RecLock(cAlias,.t.)
						cMacroTmp:=cAlias+"_FILIAL"
						FieldPut(FieldPos(cMacroTmp),xFilial(cAlias))
						
						JDM->JDM_PROSEL := M->JA6_CODIGO
						// tratar quando for incluso o sexto folder - historico escolar
						JDM->JDM_FORMA := "2"
						
						
						For nI := 1 To Len(aHeader)
							If FieldPos(aHeader[nI,2]) > 0
								FieldPut(FieldPos(aHeader[nI,2]), aCols[nCntFor,nI])
							Endif
						Next
						
						MsUnLock()
					endif
				EndIf
			endif
			
		Endif
		
	ENDIF
next

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC080LinOk³ Autor ³ Expedito Mendonca Jr ³ Data ³14.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar a linha da getdados                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080LINOK(ExpN1)					          			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Numero do Folder                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC080LinOk( nFolder )
Local nPos, nCntFor, nI, nPos1
Local aPosChave := {}
Local lRepetido
Local lRet := .T.
 
Local aCampos := 0
Local nFase   := 0

Local cCRIDS1
Local cCRIDS2
Local cCRIDS3
Local cCRIDE1
Local cCRIDE2
Local cCRIDE3

Local cCodAtu
Local cCodAnt

Local ncpo1
Local ncpo2
Local ncpo3
Local ncpo4
Local ncpo5
Local ncpo6


If !aCols[n][len( aHeader ) + 1]		// a linha nao esta deletada
	IF nFolder <> 5 .and. nFolder <> 6
		for nCntFor := 1 to Len(aCpoObrig[nFolder])
			nPos := Ascan(aHeader,{|x| AllTrim(x[2])==aCpoObrig[nFolder,nCntFor]})
			If nPos > 0 .and. Empty(aCols[n,nPos])
				Help(' ', 1, 'OBRIGAT')
				Return .F.
			Endif
		next
		
		for nCntFor := 1 to Len(aCpoChave[nFolder])
			nPos := Ascan(aHeader,{|x| AllTrim(x[2])==aCpoChave[nFolder,nCntFor]})
			If nPos > 0
				aAdd(aPosChave,nPos)
			Endif
		next
		
		If nFolder == 2
			For nI := 1 to Len( aHeader )
				If aHeader[nI,2] == "JAI_CRIDS1"
					cCRIDS1 := aCols[n,nI]
				ElseIf aHeader[nI,2] == "JAI_CRIDS2"
					cCRIDS2 := aCols[n,nI]
				ElseIf aHeader[nI,2] == "JAI_CRIDS3"
					cCRIDS3 := aCols[n,nI]
				ElseIf aHeader[nI,2] == "JAI_CRIDE1"
					cCRIDE1 := aCols[n,nI]
				ElseIf aHeader[nI,2] == "JAI_CRIDE2"
					cCRIDE2 := aCols[n,nI]
				ElseIf aHeader[nI,2] == "JAI_CRIDE3"
					cCRIDE3 := aCols[n,nI]
				EndIf
			Next nI
			
			// Verifica se exite algum criterio de desclassificacao igual ao outro e se pelo menos dois deles estao preenchidos
			If	( cCRIDS1 == cCRIDS2 .or. cCRIDS1 == cCRIDS3 .or. cCRIDS2 == cCRIDS3 ) .and.;
				Len( AllTrim( cCRIDS1 + cCRIDS2 + cCRIDS3 ) ) > 1
				Help(' ', 1, 'ACAA080_01')
				lRet := .F.
			EndIf
			
			// Verifica se exite algum criterio de desempate igual ao outro e se pelo menos dois deles estao preenchidos
			If	( cCRIDE1 == cCRIDE2 .or. cCRIDE1 == cCRIDE3 .or. cCRIDE2 == cCRIDE3 ) .and.;
				Len( AllTrim( cCRIDE1 + cCRIDE2 + cCRIDE3 ) ) > 1
				Help(' ', 1, 'ACAA080_02')
				lRet := .F.
			EndIf
		EndIf
		
		If len( aCols ) > 1
			
			For nI:= 1 To Len( aCols )
				If ( nI != n ) .and. !aCols[nI][len( aHeader ) + 1]
					
					lRepetido := .T.
					For nCntFor := 1 to Len(aCpoChave[nFolder])
						If aCols[nI,aPosChave[nCntFor]] != aCols[n,aPosChave[nCntFor]]
							lRepetido := .F.
							Exit
						Endif
					Next
					
					If lRepetido
						lRet:=.F.
						Help(' ', 1, 'JAGRAVADO')
						Exit
					End
					
				Endif
			Next
			
		Endif
	ENDIF
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao de cada linha da GetDados nos folders Enem e Hist. Escolar    ³
//³ Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nFolder == 5 .or. nFolder == 6
	
	For ncpo1 := 1 To Len(aHeader)
		If Trim(aHeader[ncpo1][2]) == "JDM_TIPO"
			If aCols[n][ncpo1] == " " .and. !GDDeleted(n)
				msgalert(STR0026,STR0027) //"O campo Tipo de Nota é obrigatório na pasta ENEM!!!"###"Campo Obrigatório!!!"
				return .f.
			EndIf
		EndIf
	next
	
	For ncpo1 := 1 To Len(aHeader)
		If Trim(aHeader[ncpo1][2]) == "JDM_TIPO"
			If aCols[n][ncpo1] == " " .and. !GDDeleted(n)
				msgalert(STR0026,STR0027) //"O campo Tipo de Nota é obrigatório na pasta ENEM!!!"###"Campo Obrigatório!!!"
				return .f.
			EndIf
		EndIf
	next
	
	
	For ncpo1 := 1 To Len(aHeader)
		If Trim(aHeader[ncpo1][2]) == "JDM_CONSID"
			If aCols[n][ncpo1] == " ".and. !GDDeleted(n)
				msgalert(STR0028,STR0027) //"O campo Considera na Soma da Pontuação é obrigatório na pasta ENEM!!!"###"Campo Obrigatório!!!"
				return .f.
			EndIf
		EndIf
	next
	
	If GdFieldGet("JDM_CRIAVA") == "2" .OR. GdFieldGet("JDM_CRIAVA") == "3"
		If Empty(GdFieldGet("JDM_EQVCON")) .AND. !GDDeleted(n)
			msgalert(STR0029,STR0027) //"O campo Equivalência de Conceitos é obrigatório caso o critério de avaliação seje por Conceito ou por Ambos (Conceito+Nota)."###"Campo Obrigatório!!!"
			Return .F.
/*		ElseIF Empty(GdFieldGet("JDM_DISREL")) .AND. !GDDeleted(n)
			msgalert(STR0057,STR0027) //"O campo Disciplina Relacionada é obrigatório caso o critério de avaliação seje por Conceito ou por Ambos (Conceito+Nota)."###"Campo Obrigatório!!!"
			Return .F.*/
		EndIf
	Endif	
	
	For ncpo1 := 1 To Len(aHeader)
		
		If Trim(aHeader[ncpo1][2]) == "JDM_TIPO"
			
			If aCols[n][ncpo1] == "1"
				cCodAtu := aCols[n][ncpo1]
			else
				cCodAtu := "2"
			EndIf
		EndIf
	next

	ncpo5 := n-1
	For ncpo3 := 1 To Len(aHeader)
		For ncpo4 := 1 to ncpo5
			If Trim(aHeader[ncpo3][2]) == "JDM_TIPO"
				If !GDDeleted(ncpo4) .and. acols[ncpo5,len(aheader)+1] == .f.
					If aCols[ncpo4][ncpo3] == "1"
						cCodAnt := "1"
					Else
						cCodAnt    := "0"
					EndIf
					IF cCodAnt <> alltrim(str(n))
						if cCodAtu == cCodAnt //.and. ncpo5 <> ncpo4
							
							msgalert(STR0030,STR0031) //"Só pode existir um regiistro tipo Parte Objetiva nesta pasta."###"Aviso!!!"
							//				acols[ncpo2-1,len(aheader)+1] := .t.  // deleta a linha duplicada
							ncpo4 := ncpo5
							ncpo3 := Len(aHeader)-1
							lRet := .f.
						endif
					ENDIF
				EndIf
			EndIf
		next
	next
	
	For ncpo1 := 1 To Len(aHeader)
		For ncpo2 := 1 to Len(acols)
			If Trim(aHeader[ncpo1][2]) == "JDM_DISCIP"
				cCodAtu := aCols[ncpo2][ncpo1]
				ncpo6 := ncpo2
			EndIf
		next
	next
	
	
	ncpo5 := ncpo2-1
	For ncpo3 := 1 To Len(aHeader)
		For ncpo4 := 1 to ncpo5
			If Trim(aHeader[ncpo3][2]) == "JDM_DISCIP"
				If !GDDeleted(ncpo4)
					cCodAnt := aCols[ncpo4][ncpo3]
					
					if cCodAtu == cCodAnt .and. ncpo5 <> ncpo4
						If !GDDeleted(ncpo6)
							if alltrim(GDFIELDGET("JDM_DISCIP",n)) == "1"
								mgsalert(STR0032,STR0031) //"Só pode haver uma disciplina como Parte Objetiva, altere-a para Disciplina ou delete o registro para validá-lo."###"Aviso!!!"
								ncpo4 := ncpo5
								lRet := .f.
							else
								msgalert(STR0033,STR0034) //"Disciplina já relacionada neste Processo Seletivo. Escolha outra para relacionar neste Processo."###"Duplicidade!"
								ncpo4 := ncpo5
								lRet := .f.
							EndIf
						endif
					endif
					
					
					If lRet .AND. (GDDeleted(n) .or. alltrim(GDFIELDGET("JDM_DISCIP",n)) <> aCols[len(acols)][ncpo3])
						lRet := .t.
					EndIf
				EndIf
			EndIf
		next
	next
endif

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC080TudOk³ Autor ³ Expedito Mendonca Jr ³ Data ³19.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Informacoes ao teclar no Botao Ok                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080TUDOK(ExpN1)							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = 2. Visualizar                                      ³±±
±±³			 ³         3. Incluir                                         ³±±
±±³			 ³         4. Alterar                                         ³±±
±±³			 ³         5. Excluir                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Function AC080TudOk(nOpcx)
Local nPos, nCntFor, nI, nX
Local aPosChave   := {}
Local lRepetido
Local lRet := .T.
Local lTemFolVazio
Local nFolder := oFolder:nOption
  
Local lTemCort  := .F. //Flag: Verdadeiro se algum curso possui nota de corte
Local lDesCort  := .F. //Flag: Verdadeiro se alguma fase possui Crit de Desclassificacao como "Pontuacao Geral"
Local lDeseMin  := .F. //Flag: Verdadeiro se alguma fase possui Crit de Desempate como "Pontuacao Minima Disciplina"
Local lDeseDis	:= .F. //Flag: Verdadeiro se alguma fase possui Crit de Desempate como "Pontuacao das Disciplinas"
Local lDescMin  := .F. //Flag: Verdadeiro se alguma fase possui Crit de Desclassificacao como "Pontuacao Minima Disciplina"
Local cMens

Local cCodAtu
Local cCodAnt
Local ncpo1
Local ncpo2
Local ncpo3
Local ncpo4
Local ncpo5
if M->JA6_TIPO == "006" .and. JA6->(FieldPos("JA6_CODCID")) > 0 .and. empty(M->JA6_CODCID)
	MSGALERT(STR0035,STR0027) //"Tipo de Processo: Prefeituras (Convênios), o campo de Código da Cidade na pasta Formas de Acesso deve ser preenchido obrigatóriamente."###"Campo Obrigatório!!!"
	Return .f.
EndIf

If JA6->( FieldPos("JA6_CVEST") ) > 0 .AND. JA6->( FieldPos("JA6_CENEM") ) > 0 .AND. JA6->( FieldPos("JA6_CHIST") ) > 0
	if M->JA6_CVEST <> "1" .AND. M->JA6_CENEM <> "1" .AND. M->JA6_CHIST <> "1"
		MSGALERT(STR0036+chr(13)+STR0037,STR0038) //"Pelo menos uma forma de acesso deve estar preenchida na pasta Formas de Acesso."###"Definir se o Processo será por Vestibular, ENEM ou Histórico Escolar"###"Definição obrigatória!!!"
		Return .f.
	endif
	
	If M->JA6_CVEST == "1"
		If Empty(M->JA6_PVEST)
			MSGALERT(STR0058,STR0027) //"O campo Prioridade Vestibular em Formas de Acesso não foi informado."###"Definir se o Processo será por Vestibular, ENEM ou Histórico Escolar"###"Definição obrigatória!!!"
			Return .f.
		Endif
	Endif

	If JA6->( FieldPos("JA6_CENEM") ) > 0
		If M->JA6_CENEM == "1"
			If Empty(M->JA6_PENEM)
				MSGALERT(STR0059,STR0027) //"O campo Prioridade ENEM em Formas de Acesso não foi informado."###"Definir se o Processo será por Vestibular, ENEM ou Histórico Escolar"###"Definição obrigatória!!!"
				Return .f.
			Endif
		EndIf
	Endif
	
	If JA6->( FieldPos("JA6_CHIST") ) > 0
		If M->JA6_CHIST == "1"
			If Empty(M->JA6_PHIST)
				MSGALERT(STR0060,STR0027) //"Pelo menos uma forma de acesso deve estar preenchida na pasta Formas de Acesso."###"Definir se o Processo será por Vestibular, ENEM ou Histórico Escolar"###"Definição obrigatória!!!"
				Return .f.
			Endif
		Endif
	EndIf
Endif

If	nOpcx == 3 .Or. nOpcx == 4	.or. nOpcx == 0	// Incluir ou Alterar ou Validar a mudanca de Folder
	
	If !ArrayVazio(aCols,aHeader,aCpoItem[nFolder])
		If nFolder <> 5 .and. nFolder <> 6
			for nX := 1 to Len(aCols)
				
				If !aCols[nX][len( aHeader ) + 1]	 // a linha nao esta deletada
					
					for nCntFor := 1 to Len(aCpoObrig[nFolder])
						nPos := Ascan(aHeader,{|x| AllTrim(x[2])==aCpoObrig[nFolder,nCntFor]})
						// Data da Prova, Hora De e Hora Ate nao sao obrigatorios
						If nPos > 0 .and. Empty(aCols[nX,nPos])
							Help(' ', 1, 'OBRIGAT')
							Return .F.
						Endif
					next
					for nCntFor := 1 to Len(aCpoChave[nFolder])
						nPos := Ascan(aHeader,{|x| AllTrim(x[2])==aCpoChave[nFolder,nCntFor]})
						If nPos > 0
							aAdd(aPosChave,nPos)
						Endif
					next
					If (nPos:=Ascan(aHeader,{|x| AllTrim(x[2])=="JAI_HREDE"})) > 0 
						// Verifica se o campo JAI_HREDE está preenchido e não permite a comfirmação.
				    	If !Empty(aCols[nX,nPos])
					    	nPos1 := Ascan(aHeader,{|x| AllTrim(x[2])=="JAI_HREATE"})
					    	If Empty(aCols[nX,nPos1])
								Help(' ', 1, 'OBRIGAT')
								Return .F.
					   		EndIf
						EndIf
					EndIf
					
					If len( aCols ) > 1
						
						For nI:= 1 To Len( aCols )
							If ( nI != nX ) .and. !aCols[nI][len( aHeader ) + 1]
								
								lRepetido := .T.
								For nCntFor := 1 to Len(aCpoChave[nFolder])
									If aCols[nI,aPosChave[nCntFor]] != aCols[nX,aPosChave[nCntFor]]
										lRepetido := .F.
										Exit
									Endif
								Next
								
								If lRepetido
									lRet:=.F.
									Help(' ', 1, 'JAGRAVADO')
									Exit
								End
							Endif
						Next
						
					Endif
					
					If !lRet
						Exit
					Endif
					
				Endif
				
			Next
		EndIf
	Endif
	
Endif

If	lRet
	
	If nOpcx == 3 .Or. nOpcx == 4		// Incluir ou Alterar
		lTemFolVazio := .F.
		for nI := 1 to Len(aSvFolder)
			If nI <> nFolder
				If ArrayVazio(aSvFolder[nI,2],aSvFolder[nI,1],aCpoItem[nI])
					lTemFolVazio := .T.
					Exit
				Endif
			Endif
		next
		If !lTemFolVazio
			lTemFolVazio := ArrayVazio(aCols,aHeader,aCpoItem[nFolder])
		Endif
		If lTemFolVazio .and. (nI <> 5 .and. nI <> 6)
			Help(' ', 1, 'OBRIGAT')
			lRet := .F.
		ElseIf lTemFolVazio .and. (nI == 5 .Or. nI == 6)
		    If JA6->( FieldPos("JA6_CENEM") ) > 0 
		       If M->JA6_CENEM == "1" .and. nI == 5
		          Help(' ', 1, 'OBRIGAT')
				  MSGALERT(STR0039,STR0031) //"O campo Enem na pasta Formas de Acesso, está com conteúdo igual a Sim. É necessário relacionar as disciplinas na pasta ENEM para validar o cadastro."###"Aviso!!!"
			   endIf
		    EndIf
		    If JA6->( FieldPos("JA6_CHIST") ) > 0
		       If M->JA6_CHIST == "1" .and. nI == 6
				  MSGALERT(STR0040,STR0031) //"O campo Histórico Escolar na pasta Formas de Acesso, está com conteúdo igual a Sim. É necessário relacionar as disciplinas na pasta Histórico Escolar para validar o cadastro."###"Aviso!!!"
			      Help(' ', 1, 'OBRIGAT')
			   EndIf
			EndIf
			lRet:= .F.
		Else
			// Atualizar aCols auxiliar sempre que teclar botao Ok...
			AC080Muda(0,oFolder:nOption)
		Endif
		
		// Valida preenchimento obrigatorio de BANCO, AGENCIA e CONTA quando o Processo Seletivo tiver VALOR.
		if lRet .and. !Empty( M->JA6_VALOR )
			if Empty( M->JA6_BANCO ) .or. Empty( M->JA6_AGENCI ) .or. Empty( M->JA6_NUMCON )
				Aviso( STR0018, STR0019, {"Ok"} ) //"Campos Obrigatórios"###"É necessário informar Banco, Agência e Conta para processos seletivos com valor."
				lRet := .F.
			endif
		endif
		
	Endif
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao final das GetDados nos folders Enem e Hist. Escolar           ³
//³ Inserido por Carlos Queiroz - 17/05/05 para o Projeto Universo			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if nFolder == 5 .or. nFolder == 6
	
	if nFolder == 5  
		If JA6->( FieldPos("JA6_CENEM") ) > 0
			if M->JA6_CENEM == "1"
				For ncpo1 := 1 To Len(aSvFolder[5,1])
					If Trim(aSvFolder[5,1][ncpo1][2]) == "JDM_TIPO"
						For ncpo2 := 1 to Len(acols)
							If aCols[ncpo2][ncpo1] <> "1" .and. aCols[ncpo2][ncpo1] <> "2"
								msgalert(STR0041,STR0042) //"O campo Tipo de Nota é obrigatório na pasta ENEM. Delete a linha ou preencha o campo."###"Aviso"
								return .f.
							EndIf
						next
					EndIf
				next
			Endif
		EndIf
	endif
	
	if nFolder == 6
		If JA6->( FieldPos("JA6_CHIST") ) > 0
			if M->JA6_CHIST == "1"
				For ncpo1 := 1 To Len(aSvFolder[5,1])
					If Trim(aSvFolder[5,1][ncpo1][2]) == "JDM_TIPO"
						For ncpo2 := 1 to Len(acols)
							If aCols[ncpo2][ncpo1] <> "1" .and. aCols[ncpo2][ncpo1] <> "2"
								msgalert(STR0041,STR0042) //"O campo Tipo de Nota é obrigatório na pasta ENEM. Delete a linha ou preencha o campo."###"Aviso"
								return .f.
							EndIf
						next
					EndIf
				next
			ENDif
		EndIf
	endif
	
	if nFolder == 5
		If JA6->( FieldPos("JA6_CENEM") ) > 0
			IF M->JA6_CENEM == "1"
				For ncpo1 := 1 To Len(aSvFolder[5,1])
					If Trim(aSvFolder[5,1][ncpo1][2]) == "JDM_CONSID"
						For ncpo2 := 1 to Len(acols)
							If aCols[ncpo2][ncpo1] <> "1" .and. aCols[ncpo2][ncpo1] <> "2"
								msgalert(STR0043,STR0042) //"O campo Considera na Soma da Pontuação é obrigatório na pasta ENEM. Delete a linha ou preencha o campo."###"Aviso"
								return .f.
							EndIf
						next
					EndIf
				next
			EndIf
		EndIf
	endif
	
	if nFolder == 6
		If JA6->( FieldPos("JA6_CHIST") ) > 0
			If M->JA6_CHIST == "1"
				For ncpo1 := 1 To Len(aSvFolder[5,1])
					If Trim(aSvFolder[5,1][ncpo1][2]) == "JDM_CONSID"
						For ncpo2 := 1 to Len(acols)
							If aCols[ncpo2][ncpo1] <> "1" .and. aCols[ncpo2][ncpo1] <> "2"
								msgalert(STR0043,STR0042) //"O campo Considera na Soma da Pontuação é obrigatório na pasta ENEM. Delete a linha ou preencha o campo."###"Aviso"
								return .f.
							EndIf
						next
					EndIf
				next
			EndIf
		EndIf
	endif
	
	For ncpo1 := 1 To Len(aHeader)
		
		If Trim(aHeader[ncpo1][2]) == "JDM_TIPO"
			
			If aCols[n][ncpo1] == "1"
				cCodAtu := aCols[n][ncpo1]
			EndIf
		EndIf
		
	next
	
	
	ncpo5 := n-1
	For ncpo3 := 1 To Len(aHeader)
		For ncpo4 := 1 to ncpo5
			If Trim(aHeader[ncpo3][2]) == "JDM_TIPO"
				If !GDDeleted(ncpo4) .and. acols[ncpo5,len(aheader)+1] == .f.
					If aCols[ncpo4][ncpo3] == "1"
						cCodAnt := aCols[ncpo4][ncpo3]
					Else
						cCodAnt    := "0"
					EndIf
					IF cCodAnt <> alltrim(str(n))
						if !GDDeleted(n)
							if cCodAtu == cCodAnt //.and. ncpo5 <> ncpo4
								
								If aCols[ncpo4][ncpo3] <> "1"
									
									msgalert(STR0046,STR0031) //"Código do município "###" já existe neste cadastramento, favor alterar o conteúdo do registro ou deletar o item incoerente!!!"###"Duplicidade de Municípios!!!" //"Delete ou altere o conteúdo da última linha para validar a pasta ENEM."###"Aviso!!!"
									//				acols[ncpo2-1,len(aheader)+1] := .t.  // deleta a linha duplicada
									ncpo4 := ncpo5
									ncpo3 := Len(aHeader)-1
									lRet := .f.
								endif
							endif
							
						endif
						
					ENDIF
				EndIf
			EndIf
		next
	next
endif

For ncpo1 := 1 To Len(aHeader)
	For ncpo2 := Len(acols) to 1 step -1
		If Trim(aHeader[ncpo1][2]) == "JDM_DISCIP" //.and. acols[ncpo2,len(aheader)+1] == .f.
			cCodAtu:="        "
			if !GDDeleted(ncpo2)
				cCodAtu := aCols[ncpo2][ncpo1]
				ncpo5 := ncpo2
			endif
			
			For ncpo3 := 1 To Len(aHeader)
				For ncpo4 := ncpo5 to 1 step -1
					If Trim(aHeader[ncpo3][2]) == "JDM_DISCIP"
						If acols[ncpo4,len(aheader)+1] == .f.
							cCodAnt := aCols[ncpo4][ncpo3]
							
							if cCodAtu == cCodAnt .and. ncpo5 <> ncpo4 .and. !GDDeleted(ncpo4)
								If empty(aCols[ncpo4][ncpo3])
									msgalert(STR0047,STR0048) //"Código do município no ítem "###" já existe neste cadastramento, favor alterar o conteúdo do registro ou deletar o item incoerente!!!"###"Duplicidade de Municípios!!!" //"Disciplina Parte Objetiva já existe neste cadastro, favor alterar o conteúdo do registro ou deletar o item incoerente!!!"###"Duplicidade de Disciplina!!!"
									ncpo4 := 1
									ncpo3 := Len(aHeader)
									ncpo2 := 1
									ncpo1 := Len(aHeader)
									lRet := .f.
									
								else
									msgalert(STR0049+alltrim(cCodAtu)+STR0050,STR0048) //"Código do município no ítem "###" já existe neste cadastramento, favor alterar o conteúdo do registro ou deletar o item incoerente!!!"###"Duplicidade de Municípios!!!" //"Código da Disciplina "###" já existe, favor alterar o conteúdo do registro ou deletar o item incoerente!!!"###"Duplicidade de Disciplina!!!"
									//				acols[ncpo2-1,len(aheader)+1] := .t.  // deleta a linha duplicada
									ncpo4 := 1
									ncpo3 := Len(aHeader)
									ncpo2 := 1
									ncpo1 := Len(aHeader)
									lRet := .f.
								endif
							endif
						EndIf
					EndIf
				next
			next
		EndIf
	next
next
 

//Valida condicoes de Criterios Desempate e Desclassificacao e exibe alertas para usuario.
if (nOpcx == 3 .or. nOpcx == 4) .and. valtype(aSvFolder) == 'A' .and. lRet
  	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica pontuacao de corte e criterio de desclassificacao.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ValType(aSvFolder[1][2]) == 'A'.and. ValType(aSvFolder[2][2]) == 'A'                         
		//Se curso apresenta nota de corte seta flag
		For nX := 1 to len(aSvFolder[1][2]) //Folder 'Cursos'
			if ValType(aSvFolder[1][2][nX][7]) == 'N' .and. aSvFolder[1][2][nX][7] > 0
				lTemCort := .T.
			endif
		Next nX  
		//Se fase apresenta criterio de desclassificacao como "Pontuacao Geral" seta flag
		For nX := 1 to len(aSvFolder[2][2]) //Folder 'Fases'
			if (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS1"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS1"})] == '2') .or. ;  //Crit Descla 1
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS2"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS2"})] == '2') .or. ;  //Crit Descla 2
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS3"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS3"})] == '2')	      //Crit Descla 3
			     lDesCort := .T.
			endif
	  	Next nX   
	  	//Se fase apresenta criterio de desclassificacao como "Pontuacao Geral" seta flag
		For nX := 1 to len(aSvFolder[2][2]) //Folder 'Fases'
			if (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS1"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS1"})] == '3') .or. ;  //Crit Descla 1
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS2"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS2"})] == '3') .or. ;  //Crit Descla 2
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS3"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDS3"})] == '3')	      //Crit Descla 3
			     lDescMin := .T.
			endif
	  	Next nX   
	  	
	  	
	  	//Faz as comparacoes para ver se nao há incosistencia (Falta Criterio de Desclassicacao ou Nota de Corte)
	  	if (!lTemCort .and. lDesCort)
	  	 	cMens := STR0062 + STR0063 + STR0064 + STR0065 
	  	    lRet  := iif(msgYesNo(cMens),.T.,.F.)
	  	elseif (lTemCort .and. !lDesCort)
	  		cMens := STR0066 + STR0067 + STR0068 + STR0065 
			lRet  := iif(msgYesNo(cMens),.T.,.F.)
	  	endif 
	  	         
	  	  	
	  	//Caso tenha criterio de desclassificacao Pontuacao Minima Disciplina, alerta usuario
	  	if lDescMin .and. lRet
	   		cMens := STR0069 + STR0070 + STR0071
	   		iif(lDescMin,msgAlert(cMens),cMens :='')
	  	endif 
	  	
	endif  	
     
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe criterio de desempate "Pontuacao Minima das Disciplinas" e alerta usuario para configurar PS x Discip³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ValType(aSvFolder[2][2]) == 'A' .and. lRet
		For nX := 1 to len(aSvFolder[2][2]) //Folder 'Fases'    
	    	if (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE1"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE1"})] == '1') .or. ;  //Crit Desemp 1
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE2"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE2"})] == '1') .or. ;  //Crit Desemp 2
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE3"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE3"})] == '1') .or. ;  //Crit Desemp 3 
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE4"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE4"})] == '1') .or. ;  //Crit Desemp 4 
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE5"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE5"})] == '1')	      //Crit Desemp 5 
			     lDeseMin := .T.
			endif
		Next nX 
		
		cMens := STR0072 + STR0070 + STR0071
		iif(lDeseMin,msgAlert(cMens),cMens :='')
   endif		
   
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe criterio de desempate "Pontuacao das Disciplinas" e alerta usuario para configurar PS x Discip ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    if ValType(aSvFolder[2][2]) == 'A' .and. lRet
		For nX := 1 to len(aSvFolder[2][2])
	 		if (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE1"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE1"})] == '4') .or. ;  //Crit Desemp 1
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE2"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE2"})] == '4') .or. ;  //Crit Desemp 2
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE3"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE3"})] == '4') .or. ;  //Crit Desemp 3
			   (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE4"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE4"})] == '4') .or. ;  //Crit Desemp 4
		       (ValType(aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE5"})]) == 'C' .and. aSvFolder[2][2][nX][Ascan(aSvFolder[2][1],{|x| alltrim(x[2]) == "JAI_CRIDE5"})] == '4')	      //Crit Desemp 5
				  	  lDeseDis := .T.
			endif
 		Next nX 
 		
 		cMens := STR0073 + STR0074 + STR0071
		iif(lDeseDis,msgAlert(cMens),cMens :='')	                             
 	endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida os criterios de desclassificacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := iif(lRet,AC080VlCri(nOpcx),.F.)
endif 


Return(lRet)
                                   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC080VlCriºAutor  ³Cesar A. Bianchi    º Data ³  17/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida os criterios de desempate e desclassificacao para    º±±
±±º          ³assegurar que nao serao inseridos criterios diferentes para º±±
±±º          ³fases iguais.												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC080VlCri(nOpcx)
Local lRet  := .T. 
Local nI    := 0
Local aHdr  := {}
Local nCRIDS1 := 0
Local nCRIDS2 := 0
Local nCRIDS3 := 0
Local nCRIDE1 := 0
Local nCRIDE2 := 0
Local nCRIDE3 := 0
Local nCRIDE4 := 0
Local nCRIDE5 := 0 

if nOpcx == 3 .or. nOpcx == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a header das fases, para coletar as posicoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aSvFolder[2,1])
		aAdd(aHdr,aSvFolder[2,1,nI,2])
	Next nI
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta as posicoes dos campos dentro da getDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	nFase   := aScan(aHdr,"JAI_FASE")
	nCRIDE1 := aScan(aHdr,"JAI_CRIDE1")
	nCRIDE2 := aScan(aHdr,"JAI_CRIDE2")
	nCRIDE3 := aScan(aHdr,"JAI_CRIDE3")
	nCRIDE4 := aScan(aHdr,"JAI_CRIDE4")
	nCRIDE5 := aScan(aHdr,"JAI_CRIDE5")
	nCRIDS1 := aScan(aHdr,"JAI_CRIDS1")
	nCRIDS2 := aScan(aHdr,"JAI_CRIDS2")
	nCRIDS3 := aScan(aHdr,"JAI_CRIDS3")
			
	For nI := 1 to len(aSvFolder[2,2])-1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alerta o usuario sobre fases iguais e criterios desempate diferentes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if (alltrim(aSvFolder[2,2,nI,nCRIDE1]) != alltrim(aSvFolder[2,2,nI+1,nCRIDE1]) .or. ;
		   	alltrim(aSvFolder[2,2,nI,nCRIDE2]) != alltrim(aSvFolder[2,2,nI+1,nCRIDE2]) .or. ;
	 	   	alltrim(aSvFolder[2,2,nI,nCRIDE3]) != alltrim(aSvFolder[2,2,nI+1,nCRIDE3]) .or. ;
	   	   	alltrim(aSvFolder[2,2,nI,nCRIDE4]) != alltrim(aSvFolder[2,2,nI+1,nCRIDE4]) .or. ;
	   	   	alltrim(aSvFolder[2,2,nI,nCRIDE5]) != alltrim(aSvFolder[2,2,nI+1,nCRIDE5])).and.;
	   	   	(alltrim(aSvFolder[2,2,nI,nFase]) == alltrim(aSvFolder[2,2,nI+1,nFase])) 
	 
	 		Aviso(STR0012,STR0085,{STR0084})
			lRet := .F.
			exit
		endif
	  		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alerta o usuario sobre fases iguais e criterios desempate diferentes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	if (alltrim(aSvFolder[2,2,nI,nCRIDS1]) != alltrim(aSvFolder[2,2,nI+1,nCRIDS1]) .or. ;
   			alltrim(aSvFolder[2,2,nI,nCRIDS2]) != alltrim(aSvFolder[2,2,nI+1,nCRIDS2]) .or. ;
   			alltrim(aSvFolder[2,2,nI,nCRIDS3]) != alltrim(aSvFolder[2,2,nI+1,nCRIDS3])).and.;
   			(alltrim(aSvFolder[2,2,nI,nFase]) == alltrim(aSvFolder[2,2,nI+1,nFase])) 
   		
   			Aviso(STR0012,STR0086,{STR0084})
   			lRet := .F.
   			exit
   		endif   	   		
	Next nI
endif         


Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ArrayVazio³ Autor ³ Expedito Mendonca Jr ³ Data ³30.10.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o conteudo de todas as posicoes do array (com  ³±±
±±³          ³ estrutura semelhante a do aCols) estao vazias.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ArrayVazio(ExpA1)							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com estrutura semelhante a do aCols          ³±±
±±³          ³ ExpA2 = Array com estrutura semelhante a do aHeader        ³±±
±±³          ³ ExpA3 = Array com os campos que nao deverao ser            ³±±
±±³          ³         considerados para analizar se o arraay esta vazio  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function ArrayVazio(aArray,aTHeader,aNCpo)
Local nI,nX,lRet := .T.,lExcessao:=.T.
If aTHeader == NIL .or. aNCpo == NIL
	lExcessao := .F.
Endif

For nI := 1 to Len(aArray)
	
	If !aArray[nI,len( aArray[nI] )]	 // a linha nao esta deletada
		For nX := 1 to (Len(aArray[nI])-1)
			If !lExcessao .or. aScan(aNCpo,alltrim(aTHeader[nX,2])) == 0
				If !Empty(aArray[nI,nX])
					lRet := .F.
					Exit
				Endif
			Endif
		Next
		If !lRet
			Exit
		Endif
	Endif
	
Next
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC080FORCOM³ Autor ³ Expedito Mendonca Jr ³ Data ³19.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o campo JA6_FORCOM e atualiza o JA6_DFORCO          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080FORCOM()    						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080FORCOM()
Local lRet := ExistCPO( "JAO" )

if lRet
	M->JA6_DFORCO := Posicione("JAO", 4, xFilial("JAO")+M->JA6_FORCOM,"JAO_DESC")
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC080GRPDOC³ Autor ³ Expedito Mendonca Jr ³ Data ³19.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o campo JA6_GRPDOC e atualiza o JA6_DGRDOC          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080GRPDOC()    						               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080GRPDOC()
Local lRet
M->JA6_DGRDOC:=Posicione("JAK", 1, xFilial("JAK")+M->JA6_GRPDOC,"JAK_DESC")
lRet := JAK->(!EOF())
If !lRet
	Help(' ', 1, 'REGNOIS')
Endif
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC080DTINS ³ Autor ³ Expedito Mendonca Jr ³ Data ³20.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida os campos de data de inscricao de/ate no Controle   ³±±
±±³          ³ de Chamadas                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080DTINS(ExpN1,ExpD1)						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Numero correspondente ao campo de data de/ate      ³±±
±±³          ³         1. Data de       2. Data ate						  ³±±
±±³          ³ ExpD1 = Conteudo da data de ou ate.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080DTINS(nData,dData)
Local dDtDe,dDtAte,lRet:=.T.
Local nPosDtDe    := Ascan(aHeader,{|x| AllTrim(x[2]) == "JAC_DATA1" })
Local nPosDtAte   := Ascan(aHeader,{|x| AllTrim(x[2]) == "JAC_DATA2" })
Local nPosDtProva := 0
Local nInd        := 0
Local lDtProva    := .t.
Local aColsAnt    := {}
Local aHeaderAnt  := {}

If nData == 1
	
	dDtDe       := dData
	dDtAte 	    := aCols[n][nPosDtAte]
	aColsAnt    := aClone(aCols)
	aHeaderAnt  := aClone(aHeader)
	
	aHeader	:={}
	aCols	:={}
	aHeader	:= Aclone(aSvFolder[2,1]) // aHeader referente a folder Fases
	aCols	:= Aclone(aSvFolder[2,2]) // aCols referente a folder Fases
	
	nPosDtProva := Ascan(aHeader,{|x| AllTrim(x[2]) == "JAI_DTNOR" })
	
	For nInd:=1 To Len(aCols)
		
		If dData <= aCols[nInd][nPosDtProva]
			
			lDtProva := .f.
			
			Exit
			
		EndIf
		
	Next nInd
	
	aCols   := aClone(aColsAnt)
	aHeader := aClone(aHeaderAnt)
	
Else
	dDtDe  := aCols[n][nPosDtDe]
	dDtAte := dData
Endif

If !lDtProva
	Help(' ', 1, 'ACAA080_09') 	// Data de matricula nao pode ser menor que a data estabelecida para
	// prova. Verifique a pasta referente as Fases do Processo Seletivo.
	
	lRet := .F.
Else
	If !Empty(dDtDe) .and. !Empty(dDtAte) .and. dDtDe > dDtAte
		Help(' ', 1, 'ACAA080_03')
		lRet := .F.
	Endif
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC080VLDATU³ Autor ³ Expedito Mendonca Jr ³ Data ³19.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o campo digitado e atualiza outro campo conforme    ³±±
±±³          ³ parametro.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080VLDATU()    						               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Function AC080VLDATU(cAlias,nOrdem,cChave,cAltera,cConteudo)
Local lRet,cArea:=Alias()
Local nPos := Ascan(aHeader,{|x| AllTrim(x[2])==cAltera})
If nPos > 0
	aCols[n][nPos]:=Posicione(cAlias, nOrdem, cChave,cConteudo)
Endif
dbSelectArea(cAlias)
lRet := !EOF()
dbSelectArea(cArea)
If !lRet
	Help(' ', 1, 'REGNOIS')
Endif
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC080VLDCUR³ Autor ³ Expedito Mendonca Jr ³ Data ³22.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do campo JA7_CODCUR                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080VLDCUR()    						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080VLDCUR(lDel)
Local nPosCur := Ascan( aHeader, {|x| AllTrim(x[2]) == "JA7_CODCUR" })
Local nPosDes := Ascan( aHeader, {|x| AllTrim(x[2]) == "JA7_DCURSO" })
Local nAnoLet := Ascan( aHeader, {|x| AllTrim(x[2]) == "JA7_ANOLET" })
Local nPerLet := Ascan( aHeader, {|x| AllTrim(x[2]) == "JA7_PERLET" })
Local nTurno  := Ascan( aHeader, {|x| AllTrim(x[2]) == "JA7_DTURNO" })

Local cArea := GetArea()
Local lRet:=.T.,nI
Local cQuery   := ''
Local aAreaAnt := {}
Local cAnoLet  := alltrim(iif(!Empty(M->JA6_ANOLET),M->JA6_ANOLET, SubStr(dtos(dDataBase),1,4)))

Local cAnoLetC := ''  //Somente para cursos nao-ciclicos
Local cPerLetC := ''  //Somente para cursos nao-ciclicos

lDel := IIF(lDel == NIL,.F.,lDel)

If !lDel
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o curso esta cadastrado e atualiza a descricao do curso       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAH")
	dbSetOrder(1)
	lRet := dbSeek(xFilial("JAH")+M->JA7_CODCUR,.F.)
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o codigo do curso nao esta duplicado no aCols                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI:= 1 To Len( aCols )
			If aCols[nI,nPosCur] == M->JA7_CODCUR .and. ( nI != n ) .and. !aCols[nI][len( aHeader ) + 1]
				lRet := .F.
				Help(' ', 1, 'JAGRAVADO')
				Exit
			Endif
		Next
	Else
		Help(' ', 1, 'REGNOIS')
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o inicio do Curso pertence ao Ano e Periodo Letivo do Processo Seletivo. ³
	//³ Caso seja do tipo nao-ciclico, libera para insercao no PS e valida atraves  aca080vld³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JAR (Curso Vigente x Periodo Letivo).                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JAR")
		dbSetOrder(1)
		MsSeek(xFilial() + M->JA7_CODCUR)
		
		if JAH->(FieldPos('JAH_MANCIC')) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ O Ano/Periodo desse curso e anterior ao Processo Seletivo.                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (alltrim(JAH->JAH_MANCIC) != '1') .and. (!Found() .Or. JAR->JAR_ANOLET <> M->JA6_ANOLET .Or. JAR->JAR_PERIOD <> M->JA6_PERLET)
				lRet := .F.
				Aviso(STR0024,STR0082,{STR0084})  //"O Ano/Periodo desse curso vigente é diferente do Processo Seletivo, ou este não é um curso do tipo não-ciclíco."
			
			elseif (alltrim(JAH->JAH_MANCIC) == '1')
				//Caso o curso seja nao-ciclico, verifica se possui algum periodo que se encaixe no ano do PS
			    cQuery := "SELECT JAR.JAR_PERLET PERLET, JAR.JAR_ANOLET ANOLET FROM " + retsqlname('JAR') + " JAR " 
	        	cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "' "
	        	cQuery += " AND JAR.JAR_CODCUR = '" + alltrim(JAH->JAH_CODIGO) + "' "
				cQuery += " AND JAR.JAR_ANOLET = '" + cAnoLet + "' "
	        	cQuery += " AND JAR.D_E_L_E_T_ <> '*' "   
	        	cQuery := ChangeQuery(cQuery) 
				aAreaAnt := GetArea()
				iif(Select('QRYJAR')>0,QRYJAR->(dbCloseArea()),Nil)
	        	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), 'QRYJAR', .F., .F. )
	        	
				if alltrim(QRYJAR->ANOLET) != cAnoLet 
					lRet := .F.
					Aviso(STR0024,STR0083,{STR0084})  //"Este curso é do tipo 'não-ciclico' e não possui periodo(s) em atividade "
				else
					//Ajusta os campos de Ano e Perlet na getDados
					cAnoLetC := alltrim(QRYJAR->ANOLET)
					cPerLetC := alltrim(QRYJAR->PERLET)
				endif
				iif(Select('QRYJAR')>0,QRYJAR->(dbCloseArea()),Nil)  
				RestArea(aAreaAnt)
			endif
		else
			//Nao possui a update de curso nao-ciclico
			If !Found() .Or. JAR->JAR_ANOLET <> M->JA6_ANOLET .Or. JAR->JAR_PERIOD <> M->JA6_PERLET
				lRet := .F.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ O Ano/Periodo desse curso e anterior ao Processo Seletivo.                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(" ", 1, "ACAA080_11")
			EndIf  
		EndIf
	EndIf
Endif

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o curso pode ser alterado ou deletado da aCols, verificando   ³
	//³ se existe disciplina associada a ele                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDel .or. (Altera .and. M->JA7_CODCUR != aCols[n][nPosCur] .and. !Empty(aCols[n][nPosCur]))
		dbSelectArea("JA8")
		dbSetOrder(4)
		If dbSeek(xFilial("JA8")+M->JA6_CODIGO+aCols[n][nPosCur],.F.)
			Help(' ', 1, 'ACAA080_04')
			lRet := .F.
		Endif
	Endif
Endif


If lRet .and. !lDel
	aCols[n][nPosDes] := JAH->JAH_DESC 	
	if JAH->(FieldPos('JAH_MANCIC')) > 0 .and. alltrim(JAH->JAH_MANCIC) == '1'
		aCols[n][nAnoLet] := cAnoLetC
		aCols[n][nPerLet] := cPerLetC
	else
		aCols[n][nAnoLet] := JAR->JAR_ANOLET
		aCols[n][nPerLet] := JAR->JAR_PERIOD
	endif
	aCols[n][nTurno]  := Tabela("F5", JAH->JAH_TURNO, .F.)
EndIf

RestArea(cArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC080VLDFAS³ Autor ³ Expedito Mendonca Jr ³ Data ³22.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do campo JAI_FASE                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC080VLDFAS()    						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AC080VLDFAS(lDel)

Local nPosFase := Ascan( aHeader, {|x| AllTrim(x[2]) == "JAI_FASE"  })
Local nPosDes  := Ascan( aHeader, {|x| AllTrim(x[2]) == "JAI_DFASE" })
Local nPosData := Ascan( aHeader, {|x| AllTrim(x[2]) == "JAI_DTNOR" })
Local nPosHora := Ascan( aHeader, {|x| AllTrim(x[2]) == "JAI_HRNDE" })
Local nCont    := 0
Local cArea    := GetArea()
Local cDesFase := iif( ! lDel, Tabela( "F6", M->JAI_FASE, .F. ), "" )
Local lRet     := .T.

lDel := iif( lDel == NIL, .F., lDel )

If ! lDel
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a fase esta cadastrada e atualiza a descricao da fase         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( cDesFase )
		Help(' ', 1, 'REGNOIS')
	Endif
Endif

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a fase pode ser alterada ou deletada da aCols, verificando    ³
	//³ se existe disciplinas, locais ou equipes associadas a ela                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDel .or. (Altera .and. M->JAI_FASE != aCols[n][nPosFase] .and. !Empty(aCols[n][nPosFase]))
		aEval( aCols, { |x| nCont += iif( ! x[Len(aHeader)+1] .And. x[2] == aCols[n][nPosFase], 1, 0 ) } )
		dbSelectArea("JA8")
		dbSetOrder(1)
		If nCont == 0 .And. dbSeek(xFilial("JA8")+M->JA6_CODIGO+aCols[n][nPosFase],.F.)
			Help(' ', 1, 'ACAA080_05')
			lRet := .F.
		Endif
		If lRet
			dbSelectArea("JA9")
			dbSetOrder(1)
			If dbSeek(xFilial("JA9")+M->JA6_CODIGO+aCols[n][nPosFase]+DtoS(aCols[n][nPosData])+aCols[n][nPosHora],.F.)
				Help(' ', 1, 'ACAA080_06')
				lRet := .F.
			Endif
		Endif
	Endif
Endif

If lRet .and. !lDel
	aCols[n][nPosDes] := cDesFase
Endif

if ! lRet .and. lDel
	aCols[n][Len(aHeader)+1] := .F.
	o2Get:oBrowse:Refresh(.T.)
endif

RestArea(cArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Aca080Leg ºAutor  ³Marco Aurelio       º Data ³  11/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legenda da MBrowse do cadastro de Processo Seletivo         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa080                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Aca080Leg

Local aLegenda	:= {{"BR_VERDE"   ,	STR0014 },;	// "Nao Processado"
{"BR_VERMELHO",	STR0015 },;	// "Processado"
{"BR_AMARELO" ,	STR0017 }} 	// "Processado Fase"

BrwLegenda(STR0016,STR0013,aLegenda) // "Processo Seletivo" , "Legenda"

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A080DTurno ºAutor  ³Marcos Cesar        º Data ³  12/04/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Retorna a descricao do Turno.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpC1 := A080DTurno(ExpC2)                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC2 : Codigo do Curso Vigente                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpC1 : Descricao do Turno                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa080                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080DTurno(cCurso)

Local aAreaAnt   := GetArea()
Local cTurno     := Posicione("JAH",1,xFilial("JAH") + cCurso,"JAH_TURNO")
Local cDescTurno := Tabela("F5", cTurno, .F.)

RestArea(aAreaAnt)

Return cDescTurno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A080VldDataºAutor  ³Marcos Cesar        º Data ³  24/04/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Valida a data da prova.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpC1 := A080VldData()                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa080                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080VldData()

Local dDataAnt := Ctod("  /  /  ")
Local dDataPos := Ctod("  /  /  ")
Local lRet     := .T.
Local nElemAnt := n - 1
Local nElemPos := n + 1
Local nPosData := Ascan(aHeader, { |x| x[2] == "JAI_DTNOR " })
Local dData    := &(ReadVar())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data da prova e maior que da fase anterior. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !aCols[n][Len(aHeader) + 1]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a data da prova na fase anterior.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While .T.
		If Empty(nElemAnt)
			Exit
			
		ElseIf aCols[nElemAnt][Len(aHeader) + 1]
			nElemAnt := nElemAnt - 1
			
			Loop
		EndIf
		
		dDataAnt := aCols[nElemAnt][nPosData]
		
		Exit
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a data da prova na fase posterior.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While .T.
		If nElemPos > Len(aCols)
			Exit
			
		ElseIf aCols[nElemPos][Len(aHeader) + 1]
			nElemPos := nElemPos + 1
			
			Loop
		EndIf
		
		dDataPos := aCols[nElemPos][nPosData]
		
		Exit
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Compara as datas.                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dData <= dDataAnt .Or.;
		(!Empty(dDataPos) .And. dData >= dDataPos)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A data da prova tem que ser maior que a fase anterior.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ", 1, "ACAA080_12")
		
		lRet := .F.
	EndIf
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW080GFCºAutor  ³WILKER A VALLADARES º Data ³  19/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ MOSTRA O GRUPO DE FORMAS DE PAGAMENTO DO PROCESSO          º±±
±±º          ³ SELETIVO                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesso - Codigo do Processo Seletivo                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ cRet - Código do Grupo de Formas de Comunicacao            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAW080GFC(cProcesso)
// guarda ambiente anterior
Local nOrder  := JA6->(indexord())
Local cRet    := "" // grupo formas de comunicacao

cProcesso := Padr(cProcesso,TamSx3("JA6_CODIGO")[1])

// ordem por codigo ( processo seletivo )
JA6->(dbSetorder(1))

if JA6->( dbSeek(xFilial("JA6")+cProcesso)   )
	cRet := JA6->JA6_FORCOM
endif

// restaurar ambiente anterior
JA6->(dbSetOrder(nOrder))
Return cRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW080CURºAutor  ³WILKER A VALLADARES º Data ³  14/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ LISTA OS CURSOS PARA INSCRICAO DE UM DETERMINADO PROCESSO  º±±
±±º          ³ SELETIVO                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesso - Codigo do Processo Seletivo                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet[n][1] - Codigo do Curso                               º±±
±±º          ³ aRet[n][2] - Descricao do Curso                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


*/
FUNCTION ACAW080CUR(cProcesso, cLocal)
// guarda ambiente anterior
Local nOrder     := JA7->(indexord())
Local cCurAnt    := ""
Local cTurno     := ""
Local cHoraAtual := ""
Local bExibe     := .T.
Local aRet       := {}
Local lOutLoc    := GetNewPar("MV_ACWOUTL",.F.)                                
Local cUnidade   := ""
Local cDescUn    := ""
Default cLocal := ''
cLocal := PadR( cLocal, TamSX3("JAH_UNIDAD")[1] )

cProcesso  := Padr(cProcesso,TamSx3("JA7_CODIGO")[1])
cHoraAtual := substr( time(),1,5 )

// ordem por codigo ( processo seletivo )
JA7->(dbSetorder(1))

// gravar array de retorno
JA7->(dbSeek(xFilial("JA7")+cProcesso)) // posicionar no processo corrente

// inserir linha default para combobox
While JA7->JA7_FILIAL == xFilial("JA7") .and. ALLTRIM(JA7->JA7_CODIGO) == ALLTRIM(cProcesso)  .and.  ! JA7->(EOF())
	
	if Empty(JA7->JA7_DATAF)
		bExibe := .T.
	elseif JA7->JA7_DATAF >= date()   // esta dentro do periodo
		// verifica hora de fechamento - publicacao na internet :::::
		if JA7->JA7_DATAF == date() .AND. cHoraAtual >= JA7->JA7_HORAF
			bExibe := .F.   // ..::: NAO EXIBIR
		endif
	else
		bExibe := .F.
	endif
	
	if lOutLoc // permite inscricao para cursos de outras unidades
	   cLocal := ""
	endif
	if bExibe .and. ( Empty( cLocal ) .or. Posicione( "JAH", 1, xFilial("JAH")+JA7->JA7_CODCUR, "JAH_UNIDAD" ) == cLocal )
		if cCurAnt != JA7->JA7_CODCUR
			cTurno   := Posicione( "JAH", 1, xFilial("JAH")+JA7->JA7_CODCUR, "JAH_TURNO" )
			cUnidade := Posicione( "JAH", 1, xFilial("JAH")+JA7->JA7_CODCUR, "JAH_UNIDAD" )
			cDescUn  := Posicione("JA3",1,xFilial("JA3")+cUnidade,"JA3_DESLOC")
			AADD(aRet,{ALLTRIM(JA7->JA7_CODCUR),;
			Alltrim(JAH->JAH_DESC), ;
			Alltrim(Tabela("F5",cTurno,.F.)),;
			Alltrim(cDescUn) } )
		endif
		cCurAnt := JA7->JA7_CODCUR
	endif
	bExibe := .T.
	JA7->(dbskip())
End
// restaurar ambiente anterior
JA7->(dbSetOrder(nOrder))

//ordem de descricao
aRet := Asort(aRet,,, { |x,y| x[2]  < y[2] } )
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW080QMXºAutor  ³WILKER A VALLADARES º Data ³  14/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ MOSTRA A QUANTIDADE MAXIMA DE OPCOES PARA INSCRICAO NO     º±±
±±º          ³ VESTIBULAR                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesso - Codigo do Processo Seletivo                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ nRet - Quantidade Maxima de Opcoes                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAW080QMX(cProcesso)
// guarda ambiente anterior
Local nOrder  := JA6->(indexord())
Local nRet    := 0

cProcesso := Padr(cProcesso,TamSx3("JA6_CODIGO")[1])

// ordem por codigo ( processo seletivo )
JA6->(dbSetorder(1))

if JA6->( dbSeek(xFilial("JA6")+cProcesso)   )
	nRet := JA6->JA6_MAXOPC
endif

// restaurar ambiente anterior
JA6->(dbSetOrder(nOrder))
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW080LSTºAutor  ³WILKER A VALLADARES º Data ³  14/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ LISTA PROCESSOS SELETIVOS, PARA INSCRICAO DE CANDIDATO     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cStatus  ( filtro para o campo JA6_STATUS )                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet[n][1] - Codigo do Processo                            º±±
±±º          ³ aRet[n][2] - Descricao do Processo                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAW080LST(cStatus, cCodigo, lGab)
Local aRet		:= {}
Local cQuery	:= ""
Local bExibe    := .T.
Local nDiasFim  := GetNewPar("MV_ACWLGAB",30) // numero de dias para mostrar gabarito
Local nPos      := 0

Default cCodigo := ""
Default lGab    := .F.

If lGab
	cQuery := "SELECT JA6.JA6_CODIGO CODIGO, JA6.JA6_DESC DESCR, JA6.JA6_DATAI DATAI, JA6.JA6_DATAF DATAF, "
	cQuery += "JA6.JA6_HORAI HORAI, JA6.JA6_HORAF HORAF, JAI.JAI_DTIGB DTIGB, JAI.JAI_DTNOR DTNOR, JAI.JAI_HRIGB HRIGB "
	cQuery += "FROM " + RetSqlName("JA6")+ " JA6, " + RetSqlName("JAI") + " JAI "
	cQuery += "WHERE JA6.JA6_FILIAL = "  + ValToSql( xFilial("JA6") )
	cQuery += "  AND JAI.JAI_FILIAL = "  + ValToSql( xFilial("JAI") )
	cQuery += "  AND JA6.JA6_CODIGO = JAI.JAI_CODIGO"
	cQuery += "  AND JAI.JAI_DTNOR  <= "  + ValToSql( DtoS(date() ) )
	cQuery += "  AND JAI.JAI_DTESP  <= "  + ValToSql( DtoS(date() ) )
	cQuery += "  AND JAI.JAI_DTIGB  <= " + ValToSql( DtoS(date() ) )
	cQuery += "  AND JA6.D_E_L_E_T_ = "  + ValtoSql(" ")
	cQuery += "  AND JAI.D_E_L_E_T_ = "  + ValtoSql(" ")
Else
	cQuery := "SELECT JA6.JA6_CODIGO CODIGO, JA6.JA6_DESC DESCR, JA6.JA6_DATAI DATAI, JA6.JA6_DATAF DATAF, "
	cQuery += "JA6.JA6_HORAI HORAI, JA6.JA6_HORAF HORAF "
	cQuery += "FROM " + RetSqlName("JA6")+ " JA6 "
	cQuery += "WHERE JA6.JA6_FILIAL = " + ValToSql( xFilial("JA6") )
	cQuery += " AND JA6.D_E_L_E_T_  = " + ValtoSql(" ")
	cQuery += " AND JA6.JA6_STATUS  = " + ValToSql( cStatus )
EndIf


if Empty(cStatus)
	cQuery += " AND JA6.JA6_DATAI <= "+valtosql( dtos(date()) )
	cQuery += " AND JA6.JA6_DATAF >= "+valtosql( dtos(date()) )
else  // condicao para processo seletivo fechado.
	// periodo de data
	cQuery += " AND JA6.JA6_DATAI <= "+valtosql( dtos(date()) )
	cQuery += " AND JA6.JA6_DATAF <= "+valtosql( dtos(date()) )
endif

If !Empty(cCodigo)
	cQuery += " AND JA6.JA6_CODIGO = " + ValToSql( cCodigo )
Endif                  

cQuery += " ORDER BY JA6.JA6_CODIGO "


Open Query cQuery Alias "CurProc"

cHoraAtual := substr( time(), 1, 5)
// CURSOR DOS PROCESSOS DENTRO DA DATA ::
While ! CurProc->(EOF())
	
	// ::  Verifica se o periodo de liberação do gabarito.
	if lGab 
	   If (STOD(CURPROC->DTIGB) + nDiasFim) < Date()
		   bExibe := .F.
	   EndIf
	   If CURPROC->DTIGB == dtos(date()) .AND. cHoraAtual <= CURPROC->HRIGB
	      bExibe := .F.
	   EndIf
	Else
		// ::  verifica se eh necessario pesquisar na hora de inicio e fim de publicação
		// [ DATA INICIAL ]
		if CURPROC->DATAI == dtos(date()) .AND. cHoraAtual <= CURPROC->HORAI
			bExibe := .F.
		endif
		
		// [ DATA FINAL ]
		if CURPROC->DATAF == dtos(date()) .AND. cHoraAtual >= CURPROC->HORAF
			bExibe := .F.
		endif
	EndIf
	if bExibe
	    If (nPos:= ascan(aRet,{|x| Alltrim(x[1]) == Alltrim(CurProc->CODIGO)})) == 0
			AADD(aRet,{Alltrim(CurProc->CODIGO), Alltrim(CurProc->DESCR)})
		EndIf
	endif
	// codigo do processo, descricao, qtd maxima de opcoes a escolher
	CurProc->(DbSkip())
	bExibe := .T.
End
CLOSE QUERY "CurProc"
Return aRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A080VldValor| Autor ³ Marco Aurelio        ³ Data ³ 28/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza o campo JA6_DESTAX para "Nao" caso o valor informado ³±±
±±³          ³no campo JA6_VALOR for igual a zero.                    	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A080VldValor()  				   	        				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210 - Chamada do X3_VALID do campo JA6_VALOR 		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080VldValor()

If M->JA6_VALOR == 0
	M->JA6_DESTAX := "2"
EndIf

Return()


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A080VldTaxa | Autor ³ Marco Aurelio        ³ Data ³ 28/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida se o valor deste campo pode ser informado como "Nao"   ³±±
±±³          ³confrontando com o conteudo do campo JA6_VALOR          		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A080VldTaxa()  				   	        				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210 - Chamada do X3_VALID do campo JA6_DESTAX		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080VldTaxa()
Local lRet := .t.

If (M->JA6_DESTAX == "1") .and. (M->JA6_VALOR == 0)
	Help(" ",1,"ACAA080_13")	// "Desconto nao pode ser considerado quando o valor da inscricao for igual a '0' "
	
	lRet := .f.
	
EndIf

Return(lRet)

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A080MatAut | Autor ³ Marcos Cesar         ³ Data ³ 31/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se pode alterar o campo JA6_GERTIT ou se deve alte- ³±±
±±³          ³ rar o campo para "2" (Nao).                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A080MatAut()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa080                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080MatAut()

Local cConteudo := &(ReadVar())
Local lRet      := .T.

If     ReadVar() == "M->JA6_MATAUT" .And. cConteudo == "2"
	M->JA6_GERTIT := "2"
	
ElseIf M->JA6_MATAUT == "2"
	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA080SXB ³ Autor ³ Cesar Eduardo Valadao ³ Data ³18/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao da Consulta Analitica do SXB                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamada pelo SXB Tipo 8                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA080SXB
AC080Manut("JA6", JA6->(Recno()), 2)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC080CID ºAutor  ³   Carlos Queiroz   º Data ³ 17/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se o tipo eh diferente de Prefeitura(Convenios).     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC080CID()
	if M->JA6_TIPO <> "006" .and. JA6->(FieldPos("JA6_CODCID")) > 0
		M->JA6_CODCID := Space(Len(M->JA6_CODCID))
		M->JA6_CIDADE := Space(Len(M->JA6_CIDADE))
	endIf
RETURN .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC080GAB ºAutor  ³   Carlos Queiroz   º Data ³ 17/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Altera o conteudo do campo para 'Nao' se houver alteracao  º±±
±±º          ³ no campo JA6_HIST.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC080GAB()
If readvar()=="M->JA6_CHIST"
	if M->JA6_CHIST <> "1"
		M->JA6_HISGAB:="2"
	endIf
EndIf
RETURN .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC080PRI ºAutor  ³   Carlos Queiroz   º Data ³ 17/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Se o campo de forma de acesso for igual a Nao, o conteudo deº±±
±±º          ³de prioridade eh em limpado na rotina.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC080PRI()
If readvar()=="M->JA6_CVEST"
	if M->JA6_CVEST <> "1"
		M->JA6_PVEST := Space(Len(M->JA6_PVEST))
	endIf
EndIf
If readvar()=="M->JA6_CENEM"
	if M->JA6_CENEM <> "1"
		M->JA6_PENEM := Space(Len(M->JA6_PENEM))
	endif
EndIf
If readvar()=="M->JA6_CHIST"
	if M->JA6_CHIST <> "1"
		M->JA6_PHIST := Space(Len(M->JA6_PHIST))
	endif
EndIf
RETURN .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC080OBJ ºAutor  ³   Carlos Queiroz   º Data ³ 17/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao de edicao somente se o tipo de nota seje igual a  º±±
±±º          ³'Disciplina', caso nao seje, o campo fica como nao editavel.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC080OBJ()
Local lRet := .t.
Local ncpo1
Local ncpo2

If readvar()=="M->JDM_DISCIP"
	
	For ncpo1 := 1 To Len(aHeader)
		If Trim(aHeader[ncpo1][2]) == "JDM_TIPO"
			
			If (aCols[n][ncpo1])=="1"
				msgalert(STR0051,STR0052) //"O campo Disciplina e Descrição são somente editáveis caso o Tipo de Nota esteje com o conteúdo DISCIPLINA."###"Observação!!!"
				aCols[n][ncpo1+1]:="                                       "
				aCols[n][ncpo1+2]:="                                                                      "
				lRet:=.f.
			EndIf
			
		EndIf
	next
EndIf

If readvar()=="M->JDM_CONMIN"
	For ncpo1 := 1 To Len(aHeader)
		If Trim(aHeader[ncpo1][2]) == "JDM_CRIAVA"
			If (aCols[n][ncpo1])=="1"
				msgalert(STR0053,STR0052) //"O campo referente ao Conceito Mínimo somente é editável caso o critério de avaliação seje por Conceito ou por Ambos (Conceito+Nota)."###"Observação!!!"
				For ncpo2 := 1 To Len(aHeader)
					If Trim(aHeader[ncpo2][2]) == "JDM_CONMIN"
						aCols[n][ncpo2]:="                                       "
					EndIf
				next
				lRet:=.f.
			EndIf
		EndIf
	next
EndIf

RETURN(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC080CONCEºAutor  ³   Carlos Queiroz   º Data ³ 17/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida existencia no campo na tabela JDR.                  º±±
±±º          ³ Funcao semelhante ExistCpo.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC080CONCE()
Local lRet:= .t.
Local ncpo1
If readvar()=="M->JDM_CONMIN"
	For ncpo1 := 1 To Len(aHeader)
		If Trim(aHeader[ncpo1][2]) == "JDM_CRIAVA"
			If (aCols[n][ncpo1])<>"1"
				dbselectarea("JDR")
				dbsetorder(2)
				If !dbseek(XFILIAL("JDR")+aCols[n][GDFieldPos("JDM_EQVCON")] +M->JDM_CONMIN)
					msgalert(STR0054+aCols[n][GDFieldPos("JDM_EQVCON")]+".",STR0052) //"Conteúdo de equivalência não está relacionado no conceito "###"Observação!!!"
					aCols[n][GDFieldPos("JDM_CONSID")]:= ""
					lRet:=.f.
				endif
			EndIf
		EndIf
	next
EndIf
RETURN(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC080REL ºAutor  ³   Carlos Queiroz   º Data ³ 17/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida existencia de duplicidade no cadastro de Disciplina º±±
±±º          ³ em relacao ao campo Disciplina Relacionada.   		      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC080REL()
Local lRet := .t.
Local cDiscRelac := readvar()

IF alltrim(cDiscRelac) == "M->JDM_DISCIP"
	LRET := M->JDM_DISCIP <> alltrim(GDFIELDGET("JDM_DISREL",n))
ENDIF
IF !LRET
	msgalert(STR0055,STR0052) //"O campo de Disciplina Relacionada tem que relacionar uma disciplina diferente da contida no campo Disciplina."###"Observação!!!"
EndIf
RETURN(LRET)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC080Dup ºAutor  ³   Carlos Queiroz   º Data ³ 17/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida existencia de duplicidade no cadastro de Disciplina º±±
±±º          ³ Relacionada em relacao ao campo Disciplina.   			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC080Dup()
Local lRet := .t.

IF readvar() == "M->JDM_DISREL"
	lRet := M->JDM_DISREL <> alltrim(GDFIELDGET("JDM_DISCIP",n))
	GdFieldPut("JDM_DDISRE",Posicione("JAE",1,XFILIAL("JAE")+M->JDM_DISREL,"JAE_DESC"))
ENDIF
IF !lRet
	msgalert(STR0055,STR0052) //"O campo de Disciplina Relacionada tem que relacionar uma disciplina diferente da contida no campo Disciplina."###"Observação!!!"
EndIf
RETURN(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ac080RelacºAutor  ³   Carlos Queiroz   º Data ³ 17/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao e gatilhos do campo Disciplina Relacionada.      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ac080Relac()
local lRet := .t.

If readvar()=="M->JDM_CRIAVA"
	If GdFieldGet("JDM_CRIAVA") == "1"
		GdFieldPut("JDM_DISREL", Space(Len(JDM->JDM_DISREL)))
		GdFieldPut("JDM_DDISRE", Space(100))
	EndIf
EndIf

/*If lRet .and. ReadVar() == "M->JDM_DISREL"
	If GdFieldGet("JDM_CRIAVA") == "2" .OR. GdFieldGet("JDM_CRIAVA") == "3"
		lRet := .T.
		GdFieldPut("JDM_DDISRE",Posicione("JAE",1,XFILIAL("JAE")+GdFieldGet("JDM_DDISRE"),"JAE_DESC"))
	Else
		lRet := .F.
		MSGALERT(STR0056,STR0024) //"Somente é possível editar este campo se o critério de avaliação estiver preenchido por Conceito."###"Aviso!"
	Endif
Endif*/
return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³a080VldLisºAutor  ³Rodrigo Fazan       º Data ³25/Ago/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a data de disponibilizacao da lista de aprovadosº±±
±±º          ³eh maior que a data da prova                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function a080VldLis()
Local lRet := .T.
Local dDataLis  := Ctod("  /  /  ")
Local dDtProva  := Ctod("  /  /  ")
Local dDtGabar  := Ctod("  /  /  ")
Local dHRProva  := Ctod("  /  /  ")
Local dDtProce  := Ctod("  /  /  ")
Local dDtPrvEs  := Ctod("  /  /  ")
Local cHRProce  := ""
Local aColsJA7 	:= aClone( aSVFolder[1,2] ) // variavel com o conteudo do acols da folder Cursos
Local nPosDtPrc := aScan( aSVFOlder[1,1], { |x| alltrim(x[2]) = "JA7_DATAF"})
Local aColsJAI 	:= aClone( aSVFolder[2,2] ) // variavel com o conteudo do acols da folder fases
Local nPosCdFas := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_FASE"}) 
Local nPosDtLis := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_DTNOR"}) 
Local nPosHrIPr := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_HRNDE"})
Local nPosHrLis := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_HRNATE"})
Local nPosHrEsp := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_HREATE"})
Local nPosHrEPr := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_HREDE"})
Local nPosDtGab := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_DTIGB"})
Local nPosHrGab := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_HRIGB"})
Local nPosdtEsp := aScan( aSVFOlder[2,1], { |x| alltrim(x[2]) = "JAI_DTESP"})	
Local aColsJAC 	:= aClone( aSVFolder[3,2] ) // variavel com o conteudo do acols da folder Chamada
Local nPos      := aScan( aSVFOlder[3,1], { |x| alltrim(x[2]) = "JAC_DTILA"}) 
Local i := 0   
Local cHora		:= ""
Local cMin		:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacoes em campo tipo Data³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Upper(Readvar()) == "M->JAI_DTNOR" .OR. Upper(Readvar()) == "M->JAI_DTESP")
	dDtProva  := &(ReadVar()) 
	cHrProce := M->JA6_HORAF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a data da Prova esta antes ou dentro do intervalo das incricoes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if (dDtProva >= M->JA6_DATAI .And. dDtProva < M->JA6_DATAF) .OR. dDtProva < M->JA6_DATAI
		lRet := .F.
		Aviso(STR0012,STR0075, {"Ok"}) //A data da Prova não pode estar antes ou dentro do intervalo das incrições."
	endif                                    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se esta realizando processamento de gabarito antes do final do PS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If !Empty(aCols[n][nPosDtGab])  .and. lRet
		If aCols[n][nPosDtGab] < dDtProva 
			Aviso(STR0012,STR0076, {"Ok"}) //A data de processamento do gabarito não pode ser menor que a data das provas."
			lRet := .F.
		ElseIf aCols[n][nPosDtGab] == dDtProva
			If Upper(Readvar()) == "M->JAI_DTESP"
				If !Empty(aCols[n,nPosHrEsp]) .AND. aCols[n,nPosHrGab] < aCols[n,nPosHrEsp] 
					lRet := .F.
				EndIf
			Else
				If aCols[n,nPosHrGab] < aCols[n,nPosHrLis]
					lRet := .F.
				EndIf
			EndIf
			If !lRet
				Aviso(STR0012,STR0077, {"Ok"}) //"Atenção"###"O Horário de processamento do gabarito não pode ser menor que o Horário final das provas."
            EndIf
		EndIf
	EndIf 
	
	If M->JA6_DATAF == dDtProva .and. lRet
		If Upper(Readvar()) == "M->JAI_DTESP"
	       If !Empty(aCols[n,nPosHrEPr]) .AND. aCols[n,nPosHrEPr] < cHrProce 
			  lRet := .F.
			EndIf
		Else
	       If lAgenda
		       If !Empty(aCols[n,nPosHrIPr]) .AND. aCols[n,nPosHrIPr] < cHrProce 
				  lRet := .F.
				EndIf
			else
			  	lRet := .T.
			endif
		EndIf
		If !lRet
 		   Aviso(STR0012,STR0080, {"Ok"}) //"Atenção"###"O Horário da Prova não pode estar dentro do intervalo das incrições."						
        EndIf
	EndIf
                                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a data de divulgacao da lista eh inferior a primeira data de prova³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf Upper(Readvar()) == "M->JAC_DTILA"
	dDataLis  := &(ReadVar())
	
	if len(aSvFolder[2,2,1]) > 0 .and. !Empty(aSvFolder[2,2,1,4]) .and. dDataLis <= aSvFolder[2,2,1,4]
		lRet := .F.
		Aviso(STR0012,STR0061, {"Ok"}) //"A data de disponibilização da lista não pode ser menor que a data das provas."
	elseif len(aSvFolder[2,2,1]) > 0 .and. empty(aSvFolder[2,2,1,4]) .and. !empty(dDataLis)
		//::Caso nao tenha data de prova
		lRet := .F.
		Aviso(STR0012,STR0061, {"Ok"}) //"A data de disponibilização da lista não pode ser menor que a data das provas."		
	endif 
                     

ElseIf Upper(Readvar()) == "M->JAI_DTIGB"
	dDtGabar  := &(ReadVar())
	// Verifica se a data de disponibilizacao da lista de aprovados é maior do que a data da prova.
	If dDtGabar < aCols[n,nPosDtLIs]
		lRet := .F.
	endif 
	If !Empty(aCols[n,nPosdtEsp]) .and. dDtGabar < aCols[n,nPosdtEsp]
		lRet := .F.
	endif     
	If !lRet
		Aviso(STR0012,STR0076, {"Ok"}) //"Atenção"###"A data de processamento do gabarito não pode ser menor que a data das provas."
	EndIf
	If dDtGabar == aCols[n,nPosDtLis] .and. lRet
		If lAgenda .and. !Empty(aCols[n,nPosHrGab]) .and. aCols[n,nPosHrGab] < aCols[n,nPosHrLis]
			lRet := .F.
		EndIf
	EndIf
	If !Empty(dDtPrvEs) .And. dDtGabar == aCols[n,nPosdtEsp] .and. lRet
		If !Empty(aCols[n,nPosHrEsp]) .and. !Empty(aCols[n,nPosHrGab]) .and. aCols[n,nPosHrGab] < aCols[n,nPosHrEsp]
			lRet := .F.
		EndIf	
	endif 
	If !lRet
		Aviso(STR0012,STR0077, {"Ok"}) //"Atenção"###"O Horário de processamento do gabarito não pode ser menor que o Horário final das provas."
	EndIf
ElseIf (Upper(Readvar()) == "M->JAI_HRNDE" .OR. Upper(Readvar()) == "M->JAI_HREDE")
	dDtProce := M->JA6_DATAF
	cHrProce := M->JA6_HORAF
	cHRProva := &(ReadVar())
	If Upper(Readvar()) == "M->JAI_HREDE"
		If dDtProce == aCols[n,nPosDtEsp]
			If cHRProva < cHrProce
				lRet := .F.
				Aviso(STR0012,STR0080, {"Ok"}) //"Atenção"###"O Horário da Prova não pode estar dentro do intervalo das incrições."	
			EndIf
		EndIf
	Else
		If dDtProce == aCols[n,nPosDtLis]
			If cHRProva < cHrProce
				lRet := .F.
				Aviso(STR0012,STR0080, {"Ok"}) //"Atenção"###"O Horário da Prova não pode estar dentro do intervalo das incrições."
	
			EndIf
		EndIf
	endif 
	If !Empty(aCols[n][nPosDtGab])  .and. lRet
		If Upper(Readvar()) == "M->JAI_HREDE"
			If aCols[n][nPosDtGab] < aCols[n,nPosDtEsp]
				Aviso(STR0012,STR0076, {"Ok"}) //"Atenção"###"A data de processamento do gabarito não pode ser menor que a data das provas."
				lRet := .F.
			ElseIf aCols[n][nPosDtGab] == aCols[n,nPosDtEsp] 
				If aCols[n,nPosHrGab] < cHRProva
					Aviso(STR0012,STR0077, {"Ok"}) //"Atenção"###"O Horário de processamento do gabarito não pode ser menor que o Horário final das provas."
					lRet := .F.
				EndIf
			EndIf
		Else
			If aCols[n][nPosDtGab] == aCols[n,nPosDtLis] 
				If aCols[n,nPosHrGab] < cHRProva
					Aviso(STR0012,STR0077, {"Ok"}) //"Atenção"###"O Horário de processamento do gabarito não pode ser menor que o Horário final das provas."
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf     
/*	
	If Len(aCols) > 1
		For i:= 1 to Len(aCols) 
			dDtProva:= aCols[n,nPosDtLis]
    		If i <> n
		    	If dDtProva == aCols[I,nPosDtLis]
					If cHRProva < aCols[I,nPosHrLis]
						Aviso(STR0012,STR0082, {"Ok"}) //"Atenção"###"O Horário da prova desta Fase está conflitando com algum horário anterior."
						lRet := .F.
						Exit
					EndIf
				EndIf
			EndIf
		Next   
	EndIf   
*/                      
ElseIf (Upper(Readvar()) == "M->JAI_HRNATE" .OR. Upper(Readvar()) == "M->JAI_HREATE")
	cHRProva := &(ReadVar())
	If Upper(Readvar()) == "M->JAI_HRNATE"
		If aCols[n,nPosHrIPr] >=  cHRProva
			Aviso(STR0012,STR0081, {"Ok"} ) //"Atenção"###"Hora Final deve maior que Hora Inicial"
			lRet:= .F.
		EndIf
	Else
		cHora	:= Subs( aCols[n,nPosHrEPr], 1, 2 )
		cMin	:= Subs( aCols[n,nPosHrEPr], 4, 2 )	
		
		If (!empty(cHora) .and. !empty(cMin) ) .AND. aCols[n,nPosHrEPr] >=  cHRProva
			Aviso(STR0012,STR0081, {"Ok"} ) //"Atenção"###"Hora Final deve maior que Hora Inicial"
			lRet:= .F.
		EndIf
		If aCols[n][nPosDtGab] == aCols[n,nPosDtEsp] 
			If !Empty(aCols[n,nPosHrGab]) .AND. aCols[n,nPosHrGab] < cHRProva
				Aviso(STR0012,STR0077, {"Ok"}) //"Atenção"###"O Horário de processamento do gabarito não pode ser menor que o Horário final das provas."
				lRet := .F.
			EndIf
		EndIf			
	EndIf
ElseIf Upper(Readvar()) == "M->JAI_HRIGB"
	dDtGabar := aCols[n,nPosdtgab]
	dDtPrvEs := aCols[n,nPosdtEsp]
	dHRGabar := &(ReadVar())
	If lAgenda .and. dDtGabar == aCols[n,nPosDtLis]
		If dHRGabar < aCols[n,nPosHrLis]
			lRet := .F.
		EndIf
	EndIf
	If !Empty(dDtPrvEs) .And. dDtGabar == aCols[n,nPosdtEsp]
		If !Empty(aCols[n,nPosHrEsp]) .and. dHRGabar < aCols[n,nPosHrEsp]
			lRet := .F.
		EndIf	
	endif 
	If !lRet
		Aviso(STR0012,STR0077, {"Ok"}) //"Atenção"###"O Horário de processamento do gabarito não pode ser menor que o Horário final das provas."
	EndIf
ElseIf Upper(Readvar()) == "M->JA7_HORAF"
	dDtProce := M->JA6_DATAF
	cHRProce := &(ReadVar())
	If dDtProce == aCols[n,nPosDtPrc]
		If cHRProce < M->JA6_HORAF .And. cHRProce < M->JA6_HORAF
			lRet := .F.
			Aviso(STR0012,STR0078, {"Ok"}) //"Atenção"###"A Horário do encerramento do processo seletivo não pode ser diferente do horário suspensão do processo seletivo."
		EndIf
	endif	
ElseIf Upper(Readvar()) == "M->JA7_DATAF"
	dDtProce := &(ReadVar())
	If (dDtProce < M->JA6_DATAF .Or. dDtProce > M->JA6_DATAF)
		lRet := .F.
		Aviso(STR0012,STR0079, {"Ok"}) //"Atenção"###"A data do encerramento do processo seletivo não pode ser diferente da data suspensão do processo seletivo."
	EndIf	
EndIF
	
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC080JAV ºAutor  ³   Luiz Gustavo     º Data ³ 09/08/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para alteracao do codigo do gabarito na JAV         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA080                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC080JAV(cCodGab,cCodPro,cCodFas,cHoraI,cHoraF, dDataPro)
Local aArea   	:= JAV->(GetArea())
Local cQuery  	:= ""
Local lAgenda 	:= ACUPD32()
Local nPosFase 	:= Ascan(aHeader,{|x| AllTrim(x[2]) == "JAI_FASE"})
Local nPosData 	:= Ascan(aHeader,{|x| AllTrim(x[2]) == "JAI_DTNOR"})
Local nI		:= 0 
Local nCont     := 0                

For nI := 1 to len(aCols)
	
	If aCols[nI][nPosFase] == cCodFas .and. aCols[nI][nPosData] == dDataPro
		 nCont ++
	Endif
	
Next 
If nCont > 1
	cCodGab := ''
Endif		
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona todas as alocacoes que estavam com o gabarito anterior³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT R_E_C_N_O_ REC FROM "+ RetSqlName("JAV")
cQuery += " WHERE "
cQuery += " JAV_FILIAL =  '"+xFilial("JAV")+"' AND "
cQuery += " JAV_CODPRO =  '"+cCodPro+"' AND "
cQuery += " JAV_CODFAS =  '"+cCodFas+"' AND "
cQuery += " JAV_CODGAB <> '"+cCodGab+"' AND "
cQuery += " JAV_DTFASE =  '"+dtos(dDataPro)+"' AND "
if lAgenda 
   	cQuery += " JAV_HIFASE = '" + cHoraI +"' AND " 
   	cQuery += " JAV_HFFASE = '" + cHoraF +"' AND "  
endif
cQuery += " D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY JAV_CODCAN DESC " 
cQuery := ChangeQuery(cQuery)                               
iif(Select('QRB')>0,QRB->(dbCloseArea()),Nil)               
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "QRB", .F., .F.)
                                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige cada alocação com o novo cod de gabarito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While QRB->(!eof())
	JAV->(dbGoTo(QRB->REC))
	RecLock("JAV", .F.)
	JAV->JAV_CODGAB := cCodGab
	JAV->( msUnlock() )
	QRB->( dbskip() )
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha Area³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('QRB')>0,QRB->(dbCloseArea()),Nil) 
                                            
RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA080GAT ºAutor  ³Cesar A. Bianchi    º Data ³  28/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de retorno para o gatilho JA7_CODCUR/SEQ002. Trata o º±±
±±º          ³ano letivo para os cursos do tipo nao-ciclio utilizado no PSº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Processo Seletivo                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function ACA080GAT(cCodCur,cAnoPs)
Local cRet   := ''           
Local cQuery := ''
Local aArea  := getArea()

//Caso o ano esteja em branco, considera o ano atual 
if cAnoPs == Nil .or. Empty(alltrim(cAnoPs))
	cAnoPs := SubStr(dtos(dDataBase),1,4)
endif         


dbSelectArea('JAH')                                                                                        
//Caso o curso seja do tipo Nao-Ciclico, verifica se possui periodo no mesmo ano letivo selecionado para o PS e retorna este ano
if JAH->(FieldPos('JAH_MANCIC')) > 0 .and. alltrim(Posicione('JAH',1,xFilial('JAH')+cCodCur,'JAH_MANCIC')) == '1'
   cQuery := "SELECT COUNT(*) QTD FROM " + retSqlName('JAR') +  " JAR "
   cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "' "
   cQuery += " AND JAR.JAR_CODCUR = '" + cCodCur + "' "
   cQuery += " AND JAR.JAR_ANOLET = '" + cAnoPs + "' " 
   cQuery += " AND JAR.D_E_L_E_T_ <> '*' " 
   cQuery := ChangeQuery(cQuery)
   
   iif(Select('QRYJAR') > 0, QRYJAR->(dbCloseArea()), Nil )
   dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "QRYJAR", .F., .T.)
   if QRYJAR->QTD > 0
   		cRet := cAnoPs
   else
      dbSelectArea('JAR')
	  cRet := Posicione("JAR",1,xFilial("JAR")+M->JA7_CODCUR,"JAR_ANOLET")  
   endif
   iif(Select('QRYJAR') > 0, QRYJAR->(dbCloseArea()), Nil )
   
else
	//Caso o tipo do curso seja Ciclico, retorna o ano do primeiro perlet do curso.
	dbSelectArea('JAR')
	cRet := Posicione("JAR",1,xFilial("JAR")+M->JA7_CODCUR,"JAR_ANOLET")	 
endif
      
restArea(aArea)
Return(cRet)    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC080VLSXBºAutor  ³Cesar A. Bianchi    º Data ³  28/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a alimentacao do campo "Ano Letivo" da consulta SXB º±±
±±º          ³Tratando os casos aonde exista cursos do tipo Nao-Ciclico   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Processo Seletivo                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC080VLSXB(cAno,cCodCur)
Local aArea  := getArea()
Local cRet    := ''
Local cQuery  := ''
Local cAnoCur := ''

//Caso o ano esteja em branco, considera o ano atual 
if cAno == Nil .or. Empty(alltrim(cAno))
	cAno := SubStr(dtos(dDataBase),1,4)
endif   

dbSelectArea('JAH') 

//Caso o curso seja do tipo nao-ciclico, retorna o ano do perlet definido no ps
if JAH->(FieldPos('JAH_MANCIC')) > 0 .and. alltrim(JAH->JAH_MANCIC) == '1'
	cQuery := "SELECT DISTINCT JAR_ANOLET ANOLET FROM " + retsqlname('JAR') 
	cQuery += " WHERE JAR_FILIAL = '" + xFilial('JAR') + "' "
	cQuery += " AND JAR_CODCUR = '" + alltrim(cCodCur) + "' " 
	cQuery += " AND JAR_ANOLET = '" + alltrim(cAno) + "' "
	cQuery += " AND D_E_L_E_T_ <> '*' "
    iif(Select('QRYJAR') > 0, QRYJAR->(dbCloseArea()), Nil )
    dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "QRYJAR", .F., .T.)
    cAnoCur := alltrim(QRYJAR->ANOLET)
    iif(Select('QRYJAR') > 0, QRYJAR->(dbCloseArea()), Nil )
   
   
    //Caso possua turma no ano selecionado, retorna ano.
    if cAnoCur == alltrim(cAno)
    	cRet := cAnoCur
   
    //Caso nao possua, retorna o ultimo ano do curso (sera invalidado caso usuario escolha-o)
    else
   		cQuery := "SELECT MAX(JAR_ANOLET) ULTANO FROM " + retsqlname('JAR') 
   		cQuery += " WHERE JAR_FILIAL = '" + xFilial('JAR') + "' "
		cQuery += " AND JAR_CODCUR = '" + alltrim(cCodCur) + "' " 
		cQuery += " AND D_E_L_E_T_ <> '*' "
   		iif(Select('QRYJAR') > 0, QRYJAR->(dbCloseArea()), Nil )
    	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "QRYJAR", .F., .T.)
    	
    	cRet := alltrim(QRYJAR->ULTANO)
    	iif(Select('QRYJAR') > 0, QRYJAR->(dbCloseArea()), Nil )
    	
   endif

//Caso nao seja tipo nao-ciclico, utiliza modelo padrao
else
	cRet := Posicione("JAR",1,xFilial("JAR") + JAH->JAH_CODIGO,"JAR_ANOLET")
endif

RestArea(aArea)
Return(cRet)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC080INBRWºAutor  ³Otacilio A. Junior  º Data ³ 30/07/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de inicializacao dos campos JA7_ANOLET e JA7_PERLET. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Processo Seletivo                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function AC080INBRW(cCampo,cCodCur,cAnoPs)
Local cRet   := ''           
Local cQuery := ''
Local aArea  := getArea()

//Caso o ano esteja em branco, considera o ano atual 
if cAnoPs == Nil .or. Empty(alltrim(cAnoPs))
	cAnoPs := SubStr(dtos(dDataBase),1,4)
endif         

dbSelectArea('JAH')                                                                                        
//Caso o curso seja do tipo Nao-Ciclico, verifica se possui periodo no mesmo ano letivo selecionado para o PS e retorna este ano
if JAH->(FieldPos('JAH_MANCIC')) > 0 .and. alltrim(Posicione('JAH',1,xFilial('JAH')+cCodCur,'JAH_MANCIC')) == '1'
	//Caso o curso seja nao-ciclico, verifica se possui algum periodo que se encaixe no ano do PS
    cQuery := "SELECT JAR.JAR_PERLET PERLET, JAR.JAR_ANOLET ANOLET FROM " + retsqlname('JAR') + " JAR " 
   	cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "' "
   	cQuery += " AND JAR.JAR_CODCUR = '" + alltrim(JAH->JAH_CODIGO) + "' "
	cQuery += " AND JAR.JAR_ANOLET = '" + cAnoPs + "' "
   	cQuery += " AND JAR.D_E_L_E_T_ = ' ' "   
   	cQuery := ChangeQuery(cQuery) 
	iif(Select('QRYJAR')>0,QRYJAR->(dbCloseArea()),Nil)
   	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), 'QRYJAR', .F., .F. )
     	
	//Ajusta os campos de Ano e Perlet na getDados
	If cCampo == "JA7_ANOLET"
		cRet := alltrim(QRYJAR->ANOLET)
	Else
		cRet := alltrim(QRYJAR->PERLET)
	EndIf
	iif(Select('QRYJAR')>0,QRYJAR->(dbCloseArea()),Nil)  
else
	//Caso o tipo do curso seja Ciclico, retorna o ano do primeiro perlet do curso.
	dbSelectArea('JAR')
		If cCampo == "JA7_ANOLET"
			cRet := Posicione("JAR",1,xFilial("JAR")+JA7->JA7_CODCUR,"JAR_ANOLET")	 
		Else
			cRet := Posicione("JAR",1,xFilial("JAR")+JA7->JA7_CODCUR,"JAR_PERLET")	 
		EndIf
endif
      
restArea(aArea)
Return(cRet)    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A080HrFas ºAutor  ³Cesar A. Bianchi    º Data ³  13/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a hora inicio ou fim da fase da linha em alteracao  º±±
±±º          ³conforme paramentros                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A080HrFas(nOpc,nLin,aHeader,aCols)
Local cHora := "00:00"
Local nI    := 0
Local nPos  := 0

if nOpc == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna a Hora Inicial³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aHeader)
		if alltrim(aHeader[nI,2]) == "JAI_HRNDE"
			nPos := nI
			exit
		endif
	Next nI    
elseif nOpc == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna a hora Final³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aHeader)
		if alltrim(aHeader[nI,2]) == "JAI_HRNATE"
			nPos := nI
			exit
		endif
	Next nI
elseif nOpc == 3 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o codigo do gab ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aHeader)
		if alltrim(aHeader[nI,2]) == "JAI_CODGAB"
			nPos := nI
			exit
		endif
	Next nI
elseif nOpc == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o codigo da Fase³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aHeader)
		if alltrim(aHeader[nI,2]) == "JAI_FASE"
			nPos := nI
			exit
		endif
	Next nI
elseif nOpc == 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna a data da Fase  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aHeader)
		if alltrim(aHeader[nI,2]) == "JAI_DTNOR"
			nPos := nI
			exit
		endif
	Next nI

endif 


if nPos > 0
	cHora := aCols[nLin,nPos]
endif

Return cHora     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC080VFas ºAutor  ³Cesar A. Bianchi    º Data ³  30/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a alteracao dos dados da getDads "Fases".            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao Educacional - Processo Seletivo             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC080VFas()
Local aArea   := getArea()
Local cQuery  := ""
Local aCampos := {}
Local nPosDt  := ""
Local nPosHi  := 0
Local nPosHf  := 0	
Local nI	  := 0
Local nLin    := o2Get:oBrowse:nAt
Local lRet    := .F.
Local lAgenda := ACUPD32() 
Local nPosGab := 0

if len(aFasesAux) = 0
	aFasesAux := aClone(aCols)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se alteracao esta sendo feita em uma nova linha da Get, sai com valid Ok³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nLin > len(aFasesAux)
	Return .T.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta as posicoes dos campos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aHeader)
		aADD(aCampos,aHeader[nI,2])
	Next nI
	
	nPosDt := aScan(aCampos,'JAI_DTNOR')
	nPosGab:= aScan(aCampos,'JAI_CODGAB')
	if lAgenda
		nPosHi := aScan(aCampos,'JAI_HRNDE')
		nPosHf := aScan(aCampos,'JAI_HRNATE')
	endif
		     
	If readvar() <> "M->JAI_CODGAB"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existem candidatos no horario a ser alterado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAV') + " JAV "
		cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
		cQuery += " 	AND JAV.JAV_CODPRO = '" + M->JA6_CODIGO + "'"
		cQuery += " 	AND JAV.JAV_DTFASE = '" + DTOS(aCols[nLin,nPosDt]) + "'" 
		if lAgenda
			cQuery += " 	AND JAV.JAV_HIFASE = '" + aFasesAux[nLin,nPosHi] + "'" 
			cQuery += " 	AND JAV.JAV_HFFASE = '" + aFasesAux[nLin,nPosHf] + "'" 
		endif
		cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	   	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), 'SQL', .F., .F. )
		lRet := SQL->TOTAL <= 0    
		iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
		
		
		If !lRet
			DbSelectArea("JA1")
			JA1->( DbSetOrder ( 5 ) )
			JA1->( DbSeek(xFilial("JA1") +  M->JA6_CODIGO ) )
			lRet := .T.
			While JA1->(!EOF() .And. JA1_FILIAL + JA1_PROSEL == xFilial("JA1") +  M->JA6_CODIGO )
			   	If !Empty(JA1->JA1_CODPRE ) .Or. !Empty(JA1->JA1_CODAND )  .Or. !Empty(JA1->JA1_CODSAL )
			   		lRet := .F.
			   		Exit		
			   	Endif
			   
				JA1->( DbSkip() )
			End
			If !lRet
		  		Aviso(STR0001,STR0087,{STR0084}) //"Existem candidatos inscritos nesta Data/Hora. Realize a re-alocação destes candidatos antes de proseguir com a alteração."
		 	Endif
		endif
	
	else
		lRet := .T.
		//se alteração do gabarito, verifica se houve apontamento de respostas por candidato
		cQuery := " SELECT DISTINCT JAV_CODCAN, JAV_CODPRO, JAV_CODGAB FROM " 
		cQuery +=  RetSqlName("JAV")+" JAV, " + RetSqlName("JAP") + " JAP "
		cQuery += " WHERE "
		cQuery += " JAV.JAV_FILIAL = '" + xFilial("JAV") + "' "
		cQuery += " AND JAP.JAP_FILIAL = '" + xFilial("JAP") + "' "
		cQuery += " AND JAP.JAP_CODCAN = JAV.JAV_CODCAN "
		cQuery += " AND JAP.JAP_CODGAB = JAV.JAV_CODGAB "
		cQuery += " AND JAV.JAV_CODPRO = '" + M->JA6_CODIGO + "' "
		cQuery += " AND JAV.JAV_DTFASE = '" + DTOS(aCols[nLin,nPosDt]) +"'"
		if lAgenda
			cQuery += " 	AND JAV.JAV_HIFASE = '" + aFasesAux[nLin,nPosHi] + "'" 
			cQuery += " 	AND JAV.JAV_HFFASE = '" + aFasesAux[nLin,nPosHf] + "'" 
		endif
		cQuery += " AND JAV.D_E_L_E_T_ = ' ' "
		cQuery += " AND JAP.D_E_L_E_T_ = ' ' "
		cQuery += " UNION "
		cQuery += " SELECT DISTINCT JAV_CODCAN, JAV_CODPRO, JAV_CODGAB FROM "
		cQuery += RetSqlName("JAV")+" JAV, " + RetSqlName("JAA") + " JAA "		
		cQuery += " WHERE "
		cQuery += " JAV.JAV_FILIAL = '" + xFilial("JAV") +"' "
		cQuery += " AND JAA.JAA_FILIAL = '" + xFilial("JAA") +"' "
		cQuery += " AND JAA.JAA_CODCAN = JAV.JAV_CODCAN "
		cQuery += " AND JAA.JAA_CODGAB = JAV.JAV_CODGAB "
		cQuery += " AND JAA.JAA_CODIGO = JAV.JAV_CODPRO "
		cQuery += " AND JAV.JAV_CODPRO = '" + M->JA6_CODIGO + "' "
		cQuery += " AND JAV.JAV_DTFASE = '" + DTOS(aCols[nLin,nPosDt]) +"'"
		if lAgenda
			cQuery += " 	AND JAV.JAV_HIFASE = '" + aFasesAux[nLin,nPosHi] + "'" 
			cQuery += " 	AND JAV.JAV_HFFASE = '" + aFasesAux[nLin,nPosHf] + "'" 
		endif
		cQuery += " AND JAV.D_E_L_E_T_ = ' ' "
		cQuery += " AND JAA.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)
		iif(Select('SQLGAB')>0,SQLGAB->(dbCloseArea()),Nil)
	   	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), 'SQLGAB', .F., .F. )
		
		If SQLGAB->(!Eof())
			lRet := .F.
			Aviso(STR0001, STR0088,{STR0084}) //"Não é possível alterar o gabarito. Apontamento de respostas dos candidatos já realizado."
		EndIf            
		SQLGAB->( dbCloseArea() )              
	endIf	
Endif 
 
RestArea(aArea)
Return lRet 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Denis Dias          º Data ³ 12/04/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Dicionarios de Dados                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Formas de Comunicacao                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSX()
Local aArea 	:= getArea()
Local lGrava	:= .T.
Local cSEQUENC  := ''
Local cExpre	:= ''
Local cReserv   := ""

SXB->( dbSetOrder(1) )
if SXB->(dbSeek("JAO   40104") )
	RecLock("SXB",.F.)
	SXB->XB_CONTEM	:= "Tabela('FZ',JAO->JAO_FORMA,.F.)"
	SXB->( msUnlock() )
endif 

// inserida validacao no campo JAC_DTILA
SX3->( dbSetOrder(2) )
if SX3->( dbSeek("JAC_DTILA") ) .and. SX3->X3_VALID <> 'A080VLDLIS()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'A080VLDLIS()'
	SX3->( msUnlock())
endif   

if SX3->( dbSeek("JAI_DTNOR") ) .and. alltrim(SX3->X3_VALID) <> 'A080VLDLIS() .and. AC080VFas() '
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'A080VLDLIS() .and. AC080VFas()'
	SX3->( msUnlock())
endif   

SX3->( dbSetOrder(2) )
if SX3->( dbSeek("JAI_CODGAB") ) .and. alltrim(SX3->X3_VALID) <> 'AC080VFas() .and. AC080VLDATU("JAL",1,xFilial("JAL")+M->JAI_CODGAB,"JAI_DGABAR","JAL_DESC")'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'AC080VFas() .and. AC080VLDATU("JAL",1,xFilial("JAL")+M->JAI_CODGAB,"JAI_DGABAR","JAL_DESC")'
	
	SX3->( msUnlock())
endif   

if SX3->( dbSeek("JAI_DTIGB") ) .and. SX3->X3_VALID <> 'A080VLDLIS()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'A080VLDLIS()'
	SX3->( msUnlock())
endif   
  
if SX3->( dbSeek("JAI_HRIGB") ) .and. SX3->X3_VALID <> 'ACIsHora() .AND. A080VLDLIS()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ACIsHora() .AND. A080VLDLIS()'
	SX3->( msUnlock())
endif

if SX3->( dbSeek("JAI_HRNDE") ) .and. alltrim(SX3->X3_VALID) <> 'ACIsHora() .AND. A080VLDLIS() .and. AC080VFas() '
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ACIsHora() .AND. A080VLDLIS() .and. AC080VFas() '
	SX3->( msUnlock())
endif   

if SX3->( dbSeek("JAI_HRNATE") ) .and. alltrim(SX3->X3_VALID) <> 'ACIsHora() .AND. A080VLDLIS() .and. AC080VFas() '
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ACIsHora() .AND. A080VLDLIS() .and. AC080VFas() '
	SX3->( msUnlock())
endif   

if SX3->( dbSeek("JAI_DTESP") ) .and. SX3->X3_VALID <> 'A080VLDLIS()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'A080VLDLIS()'
	SX3->( msUnlock())
endif   

if SX3->( dbSeek("JAI_HREDE") ) .and. SX3->X3_VALID <> 'ACIsHora(,.T.) .AND. A080VLDLIS()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ACIsHora(,.T.) .AND. A080VLDLIS()'
	SX3->( msUnlock())
endif   

if SX3->( dbSeek("JAI_HREATE") ) .and. SX3->X3_VALID <> 'ACIsHora(,.T.) .AND. A080VLDLIS()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ACIsHora(,.T.) .AND. A080VLDLIS()'
	SX3->( msUnlock())
endif   

if SX3->( dbSeek("JA6_PERLET") ) .and. !Substr(SX3->X3_TITULO,1,11) == 'Periodo Ano'
	RecLock("SX3",.F.)
	SX3->X3_TITULO  := 'Periodo Ano'
	SX3->X3_TITSPA  := 'Periodo Ano'
	SX3->X3_TITENG  := 'Year Period'
	SX3->X3_DESCRIC := 'Periodo do Ano'
	SX3->X3_DESCSPA := 'Periodo del Ano'
	SX3->X3_DESCENG := 'Year Period'
	SX3->( msUnlock())
endif   

if SX3->( dbSeek("JA7_ANOLET") ) .and. !ALLTRIM(SX3->X3_RELACAO) == 'Iif(Inclui, " ", AC080INBRW("JA7_ANOLET",JA7->JA7_CODCUR,M->JA6_ANOLET))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui, " ", AC080INBRW("JA7_ANOLET",JA7->JA7_CODCUR,M->JA6_ANOLET))'
	SX3->( msUnlock())
endif  

if SX3->( dbSeek("JA7_PERLET") ) .and. !ALLTRIM(SX3->X3_RELACAO) == 'Iif(Inclui, " ", AC080INBRW("JA7_PERLET",JA7->JA7_CODCUR,M->JA6_ANOLET))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui, " ", AC080INBRW("JA7_PERLET",JA7->JA7_CODCUR,M->JA6_ANOLET))'
	SX3->( msUnlock())
endif  

if SX3->( dbSeek("JA7_DATAF") ) .and. SX3->X3_VALID <> 'A080VLDLIS()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'A080VLDLIS()'
	SX3->( msUnlock())
endif   
  
if SX3->( dbSeek("JA7_HORAF") ) .and. SX3->X3_VALID <> 'ACIsHora() .AND. A080VLDLIS()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ACIsHora() .AND. A080VLDLIS()'
	SX3->( msUnlock())
endif   
if SX3->( dbSeek("JA6_HORAF") ) .and. SX3->X3_VALID <> 'IF(M->JA6_DATAF == M->JA6_DATAI, M->JA6_HORAF> M->JA6_HORAI,.T.)'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'IF(M->JA6_DATAF == M->JA6_DATAI, M->JA6_HORAF> M->JA6_HORAI,.T.)'
	SX3->( msUnlock())
endif 

//Substituicao do gatilho JA7_CODCUR Sequencia 002, para validar cursos nao-ciclicos
dbSelectArea('SX7')
SX7->(dbSetOrder(1))
if SX7->(dbSeek('JA7_CODCUR002')) .and. alltrim(SX7->X7_REGRA) != 'ACA080GAT(alltrim(M->JA7_CODCUR),alltrim(M->JA6_ANOLET))'
	RecLock('SX7',.F.)
	SX7->X7_REGRA := 'ACA080GAT(alltrim(M->JA7_CODCUR),alltrim(M->JA6_ANOLET))'
	SX7->(msUnlock()) 	
endif 
                
// Campo valor so fica habilitado quando o processo seletivo nao for FREE
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
SX3->(dbSeek('JA6_VALOR'))
if  empty(SX3->X3_WHEN)
	RecLock('SX3',.F.)
	SX3->X3_WHEN := "M->JA6_CONFRE == '2'"      
	SX3->(msUnlock()) 	
endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gatilho para zerar campo valor quando o processo seletivo for FREE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX7")
DbSetOrder (1)
SX7->(DBSeek("JA6_CONFRE") )  
cExpre	:= "IIF(M->JA6_CONFRE == '1',0.00,M->JA6_VALOR)"

While SX7->X7_CAMPO == 'JA6_CONFRE'
	 
    IF alltrim(SX7->X7_REGRA) == alltrim(cExpre)
	   lGrava := .F.
    Endif
	cSEQUENC := SX7->X7_SEQUENC
    SX7->(DbSkip())
End

if Empty(cSEQUENC)
	cSEQUENC := '001'
Endif

IF lGrava
	RecLock('SX7',.T.)
	SX7->X7_CAMPO 	:= 'JA6_CONFRE'
	SX7->X7_SEQUENC := cSEQUENC
	SX7->X7_REGRA 	:= "IIF(M->JA6_CONFRE == '1',0.00,M->JA6_VALOR)"
	SX7->X7_CDOMIN 	:= 'JA6_VALOR'
	SX7->X7_TIPO 	:= 'P'
	SX7->X7_SEEK 	:= 'N'
	SX7->X7_ORDEM	:= 0
	SX7->X7_PROPRI 	:= 'U'
	SX7->( MSUnlock() )
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libera a alteracao do tamanho dos campos JAI_ITEM e JA9_ITEM.          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cReserv := "A"
SX3->(dbSetOrder(2))
If SX3->(dbSeek("JAI_ITEM  "))
	If SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV  := cReserv
		SX3->(MsUnlock())
	EndIf
EndIf
If SX3->(dbSeek("JA9_ITEM  "))
	If SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV  := cReserv
		SX3->(MsUnlock())
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Desativa os campos JAI_NOVAIN e JAI_CHAMA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->(dbSeek("JAI_NOVAIN")) .and. alltrim(SX3->X3_USADO) != "€€€€€€€€€€€€€€€" 
	RecLock("SX3",.F.)
	SX3->X3_USADO := "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV := "†A"
	SX3->(msUnlock())	
endif 
if SX3->(dbSeek("JAI_CHAMA")) .and. alltrim(SX3->X3_USADO) != "€€€€€€€€€€€€€€€" 
	RecLock("SX3",.F.)
	SX3->X3_USADO := "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV := "†A"
	SX3->(msUnlock())	
endif      
                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Remove o campo JA6_GERTIT (Gera Tit. Matricula)                   ³
//³Controle passara a ser realizado pelo Calend. Finan. do curso vig.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->(dbSeek("JA6_GERTIT")) .and. alltrim(SX3->X3_USADO) != "€€€€€€€€€€€€€€€" 
	RecLock("SX3",.F.)
	SX3->X3_USADO := "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV := "†A"
	SX3->(msUnlock())	
endif  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Marca o campo % de chamada como NAO obrigatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
if SX3->(dbSeek("JA7_PERC")) .and. alltrim(SX3->X3_OBRIGAT) != " "
	RecLock('SX3',.F.)
	SX3->X3_OBRIGAT := " "
	SX3->(msUnlock())
endif    

restArea(aArea)
Return
                                          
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      ³
//³    2 - Simplesmente Mostra os Campos                                  ³
//³    3 - Inclui registros no Bancos de Dados                            ³
//³    4 - Altera o registro corrente                                     ³
//³    5 - Remove o registro corrente do Banco de Dados                   ³
//³    6 - Alteracao sem inclusao de registro                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local  aRotina	:= {	{ STR0002,"AxPesqui"  ,0,1},; 		//"Pesquisar"
						{ STR0003,"AC080Manut",0,2},; 		//"Visualizar"
						{ STR0004,"AC080Manut",0,3,81},; 	//"Incluir"
						{ STR0005,"AC080Manut",0,4,82},; 	//"Alterar"
						{ STR0006,"AC080Manut",0,5,3},; 	//"Excluir"
						{ STR0013,"Aca080Leg" ,0,6 }}		//"Legenda"


If ExistBlock( "AC080ARot" )
	aRotina := U_AC080ARot(aRotina)
EndIf
Return aRotina

