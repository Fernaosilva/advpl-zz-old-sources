#INCLUDE "GAVA009.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE _LIDLG		aSize[ 7 ]
#DEFINE _CIDLG		0
#DEFINE _LFDLG		aSize[ 6 ]
#DEFINE _CFDLG		aSize[ 5 ]

Static lDelFin05 := .F.  //Var utilizada na chamada da funcao de delecao do tipo de cond. financeira 05

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGAVA009   บAutor  ณSergio Kominami     บ Data ณ  10/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Manuten็ใo de Contratos e Historicos de Contratos          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GAVA009(aRotAuto, nOpcAuto )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define condi็๕es para a legenda                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aCores := {	{ "FSC_STATUS == '1'", "BR_AMARELO"	 },;
				 		{ "FSC_STATUS == '2'", "BR_VERDE" },;
				 		{ "FSC_STATUS == '3'", "BR_VERMELHO" },;
				 		{ "FSC_STATUS == '4'", "BR_PRETO" } }

Private aLegenda := { 	{"BR_AMARELO" , STR0001 },;//"Bloq. assuntos, apontam. e fatura."
								{"BR_VERDE"	  , STR0002 },;//"Libera assuntos, apontam. e fatura."
								{"BR_VERMELHO", STR0003 },;//"Temporariamente bloqueado."
								{"BR_PRETO"	  , STR0004 } }//"Encerrado. Bloqueado todos os recursos."
                                                    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Logico para defini็ใo de chamada de rotina automแtica        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private lG009Auto := ( aRotAuto <> NIL )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa      ณ
//ณ ----------- Elementos contidos por dimensao ------------     ณ
//ณ 1. Nome a aparecer no cabecalho                              ณ
//ณ 2. Nome da Rotina associada                                  ณ
//ณ 3. Usado pela rotina                                         ณ
//ณ 4. Tipo de Transao a ser efetuada                          ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados             ณ
//ณ    2 - Simplesmente Mostra os Campos                         ณ
//ณ    3 - Inclui registros no Bancos de Dados                   ณ
//ณ    4 - Altera o registro corrente                            ณ
//ณ    5 - Remove o registro corrente do Banco de Dados          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aRotina := MenuDef()

Private cTitulo := STR0005//"Atualiza็ใo de Contratos"

Private cCadastro := STR0006//"Contratos e Historicos"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o tamanho dos DIALOG's padr๕es para todas as op็๕es   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utiliza็ใo de janela padrใo Microsiga

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define campos memos padrao do sistema.                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู						
Private aMemosGGAV := {{"FSD_CODOBS","FSD_OBSERV","FTZ"}}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o programa esta sendo executado p/modulo SIGAGAV ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ! AmIIn(65)
	Return .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Endereca a funcao de BROWSE                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lG009Auto

	Default nOpcAuto := 3

	MsRotAuto(nOpcAuto,aRotAuto,"FSC")

Else

	mbrowse(,,,,"FSC",,,,,,aCores)

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restaura a Integridade dos Dados                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVA009VIS บAutor  ณSergio Kominami     บ Data ณ  10/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Visualizacao do Cadastro de Contratos e Historicos         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVA009Vis                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVA009Vis(cAlias,nReg,nOpc)

Local nOpcA     := 0
Local oDlgFSC
Local aCposFS4  := {}
Local aHeadFS4  := {}
Local aButtons  := {{ 'relatorio', { ||  GavCondFin(nReg,nOpc,oDlgFSC,@aCposFS4,@aHeadFS4) }, STR0014, STR0064 },;//"Visualiza Condi็๕es Financeiras" // "C.Fin."
						   { 'pesquisa' ,  { ||  GavDistFat(nOpc) },STR0084, STR0085 }}//"Visualiza Distribui็ใoes" // "Distr. Faturas"
Local oFolder   
Local aRecnos 	:= {}

Private aHeader := {}
Private aCols 	:= {}
Private oEncFSC
Private oGetFSD
Private aTela[0][0]
Private aGets[0]
Private nOpcX 	:= nOpc
Private aFS4Old := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Variaveis de Memoria da Enchoice                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ! lG009Auto
	RegToMemory("FSC")
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Adiciona botใo para visualizacao de controle de etapas       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(&("M->FSC_CODETA")) != "U"

	aAdd(aButtons, { 'relacionamento_direita', { || GavEtapas("2",M->FSC_CODIGO,nOpc,;
							STR0088,"M->FSC_CODETA",; // "Etapas do Contrato"
							If(ValType(&("M->FSC_DSCETA")) != "U","M->FSC_DSCETA",Nil)) },;
							STR0089,STR0090 } ) // "Controle de Etapas"###"Etapas"

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando aCols e aHeader                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

FillGetDados( nOpc, 'FSD', 4, xFilial('FSD')+FSC->FSC_CODIGO, ;
					{ || FSD->FSD_FILIAL + FSD->FSD_CONTRA }, Nil, {'FSD_CODIGO'} )


If ! lG009Auto

	DEFINE MSDIALOG oDlgFSC TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
	              
	oEncFSC := Msmget():New( "FSC" , nReg, nOpc,,,,,,,,,, oDlgFSC )
	
	oFolder := TFolder():New(,,{STR0019},{"HEADER"},oDlgFSC,,,, .T., .F.,1,316,) // "Hist๓ricos"
	
	oGetFSD := MsGetDados():New( 1, 1, 1, 316, nOpc, "GVA009LOk","GVA009TOk",, .T.,,,, 9999,,,,,oFolder:aDialogs[1])
	
	AlignObject( oDlgFSC, { oEncFSC:oBox, oFolder }, 1, 1, {1,190} )
	AlignObject( oFolder, { oGetFSD:oBrowse }, 1, 1, {100} )
	
	ACTIVATE MSDIALOG oDlgFSC ON INIT EnchoiceBar( oDlgFSC, { || nOpcA := 1, If( oGetFSD:TudoOk(), oDlgFSC:End(), nOpcA := 0 ) },	;
															{ || oDlgFSC:End() },,aButtons)
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVA009ALT บAutor  ณSergio Kominami     บ Data ณ  10/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Alteracao do Cadastro de Contratos e Historicos            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVA009ALT                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GVA009Alt(cAlias,nReg,nOpc)

Local nOpca 	:= 0
Local nSaveSx8  := GetSx8Len()
Local aRecnos 	:= {}
Local aCposFS4  := {}
Local aHeadFS4  := {}
Local oDlgFSC
Local oFolder
Local aCposAlt	:= Nil
Local nOpcGD	:= nOpc
Local aButtons  := If(FSC->FSC_STATUS != "4", ;
								{{ 'relatorio', { ||  GavCondFin(nReg,nOpc,oDlgFSC,@aCposFS4,@aHeadFS4) }, STR0014, STR0064 }, ;//"Visualiza Condi็๕es Financeiras" // "C.Fin."
							 	{ 'pesquisa' ,  { ||  GavDistFat(nOpc) },STR0084, STR0085 }},{})
Local nPosBotao	:= 0
Local lPreFat	:= .F.

Private aHeader := {}
Private aCols 	:= {}
Private aTela[0][0]
Private aGets[0]
Private nOpcX 	:= nOpc
Private aFS4Old := {}

If !Empty( FSC->FSC_SEQ )

	If ! lG009Auto

		MsgStop(STR0067,STR0026)//"Foi gerado uma nova versใo para este contrato, favor utiliza-lo."

	EndIf

	Return Nil

EndIf                 

If lPreFat := (GVA009QPFA(FSC->FSC_CODIGO) > 0)

	If ! lG009Auto

		// Campos que podem ser alterados
		aCposAlt := {	"FSC_DESCRI",;
							"FSC_CONTAT",;
							"FSC_TMKRES",;
							"FSC_STATUS",;
							"FSC_IDIOMA",;
							"FSC_EXITO",;
							"FSC_ATO",;
							"FSC_CFGPRE",;
							"FSC_CFGFAT",;
							"FSC_DISTRI" }

		nPosBotao := aScan(aButtons,{ | _aButt | AllTrim(Upper(_aButt[1])) == "RELATORIO" } )
		If nPosBotao > 0
			aDel(aButtons,nPosBotao)
			aSize(aButtons,Len(aButtons)-1)
		EndIf

	EndIf

EndIf                 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Variaveis de Memoria da Enchoice                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ! lG009Auto

	RegToMemory("FSC")
	
	If FSC->FSC_STATUS == "4" // Contrato encerrado
	
		aCposAlt := If(VerSenha(135),{"FSC_STATUS"},{}) // Se for gestor, pode alterar o status, senใo, nada.
		nOpcGD	 := 2 // Muda nopc da GetDados para visualiza็ใo
		
	EndIf

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Adiciona botใo para visualizacao de controle de etapas       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Adiciona botใo para visualizacao de controle de etapas       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(&("M->FSC_CODETA")) != "U"

	aAdd(aButtons, { 'relacionamento_direita', { || GavEtapas("2",M->FSC_CODIGO,nOpc,;
							STR0088,"M->FSC_CODETA",; // "Etapas do Contrato"
							If(ValType(&("M->FSC_DSCETA")) != "U","M->FSC_DSCETA",Nil)) },;
							STR0089,STR0090 } ) // "Controle de Etapas"###"Etapas"

EndIf

FillGetDados( nOpc, 'FSD', 4, xFilial('FSD')+FSC->FSC_CODIGO, ;
					{ || FSD->FSD_FILIAL + FSD->FSD_CONTRA }, Nil, {'FSD_CONTRA','FSD_CODIGO'} )
					
If !Empty(aCols[1][1])

	aEval(aCols, { | _aCol | aAdd(aRecnos,_aCol[Len(_aCol)-1]) } )

EndIf

// Posiciona em registro fantasma, para nao carregar dados errados no memo virtual em inclusao de historicos
FSD->(DbGoBottom())
FSD->(DbSkip())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia para processamento dos Gets          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nOpcA:=0
dbSelectArea("FSC")

If ! lG009Auto

	DEFINE MSDIALOG oDlgFSC TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
		
	oEncFSC := Msmget():New( "FSC" , nReg, nOpc,,,,,,aCposAlt,,,, oDlgFSC )
	
	oFolder := TFolder():New(,,{STR0019},{"HEADER"},oDlgFSC,,,, .T., .F.,1,316,)
	
	oGetFSD := MsGetDados():New( 1, 1, 1, 316, nOpcGD, "GVA009LOk","GVA009TOk",, .T.,,,, 9999,,"gva009SDEL( oGetFSD )",,"gva009LDEL( oGetFSD )",oFolder:aDialogs[1])
	
	AlignObject( oDlgFSC, { oEncFSC:oBox, oFolder }, 1, 1, {1,190} )
	AlignObject( oFolder:aDialogs[1], { oGetFSD:oBrowse }, 1, 1, {100} )
	
	ACTIVATE MSDIALOG oDlgFSC ON INIT EnchoiceBar( oDlgFSC, { || (nOpcA := 1, ;
																			If(Obrigatorio(aGets,aTela) .And. GVA009Tok(),;
																			(nOpcA := GavCondFin(nReg,nOpc,oDlgFSC,@aCposFS4,@aHeadFS4,,lPreFat),;
																			If(nOpcA==1,oDlgFSC:End(),oDlgFSC:Refresh())), nOpcA := 0 )) },	;
						   									{ || oDlgFSC:End() },,aButtons)
Else
	nOpcA := 1
EndIf
														
If nOpcA == 1 
	
	Begin Transaction
                            
		If ! lG009Auto
		
			GVA009Grv(nOpc,aRecnos)
				
		Else

			AxIncluiAuto(cAlias,,,4,RecNo())

			FS4->( dbSetOrder(1) )
			If ! FS4->( dbSeek( xFilial("FS4") + FSC->FSC_CODIGO + FSC->FSC_SEQ ) )
				FS4->( RecLock( "FS4", .T. ) )
				FS4->FS4_FILIAL := xFilial("FS4")
				FS4->FS4_CONTRA := FSC->FSC_CODIGO
				FS4->FS4_CONDFI := FSC->FSC_CONDFI
				FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
				FS4->( MsUnlock() )
			EndIf
		EndIf
		
		While (GetSx8Len() > nSaveSx8 )
			ConfirmSX8()               
		EndDo	
		
	End Transaction

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o Ponto de Entrada                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   	If Existblock("GVA009GRV")
    	ExecBlock("GVA009GRV",.F.,.F.)
   	EndIf

Else

	While (GetSx8Len() > nSaveSx8 )
		RollBackSX8()
	EndDo

EndIf

MsUnLockAll()

Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVA009INC บAutor  ณSergio Kominami     บ Data ณ  10/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inclusao  no Cadastro de Contratos e Historicos            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVA009INC                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function GVA009Inc(cAlias,nReg,nOpc)

Local nOpca 	:= 0
Local nSaveSx8 	:= GetSx8Len()
Local aRecnos	:= {}
Local oDlgFSC
Local aCposFS4 	:= {}
Local aHeadFS4  := {}
Local oFolder   
Local lRet      := .F.
Local aButtons  := {{ 'pesquisa' ,  { ||  GavDistFat(nOpc) },STR0084, STR0085 }}

Private aHeader := {}
Private aCols 	:= {}
Private oEncFSC
Private oGetFSD
Private aTela[0][0]
Private aGets[0] 
Private nOpcX 	:= nOpc
Private aFS4Old := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Variaveis de Memoria da Enchoice                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ! lG009Auto

	If nOpc != 6 // Nใo ้ c๓pia

		RegToMemory("FSC",.T.,,.T.)
		
	EndIf

Else

	If Empty( M->FSC_CODIGO )

		M->FSC_CODIGO := GetSXENum("FSC","FSC_CODIGO")

	EndIf
	
EndIf
               
if nOpc ==  6 //S๓ para uso da op็ใo de copia

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Campos que serใo eliminados da c๓pia        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCpoVar  := { "FSC_CODIGO", "FSC_CONTAT", "FSC_NOMCON", "FSC_DESCRI", "FSC_STATUS", ;
	              "FSC_DTULFT", "FSC_DTVIG",  "FSC_JUNCAO", "FSC_DESJUN", "FSC_TRANSF" }
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Rotina para geracao de variaveis de memoria.       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GAVMemory(cAlias, aCpoVar, "MV_GAVA009")
	
	INCLUI := .T.
	ALTERA := .F.
	
	nOpc := 3
	
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Adiciona botใo para visualizacao de controle de etapas       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Adiciona botใo para visualizacao de controle de etapas       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(&("M->FSC_CODETA")) != "U"

	aAdd(aButtons, { 'relacionamento_direita', { || GavEtapas("2",M->FSC_CODIGO,nOpc,;
							STR0088,"M->FSC_CODETA",; // "Etapas do Contrato"
							If(ValType(&("M->FSC_DSCETA")) != "U","M->FSC_DSCETA",Nil)) },;
							STR0089,STR0090 } ) // "Controle de Etapas"###"Etapas"

EndIf

//Monta acols e aheader
FillGetDados( nOpc, 'FSD', 4, xFilial('FSD')+FSC->FSC_CODIGO, ;
					{ || FSD->FSD_FILIAL + FSD->FSD_CONTRA }, Nil, {'FSD_CONTRA','FSD_CODIGO'},;
					Nil,Nil,Nil,Nil,.T. )
					
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia para processamento dos Gets          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nOpcA:=0
dbSelectArea("FSC")

If ! lG009Auto
	DEFINE MSDIALOG oDlgFSC TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
		
	oEncFSC := Msmget():New( "FSC" , nReg, nOpc,,,,,,,,,, oDlgFSC )
	
	oFolder := TFolder():New(,,{STR0019},{"HEADER"},oDlgFSC,,,, .T., .F.,1,316,)
	
	oGetFSD := MsGetDados():New( 1, 1, 1, 316, nOpc, "GVA009LOk","GVA009TOk",, .T.,,,, 9999,,"gva009SDEL( oGetFSD )",,"gva009LDEL( oGetFSD )",oFolder:aDialogs[1])
	
	AlignObject( oDlgFSC, { oEncFSC:oBox, oFolder }, 1, 1, {1,190} )
	AlignObject( oFolder:aDialogs[1], { oGetFSD:oBrowse }, 1, 1, {100} )
	
	ACTIVATE MSDIALOG oDlgFSC ON INIT EnchoiceBar( oDlgFSC, { || nOpcA := 1, If(Obrigatorio(aGets,aTela) .And. GVA009Tok(),(nOpcA := GavCondFin(nReg,nOpc,oDlgFSC,@aCposFS4,@aHeadFS4),If(nOpcA == 1,oDlgFSC:End(),"")), nOpcA := 0 ) },	;
															{ || oDlgFSC:End() }, ;
															AlignObject( oDlgFSC, { oEncFSC:oBox, oGetFSD:oBrowse }, 1, 1, {1,190} ), aButtons )
Else 

	nOpcA := 1

EndIf

If nOpcA == 1    

   	 Begin Transaction
                            
		If ! lG009Auto

			GVA009Grv(nOpc,aRecnos)

		Else

			AxIncluiAuto(cAlias,,,3,RecNo())
			
			FSC->(RecLock("FSC",.F.))
			FSC->FSC_DTVERS := FSC->FSC_DTVIG
			FSC->(MsUnlock())
			     
			FS4->( dbSetOrder(1) )
			If ! FS4->( dbSeek( xFilial("FS4") + FSC->FSC_CODIGO + FSC->FSC_SEQ ) )
				FS4->( RecLock( "FS4", .T. ) )
				FS4->FS4_FILIAL := xFilial("FS4")
				FS4->FS4_CONTRA := FSC->FSC_CODIGO
				FS4->FS4_CONDFI := FSC->FSC_CONDFI
				FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
				FS4->( MsUnlock() )
			EndIf

		EndIf

		While (GetSx8Len() > nSaveSx8 )
			ConfirmSX8()               
		EndDo	
			
	 End Transaction  
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o Ponto de Entrada                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   	If Existblock("GVA009GRV")
    	ExecBlock("GVA009GRV",.F.,.F.)
   	EndIf

Else

	While (GetSx8Len() > nSaveSx8 )
		RollBackSX8()
	EndDo

	GavEtapas("2",M->FSC_CODIGO,5) // Chama a fun็ใo de etapas com op็ใo de exclusใo

EndIf

MsUnLockAll()

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVA009DEL บAutor  ณSergio Kominami     บ Data ณ  10/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exclusao  no Cadastro de Contratos e Historicos            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVA009DEL                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GVA009Del(cAlias,nReg,nOpc)

Local aRecnos 	:= {}
Local nOpcA     := 0
Local nSaveSx8  := GetSx8Len()
Local oDlgFSC
Local aCposFS4  := {}
Local aHeadFS4  := {}                        
Local aButtons  := {{ 'relatorio', { ||  GavCondFin(nReg,nOpc,oDlgFSC,@aCposFS4,@aHeadFS4) }, STR0014 }}//"Visualiza Condi็๕es Financeiras"
Local aVldExc   := {}
Local lRet      := .T.
Local oFolder   

Private aHeader := {}
Private aCols 	:= {}
Private oEncFSC
Private oGetFSD
Private aTela[0][0]
Private aGets[0]
Private nOpcX 	:= nOpc
Private aFS4Old := {}

If !Empty( FSC->FSC_SEQ )
	If ! lG009Auto
		MsgStop(STR0067,STR0026)//"Foi gerado uma nova versใo para este contrato, favor utiliza-lo."
	EndIf
	Return Nil
EndIf                 

AAdd(aVldExc,{"FS1", 1  , xFilial("FS1")+FSC->FSC_CODIGO}) 
AAdd(aVldExc,{"FS2", 1  , xFilial("FS2")+FSC->FSC_CODIGO}) 
AAdd(aVldExc,{"FT3", 1  , xFilial("FT3")+FSC->FSC_CODIGO}) 
AAdd(aVldExc,{"FSB", 3  , xFilial("FSB")+FSC->FSC_CODIGO}) 
AAdd(aVldExc,{"FST", 1  , xFilial("FST")+FSC->FSC_CODIGO}) 
AAdd(aVldExc,{"FT5", 2  , xFilial("FT5")+FSC->FSC_CODIGO})
AAdd(aVldExc,{"FS5", 2  , xFilial("FS5")+FSC->FSC_CODIGO})

lRet := GavPesqChav(aVldExc,lG009Auto)
If lRet
	Return(Nil)               
EndIf                        
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Variaveis de Memoria da Enchoice                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ! lG009Auto
	RegToMemory("FSC")
EndIf 

// Montagel acols e aheader
FillGetDados( nOpc, 'FSD', 4, xFilial('FSD')+FSC->FSC_CODIGO, ;
					{ || FSD->FSD_FILIAL + FSD->FSD_CONTRA }, Nil, { 'FSD_CONTRA', 'FSD_CODIGO' } )
					
If !Empty(aCols[1][1]) // Cria arecnos se houver dados

	aEval(aCols, { | _aCol | aAdd(aRecnos,_aCol[Len(_aCol)-1]) } )

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia para processamento dos Gets          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nOpcA:=0

If ! lG009Auto
	dbSelectArea("FSC")
	
	DEFINE MSDIALOG oDlgFSC TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
		
	oEncFSC := Msmget():New( "FSC" , nReg, nOpc,,,,,,,,,, oDlgFSC )
	
	oFolder := TFolder():New(,,{STR0009},{"HEADER"},oDlgFSC,,,, .T., .F.,1,316,)
	
	oGetFSD := MsGetDados():New( 1, 1, 1, 316, nOpc, "GVA009LOk","GVA009TOk",, .T.,,,, 9999,,"gva009SDEL( oGetFSD )",,"gva009LDEL( oGetFSD )",oFolder:aDialogs[1])
	
	AlignObject( oDlgFSC, { oEncFSC:oBox, oFolder }, 1, 1, {1,190} )
	AlignObject( oFolder:aDialogs[1], { oGetFSD:oBrowse }, 1, 1, {100} )
	
	ACTIVATE MSDIALOG oDlgFSC ON INIT EnchoiceBar( oDlgFSC, { || nOpcA := 1, If(GVA009Tok(),oDlgFSC:End(), nOpcA := 0 ) },	;
						   									{ || oDlgFSC:End() },;
															AlignObject( oDlgFSC, { oEncFSC:oBox, oGetFSD:oBrowse }, 1, 1, {1,190} ), aButtons )
Else

	nOpcA := 1

EndIf

If nOpcA == 1
                  
	Begin Transaction
                            
		If ! lG009Auto
			GavEtapas("2",FSC->FSC_CODIGO,nOpc)
			GVA009Grv(nOpc,aRecnos)
			GavCondFin(nReg,nOpc,oDlgFSC,@aCposFS4,@aHeadFS4,.F.) 
		Else                  
		
			//Exclusao dos dados via rotina automatica.
			dbSelectArea("FS4")
			dbSetOrder(1)
			If dbSeek( xFilial("FS4") + FSC->FSC_CODIGO + FSC->FSC_SEQ )
				Do While !Eof() .And. xFilial("FS4") + FSC->FSC_CODIGO + FSC->FSC_SEQ == FS4_FILIAL + FS4_CONTRA + FS4_SEQ 
					RecLock("FS4", .F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
			EndIf
			
			dbSelectArea("FSD")
			dbSetOrder(4)
			If dbSeek( xFilial("FSD") + FSC->FSC_CODIGO )
				Do While !Eof() .And. xFilial("FSD") + FSC->FSC_CODIGO == FSD_FILIAL + FSD_CONTRA
					RecLock("FSD", .F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
			EndIf
			
			dbSelectArea("FSC")
			RecLock("FSC", .F.)
			dbDelete()
			MsUnlock()
		EndIf
		
		While (GetSx8Len() > nSaveSx8 )
			ConfirmSX8()               
		EndDo	
			
	End Transaction
    
   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
   //ณ Verifica o Ponto de Entrada                                  ณ
   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   If Existblock("GVA009DEL")
   		ExecBlock("GVA009DEL",.F.,.F.)
   EndIf

Else

	While (GetSx8Len() > nSaveSx8 )
		RollBackSX8()
	EndDo

EndIf

MsUnLockAll()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009Ass บAutor  ณFernando Salvatori  บ Data ณ 01/04/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTraz todos os assuntos do contrato.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVA009Ass()
Local aButtons  := {}
Local oDlg
Local oListBox
Local aArea     := GetArea()
Local cIndTmp   := GetNextAlias()
Local nIndex    := 0
Local lRet      := .T.
Local oVerde    := LoadBitmap( GetResources(),"BR_VERDE" )
Local oBranco   := LoadBitmap( GetResources(),"BR_BRANCO" )
Local oAmarelo  := LoadBitmap( GetResources(),"BR_AMARELO" )
Local oVermelho := LoadBitmap( GetResources(),"BR_VERMELHO" )
Local oCinza    := LoadBitmap( GetResources(),"BR_CINZA" )
Local oPreto    := LoadBitmap( GetResources(),"BR_PRETO" )
                                                                                              
aButtons  := {{ 'RELATORIO', { || (FSB->( AxVisual("FSB",Recno(),2) )) }, STR0059,STR0060 },;//"Visualiza Assunto"//"Detalhe"
			  { 'BR_BRANCO', { || GVA008LEG() }, STR0061, STR0062 }}//"Visualiza Condi็๕es do Assunto"//"Legenda"

dbSelectArea("FSB")
dbSetOrder(3)
If !dbSeek( xFilial("FSB") + FSC->FSC_CODIGO )
	MsgStop(STR0057, STR0026)//"Nใo existe assuntos cadastrados para este contrato"//"Aten็ใo"
	lRet := .F.
EndIf

If lRet
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Objeto ListBox aberto diretamente a base de dados FSB                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	@ 1, 2 LISTBOX oListBox FIELDS	GVA009Leg2(oVerde,oBranco,oAmarelo,oVermelho,oCinza,oPreto), ;
									FSB->FSB_CODIGO, ;
									FSB->FSB_DESCRI, ;
									FSB->FSB_CODCLI, ;
									FSB->FSB_LOJA, ;
									Posicione("SA1",1,xFilial("SA1")+FSB->FSB_CODCLI+FSB->FSB_LOJA,"SA1->A1_NOME"), ;
									FSB->FSB_CONTAT, ;
									Posicione("SU5",1,xFilial("SU5")+FSB->FSB_CONTAT,"SU5->U5_CONTAT"),;
									FSB->FSB_TMKRES, ;
									Posicione("FSA",1,xFilial("FSA")+FSB->FSB_TMKRES,"FSA->FSA_APELID") ;
							HEADER	"", ;
									RetTitle("FSB_CODIGO"), ;
									RetTitle("FSB_DESCRI"), ;
									RetTitle("FSB_CODCLI"), ;
									RetTitle("FSB_LOJA"), ;
									RetTitle("A1_NOME"), ;
									RetTitle("FSB_CONTAT"), ;
									RetTitle("U5_CONTAT"), ;
									RetTitle("FSB_TMKRES"), ;
									RetTitle("FSA_APELID") ;
							ALIAS	"FSB" ;
							ON DBLCLICK (FSB->( AxVisual("FSB",Recno(),2) )) ;
							SELECT FSB->FSB_FILIAL + FSB->FSB_CONTRA FOR xFilial("FSB") + FSC->FSC_CODIGO   ;
							SIZE	3,4 OF oDlg PIXEL						
	
	ACTIVATE MSDIALOG oDlg ON INIT (oListBox:Refresh(), EnchoiceBar( oDlg, { || oDlg:End() },{ || oDlg:End() },AlignObject( oDlg, { oListBox }, 1, 1, {100} ),aButtons))//FSB->(dbGotop()),oListBox:Refresh(),
EndIf

RestArea(aArea)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009Leg2บAutor  ณFernando Salvatori  บ Data ณ 01/04/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Legenda dos assuntos.                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GVA009Leg2(oVerde,oBranco,oAmarelo,oVermelho,oCinza,oPreto)
Local oObj

If FSB_STATUS == '1'
	oObj := oVerde
ElseIf FSB_STATUS == '2'
	oObj := oBranco
ElseIf FSB_STATUS == '3'
	oObj := oAmarelo
ElseIf FSB_STATUS == '4'
	oObj := oVermelho
ElseIf FSB_STATUS == '5'
	oObj := oCinza
ElseIf FSB_STATUS == '6'
	oObj := oPreto
EndIf

Return oObj

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVA009VVigบAutor  ณAlexandre B. Silva  บ Data ณ  08/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao do campo de vig๊ncia final do contrato           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVA009TOK                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                      
Function GVA009VVig

Local lRet		:= .T.
Local cMensagem	:= ""

FSL->(DbOrderNickName("FSL_DTCONT"))
FSI->(DbOrderNickName("FSI_DTCONT"))
FSR->(DbOrderNickName("FSR_DTCONT"))

If !Empty(M->FSC_VIGFIN)

	FSL->(DbSeek(xFilial("FSL")+DtoS(M->FSC_VIGFIN)+M->FSC_CODIGO,.T.))
	
	If !FSL->(Eof()) .And. FSL->FSL_CONTRA == M->FSC_CODIGO
	
		cMensagem	:= STR0031 // "Existem apontamentos de horas posteriores เ Data de Vig๊ncia Final informada."
		
	Else
	
		FSI->(DbSeek(xFilial("FSI")+DtoS(M->FSC_VIGFIN)+M->FSC_CODIGO,.T.))
	
		If !FSI->(Eof()) .And. FSI->FSI_CONTRA == M->FSC_CODIGO
		
			cMensagem	:= STR0032 // "Existem apontamentos de despesas posteriores เ Data de Vig๊ncia Final informada."
			
		Else
	
			FSR->(DbSeek(xFilial("FSR")+DtoS(M->FSC_VIGFIN)+M->FSC_CODIGO,.T.))
		
			If !FSR->(Eof()) .And. FSR->FSR_CONTRA == M->FSC_CODIGO
			
				cMensagem	:= STR0033 // "Existem apontamentos de eventos posteriores เ Data de Vig๊ncia Final informada."
	
			EndIf
			
		EndIf
		
	EndIf

EndIf

If !Empty(cMensagem)

	MsgStop(cMensagem)
	lRet	:= .F.
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVA009TOK บAutor  ณSergio Kominami     บ Data ณ  10/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao dos campos de Historicos de Contratos            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVA009TOK                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GVA009TOk

Local aArea	   	:= GetArea()
Local aAreaFSC 	:= FSC->(GetArea())
Local lRetorno 	:= .T.
Local nCntFor  	:= 0
Local nMaxFor  	:= 0
Local nQtdDel  	:= 0
Local nUsado   	:= 0
Local nPosTit  	:= aScan(aHeader,{|x| AllTrim(x[2]) == "FSD_TITULO" })
Local nPosDat  	:= aScan(aHeader,{|x| AllTrim(x[2]) == "FSD_DATA"   })
Local nPosObs  	:= aScan(aHeader,{|x| AllTrim(x[2]) == "FSD_OBSERV"  })
Local cCondFI  	:= GetMV("MV_GAVVDCO",,"")
Local cQuery 	:= ""

Local lGVA009Ok	:= ExistBlock("GVA009Ok") // Verifica ponto de entrada de valida็ใo
Local lRetPE	:= .T. // Variแvel auxiliar para verifica็ใo do retorno do P.E.

If M->FSC_STATUS == "4" .and. M->FSC_STATUS != FSC->FSC_STATUS // Alterou status para encerrado

	// Montagem da query para verificar total de assuntos nใo encerrados do contrato
	cQuery := "Select Count(*) TOTAL "
	cQuery += "  From " + RetSqlName("FSB") + " FSB "
	cQuery += " Where FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
	cQuery += "   and FSB.FSB_CONTRA = '" + M->FSC_CODIGO + "' "
	cQuery += "   and FSB.FSB_STATUS NOT IN ('5','6') "
	cQuery += "   and FSB.D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery(cQuery)
	
	If Select('FSBTMP') > 0
	
		FSBTMP->(DbCloseArea)
		
	EndIf
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FSBTMP', .F., .T.)
	
	TcSetField("FSBTMP","TOTAL","N",12,0)
	
	lRetorno := FSBTMP->TOTAL == 0
	
	FSBTMP->(DbCloseArea())
	
	If !lRetorno
	
		MsgStop(STR0080) // "Nใo ้ possํvel encerrar o contrato, pois existem assuntos nใo encerraodos associados a ele."
		
	EndIf
	
EndIf

If lRetorno

	lRetorno := GVA009VVig()
	
	nMaxFor := Len(aCols)
	nUsado  := Len(aHeader)+1
	
EndIf

If lRetorno .And. !Empty(cCondFI) .And. (M->FSC_CONDFI$cCondFI)
	For nCntFor := 1 To nMaxFor
		If !aCols[nCntFor,Len(aHeader)+1]
			If Empty(aCols[nCntFor,nPosTit])
				Help("",1,"GETOBG",,"Campo: "+aHeader[nPosTit][1],2)
				lRetorno := .F.               
				Exit
			EndIf		
			If Empty(aCols[nCntFor,nPosDat])
				Help("",1,"GETOBG",,STR0103+aHeader[nPosDat][1],2) //"Campo: "
				lRetorno := .F.
				Exit
			EndIf		
			If Empty(aCols[nCntFor,nPosObs])
				Help("",1,"GETOBG",,STR0103+aHeader[nPosObs][1],2)// "Campo: "
				lRetorno := .F.
				Exit			
			EndIf		
		EndIf
	Next nCntFor
EndIf	

If lRetorno .And. !Empty(aCols[1,nPosObs]) .And. !aTail(aCols[1])	// Este If eh necessario nesse caso em que pode existir contrato sem historico 
	For nCntFor := 1 To nMaxFor
		If ( !aCols[nCntFor][nUsado] )
			If Empty(aCols[nCntFor,nPosTit])
				Help("",1,"GETOBG",,STR0103+aHeader[nPosTit][1],2) // "Campo: "
				lRetorno := .F.
			EndIf		
			If Empty(aCols[nCntFor,nPosDat])
				Help("",1,"GETOBG",,STR0103+aHeader[nPosDat][1],2) // "Campo: "
				lRetorno := .F.
			EndIf		
			If Empty(aCols[nCntFor,nPosObs])
				Help("",1,"GETOBG",,STR0103+aHeader[nPosObs][1],2) // "Campo: "
				lRetorno := .F.
			EndIf		
			If ( lRetorno .And. aCols[nCntFor][nPosTit] == M->FSC_CODIGO .And.;
				!Empty(M->FSC_CODIGO) )
				Help(" ",1,"GVA009CP01")
				lRetorno := .F.
			EndIf
			dbSelectArea("FSC")
			dbSetOrder(1)
			dbSeek(xFilial()+aCols[nCntFor][nPosTit])
			If ( lRetorno .And. Found() )
				Help(" ",1,"GVA009CP02")
				lRetorno := .F.
			EndIf
		Else
			nQtdDel++
		Endif
	Next nCntFor

	If ( nQtdDel >= nMaxFor)
		Help("",1,"GETOBG")
		lRetorno := .F.
	EndIf
EndIf		

If lRetorno .and. lGVA009Ok

	lRetPE := ExecBlock("GVA009OK",.F.,.F.)
	
	If ValType(lRetPE) == "L"
	
		lRetorno := lRetPE
		
	EndIf
	
EndIf

RestArea(aAreaFSC)
RestArea(aArea)

Return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVA009LOK บAutor  ณSergio Kominami     บ Data ณ  10/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao da GetDados                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVA009LOK                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GVA009LOk()

Local lRetorno := .T.

Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGva009PApt ณ Autor ณ Alexandre B. Silva    ณ Data ณ05/11/04  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณValida็ใo do codigo de cliente no contrato                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณGva009PApt()                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVA009                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gva009PApt()

Local lRet	:= .T.
Local aArea	:= BMKArea("FSL,FSI,FSR")

If Altera  

	FSB->(DbOrderNickName("FSB_CONTRA"))	
	If FSB->(dbSeek(xFilial("FSB")+FSC->FSC_CODIGO)) 
		lRet := .F.
	EndIf

	FSL->(DbOrderNickName("FSL_CONTRA"))	
	If FSL->(dbSeek(xFilial("FSL")+FSC->FSC_CODIGO)) 
		lRet := .F.
	EndIf	

	FSI->(dbSetOrder(4))
	If FSI->(dbSeek(xFilial("FSI")+FSC->FSC_CODIGO)) 
		lRet := .F.
	EndIf

	FSR->(dbSetOrder(4))
	If FSR->(dbSeek(xFilial("FSR")+FSC->FSC_CODIGO)) 
		lRet := .F.
	EndIf

	If !lRet	

		Help(" ",1,"EXISTCHAV","JA_APONT",STR0037, 1, 0)//"Nใo ้ permitido alterar o cliente, pois o contrato jแ possui apontamentos."

	EndIf               
	
EndIf

BMKArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVA009GRV บAutor  ณSergio Kominami     บ Data ณ  10/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gravacao dos dados de Historicos de Contratos (FSD)        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVA009GRV                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GVA009Grv(nOpc,aRecnos)

Local nSeq 		:= 1		//Numero sequenciais
Local bBloco				//Bloco de codigo para execucao
Local cCpos		:= ""		//Campos do sistema
Local aCpos     := {}      //Campos 
Local nLoop     := 0       //Contador
Local nLoop2    := 0       //Contador
Local cNewSeq   := ""
Local lAlter    := .F.     //Var que controla a geracao de versao
Local aFSCOld   := {}

Default aRecnos := {}

//Verifica se hแ controle de versใo de Contratos
If GetMV( "MV_GVA009A",,.F.) .And. nOpc == 4 .And. FSC->FSC_DTVERS != dDataBase

	//Carrega os campos do usuแrio que causarใo a cria็ใo de uma versใo
	cCpos := GetMV("MV_GVA009B",,"")
	
	If !Empty(cCpos)
		//Transforma a string do parametro em array
		aCpos := GavStr2Arr(cCpos, ",")
	EndIf
	
	//Acrescenta ao array os valores dos campos da tabela de Timekeepers
	For nLoop := 1 to FCount()
		AAdd( aFSCOld, FieldGet( nLoop ) )
	Next nLoop

	bBloco := {|| ;
					FSD->FSD_CONTRA 	:= M->FSC_CODIGO ,;
					FSD->FSD_CODIGO 	:= StrZero(nSeq++,4),;
					FSD->FSD_USURES 	:= SubStr(cUsuario,7,15);
				}


	GavGrvEnc( "FSC", nOpc )
	GavGaCols(aCols, aHeader, aRecnos, "FSD", bBloco, Nil, nOpc)
	
	dbSelectArea("FSC")
	
	//Verifica se houveram altera็๕es no conte๚do dos campos 
	For nLoop := 1 to len( aCpos )
		If FieldGet( FieldPos( aCpos[ nLoop ] ) ) != aFSCOld[ FieldPos( aCpos[ nLoop ] ) ]
			lAlter := .T.
			Exit
		EndIf
	Next nLoop          
		
	//Caso a condi็ใo acima seja satisfeita, cria uma versใo do Timekeeper
	If lAlter
		If FSC->FSC_VIGFIN < dDataBase .And. !Empty( FSC->FSC_VIGFIN )
			MsgStop(STR0069)//"Nใo serแ possivel gerar uma nova versใo deste contrato, pois sua vigencia expirou."
		Else
		
			//Gravo a data da nova versao para este contrato
			FSC->( RecLock("FSC",.F.) )
			FSC->FSC_DTVERS := dDataBase
			FSC->( MsUnlock() )
			
			dbSelectArea("FSC")
			dbSetOrder(1)
			dbSeek( xFilial("FSC") + M->FSC_CODIGO + Replicate( "0", TamSx3("FSC_SEQ")[1] ), .T.)
			
			If ! FSC->( eof() ) .And. M->FSC_CODIGO == FSC->FSC_CODIGO
				If empty( FSC->FSC_SEQ )                                              
					//Nใo existe uma versใo do Contrato.
					cNewSeq := replicate( "9", TamSx3("FSC_SEQ")[1] )
				Else
			 		//Recupera a ๚ltima versใo do Contrato 
					cNewSeq := strZero( val( FSC->FSC_SEQ ) - 1, TamSx3("FSC_SEQ")[1]	)
				EndIf
			Else
				//Nใo existe uma versใo do Contrato
				cNewSeq := replicate( "9", TamSx3("FSC_SEQ")[1] )
			EndIf
			
			//Modifica a sequencia
			RecLock("FSC", .T.)
			aEval( aFSCOld, { |x,y| FieldPut( y, x ) } )
			FSC_SEQ     := cNewSeq
			FSC_VIGFIN  := dDataBase
			
			MsUnlock()
			          
			//Grava condicoes financeiras
			dbSelectArea("FS4")
			For nLoop := 1 to Len( aFS4Old )
				RecLock("FS4",.T.)
				For nLoop2 := 1 to Len( aFS4Old[nLoop] )
					FieldPut(nLoop2,aFS4Old[nLoop,nLoop2])
				Next nLoop2
				
				FS4->FS4_SEQ := cNewSeq
				
				MsUnlock()
			Next nLoop
		EndIf		
	EndIf	
Else
   	bBloco := {|| ;
				FSD->FSD_CONTRA := M->FSC_CODIGO ,;
				FSD->FSD_CODIGO := StrZero(nSeq++,4),;
				FSD->FSD_USURES := SubStr(cUsuario,7,15);
			}


	GavGrvEnc( "FSC", nOpc )
	
	//Ajustes diversos
	FSC->( RecLock("FSC",.F.) )
	FSC->FSC_DTVERS := FSC->FSC_DTVIG
	FSC->( MsUnlock() )

	GavGaCols(aCols, aHeader, aRecnos, "FSD", bBloco, Nil, nOpc)

EndIf
    
Return NIL              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGVA009SDELณ Autor ณ Ricardo Camargo       ณ Data ณ 18/10/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณDele็ใo de vแrias linhas do acols de uma s๓ vez             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณGVA009SDEL(oObjGet) - Objeto da da Getdados                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function gva009SDEL( oObjGet )

Local lRet := .T.

aeval( aCols, { |x| x[ len(aHeader) + 1 ] := .T. } )
oObjGet:ForceRefresh()

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGVA009LDELณ Autor ณ Ricardo Camargo       ณ Data ณ18/10/04  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณValida็ใo da dele็ใo da linha do acosl                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณGVA009LDEL(oObjGet) - Objeto da da Getdados                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function gva009LDEL( oObjGet )

Local lRet := .T.

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGavCondFinณ Autor ณ Fernando Salvatori    ณ Data ณ 14/03/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณAbre Tela para Manutencao das informacoes financeiras do    ณฑฑ
ฑฑณ          ณcontrato.                                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณGavCondFin(ExpN1, ExpN2, ExpO3, ExpA4, ExpA5)               ณฑฑ
ฑฑณ          ณExpN1 => Numero do registro que esta sendo incluido ou      ณฑฑ
ฑฑณ          ณ         alterado no arquivo FSC;                           ณฑฑ
ฑฑณ          ณExpN2 => Opcao selecionada pelo usuario (Ex. Inclusao);     ณฑฑ
ฑฑณ          ณExpO3 => Nome da 'dialog' pai;                              ณฑฑ
ฑฑณ          ณExpA4 => Array que ira armazenar os dados que serao         ณฑฑ
ฑฑณ          ณ         gravados no arquivo FS4;                           ณฑฑ
ฑฑณ          ณExpA5 => Array que ira armazenar a copia do aHeader gerado  ณฑฑ
ฑฑณ          ณ         sobre o arquivo FS4.                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVA009                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavCondFin(nReg, nOpc, oDlgPai, aCposFS4, aHeadFS4, lExibeDlg, lPreFat)

Local nRet        := 0     	    //Opcao a ser retornada
Local aArea       := GetArea() //Guarda Area do sistema
Local nLoop       := 0         //Contador
Local cSeekWhile  := ""        //Loop do sistema

Local lGVA009CF		:= ExistBlock("GVA009CF") // Verifica ponto de entrada de valida็ใo
Local lRetPE		:= .T. // Variแvel auxiliar para verifica็ใo do retorno do P.E.

Default lExibeDlg 	:= .T.  	   //Exibe Dialog principal
Default lPreFat		:= .F. // Nao esta em pre-fatura

If lPreFat .or. (nOpc == 4 .and. M->FSC_STATUS == "4") // Nใo mostra condi็ใo financeira para altera็ใo se o contrato for encerrado

	nRet := 1
	
Else

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCondicoes Financeiras:              ณ
	//ณ                                    ณ
	//ณ01 - Apontamentos Reais             ณ
	//ณ02 - Maximo de Horas ou Valor       ณ
	//ณ03 - Limite de Horas ou Valor       ณ
	//ณ04 - Nao Faturado                   ณ
	//ณ05 - Fechado por Valor              ณ
	//ณ06 - Valor Fixo por Periodo         ณ
	//ณ07 - Tabela Estatica de Horas/Valor ณ
	//ณ08 - Tabela Progr. de Horas/Valor   ณ
	//ณ09 - Tabela Estatica de Assuntos    ณ
	//ณ10 - Tabela Progressiva de Assuntos ณ
	//ณ11 - Exito na Conclusao             ณ
	//ณ12 - Por Ato Ocorrido               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ OBS: As condicoes 01/04/11/12 nao precisam de interface.     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	//Retiro os valores caso tenha controle de versใo
	If GetNewPar( "MV_GVA009A",.F.)
		dbSelectArea("FS4")
		dbSetOrder(1)
		If dbSeek( cSeekWhile := xFilial("FS4") + M->FSC_CODIGO + Space(TamSX3("FS4_SEQ")[1])  )
			Do While !Eof() .And. cSeekWhile == FS4_FILIAL + FS4_CONTRA
				AAdd(aFS4Old,Array(fCount()))
				For nLoop := 1 to fCount()
					aFS4Old[Len(aFS4Old),nLoop] := FieldGet(nLoop)
				Next nLoop
				dbSkip()
			EndDo
		EndIf
	EndIf
	
	Do Case
		Case M->FSC_CONDFI == "01"
			nRet := GavFin01(nOpc)
		Case M->FSC_CONDFI == "02"
			nRet := GavFin02(nOpc)
		Case M->FSC_CONDFI == "03"
			nRet := GavFin03(nOpc)
		Case M->FSC_CONDFI == "04"
			nRet := GavFin04(nOpc)		
		Case M->FSC_CONDFI == "05"
			nRet := GavFin05(nOpc)
		Case M->FSC_CONDFI == "06"
			nRet := GavFin06(nOpc)
		Case M->FSC_CONDFI == "07"
			nRet := GavFin07(nOpc)
		Case M->FSC_CONDFI == "08"
			nRet := GavFin08(nOpc)
		Case M->FSC_CONDFI == "09"
			nRet := GavFin09(nOpc)
		Case M->FSC_CONDFI == "10"
			nRet := GavFin10(nOpc)
		Case M->FSC_CONDFI == "11"
			nRet := GavFin11(nOpc)
		Case M->FSC_CONDFI == "12"
			nRet := GavFin12(nOpc)
	EndCase
	
EndIf

If (nOpc==3 .or. nOpc==4) .and. nRet==1 .and. lGVA009CF

	lRetPE := ExecBlock("GVA009CF",.F.,.F.)
	
	If ValType(lRetPE) == "L"
	
		 nRet := If(lRetPE,1,0)
		
	EndIf
	
EndIf
	
RestArea( aArea )

Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin01  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 01          บฑฑ
ฑฑบ          ณ                Apontamentos Reais                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin01(nOpc)
Local nRet       := 1        //Retorno da Funcao
Local cSeekWhile := ""       //Condicao para Loop
         
if nOpc != 2

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifico se existe registros dentro da tabela para este contrato, caso   ณ
	//ณexista, apaga os registros para insercao de um novo registro.            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(1)
	If dbSeek( cSeekWhile := xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
		Do While !Eof() .And. cSeekWhile == FS4_FILIAL + FS4_CONTRA + FS4_SEQ
			RecLock( "FS4", .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo
	EndIf
			
	If nOpc != 5
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualizo o arquivo FS4 com novos dados de contrato.                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "FS4", .T. )
		FS4->FS4_FILIAL := xFilial("FS4")
		FS4->FS4_CONTRA := M->FSC_CODIGO
		FS4->FS4_CONDFI := M->FSC_CONDFI
		FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
		FS4->FS4_APONTA := "2"
		MsUnlock()
	EndIf

endif

Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin02  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 02          บฑฑ
ฑฑบ          ณ              Maximo de horas ou Valor                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin02(nOpc)

Local nRet      := 0						//Retorno de Opcao
Local oDlgFS4, oPan1, oPan2,oFont,oValLim,oValFat,oTipFat,oValSaldo  	//Variaveis Objeto
Local oFlagFat, oGrpFat, nFlagFat := 1		//Variaveis de multipla escolha para Faturamento
Local nOpca     := If( nOpc==5 ,1,0)		//Validacao de confirmacao da tela
Local cTitulo   := ""                      	//Titulo do dialogo principal
Local nTpLim    := 1						//Tipo de Limite
Local nFlagLim  := 1             			//Flag Limite
Local nValLim	:= 0.00						//Valor Limite
Local nValFat	:= 0.00						// Valor jแ faturado
Local nValSaldo	:= 0.00				// Saldo do contrato
Local cTipFat	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe caso exista os valores digitados neste contrato, carrego para         ณ
//ณajuste em tela.                                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("FS4")
dbSetOrder(3)
If nOpc != 3 .And. dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + "02" )
	nTpLim   := Val(FS4->FS4_TPFAIX)
	nFlagLim := Val(FS4->FS4_FLGLIM)
	nValLim  := FS4->FS4_LIMITE
	nValFat	 := If(nTpLim==1,FS4->FS4_VLRFAT,FS4->FS4_HORFAT)
	nValSaldo := nValLim - nValFat
	If Empty(FS4->FS4_FATMAX)
		nFlagFat := 1
	Else
		nFlagFat := Val(FS4->FS4_FATMAX)
	EndIf
EndIf
                    
cTipFat	:= If(nTpLim==1,STR0095,STR0096)//"Valor Faturado"//"Horas Faturadas"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTela para atualizacao dos dados.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc != 5
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	DEFINE FONT oFont NAME "Courier New" SIZE 20,0 BOLD
	DEFINE MSDIALOG oDlgFS4 STYLE TITLE cTitulo FROM 100, 50 TO 235, 590 of oMainWnd PIXEL
	
	oPan1 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	oPan2 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 05,05 SAY STR0015 + M->FSC_CODIGO SIZE 300,10 Of oPan1 PIXEL FONT oFont//"Contrato: "
	
	@ 05,10 SAY STR0016 SIZE 40,10 Of oPan2 PIXEL//"Quantificador"
	@ 10,10 TO 35,60 OF oPan2 PIXEL
	@ 15,20 Radio oTpLin Var nTpLim PROMPT STR0017, STR0018  3D WHEN INCLUI .OR. ALTERA Size 35,10 Of oPan2 PIXEL//"Valor"//"Horas"
	
	oTpLin:bChange := { || cTipFat	:= If(nTpLim==1,STR0095,STR0096), oTipFat:Refresh() } //"Valor Faturado"//"Horas Faturadas"

	@ 05,70 SAY STR0019 SIZE 40,10 Of oPan2 PIXEL //"Limitado Por"
	@ 10,70 TO 35,155 OF oPan2 PIXEL
	@ 15,75 Radio oFlagLim Var nFlagLim PROMPT STR0020, STR0021 3D WHEN INCLUI .OR. ALTERA Size 70,10 Of oPan2 PIXEL//"Por Perํodo"//"Vig๊ncia do Contrato"

	oFlagLim:bChange := {|| GVA009Habi(oDlgFS4,nFlagLim),If(nFlagLim==1,;
																			(nValFat := 0,nValSaldo := 0),Nil),;
									oValFat:Refresh(),oValSaldo:Refresh() }
	
	@ 40,70 SAY STR0072 SIZE 40,10 Of oPan2 PIXEL //"Faturamento"
	@ 45,70 TO 75,155 OF oPan2 PIXEL
	@ 50,75 Radio oFlagFat Var nFlagFat PROMPT STR0020, STR0021 3D WHEN INCLUI .OR. ALTERA Size 70,10 Of oPan2 PIXEL//"Por Perํodo"//"Vig๊ncia do Contrato"

	@ 20, 160 SAY STR0022 SIZE 30,10 Of oPan2 PIXEL //"Limite"
	@ 17, 190 GET oValLim VAR nValLim picture PesqPict("FS4","FS4_LIMITE") ;
				VALID nValLim >= 0 WHEN INCLUI .OR. ALTERA SIZE 60,10 Of oPan2 PIXEL 	

	@ 45, 160 SAY oTipFat VAR cTipFat SIZE 30,20 Of oPan2 PIXEL
	@ 45, 190 GET oValFat VAR nValFat Picture PesqPict("FS4","FS4_LIMITE") VALID GVA009VFat(nValFat,nValLim,oValSaldo,@nValSaldo,nTpLim,nFlagLim) ;
					SIZE 60,10 Of oPan2 PIXEL
		
	@ 65,160 SAY "Saldo" SIZE 30,20 OF oPan2 PIXEL
	@ 65,190 GET oValSaldo VAR nValSaldo Picture PesqPict("FS4","FS4_LIMITE") WHEN .F. SIZE 60,10 OF oPan2 PIXEL

 	AlignObject( oDLGFS4 , {oPan1, oPan2},1, ,{30,50})

	ACTIVATE MSDIALOG oDlgFS4 ON INIT (EnchoiceBar( oDlgFS4, { || nOpca := 1, ;
																					If(GavFin02Ok(nValLim),oDlgFS4:End(),nOpca:=0) }, ;
																				{ || nOpcA := 0, oDlgFS4:End() }),;
													If(nFlagLim==2,GVA009Habi(oDlgFS4,nFlagLim),Nil))  CENTERED

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso seja confirmada a tela, realizo a gravacao dos dados                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca == 1 .and. nOpc != 2
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifico se existe registros dentro da tabela para este contrato, caso   ณ
	//ณexista, apaga os registros para insercao de um novo registro.            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If dbSeek( cSeekWhile := xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
		Do While !Eof() .And. cSeekWhile == FS4_FILIAL + FS4_CONTRA + FS4_SEQ
			RecLock( "FS4", .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo
	EndIf
			
	If nOpc != 5
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualizo o arquivo FS4 com novos dados de contrato.                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "FS4", .T. )
		FS4->FS4_FILIAL := xFilial("FS4")
		FS4->FS4_CONTRA := M->FSC_CODIGO
		FS4->FS4_CONDFI := M->FSC_CONDFI
		FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
		FS4->FS4_TPFAIX := Str(nTpLim  ,TamSX3("FS4_TPFAIX")[1])
		FS4->FS4_FLGLIM := Str(nFlagLim,TamSX3("FS4_FLGLIM")[1])
		FS4->FS4_LIMITE := nValLim
		FS4->FS4_VLRFAT := If(nFlagLim == 2 .and. nTpLim == 1,nValFat,0.00)
		FS4->FS4_HORFAT := If(nFlagLim == 2 .and. nTpLim == 2,nValFat,0.00)
		FS4->FS4_FATMAX := If(nFlagLim == 2,Str(nFlagFat,1)," ")
		FS4->FS4_APONTA := "2"		

		MsUnlock()
	EndIf	
	nRet := 1
EndIf

Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGva009HabiบAutor  ณFernando Salvatori  บ Data ณ 04/07/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณHabilita opcoes para faturamento                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Gva009Habi(oDlgFS4,nFlagLim,oGrpFat)
Local nPixelDlg := 80
Local lFlatMode := If(FindFunction("FLATMODE"),FlatMode(),SetMDIChild())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica o tema que esta em uso ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lFlatMode .and. nFlagLim == 1
	nPixelDlg := 120
endif

If nFlagLim == 1
	oDlgFS4:ReadClientCoors(.T.)
	oDlgFS4:Move(oDlgFS4:nTop,oDlgFS4:nLeft,oDlgFS4:nWidth,oDlgFS4:nHeight - nPixelDlg,,.T.)
Else
	oDlgFS4:ReadClientCoors(.T.)
	oDlgFS4:Move(oDlgFS4:nTop,oDlgFS4:nLeft,oDlgFS4:nWidth,oDlgFS4:nHeight + nPixelDlg,,.T.)
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin02OkบAutor  ณAlexandre B. Silva  บ Data ณ 30/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao do valor maximo de horas ou valor                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin02Ok(nValLim)

Local lRet := .T.

	if nValLim <= 0
	
		MsgStop(STR0051) // "O valor de limite tem que ser preenchido."
		lRet := .F.
		
	endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin03  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 03          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin03(nOpc)
Local nRet      := 0						//Retorno de Opcao
Local nTpLim    := 1						//Tipo de Limite
Local nFlagLim  := 1             			//Flag Limite
Local nValLim	:= 0.00						//Valor Limite
Local oDlgFS4, oPan1, oPan2,oFont,oValLim,oValFat,oTipFat  	//Variaveis Objeto
Local nOpca     := If( nOpc==5 ,1,0)		//Validacao de confirmacao da tela
Local cTitulo   := ""                      	//Titulo do dialogo principal
Local nValFat	:= 0.00						// Valor jแ faturado
Local nValSaldo := 0.00						// Saldo do Contrato
Local cTipFat	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe caso exista os valores digitados neste contrato, carrego para         ณ
//ณajuste em tela.                                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("FS4")
dbSetOrder(3)
If nOpc != 3 .And. dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + "03" )
	nTpLim   := Val(FS4->FS4_TPFAIX)
	nFlagLim := Val(FS4->FS4_FLGLIM)
	nValLim  := FS4->FS4_LIMITE
	nValFat	 := If(nTpLim==1,FS4->FS4_VLRFAT,FS4->FS4_HORFAT)
	nValSaldo := nValLim - nValFat
EndIf
                    
cTipFat	:= If(nTpLim==1,STR0095,STR0096)//"Valor Faturado"//"Horas Faturadas"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTela para atualizacao dos dados.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc != 5

	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	DEFINE FONT oFont NAME "Courier New" SIZE 20,0 BOLD
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 300, 650 of oMainWnd PIXEL
	
	oPan1 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	oPan2 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 05,05 SAY STR0015 + M->FSC_CODIGO SIZE 300,10 Of oPan1 PIXEL FONT oFont//"Contrato: "
	
	@ 05,10 SAY STR0016 SIZE 40,10 Of oPan2 PIXEL//"Quantificador"
	@ 10,10 TO 35,60 OF oPan2 PIXEL
	@ 15,20 Radio oTpLin Var nTpLim PROMPT STR0017, STR0018  3D WHEN INCLUI .OR. ALTERA Size 35,10 Of oPan2 PIXEL//"Valor"//"Horas"

	oTpLin:bChange := { || cTipFat	:= If(nTpLim==1,STR0095,STR0096), oTipFat:Refresh() } 	//"Valor Faturado"//"Horas Faturadas"

	@ 05,75 SAY STR0019 SIZE 40,10 Of oPan2 PIXEL//"Limitado Por"
	@ 10,75 TO 35,160 OF oPan2 PIXEL
	@ 15,80 Radio oFlagLim Var nFlagLim PROMPT STR0020, STR0021 3D WHEN INCLUI .OR. ALTERA Size 70,10 Of oPan2 PIXEL//"Por Perํodo"//"Vig๊ncia do Contrato"
	
	oFlagLim:bChange := { || If(nFlagLim==1,(nValFat := 0,nValSaldo := 0),Nil),oValFat:Refresh(),oValSaldo:Refresh() }

	@ 20, 170 SAY STR0022 SIZE 30,10 Of oPan2 PIXEL//"Limite"
	@ 17, 190 GET oValLim VAR nValLim picture PesqPict("FS4","FS4_LIMITE") VALID nValLim >= 0 WHEN INCLUI .OR. ALTERA SIZE 60,10 Of oPan2 PIXEL

	@ 40, 160 SAY oTipFat VAR cTipFat SIZE 30,20 Of oPan2 PIXEL
	@ 40, 190 GET oValFat VAR nValFat Picture PesqPict("FS4","FS4_LIMITE") ;
		VALID GVA009VFat(nValFat,nValLim,oValSaldo,@nValSaldo,nTpLim,nFlagLim) ;
		 SIZE 60,10 Of oPan2 PIXEL
		
	@ 60, 160 SAY "Saldo" SIZE 30,10 OF oPan2 PIXEL
	@ 60, 190 GET oValSaldo VAR nValSaldo PICTURE PesqPict("FS4","FS4_LIMITE") WHEN .F. SIZE 60,10 OF oPan2 PIXEL

	AlignObject( oDLGFS4 , {oPan1, oPan2},1, ,{30,50})

	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1, If(GavFin03Ok(nValLim,nValFat,nFlagLim),;
																										oDlgFS4:End(),nOpcA := 0) }, ;
																				{ || nOpcA := 0, oDlgFS4:End() } ) CENTERED

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso seja confirmada a tela, realizo a gravacao dos dados                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca == 1 .and. nOpc != 2
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifico se existe registros dentro da tabela para este contrato, caso   ณ
	//ณexista, apaga os registros para insercao de um novo registro.            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If dbSeek( cSeekWhile := xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
		Do While !Eof() .And. cSeekWhile == FS4_FILIAL + FS4_CONTRA + FS4_SEQ
			RecLock( "FS4", .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo
	EndIf
			
	If nOpc != 5
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualizo o arquivo FS4 com novos dados de contrato.                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "FS4", .T. )
		FS4->FS4_FILIAL := xFilial("FS4")
		FS4->FS4_CONTRA := M->FSC_CODIGO
		FS4->FS4_CONDFI := M->FSC_CONDFI
		FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
		FS4->FS4_TPFAIX := Str(nTpLim  ,TamSX3("FS4_FLGLIM")[1])
		FS4->FS4_FLGLIM := Str(nFlagLim,TamSX3("FS4_TPFAIX")[1])
		FS4->FS4_LIMITE := nValLim
		FS4->FS4_VLRFAT := If(nFlagLim == 2 .and. nTpLim == 1,nValFat,0.00)
		FS4->FS4_HORFAT := If(nFlagLim == 2 .and. nTpLim == 2,nValFat,0.00)
		FS4->FS4_APONTA := "2"		
		MsUnlock()
	EndIf	
	nRet := 1
EndIf

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin03OkบAutor  ณAlexandre B. Silva  บ Data ณ 30/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao do valor limite de horas ou valor                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin03Ok(nValLim,nValFat,nFlagLim)

Local lRet := .T.

	If nValLim <= 0
	
		MsgStop(STR0051) // "O valor de limite tem que ser preenchido."
		lRet := .F.
		
	ElseIf nFlagLim == 1 .and. nValFat > 0
	
		MsgStop(STR0098) // "O Valor Faturado s๓ ้ considerado para Limite por Vig๊ncia."
		lRet := .F.

	EndIf

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin04  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 04          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin04(nOpc)
Local nRet       := 1    	//Retorno da Funcao
Local cSeekWhile := ""     	//Condicao para Loop
Local cTitulo    := ""		//Titulo do Form
Local oTpDes,nTpDes := 1	//Fatura despesas?
Local nOpcA      := 0		//Opcao do Dialog
Local lFlatMode	 := If(FindFunction("FLATMODE"),FlatMode(),SetMDIChild())
Local nDlgLarg	 := 0
Local nObjDlg	 := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica qual o tema esta em uso (FLAT) ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lFlatMode
	nDlgLarg:= 400
	nObjDlg	:= 20
else
	nDlgLarg:= 330
	nObjDlg	:= 0
endif

// Se nใo for exclusใo, pede confirmacao para nใo faturado
If nOpc != 5
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriando a confirmada a tela, realizo a gravacao dos dados                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(3)
	If dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
		nTpDes := Val(FS4->FS4_FATDES)
	EndIf

	DEFINE FONT oFont NAME "Courier New" SIZE 20,0 BOLD
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 265, nDlgLarg of oMainWnd PIXEL
	
	oPan1 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	oPan2 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 05,05 SAY STR0015 + M->FSC_CODIGO SIZE 300,10 Of oPan1 PIXEL FONT oFont
	
	@ 05,35+nObjDlg SAY STR0073 SIZE 70,10 Of oPan2 PIXEL//"Fatura Despesas?"
	@ 10,35+nObjDlg TO 35,100+nObjDlg OF oPan2 PIXEL
	@ 15,40+nObjDlg Radio oTpDes Var nTpDes PROMPT STR0074, STR0075 3D WHEN INCLUI .OR. ALTERA Size 35,10 Of oPan2 PIXEL//Sim//Nao
	
	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1, oDlgFS4:End() }, { || nOpcA := 0, oDlgFS4:End() }, AlignObject( oDLGFS4 , {oPan1, oPan2},1, ,{30,50})) CENTERED
Else
	nOpcA := 1
EndIf

If nOpcA == 1 .And. nOpc != 2 .And. (nOpc == 5 .Or. MsgYesNo(STR0053)) // "Contrato definido como Nใo Faturado. Confirma a opera็ใo?"
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifico se existe registros dentro da tabela para este contrato, caso   ณ
	//ณexista, apaga os registros para insercao de um novo registro.            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(1)
	If dbSeek( cSeekWhile := xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
		Do While !Eof() .And. cSeekWhile == FS4_FILIAL + FS4_CONTRA + FS4_SEQ
			RecLock( "FS4", .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo
	EndIf
			
	If nOpc != 5
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualizo o arquivo FS4 com novos dados de contrato.                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "FS4", .T. )
		FS4->FS4_FILIAL := xFilial("FS4")
		FS4->FS4_CONTRA := M->FSC_CODIGO
		FS4->FS4_CONDFI := M->FSC_CONDFI
		FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
		FS4->FS4_APONTA := "2"		
		FS4->FS4_FATDES := Str(nTpDes,1)
		MsUnlock()
	EndIf
	nRet := 1
Else
	nRet := 0
EndIf

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin05  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 05          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin05(nOpc)

Local aTemp    := {}                               	//Temporario para geracao de aCols
Local oPanel, oFolder, oGet, oDlgFS4, oValTot 		//Objetos de tela
Local aPages   := {"HEADER"}							//Array utilizada na Folder
Local aTitles  := {STR0023}//"Dados das Faixas"     	//Titulos da Folder
Local aRecnos  := {}                					//Recno dos registros da MsGetDados
Local cTitulo  := ""									//Titulo da Tela
Local nRet     := 0									//Retorno da Funcao
Local nOpca    := 0									//Opcao selecionada
Local nTpFaixa := 0									//Tipo de Limite
Local nLoop    := 0									//Var auxiliar de Loop
Local bBloco										//Contem expressao para gravacao na tabela FS4 (independente do aCols)
Local nSequen  := 1									//Conteudo para o campo FS4_SEQUEN
Local nOpcGet  := nOpc                               //Var para atualizacao dos campos
Local aBkpHead := aClone(aHeader)					//Backup do aHeader
Local aBkpCols := aClone(aCols)						//Backup do aCols
Local nBkpN    := N                                 	//Backup Variavel N
Local aBkpMemo := aClone(aMemosGGAV)					//Backup do Memo
Local oCombo, cCombo := ""
Local aCombo   := {STR0101,STR0102} //"1=Sim"##"2=Nใo"

Private nValTot := 0 								//Valor Total

aHeader := {}
aCols   := {}
aMemosGGAV := Nil

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem da tela de MsGetDados.                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc != 5

	aTemp 	:= GAVMAHEAD( "FS4", { "FS4_CONTRA", "FS4_CONDFI","FS4_SEQUEN","FS4_FLGLIM","FS4_LIMITE","FS4_TPFAIX","FS4_VLRTOT","FS4_VLRUNI","FS4_FXINI","FS4_FXFIN","FS4_PERC","FS4_APONTA" } )
	aHeader := aTemp[ 1 ]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriando a confirmada a tela, realizo a gravacao dos dados                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(3)
	If ! dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
		nOpcGet := 3
	Else
		nValTot := FS4->FS4_VLRTOT
	EndIf
	
	aTemp   := GAVMACOLS( "FS4", aHeader, nOpcGet, 3, xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI,	;
												{ || FS4->FS4_FILIAL == xFilial("FS4") .and.  ;
												FS4->FS4_CONTRA == M->FSC_CODIGO .and. ;
												FS4->FS4_SEQ    == M->FSC_SEQ    .and. ;
												FS4->FS4_CONDFI == M->FSC_CONDFI } )
	aCols   := aTemp[ 1 ]                 
	aRecnos := aTemp[ 2 ]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontando interface.                                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 550, 600 of oMainWnd PIXEL 
	
	oPanel  := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 15, 45  SAY STR0024 SIZE 30,10 Of oPanel PIXEL//"Valor Total"
	@ 25, 45  GET oValTot VAR nValTot PICTURE PesqPict("FS4","FS4_VLRTOT") VALID Gavfin05vl() When INCLUI .or. ALTERA SIZE 60,10 Of oPanel PIXEL	
	
	@ 15, 135 SAY STR0076 SIZE 80,10 Of oPanel PIXEL//"Considera Apont.Honor.?"
	@ 25, 135 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 080,50 Of oPanel PIXEL WHEN INCLUI .OR. ALTERA
	
	If nOpcGet != 3
		cCombo := FS4->FS4_APONTA
		oCombo:nAt := Val( cCombo )
	Else
		cCombo := "2"
		oCombo:nAt := 2
	EndIf
	
	oFolder := TFolder():New(,,aTitles,aPages,oDlgFS4,,,, .T., .F.,1,316,)
	oGet    := MsGetDados():New( 1, 1, 1, 316, nOpc, "GavFin05LOk", "GavFin05TOk",,.T.,,,, 9999,"GavFin05FOk",,,"GavFin05Del",oFolder:aDialogs[1])
							
	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1,If(oGet:TudoOk(),oDlgFS4:End(),nOpca := 0) }, { || nOpca := 0,oDlgFS4:End() },;
																(AlignObject( oDlgFS4 , {oPanel,oFolder},1,2,{100,200}),;
																 AlignObject(oFolder, {oGet:oBrowse},1,,{100})))  CENTERED
Else
	nOpca := 1
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIniciando bloco de gravacao dos dados na base.                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("FS4")
If nOpca == 1 .and. nOpc != 2
	If nOpc != 5
		dbSelectArea("FS4")
		dbSetOrder(3)
		If !dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
			If dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
				Do While !Eof() .And. xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ == FS4_FILIAL+FS4_CONTRA+FS4_SEQ
					RecLock("FS4",.F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
			EndIf
		EndIf
	EndIf
	
	bBloco := { || ;
				FS4->FS4_FILIAL := xFilial("FS4"),;
				FS4->FS4_CONTRA := M->FSC_CODIGO,;
				FS4->FS4_CONDFI := M->FSC_CONDFI,;
				FS4->FS4_SEQUEN := StrZero((nSequen++),TamSX3("FS4_SEQUEN")[1]),;
				FS4->FS4_VLRTOT := nValTot,;
				FS4->FS4_APONTA := cCombo;
				}

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFuncao que grava o aCols.                                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GAVGACOLS(aCols, aHeader, aRecnos, "FS4", bBloco, Nil, nOpc)

	nRet := 1		
EndIf

aHeader := aClone(aBkpHead)		//Backup do aHeader
aCols   := aClone(aBkpCols)		//Backup do aCols
aMemosGGAV := aClone(aBkpMemo)	//Backup do Memo
N       := nBkpN				//Backup do N
															   
Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin05VlบAutor  ณFernando Salvatori  บ Data ณ 17/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao do valor total da venda                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gavfin05vl
Local lRet 		:= .T.			//Retorno da Funcao
Local nTotTit   := 0           	//Total do titulo
Local nTotFat   := 0			//Total ja faturado

If nOpcX == 3 .Or. nOpcX == 4
	aEval( aCols,{|x| If( ! aTail(x),If( Empty( x[GDFieldPos("FS4_DTFAT")] ),nTotTit += x[GDFieldPos("FS4_VLRTIT")],nTotFat += x[GDFieldPos("FS4_VLRTIT")]),Nil) } )
	
	If nValTot < nTotFat
		MsgStop(STR0025,STR0026)//"O valor total nใo poderแ ser menor que o valor jแ faturado"//"Aten็ใo"
		lRet := .F.
	EndIf
EndIf

Return lRet         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin05FOkบAutor ณAlexandre B. Silva  บ Data ณ 31/03/2005  บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que valida a alteracao dos campos da GetDados       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin05FOk

Local lRet		:= .T.
Local cMensagem	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Um titulo ja faturado nao pode ser alterado.                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty( GdFieldGet("FS4_DTFAT")  )

	cMensagem := STR0055 //"Este tํtulo nใo pode ser alterado pois possui Fatura."

ElseIf !Empty( GdFieldGet("FS4_DTPFAT")  )

	cMensagem := STR0056 //"Este tํtulo nใo pode ser alterado pois possui Pr้-Fatura."

ElseIf ReadVar() == "M->FS4_DTEMIS" 

	If Empty(M->FSC_DTVIG)

		cMensagem := STR0081 // "A Data de Vig๊ncia Inicial do Contrato deve ser informada antes da condi็ใo financeira."
		
	ElseIf M->FS4_DTEMIS < M->FSC_DTVIG

		cMensagem := STR0082 // "A Data de Emissใo nใo pode ser inferior เ Data de Vig๊ncia Inicial do Contrato."
		
	ElseIf !Empty(M->FSC_VIGFIN) .and. M->FS4_DTEMIS > M->FSC_VIGFIN
	
		cMensagem := STR0083 // "A Data de Emissใo nใo pode ser superior เ Data de Vig๊ncia Final do Contrato."
		
	EndIf
	
EndIf	

If !Empty(cMensagem)

	MsgStop(cMensagem,STR0026) // Mensagem + "Aten็ใo"
	lRet := .F.
	
EndIf
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin05LOบAutor  ณFernando Salvatori  บ Data ณ 17/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que valida a linha do MsGetDados                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin05LOk
Local lRet      := .T.  	  	//Retorno da Funcao
Local nLoop     := 0    	  	//Var Auxiliar para Loop
Local aArea     := GetArea()	//Area do sistema

If nOpcX == 3 .Or. nOpcX == 4
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido campos obrigatorios da Linha do GetDados                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !aTail(aCols[N])
		For nLoop := 1 to Len( aHeader )
			If X3Obrigat(aHeader[nLoop,2]) .And. Empty( aCols[N,nLoop] )
				Help(" ",1,"OBRIGAT",,RetTitle(aHeader[nLoop,2]),4)
				lRet := .F.
			EndIf
		Next nLoop
	
	 EndIf
EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin05TOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Tudo  OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin05TOk
Local lRet      := .T.  		//Retorno da Funcao
Local nBkpN     := N       		//Backup da Variavel N
Local nLoop     := 0 			//Var Auxiliar
Local nTotTit	:= 0.00
Local aArea     := GetArea()   	//Area do sistema

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valido apenas a inclusao ou alteracao do contrato                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcX == 3 .Or. nOpcX == 4
	For nLoop := 1 to Len( aCols )
		N := nLoop
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Chamo a funcao da Linha OK para validacoes especificas da linha.        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lRet := GavFin05LOk()
		
		If ! lRet
			Exit
		EndIf
	Next nLoop

	If lRet
	
		aEval(aCols,{|x| If( ! aTail(x),nTotTit += x[GDFieldPos("FS4_VLRTIT")],Nil) } )

		If nValTot != nTotTit
			MsgStop(STR0079,STR0026)//"A soma dos valores dos titulos ้ diferente do valor total, verifique!"		
			lRet := .F.
		EndIf
		
	EndIf

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restauro backup da posicao do aCols                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
N := nBkpN
RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin05DeบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a delecao da linha da MsGetDados                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin05Del
Local lRet := .T.      			//Retorno da Funcao

If !lDelFin05 .And. (nOpcX == 3 .Or. nOpcX == 4)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Um titulo ja faturado nao pode ser excluido da GetDados.                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty( GdFieldGet("FS4_DTFAT")  )
		MsgStop(STR0028,STR0026)//"Este titulo nใo pode ser excluido pois encontra-se faturado."//"Aten็ใo"
		lRet := .F.
	ElseIf !Empty( GdFieldGet("FS4_DTPFAT")  )
		MsgStop(STR0054,STR0026)//"Este titulo nใo pode ser excluido pois possui Pr้-Fatura."//"Aten็ใo"
		lRet := .F.
	EndIf	
	
EndIf

lDelFin05 := ! lDelFin05 //Variavel existe para controle da chamada repetida desta funcao.

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin06  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 06          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin06(nOpc)
Local nRet      := 0						//Retorno de Opcao
Local nValor	:= 0.00						//Valor Limite
Local oDlgFS4, oPan1, oValor  				//Variaveis Objeto
Local nOpca     := If( nOpc==5 ,1,0)		//Validacao de confirmacao da tela
Local cTitulo   := ""                      	//Titulo do dialogo principal
Local oCombo    := ""
Local cCombo    := ""
Local aCombo    := {STR0101,STR0102} //"1=Sim"##"2=Nใo"
Local lFound    := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe caso exista os valores digitados neste contrato, carrego para         ณ
//ณajuste em tela.                                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("FS4")
dbSetOrder(3)      
lFound := dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + "06" )
If nOpc != 3 .And. lFound
	nValor := FS4->FS4_VLRTOT
EndIf
                    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTela para atualizacao dos dados.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc != 5

	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 250, 430 of oMainWnd PIXEL
	
	oPan1 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 15, 15 SAY STR0017 SIZE 30,10 Of oPan1 PIXEL//"Valor"
	@ 25, 15 GET oValor  VAR nValor picture PesqPict("FS4","FS4_VLRTOT") WHEN INCLUI .OR. ALTERA SIZE 60,10 Of oPan1 PIXEL
	
	@ 15, 90 SAY STR0076 SIZE 80,10 Of oPan1 PIXEL//"Considera Apont.Honor.?"
	@ 25, 90 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 080,50 Of oPan1 PIXEL WHEN INCLUI .OR. ALTERA
	
	If nOpc != 3 .And. lFound
		cCombo := FS4->FS4_APONTA
		oCombo:nAt := Val( cCombo )
	Else
		cCombo := "2"
		oCombo:nAt := 2
	EndIf
	
	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1, if(GavFin06Ok(nValor),oDlgFS4:End(),nOpc:=0) }, { || nOpcA := 0, oDlgFS4:End() }, AlignObject( oDLGFS4 , {oPan1},1, ,{100})) CENTERED
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso seja confirmada a tela, realizo a gravacao dos dados                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca == 1 .and. nOpc != 2
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifico se existe registros dentro da tabela para este contrato, caso   ณ
	//ณexista, apaga os registros para insercao de um novo registro.            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If dbSeek( cSeekWhile := xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
		Do While !Eof() .And. cSeekWhile == FS4_FILIAL + FS4_CONTRA + FS4_SEQ
			RecLock( "FS4", .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo
	EndIf
			
	If nOpc != 5
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualizo o arquivo FS4 com novos dados de contrato.                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "FS4", .T. )
		FS4->FS4_FILIAL := xFilial("FS4")
		FS4->FS4_CONTRA := M->FSC_CODIGO
		FS4->FS4_CONDFI := M->FSC_CONDFI
		FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
		FS4->FS4_VLRTOT := nValor
		FS4->FS4_APONTA := cCombo
		MsUnlock()
	EndIf	
	nRet := 1
EndIf

Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin06OkบAutor  ณAlexandre B. Silva  บ Data ณ 30/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao do valor fixo por periodo                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin06Ok(nValor)

Local lRet := .T.

	if nValor <= 0
	
		MsgStop(STR0052) // "O valor fixo do perํodo deve ser preenchido."
		lRet := .F.
		
	endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin07  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 07          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin07(nOpc)

Local aTemp := {}                               	//Temporario para geracao de aCols
Local oPanel, oFolder, oDlgFS4, oTpLin   		//Objetos de tela
Local aPages  := {"HEADER"}							//Array utilizada na Folder
Local aTitles := {STR0023}//"Dados das Faixas"    	//Titulos da Folder
Local aRecnos := {}                					//Recno dos registros da MsGetDados
Local cTitulo := ""									//Titulo da Tela
Local nRet    := 0									//Retorno da Funcao
Local nOpca   := 0									//Opcao selecionada
Local nTpFaixa:= 0									//Tipo de Limite
Local nLoop   := 0									//Var auxiliar de Loop
Local bBloco										//Contem expressao para gravacao na tabela FS4 (independente do aCols)
Local nSequen := 1									//Conteudo para o campo FS4_SEQUEN
Local nOpcGet := nOpc                               //Var para atualizacao dos campos
Local aBkpHead:= aClone(aHeader)					//Backup do aHeader
Local aBkpCols:= aClone(aCols)						//Backup do aCols
Local nBkpN   := N                                 	//Backup Variavel N
Local aBkpMemo:= aClone(aMemosGGAV)					//Backup do Memo

Private oGet

aHeader 	:= {}
aCols   	:= {}
aMemosGGAV 	:= Nil

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem da tela de MsGetDados.                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc != 5

	aTemp 	:= GAVMAHEAD( "FS4", { "FS4_CONTRA", "FS4_CONDFI","FS4_SEQUEN","FS4_FLGLIM","FS4_LIMITE","FS4_TPFAIX",;
												"FS4_VLRUNI","FS4_VLRTIT",	"FS4_DTEMIS","FS4_DTFAT" ,"FS4_DTPFAT","FS4_APONTA",;
												"FS4_NUMPFA","FS4_NUMFAT" } )
	aHeader := aTemp[ 1 ]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriando a confirmada a tela, realizo a gravacao dos dados                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(3)
	If ! dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
		nOpcGet := 3
	Else
		nTpFaixa := Val(FS4->FS4_TPFAIX)
	EndIf
	
	If nTpFaixa == 0 //Trazer um valor default caso esteja igual a zero
		nTpFaixa := Val(CriaVar("FS4_TPFAIX"))

		If nTpFaixa == 0
			nTpFaixa := 1
		EndIf
	EndIf
	
	aTemp   := GAVMACOLS( "FS4", aHeader, nOpcGet, 3, xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI,	;
												{ || FS4->FS4_FILIAL == xFilial("FS4") .and.  ;
												FS4->FS4_CONTRA == M->FSC_CODIGO .and. ;
												FS4->FS4_SEQ    == M->FSC_SEQ    .and. ;
												FS4->FS4_CONDFI == M->FSC_CONDFI } )
	aCols   := aTemp[ 1 ]                 
	aRecnos := aTemp[ 2 ]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontando interface.                                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 550, 600 of oMainWnd PIXEL 
	
	oPanel  := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	oFolder := TFolder():New(,,aTitles,aPages,oDlgFS4,,,, .T., .F.,1,316,)
	oGet    := MsGetDados():New( 1, 1, 1, 316, nOpc, "GavFin07LOk", "GavFin07TOk",, .T.,,,, 9999,,,,,oFolder:aDialogs[1])
	
	oGet:oBrowse:bChange	:= { || GavFinChng(oGet,0.01) }
	
	@ 05,10 SAY STR0016 SIZE 40,10 Of oPanel PIXEL//"Quantificador"
	@ 10,10 TO 35,60 OF oPanel PIXEL
	@ 15,20 RADIO oTpLin VAR nTpFaixa PROMPT STR0017, STR0018 3D WHEN INCLUI .OR. ALTERA SIZE 35,10 OF oPanel PIXEL//"Valor"//"Horas"
							
	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1,If(oGet:TudoOk(),oDlgFS4:End(),nOpca := 0) }, { || nOpca := 0,oDlgFS4:End() },;
																(AlignObject( oDlgFS4 , {oPanel,oFolder},1,2,{100,200}),;
																 AlignObject(oFolder, {oGet:oBrowse},1,,{100})))  CENTERED
Else
	nOpca := 1
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIniciando bloco de gravacao dos dados na base.                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("FS4")
If nOpca == 1 .and. nOpc != 2
	If nOpc != 5
		dbSelectArea("FS4")
		dbSetOrder(3)
		If !dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
			If dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
				Do While !Eof() .And. xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ == FS4_FILIAL+FS4_CONTRA+FS4_SEQ
					RecLock("FS4",.F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
			EndIf
		EndIf
	EndIf
		
	bBloco := { || ;
				FS4->FS4_FILIAL := xFilial("FS4"),;
				FS4->FS4_CONTRA := M->FSC_CODIGO,;
				FS4->FS4_CONDFI := M->FSC_CONDFI,;
				FS4->FS4_SEQUEN := StrZero((nSequen++),TamSX3("FS4_SEQUEN")[1]),;
				FS4->FS4_TPFAIX := Str(nTpFaixa  ,TamSX3("FS4_TPFAIX")[1]),;
				FS4->FS4_APONTA := "2" ;
				}
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFuncao que grava o aCols.                                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GAVGACOLS(aCols, aHeader, aRecnos, "FS4", bBloco, Nil, nOpc)
	nRet := 1		
EndIf

aHeader   := aClone(aBkpHead)		//Backup do aHeader
aCols     := aClone(aBkpCols)		//Backup do aCols
aMemosGGAV:= aClone(aBkpMemo)		//Backup do Memo
N         := nBkpN					//Backup do N
															   
Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin07LOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida linha OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin07LOk
Local lRet      := .T.  	  	//Retorno da Funcao
Local aArea     := GetArea()	//Area do sistema

GavFinChng(oGet,0.01) // Atualiza faixas da getdados

If (nOpcX == 3 .Or. nOpcX == 4) .and. !aTail(aCols[N])

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido se a faixa inicial eh maior que a final.                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. GDFieldGet("FS4_FXINI",N) > GDFieldGet("FS4_FXFIN",N)
		MsgStop(STR0029,STR0026)//"A faixa inicial nใo pode ser maior que a faixa final"//"Aten็ใo"
		lRet := .F.
	Endif

/*
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido se existe valor ou percentual                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. (GDFieldGet("FS4_PERC",N) == 0) .And. (GDFieldGet("FS4_VLRTOT",N) == 0)
		MsgStop(STR0063,STR0026)//"Preencha percentual ou valor da faixa."//"Aten็ใo"
		lRet := .F.
	Endif         		
*/

EndIf

RestArea(aArea)
Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin07TOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Tudo  OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin07TOk
Local lRet      := .T.  		//Retorno da Funcao
Local nBkpN     := N       		//Backup da Variavel N
Local nLoop     := 0 			//Var Auxiliar
Local aArea     := GetArea()   	//Area do sistema

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valido apenas a inclusao ou alteracao do contrato                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcX == 3 .Or. nOpcX == 4

	If aScan(aCols,{|x| x[Len(aHeader)+1] == .F.}) <= 0
		MsgStop(STR0034,STR0026)//"ษ necessแrio informar pelo menos uma faixa inicial e final"//"Aten็ใo"
		lRet := .F.
	EndIf

	If lRet
		For nLoop := 1 to Len( aCols )
			N := nLoop
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Chamo a funcao da Linha OK para validacoes especificas da linha.        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lRet := GavFin07LOk()
			
			If ! lRet
				Exit
			EndIf
		Next nLoop
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifico se a faixa final termina com 99999....                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet 
		For nLoop := Len( aCols ) to 1 Step -1
			If ! aTail(aCols[nLoop])
				If GDFieldGet("FS4_FXFIN",nLoop)*100 != Val( Replicate("9",TamSX3("FS4_FXFIN")[1]-1) )
					MsgStop(STR0036 + Replicate("9",TamSX3("FS4_FXFIN")[1]-1)+"'",STR0026)//"Faixa final deverแ terminar com '"//"Aten็ใo"
					lRet := .F.
				EndIf	
				Exit
			EndIf
		Next nLoop
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restauro backup da posicao do aCols                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
N := nBkpN
RestArea(aArea)
Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin08  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 08          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin08(nOpc)

Local aTemp 	:= {}                               //Temporario para geracao de aCols
Local oPanel, oFolder, oDlgFS4, oTpLin   			//Objetos de tela
Local aPages  	:= {"HEADER"}						//Array utilizada na Folder
Local aTitles 	:= {STR0023}//"Dados das Faixas"    //Titulos da Folder
Local aRecnos 	:= {}                				//Recno dos registros da MsGetDados
Local cTitulo 	:= ""								//Titulo da Tela
Local nRet    	:= 0								//Retorno da Funcao
Local nOpca   	:= 0								//Opcao selecionada
Local nTpFaixa  := 0								//Tipo de Limite
Local nLoop   	:= 0								//Var auxiliar de Loop
Local bBloco										//Contem expressao para gravacao na tabela FS4 (independente do aCols)
Local nSequen 	:= 1								//Conteudo para o campo FS4_SEQUEN
Local nOpcGet 	:= nOpc                              //Var para atualizacao dos campos
Local aBkpHead	:= aClone(aHeader)					//Backup do aHeader
Local aBkpCols	:= aClone(aCols)					//Backup do aCols
Local nBkpN   	:= N                                //Backup Variavel N
Local aBkpMemo	:= aClone(aMemosGGAV)				//Backup do Memo

Private oGet

aHeader := {}
aCols   := {}
aMemosGGAV := Nil

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem da tela de MsGetDados.                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc != 5
	aTemp 	:= GAVMAHEAD( "FS4", { "FS4_CONTRA", "FS4_CONDFI","FS4_SEQUEN","FS4_FLGLIM","FS4_LIMITE","FS4_TPFAIX",;
												"FS4_VLRUNI","FS4_VLRTIT","FS4_DTEMIS","FS4_DTFAT","FS4_DTPFAT","FS4_APONTA",;
												"FS4_NUMPFA","FS4_NUMFAT" } )
	aHeader := aTemp[ 1 ]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriando a confirmada a tela, realizo a gravacao dos dados                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(3)
	If ! dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
		nOpcGet := 3
	Else
		nTpFaixa := Val(FS4->FS4_TPFAIX)
	EndIf
	
	If nTpFaixa == 0 //Trazer um valor default caso esteja igual a zero
		nTpFaixa := Val(CriaVar("FS4_TPFAIX"))

		If nTpFaixa == 0
			nTpFaixa := 1
		EndIf
	EndIf
	
	aTemp   := GAVMACOLS( "FS4", aHeader, nOpcGet, 3, xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI,	;
												{ || FS4->FS4_FILIAL == xFilial("FS4") .and.  ;
												FS4->FS4_CONTRA == M->FSC_CODIGO .and. ;
												FS4->FS4_SEQ    == M->FSC_SEQ    .and. ;
												FS4->FS4_CONDFI == M->FSC_CONDFI } )
	aCols   := aTemp[ 1 ]                 
	aRecnos := aTemp[ 2 ]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontando interface.                                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 550, 600 of oMainWnd PIXEL 
	
	oPanel  := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	oFolder := TFolder():New(,,aTitles,aPages,oDlgFS4,,,, .T., .F.,1,316,)
	oGet    := MsGetDados():New( 1, 1, 1, 316, nOpc, "GavFin08LOk", "GavFin08TOk",, .T.,,,, 9999,,,,,oFolder:aDialogs[1])
	
	oGet:oBrowse:bChange	:= { || GavFinChng(oGet,0.01) }

	@ 05,10 SAY STR0016 SIZE 40,10 Of oPanel PIXEL//"Quantificador"
	@ 10,10 TO 35,60 OF oPanel PIXEL
	@ 15,20 RADIO oTpLin VAR nTpFaixa PROMPT STR0017, STR0018 3D WHEN INCLUI .OR. ALTERA SIZE 35,10 OF oPanel PIXEL//"Valor"//"Horas"
							
	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1,If(oGet:TudoOk(),oDlgFS4:End(),nOpca := 0) }, { || nOpca := 0,oDlgFS4:End() },;
																(AlignObject( oDlgFS4 , {oPanel,oFolder},1,2,{100,200}),;
																 AlignObject(oFolder, {oGet:oBrowse},1,,{100})))  CENTERED
Else
	nOpca := 1
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIniciando bloco de gravacao dos dados na base.                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("FS4")
If nOpca == 1 .and. nOpc != 2
	If nOpc != 5
		dbSelectArea("FS4")
		dbSetOrder(3)
		If !dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
			If dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
				Do While !Eof() .And. xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ == FS4_FILIAL+FS4_CONTRA+FS4_SEQ
					RecLock("FS4",.F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
			EndIf
		EndIf
	EndIf

	bBloco := { || ;
			FS4->FS4_FILIAL := xFilial("FS4"),;
			FS4->FS4_CONTRA := M->FSC_CODIGO,;
			FS4->FS4_CONDFI := M->FSC_CONDFI,;
			FS4->FS4_SEQUEN := StrZero((nSequen++),TamSX3("FS4_SEQUEN")[1]),;
			FS4->FS4_TPFAIX := Str(nTpFaixa  ,TamSX3("FS4_TPFAIX")[1]),;
			FS4->FS4_APONTA := "2" ;
			}

		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFuncao que grava o aCols.                                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GAVGACOLS(aCols, aHeader, aRecnos, "FS4", bBloco, Nil, nOpc)
	nRet := 1		
EndIf

aHeader    := aClone(aBkpHead)		//Backup do aHeader
aCols      := aClone(aBkpCols)		//Backup do aCols
aMemosGGAV := aClone(aBkpMemo)		//Backup do Memo
N          := nBkpN				//Backup do N
															   
Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin08LOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida linha OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin08LOk
Local lRet      := .T.  	  	//Retorno da Funcao
Local aArea     := GetArea()	//Area do sistema

GavFinChng(oGet,0.01) // Atualiza faixas da getdados

If (nOpcX == 3 .Or. nOpcX == 4) .and. !aTail(aCols[N])
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido se a faixa inicial eh maior que a final.                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. GDFieldGet("FS4_FXINI",N) > GDFieldGet("FS4_FXFIN",N)
		MsgStop(STR0029,STR0026)//"A faixa inicial nใo pode ser maior que a faixa final"//"Aten็ใo"
		lRet := .F.
	Endif
                        
/*
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido se existe valor ou percentual                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. (GDFieldGet("FS4_PERC",N) == 0) .And. (GDFieldGet("FS4_VLRTOT",N) == 0)
		MsgStop(STR0063,STR0026)//"Preencha percentual ou valor da faixa."//"Aten็ใo"
		lRet := .F.
	Endif         		
*/

EndIf

RestArea(aArea)
Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin08LOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Tudo  OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin08TOk
Local lRet      := .T.  		//Retorno da Funcao
Local nBkpN     := N       		//Backup da Variavel N
Local nLoop     := 0 			//Var Auxiliar
Local aArea     := GetArea()   	//Area do sistema

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valido apenas a inclusao ou alteracao do contrato                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcX == 3 .Or. nOpcX == 4

	If aScan(aCols,{|x| x[Len(aHeader)+1] == .F.}) <= 0
		MsgStop(STR0034,STR0026)//"ษ necessแrio informar pelo menos uma faixa inicial e final"//"Aten็ใo"
		lRet := .F.
	EndIf

	If lRet
		For nLoop := 1 to Len( aCols )
			N := nLoop
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Chamo a funcao da Linha OK para validacoes especificas da linha.        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lRet := GavFin08LOk()
			
			If ! lRet
				Exit
			EndIf
		Next nLoop
	EndIf
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifico se a faixa final termina com 99999....                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet 

		For nLoop := Len( aCols ) to 1 Step -1
			If ! aTail(aCols[nLoop])
				If GDFieldGet("FS4_FXFIN",nLoop)*100 != Val( Replicate("9",TamSX3("FS4_FXFIN")[1]-1) )
					MsgStop(STR0036 + Replicate("9",TamSX3("FS4_FXFIN")[1]-1)+"'",STR0026)//"Faixa final deverแ terminar com '"//"Aten็ใo"
					lRet := .F.
				EndIf	
				Exit
			EndIf
		Next nLoop
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restauro backup da posicao do aCols                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
N := nBkpN
RestArea(aArea)

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin09  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 09          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin09(nOpc)
Local aTemp 	:= {}                               //Temporario para geracao de aCols
Local oPanel, oFolder, oDlgFS4, oTpLin   			//Objetos de tela
Local aPages  	:= {"HEADER"}						//Array utilizada na Folder
Local aTitles 	:= {STR0023}//"Dados das Faixas"    //Titulos da Folder
Local aRecnos 	:= {}                				//Recno dos registros da MsGetDados
Local cTitulo 	:= ""								//Titulo da Tela
Local nRet    	:= 0								//Retorno da Funcao
Local nOpca   	:= 0								//Opcao selecionada
Local nLoop   	:= 0								//Var auxiliar de Loop
Local bBloco										//Contem expressao para gravacao na tabela FS4 (independente do aCols)
Local nSequen 	:= 1								//Conteudo para o campo FS4_SEQUEN
Local nOpcGet 	:= nOpc                             //Var para atualizacao dos campos
Local aBkpHead	:= aClone(aHeader)					//Backup do aHeader
Local aBkpCols	:= aClone(aCols)					//Backup do aCols
Local nBkpN   	:= N                                //Backup Variavel N
Local aBkpMemo	:= aClone(aMemosGGAV)				//Backup do Memo
Local oCombo, cCombo := ""
Local aCombo    := {STR0101,STR0102} 				//"1=Sim"##"2=Nใo"

Private oGet

aHeader := {}
aCols   := {}
aMemosGGAV := Nil

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem da tela de MsGetDados.                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc != 5
	aTemp 	:= GAVMAHEAD( "FS4", { "FS4_CONTRA", "FS4_CONDFI","FS4_SEQUEN","FS4_FLGLIM","FS4_LIMITE",;
												"FS4_TPFAIX","FS4_PERC","FS4_VLRTIT","FS4_DTEMIS","FS4_DTFAT",;
												"FS4_NUMPFA","FS4_NUMFAT","FS4_DTPFAT","FS4_APONTA"} )
	aHeader := aTemp[ 1 ]
	
	aHeader[GDFieldPos("FS4_FXINI")][3] := "@E 999,999,999"
	aHeader[GDFieldPos("FS4_FXFIN")][3]	 := "@E 999,999,999"

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriando a confirmada a tela, realizo a gravacao dos dados                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(3)
	If ! dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
		nOpcGet := 3
	EndIf
	
	aTemp   := GAVMACOLS( "FS4", aHeader, nOpcGet, 3, xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI,	;
												{ || FS4->FS4_FILIAL == xFilial("FS4") .and.  ;
												FS4->FS4_CONTRA == M->FSC_CODIGO .and. ;
												FS4->FS4_SEQ    == M->FSC_SEQ    .and. ;
												FS4->FS4_CONDFI == M->FSC_CONDFI } )
	aCols   := aTemp[ 1 ]                 
	aRecnos := aTemp[ 2 ]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontando interface.                                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 550, 600 of oMainWnd PIXEL 
	
	oPanel  := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 13, 40 SAY STR0076 SIZE 80,10 Of oPanel PIXEL//"Considera Apont.Honor.?"
	@ 12, 115 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 080,50 Of oPanel PIXEL WHEN INCLUI .OR. ALTERA

	If nOpcGet != 3
		cCombo := FS4->FS4_APONTA
		oCombo:nAt := Val( cCombo )
	Else
		cCombo := "2"
		oCombo:nAt := 2
	EndIf

	oFolder := TFolder():New(,,aTitles,aPages,oDlgFS4,,,, .T., .F.,1,316,)
	oGet    := MsGetDados():New( 1, 1, 1, 316, nOpc, "GavFin09LOk", "GavFin09TOk",, .T.,,,, 9999,,,,,oFolder:aDialogs[1])
	
	oGet:oBrowse:bChange	:= { || GavFinChng(oGet,1) }

	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1,If(oGet:TudoOk(),oDlgFS4:End(),nOpca := 0) }, { || nOpca := 0,oDlgFS4:End() },;
																(AlignObject( oDlgFS4 , {oPanel,oFolder},1,2,{050,300}),;
																 AlignObject(oFolder, {oGet:oBrowse},1,,{100})))  CENTERED
Else
	nOpca := 1
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIniciando bloco de gravacao dos dados na base.                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("FS4")
If nOpca == 1 .and. nOpc != 2
	If nOpc != 5
		dbSelectArea("FS4")
		dbSetOrder(3)
		If !dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
			If dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
				Do While !Eof() .And. xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ == FS4_FILIAL+FS4_CONTRA+FS4_SEQ
					RecLock("FS4",.F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
			EndIf
		EndIf
	EndIf
	bBloco := { || ;
				FS4->FS4_FILIAL := xFilial("FS4"),;
				FS4->FS4_CONTRA := M->FSC_CODIGO,;
				FS4->FS4_CONDFI := M->FSC_CONDFI,;
				FS4->FS4_SEQUEN := StrZero((nSequen++),TamSX3("FS4_SEQUEN")[1]),;
				FS4->FS4_APONTA := cCombo,;
				}
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFuncao que grava o aCols.                                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GAVGACOLS(aCols, aHeader, aRecnos, "FS4", bBloco, Nil, nOpc)
	nRet := 1		
	
EndIf

aHeader := aClone(aBkpHead)		//Backup do aHeader
aCols   := aClone(aBkpCols)		//Backup do aCols
aMemosGGAV := aClone(aBkpMemo) //Backup do Memo
N       := nBkpN				//Backup do N
															   
Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin09LOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida linha OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin09LOk
Local lRet      := .T.  	  	//Retorno da Funcao
Local aArea     := GetArea()	//Area do sistema

GavFinChng(oGet,1) // Atualiza faixas da getdados

If (nOpcX == 3 .Or. nOpcX == 4) .and. !aTail(aCols[N])
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido se a faixa inicial eh maior que a final.                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. GDFieldGet("FS4_FXINI",N) > GDFieldGet("FS4_FXFIN",N)
		MsgStop(STR0029,STR0026)//"A faixa inicial nใo pode ser maior que a faixa final"//"Aten็ใo"
		lRet := .F.
	Endif

/*
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido se existe valor unitแrio ou total                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. (GDFieldGet("FS4_VLRUNI",N) == 0) .And. (GDFieldGet("FS4_VLRTOT",N) == 0)
		MsgStop(STR0030,STR0026)//"Preencha o valor unitแrio ou o valor total da faixa."//"Aten็ใo"
		lRet := .F.
	Endif         		
*/

EndIf

RestArea(aArea)
Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin09LOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Tudo  OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin09TOk
Local lRet      := .T.  		//Retorno da Funcao
Local nBkpN     := N       		//Backup da Variavel N
Local nLoop     := 0 			//Var Auxiliar
Local aArea     := GetArea()   	//Area do sistema

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valido apenas a inclusao ou alteracao do contrato                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcX == 3 .Or. nOpcX == 4

	If aScan(aCols,{|x| x[Len(aHeader)+1] == .F.}) <= 0
		MsgStop(STR0034,STR0026)//"ษ necessแrio informar pelo menos uma faixa inicial e final"//"Aten็ใo"
		lRet := .F.
	EndIf

	If lRet
		For nLoop := 1 to Len( aCols )
			N := nLoop
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Chamo a funcao da Linha OK para validacoes especificas da linha.        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lRet := GavFin09LOk()
			
			If ! lRet
				Exit
			EndIf
		Next nLoop
	EndIf
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifico se a faixa final termina com 99999....                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet 
		For nLoop := Len( aCols ) to 1 Step -1
			If ! aTail(aCols[nLoop])
				If GDFieldGet("FS4_FXFIN",nLoop) != Val(Replicate("9",TamSX3("FS4_FXFIN")[1]-3) )
					MsgStop(STR0036 + Replicate("9",TamSX3("FS4_FXFIN")[1]-3)+"'",STR0026)//"Faixa final deverแ terminar com '"//"Aten็ใo"
					lRet := .F.
				EndIf	
				Exit
			EndIf
		Next nLoop
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restauro backup da posicao do aCols                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
N := nBkpN
RestArea(aArea)

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin10  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 09          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin10(nOpc)
Local aTemp 	:= {}                               //Temporario para geracao de aCols
Local oPanel, oFolder, oDlgFS4, oTpLin   	   		//Objetos de tela
Local aPages  	:= {"HEADER"}						//Array utilizada na Folder
Local aTitles 	:= {STR0023}//"Dados das Faixas"    //Titulos da Folder
Local aRecnos 	:= {}                				//Recno dos registros da MsGetDados
Local cTitulo 	:= ""								//Titulo da Tela
Local nRet    	:= 0								//Retorno da Funcao
Local nOpca   	:= 0								//Opcao selecionada
Local nLoop   	:= 0								//Var auxiliar de Loop
Local bBloco										//Contem expressao para gravacao na tabela FS4 (independente do aCols)
Local nSequen 	:= 1								//Conteudo para o campo FS4_SEQUEN
Local nOpcGet 	:= nOpc                             //Var para atualizacao dos campos
Local aBkpHead	:= aClone(aHeader)					//Backup do aHeader
Local aBkpCols	:= aClone(aCols)					//Backup do aCols
Local nBkpN   	:= N                                //Backup Variavel N
Local aBkpMemo	:= aClone(aMemosGGAV)				//Backup do Memo
Local oCombo, cCombo := ""
Local aCombo    := {STR0101,STR0102} 				//"1=Sim"##"2=Nใo"

Private oGet

aHeader := {}
aCols   := {}
aMemosGGAV := Nil

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem da tela de MsGetDados.                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc != 5
	aTemp 	:= GAVMAHEAD( "FS4", { "FS4_CONTRA", "FS4_CONDFI","FS4_SEQUEN","FS4_FLGLIM","FS4_LIMITE","FS4_TPFAIX",;
												"FS4_PERC","FS4_VLRTIT","FS4_DTEMIS","FS4_DTFAT","FS4_DTPFAT","FS4_APONTA",;
												"FS4_NUMPFA","FS4_NUMFAT" } )
	aHeader := aTemp[ 1 ]
	
	aHeader[GDFieldPos("FS4_FXINI")][3] := "@E 999,999,999"
	aHeader[GDFieldPos("FS4_FXFIN")][3]	 := "@E 999,999,999"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriando a confirmada a tela, realizo a gravacao dos dados                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(3)
	If ! dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
		nOpcGet := 3
	EndIf
	
	aTemp   := GAVMACOLS( "FS4", aHeader, nOpcGet, 3, xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI,	;
												{ || FS4->FS4_FILIAL == xFilial("FS4") .and.  ;
												FS4->FS4_CONTRA == M->FSC_CODIGO .and. ;
												FS4->FS4_SEQ    == M->FSC_SEQ    .and. ;
												FS4->FS4_CONDFI == M->FSC_CONDFI } )
	aCols   := aTemp[ 1 ]                 
	aRecnos := aTemp[ 2 ]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontando interface.                                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 550, 600 of oMainWnd PIXEL 
	
	oPanel  := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 13, 40 SAY STR0076 SIZE 80,10 Of oPanel PIXEL//"Considera Apont.Honor.?"
	@ 12, 115 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 080,50 Of oPanel PIXEL WHEN INCLUI .OR. ALTERA

	If nOpcGet != 3
		cCombo := FS4->FS4_APONTA
		oCombo:nAt := Val( cCombo )
	Else
		cCombo := "2"
		oCombo:nAt := 2
	EndIf

	oFolder := TFolder():New(,,aTitles,aPages,oDlgFS4,,,, .T., .F.,1,316,)
	oGet    := MsGetDados():New( 1, 1, 1, 316, nOpc, "GavFin10LOk", "GavFin10TOk",, .T.,,,, 9999,,,,,oFolder:aDialogs[1])
	
	oGet:oBrowse:bChange	:= { || GavFinChng(oGet,1) }

	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1,If(oGet:TudoOk(),oDlgFS4:End(),nOpca := 0) }, { || nOpca := 0,oDlgFS4:End() },;
																(AlignObject( oDlgFS4 , {oPanel,oFolder},1,2,{050,300}),;
																 AlignObject(oFolder, {oGet:oBrowse},1,,{100})))  CENTERED
Else
	nOpca := 1
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIniciando bloco de gravacao dos dados na base.                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("FS4")
If nOpca == 1 .and. nOpc != 2
	If nOpc != 5
		dbSelectArea("FS4")
		dbSetOrder(3)
		If !dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
			If dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
				Do While !Eof() .And. xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ == FS4_FILIAL+FS4_CONTRA+FS4_SEQ
					RecLock("FS4",.F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
			EndIf
		EndIf
	EndIf

	bBloco := { || ;
			FS4->FS4_FILIAL := xFilial("FS4"),;
			FS4->FS4_CONTRA := M->FSC_CODIGO,;
			FS4->FS4_CONDFI := M->FSC_CONDFI,;
			FS4->FS4_SEQUEN := StrZero((nSequen++),TamSX3("FS4_SEQUEN")[1]),;
			FS4->FS4_APONTA := cCombo;
			}
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFuncao que grava o aCols.                                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GAVGACOLS(aCols, aHeader, aRecnos, "FS4", bBloco, Nil, nOpc)
	nRet := 1		
EndIf

aHeader    := aClone(aBkpHead)	//Backup do aHeader
aCols      := aClone(aBkpCols)	//Backup do aCols
aMemosGGAV := aClone(aBkpMemo)	//Backup do Memo
N          := nBkpN				//Backup do N
															   
Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin10LOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida linha OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA010                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin10LOk
Local lRet      := .T.  	  	//Retorno da Funcao
Local aArea     := GetArea()	//Area do sistema

GavFinChng(oGet,1) // Atualiza faixas da getdados

If (nOpcX == 3 .Or. nOpcX == 4) .and. !aTail(aCols[N])
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido se a faixa inicial eh maior que a final.                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. GDFieldGet("FS4_FXINI",N) > GDFieldGet("FS4_FXFIN",N)

		MsgStop(STR0029,STR0026)//"A faixa inicial nใo pode ser maior que a faixa final"//"Aten็ใo"
		lRet := .F.

	Endif

/*
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valido se existe valor unitแrio ou total                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet .And. (GDFieldGet("FS4_VLRUNI",N) == 0) .And. (GDFieldGet("FS4_VLRTOT",N) == 0)
	
		MsgStop(STR0030,STR0026)//"Preencha o valor unitแrio ou o valor total da faixa."//"Aten็ใo"
		lRet := .F.
		
	Endif         		
*/

EndIf

RestArea(aArea)
Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin10LOบAutor  ณFernando Salvatori  บ Data ณ 16/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Tudo  OK do GetDados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA010                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFin10TOk
Local lRet      := .T.  		//Retorno da Funcao
Local nBkpN     := N       		//Backup da Variavel N
Local nLoop     := 0 			//Var Auxiliar
Local aArea     := GetArea()   	//Area do sistema

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valido apenas a inclusao ou alteracao do contrato                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcX == 3 .Or. nOpcX == 4

	If aScan(aCols,{|x| x[Len(aHeader)+1] == .F.}) <= 0
		MsgStop(STR0034,STR0026)//"ษ necessแrio informar pelo menos uma faixa inicial e final"//"Aten็ใo"
		lRet := .F.
	EndIf

	If lRet
		For nLoop := 1 to Len( aCols )
			N := nLoop
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Chamo a funcao da Linha OK para validacoes especificas da linha.        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lRet := GavFin10LOk()
			
			If ! lRet
				Exit
			EndIf
		Next nLoop
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifico se a faixa final termina com 99999....                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet 
		For nLoop := Len( aCols ) to 1 Step -1
			If ! aTail(aCols[nLoop])
				If GDFieldGet("FS4_FXFIN",nLoop) != Val( Replicate("9",TamSX3("FS4_FXFIN")[1]-3) )
					MsgStop(STR0036 + Replicate("9",TamSX3("FS4_FXFIN")[1]-3)+"'",STR0026)//"Faixa final deverแ terminar com '"//"Aten็ใo"
					lRet := .F.
				EndIf
				Exit
			EndIf
		Next nLoop
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restauro backup da posicao do aCols                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
N := nBkpN
RestArea(aArea)

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin11  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 11          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin11(nOpc)
Local nRet       := 1		//Retorno da Funcao
Local cSeekWhile := ""		//Condicao para Loop
Local cTitulo    := ""		//Titulo do dialogo principal
Local oDlgFS4,oFont     	//Objetos de tela
Local oTpApo,nTpApo := 1	//Variaveis de radio de apontamento
Local nOpca      := 0
Local lFlatMode	 := If(FindFunction("FLATMODE"),FlatMode(),SetMDIChild())
Local nDlgLarg	 := 0
Local nObjDlg	 := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica qual o tema esta em uso (FLAT) ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lFlatMode
	nDlgLarg:= 400
	nObjDlg	:= 20
else
	nDlgLarg:= 330
	nObjDlg	:= 0
endif
         
If nOpc != 5
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriando a confirmada a tela, realizo a gravacao dos dados                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(3)
	If dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
		nTpApo := Val(FS4->FS4_APONTA)
	EndIf

	DEFINE FONT oFont NAME "Courier New" SIZE 20,0 BOLD
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 265, nDlgLarg of oMainWnd PIXEL
	
	oPan1 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	oPan2 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 05,05 SAY STR0015 + M->FSC_CODIGO SIZE 300,10 Of oPan1 PIXEL FONT oFont
	
	@ 05,35+nObjDlg SAY STR0076 SIZE 70,10 Of oPan2 PIXEL // "Considera Apont.Honor."
	@ 10,35+nObjDlg TO 35,100+nObjDlg OF oPan2 PIXEL
	@ 15,40+nObjDlg Radio oTpApo Var nTpApo PROMPT "Sim", "Nใo" 3D WHEN INCLUI .OR. ALTERA Size 35,10 Of oPan2 PIXEL
	
	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1, oDlgFS4:End() }, { || nOpcA := 0, oDlgFS4:End() }, AlignObject( oDLGFS4 , {oPan1, oPan2},1, ,{30,50})) CENTERED
Else
	nOpcA := 1
EndIf

If nOpcA == 1 .and. nOpc != 2
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifico se existe registros dentro da tabela para este contrato, caso   ณ
	//ณexista, apaga os registros para insercao de um novo registro.            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(1)
	If dbSeek( cSeekWhile := xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
		Do While !Eof() .And. cSeekWhile == FS4_FILIAL + FS4_CONTRA + FS4_SEQ
			RecLock( "FS4", .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo
	EndIf	
	
	If nOpc != 5
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualizo o arquivo FS4 com novos dados de contrato.                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "FS4", .T. )
		FS4->FS4_FILIAL := xFilial("FS4")
		FS4->FS4_CONTRA := M->FSC_CODIGO
		FS4->FS4_CONDFI := M->FSC_CONDFI
		FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
		FS4->FS4_APONTA := Str(nTpApo,1)
		MsUnlock()
	EndIf
	nRet := 1
Else
	nRet := 0
EndIf

Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFin12  บAutor  ณFernando Salvatori  บ Data ณ 14/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento especifico para condicao financeira 12          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA0009                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GavFin12(nOpc)
Local nRet       := 1        //Retorno da Funcao
Local cSeekWhile := ""       //Condicao para Loop
Local cTitulo
Local nTpApo 	 := 1 ,oTpApo
Local nOpcA  	 := 0
Local lFlatMode	 := If(FindFunction("FLATMODE"),FlatMode(),SetMDIChild())
Local nDlgLarg	 := 0
Local nObjDlg	 := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica qual o tema esta em uso (FLAT) ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lFlatMode
	nDlgLarg:= 400
	nObjDlg	:= 20
else
	nDlgLarg:= 330
	nObjDlg	:= 0
endif
         
If nOpc != 5
	cTitulo := Posicione("FTX",1,xFilial("FTX")+M->FSC_CONDFI,"FTX->FTX_DESCRI")
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriando a confirmada a tela, realizo a gravacao dos dados                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(3)
	If dbSeek( xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ + M->FSC_CONDFI )
		nTpApo := Val(FS4->FS4_APONTA)
	EndIf

	DEFINE FONT oFont NAME "Courier New" SIZE 20,0 BOLD
	DEFINE MSDIALOG oDlgFS4 TITLE cTitulo FROM 100, 50 TO 265, nDlgLarg of oMainWnd PIXEL
	
	oPan1 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	oPan2 := TPanel():New(,,,oDlgFS4, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 05,05 SAY STR0015 + M->FSC_CODIGO SIZE 300,10 Of oPan1 PIXEL FONT oFont
	
	@ 05,35+nObjDlg SAY STR0076 SIZE 70,10 Of oPan2 PIXEL//"Considera Apont.Honor.?"
	@ 10,35+nObjDlg TO 35,100+nObjDlg OF oPan2 PIXEL
	@ 15,40+nObjDlg Radio oTpApo Var nTpApo PROMPT STR0074, STR0075 3D WHEN INCLUI .OR. ALTERA Size 35,10 Of oPan2 PIXEL//SIM//NAO
	
	ACTIVATE MSDIALOG oDlgFS4 ON INIT EnchoiceBar( oDlgFS4, { || nOpca := 1, oDlgFS4:End() }, { || nOpcA := 0, oDlgFS4:End() }, AlignObject( oDLGFS4 , {oPan1, oPan2},1, ,{30,50})) CENTERED
Else
	nOpcA := 1
EndIf

If nOpcA == 1 .and. nOpc != 2
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifico se existe registros dentro da tabela para este contrato, caso   ณ
	//ณexista, apaga os registros para insercao de um novo registro.            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FS4")
	dbSetOrder(1)
	If dbSeek( cSeekWhile := xFilial("FS4") + M->FSC_CODIGO + M->FSC_SEQ )
		Do While !Eof() .And. cSeekWhile == FS4_FILIAL + FS4_CONTRA + FS4_SEQ
			RecLock( "FS4", .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo
	EndIf
			
	If nOpc != 5
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualizo o arquivo FS4 com novos dados de contrato.                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock( "FS4", .T. )
		FS4->FS4_FILIAL := xFilial("FS4")
		FS4->FS4_CONTRA := M->FSC_CODIGO
		FS4->FS4_CONDFI := M->FSC_CONDFI
		FS4->FS4_SEQUEN := StrZero(1,TamSX3("FS4_SEQUEN")[1])
		FS4->FS4_APONTA := Str(nTpApo,1)
		MsUnlock()
	EndIf
	nRet := 1
Else
	nRet := 0
EndIf

Return nRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ GVA009LEG  | Autor ณ Ricardo Camargo     ณ Data ณ11/01/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Exibe uma legenda contendo as descricoes das cores dos     ณฑฑ
ฑฑณ          ณ status dos assuntos.                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ GVA009LEG()                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVA009                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVA009LEG()

BrwLegenda( STR0049, STR0013, aLegenda )//"Status de Contratos"//"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009VlCFบAutor  ณFernando Salvatori  บ Data ณ 17/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao de do campo de condicao financeira.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Function GVA009VLCF
Local lRet  := .T.	 			//Retorno da Funcao
Local aArea := GetArea()    	//Area do sistema
Local cSeek := ""				//Var auxiliar para loop

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifico se existe titulos ja faturados para esta condicao financeira    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

lRet := If(lG009Auto,M->FSC_CONDFI=='01',lRet)

If lRet
	dbSelectArea("FS4")
	dbSetOrder(3)
	If dbSeek( cSeek := xFilial("FS4") + M->FSC_CODIGO + "05" ) .And. FSC->FSC_CONDFI == "05" .And. M->FSC_CONDFI != "05"
	                                                                 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifico se existe titulos faturados.                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Do While !Eof() .And. cSeek == FS4_FILIAL+FS4_CONTRA+FS4_CONDFI
			If !Empty( FS4->FS4_DTFAT )
				MsgStop(STR0050,STR0026)//"A condi็ใo financeira nใo pode ser alterada, pois existe um titulo jแ faturado para esta condi็ใo financeira."//"Aten็ใo"
				lRet := .F.
			EndIf
			dbSkip()
		EndDo
	EndIf
EndIf

RestArea( aArea )
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009VDstบAutor  ณAlexandre B. Silva  บ Data ณ 21/07/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao de do campo de Distribui็ใo de Faturas.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009 (X3_VALID do campo FSC_DISTRI)                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Function GVA009VDst

Local lRet  := .T.	 			//Retorno da Funcao
Local aArea := BMKArea("FTN,FSH")	//Area do sistema

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifico se existe titulos ja faturados para esta condicao financeira    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FTN->(DbOrderNickName("FTN_CODIGO"))
FTN->(DbSeek(xFilial("FTN")+M->FSC_DISTRI))

If lRet := (FTN->FTN_CODCLI + FTN->FTN_LOJA == M->FSC_CODCLI + M->FSC_LOJA)

	If !lG009Auto

		FSH->(DbOrderNickName("FSH_CONTRA"))
		If FSH->(DbSeek(xFilial("FSH")+M->FSC_CODIGO))
		
			MsgStop(STR0077 + ; // "Aten็ใo. Este Contrato faz parte da Jun็ใo de Contratos "
						FSH->FSH_CODIGO + chr(10)+chr(13) + ;
						STR0078) // " A Distribui็ใo de Faturas serแ, portanto, controlada pela Jun็ใo."
		
		EndIf
		
	EndIf

ElseIf !lG009Auto

		MsgStop(STR0071,STR0026)//"Distribui็ใo nใo pertence ao cliente do contrato."##"Aten็ใo"

EndIf

BMKArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGavFinChngบAutor  ณAlexandre B. Silva  บ Data ณ 07/07/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInicializa valores de linhas novas no GetDados              บฑฑ
ฑฑบ          ณpara condi็๕es financeiras de tabelas                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GavFinChng(oGet,nIncr)

Local nValAnt	:= 0
Local nLoop		:= 0

For nLoop	:= 1 to n
	
	If !aTail(aCols[nLoop])	
		
		GDFieldPut("FS4_FXINI",nValAnt+nIncr,nLoop)
		nValAnt	:= GDFieldGet("FS4_FXFIN",nLoop)
			
	EndIf

Next nLoop
	
oGet:oBrowse:Refresh()
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009VCFGบAutor  ณAlexandre B. Silva  บ Data ณ 11/05/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao dos campos de configuracao de impressao de        บฑฑ
ฑฑบ          ณpre-faturas e faturas                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                     
Function GVA009VCfg(cCodCfg,cTipCfg)

Local lRet := .T.
/*
Local aArea := BMKArea("FTS")  // Guarda แrea

DEFAULT cCodCfg := ""
DEFAULT cTipCfg := '1'

FTS->(DbOrderNickName("FTS_CODIGO"))        
FTS->(DbSeek(xFilial("FTS")+cCodCfg))

if !(lRet := FTS->FTS_TPIMP == cTipCfg)
	
	MsgStop(STR0065) // "C๓digo de configura็ใo incompatํvel."
		
Endif
	
BMKArea(aArea)  // Restaura แrea
*/
Return lRet            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGva009QPFAบAutor  ณAlexandre B. Silva  บ Data ณ 23/05/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a quantidade de pre-faturas em aberto para o        บฑฑ
ฑฑบ          ณcontrato passado como parametro.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gva009QPFA(cContrato)

Local nQtdPFA	:= 0
Local aArea		:= BMKArea("FTP,FSP")
Local lTop		:= .F.
Local cQuery 	:= ""                   

DEFAULT cContrato := FSC->FSC_CONTRA

#IFDEF TOP // Verifica se ้ Top Connect

	lTop := AllTrim(TCSrvType()) != "AS/400" // Nใo seta query para AS/400
	
#ENDIF

If lTop // Utilizara query

	if Select("FTPTMP")>0

		FTPTMP->(dbclosearea())

	endif        

	cQuery := "Select Count(*) QTD" 
	cQuery += " From " + RetSqlName("FTP") + " FTP, " + RetSqlName("FSP") + " FSP "
	cQuery += " Where FTP.FTP_FILIAL = '" + xFilial("FTP") + "' and "
	cQuery += "       FTP.FTP_CONTRA = '" + cContrato + "' and "
	cQuery += "       FTP.FTP_ASSUNT = ' ' and "
	cQuery += "       FTP.D_E_L_E_T_ = ' ' and "
	cQuery += "       FTP.FTP_IDPFAT = FSP.FSP_IDPFAT and "
	cQuery += "       FSP.FSP_FILIAL = '" + xFilial("FSP") + "' and "
	cQuery += "       FSP.FSP_STATUS In ('1','2') and "
	cQuery += "       FSP.D_E_L_E_T_ = ' '" 

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FTPTMP', .F., .T.)	
	
	FTPTMP->(DbGoTop())
	
	nQtdPFA := If(!FTPTMP->(Eof()),FTPTMP->QTD,0)
	
	FTPTMP->(DbCloseArea())

Else                

	FTP->(DbOrderNickName("FTP_CONTRA"))
	FSP->(DbOrderNickName("FSP_IDPFAT"))
	
	FTP->(DbSeek(xFilial("FTP")+cContrato)) // Posiciona no primeiro registro do controle de PF para o contrato
	
	FTP->( DbEval ( 	{ || FSP->(DbSeek(xFilial("FSP")+FTP->FTP_IDPFAT)), ; // Se for linha de contrato, procura pre-fatura
								If(FSP->FSP_STATUS $ '1|2',nQtdPFA++,Nil)  }, ; // Se for pre-fat. em aberto, incrementa totalizador
	       				{ || Empty(FTP->FTP_ASSUNT) }, ;
	       				{ || !FTP->(Eof()) .and. FTP->FTP_FILIAL+FTP->FTP_CONTRA == xFilial("FTP")+cContrato }, ; // While para FTP
	                   Nil, Nil, .T. ) )
                   
EndIf

BMKArea(aArea)

Return nQtdPFA

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009AC8 บAutor  ณFernando Salvatori  บ Data ณ  06/16/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Filtro dos contatos.                                       บฑฑ
ฑฑบ          ณ SXB = GVAC84                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVA009AC8(nFilt)
Local cRet := ""

AC8->( dbSetOrder(2) )                               
If nFilt == 1
	cRet := xFilial("AC8") + "SA1" + xFilial("SA1") + M->FSC_CODCLI + M->FSC_LOJA + "      "
Else
	cRet := xFilial("AC8") + "SA1" + xFilial("SA1") + M->FSC_CODCLI + M->FSC_LOJA + "zzzzzz"
EndIf

Return cRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGAVDISTFATณ Autor ณ Roberto Vagner        ณ Data ณ08/03/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณExibe tela com os dados das distribui็๕es de faturas do     ณฑฑ
ฑฑณ          ณ cliente que esta vinculado ao contrato                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณGAVDISTFAT()                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                            

Function GavDistFat(nOpc)

Local aArea 	 := GetArea()
Local aTemp
Local oDlgFSN
Local oGetFSN
Local nA 		 := 0     
Local nUsado 	 := 0
Local nEndereco  := 0
Local aHeaderFSN := {}
Local aColsFSN	 := {}
Local aGets      := {}
Local nLinhaGet  := 0
Local nOpca		 := 0

If ReadVar()=="M->FSC_DISTRI" .or. nOpc == 2

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta o aHeader para GetDados                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aHeaderFSN := aClone(ApBuildHeader("FSN"))
	
	nUsado := Len(aHeaderFSN)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Montando aCols - FSN                                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	FTN->(DbSetOrder(2))
	FTN->(DbGoTop())
	FTN->(DbSeek(Xfilial("FTN")+M->FSC_CODCLI+M->FSC_LOJA))
	While !FTN->(EOF()) .And. FTN->FTN_FILIAL == xFilial("FTN") .And. FTN->FTN_CODCLI + FTN->FTN_LOJA == M->FSC_CODCLI + M->FSC_LOJA
		FSN->(DbSetOrder(1))
		FSN->(DbSeek(Xfilial("FSN")+FTN->FTN_CODIGO))
			While !FSN->(EOF()) .And. FSN->FSN_FILIAL == xFilial("FSN") .And. FSN->FSN_CODIGO == FTN->FTN_CODIGO
				Aadd(aColsFSN, Array(nUsado + 1))
				For nA := 1 To Len(aHeaderFSN)
					If aHeaderFSN[nA][10] <> "V"
						nPosCampo := FSN->(FieldPos(aHeaderFSN[nA][2]))
						If !Empty(nPosCampo)
							aColsFSN[Len(aColsFSN)][nA] := FSN->(FieldGet(nPosCampo))
						EndIf
					Else
						aColsFSN[Len(aColsFSN)][nA] := CriaVar(aHeaderFSN[nA][2])
					EndIf
				Next nA
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Atribui .F. p/ a coluna que determina se a linha do aCols esta deletada.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				aColsFSN[Len(aColsFSN)][nUsado + 1] := .F.
			 	FSN->(DbSkip())
			EndDo
		FTN->(DbSkip())
	EndDo
			  					 
	If Len(aColsFSN) > 0
	
		nPosCod := GDFieldPos("FSN_CODIGO",aHeaderFSN) // Ascan(aHeader, { |x| x[2] == "FSN_CODIGO" })
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Envia para processamento dos Gets          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG oDlgFSN TITLE STR0086 FROM 400, 10 TO 600, 800 of oMainWnd PIXEL // "Distrib. Faturas"
		              
		oGetFSN := MsNewGetDados():New(1,1,1,316,0,,,,,,9999,,,,oDlgFSN,aHeaderFSN,aColsFSN)
		
		oGetFSN:oBrowse:blDblClick := { || nOpca := 1, nLinhaGet := oGetFSN:oBrowse:nAt, oDlgFSN:End() }
		
		AlignObject( oDlgFSN, { oGetFSN:oBrowse },1 ,1 , {100} )
		
		ACTIVATE MSDIALOG oDlgFSN ON INIT EnchoiceBar( oDlgFSN, {|| nOpca := 1, nLinhaGet := oGetFSN:oBrowse:nAt,oDlgFSN:End() },	;
							   									{ || oDlgFSN:End() }) CENTERED
		
		If (nOpc == 3 .or. nOpc == 4) .and. nOpca == 1
		
			If nPosCod > 0
	
				If !Empty(aColsFSN[nLinhaGet][nPosCod] )
	
					M->FSC_DISTRI := aColsFSN[nLinhaGet][nPosCod]
					nEndereco := aScan(aGets,{|x| Subs(x,9,10) == "FSC_DISTRI"})
	
					If nEndereco > 0
						aTela[Val(Subs(aGets[nEndereco],1,2))][Val(Subs(aGets[nEndereco],3,1))*2] := M->FSC_DISTRI
					EndIf
	
					lRefresh := .T.	
	
				EndIf	
	
			EndIf
			
		EndIf
		
	Else
	
		MsgAlert(STR0087) // "Nใo existem distribui็๕es de fatura para este cliente"
	
	EndIf
	
EndIf

RestArea(aArea)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009VINI บAutor  ณ Lucas  บ Data ณ  13/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consistir Data de Vigencia Inicial (data inicial < data final)  บฑฑ
ฑฑบ          ณ SXB = GVAC84                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVA009VINI()
Local lRet := .T.

If Empty(M->FSC_DTVIG)

 	MsgInfo(STR0092)
 	lRet := .F. 

Else

	If !Empty(M->FSC_VIGFIN) .And. M->FSC_DTVIG >= M->FSC_VIGFIN
	
		 	MsgInfo(STR0091)
		 	lRet := .F.
		 	
	EndIf
		
	If lRet

		lRet := ValDtApo(M->FSC_CODIGO,M->FSC_DTVIG)
		
	EndIf
	
EndIf	 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValDtApo  บAutor  ณ Alexandre B. Silva บ Data ณ  07/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consistir Data de Vigencia Inicial pelos apontamentos      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValDtApo(cContrato,dDtVigIni)

Local lRet		:= .T.
Local cQuery	:= ''
Local aArea		:= BMKArea()
Local cAliasQry	:= GetNextAlias()
Local dDtAux	:= ctod(" ")
Local cAliasApo	:= ''

If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf

cQuery := "Select Min(FSL_DATA) DATAAPO "
cQuery += "  From " + RetSqlName("FSL") + " "
cQuery += " Where FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   And FSL_CONTRA = '" + cContrato + "' "
cQuery += "   And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasQry,.F.,.T.)

TcSetField(cAliasQry,'DATAAPO','D',8,0)

If ValType((cAliasQry)->DATAAPO) == 'D' .And. !Empty((cAliasQry)->DATAAPO)

	dDtAux := (cAliasQry)->DATAAPO
	cAliasApo := 'FSL'

EndIf

(cAliasQry)->(DbCloseArea())

cQuery := "Select Min(FSI_DATA) DATAAPO "
cQuery += "  From " + RetSqlName("FSI") + " "
cQuery += " Where FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   And FSI_CONTRA = '" + cContrato + "' "
cQuery += "   And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasQry,.F.,.T.)

TcSetField(cAliasQry,'DATAAPO','D',8,0)

If ValType((cAliasQry)->DATAAPO) == 'D' .And. !Empty((cAliasQry)->DATAAPO) .And. (cAliasQry)->DATAAPO < dDtAux

	dDtAux := (cAliasQry)->DATAAPO
	cAliasApo := 'FSI'
	
EndIf

(cAliasQry)->(DbCloseArea())

cQuery := "Select Min(FSR_DATA) DATAAPO "
cQuery += "  From " + RetSqlName("FSR") + " "
cQuery += " Where FSR_FILIAL = '" + xFilial("FSR") + "' "
cQuery += "   And FSR_CONTRA = '" + cContrato + "' "
cQuery += "   And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)


DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasQry,.F.,.T.)

TcSetField(cAliasQry,'DATAAPO','D',8,0)

If ValType((cAliasQry)->DATAAPO) == 'D' .And. !Empty((cAliasQry)->DATAAPO) .And. (cAliasQry)->DATAAPO < dDtAux

	dDtAux := (cAliasQry)->DATAAPO
	cAliasApo := 'FSR'
	
EndIf

(cAliasQry)->(DbCloseArea())

If !Empty(cAliasApo) .And. !Empty(dDtAux) .And. dDtAux <= dDtVigIni

	MsgStop(STR0104 + dtoc(dDtAux) + ", " + CRLF + ; // "A Vig๊ncia Inicial deve ser inferior a "
				STR0105 + If(cAliasApo=='FSL',STR0106,; //"pois existe(m) apontamento(s) de "####" Honorแrios "
																		If(cAliasApo=='FSI',STR0107,STR0108) ) + CRLF + ;//" Despesas "###" Eventos "
				STR0109)
				
	lRet := .F.
	
EndIf

BMKArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009VINIบAutor  ณ Lucas              บ Data ณ  13/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consistir Data de Vigencia Inicial (data inicial < data final)  บฑฑ
ฑฑบ          ณ SXB = GVAC84                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVA009VFIN()
Local lRet := .T.

If !Empty(M->FSC_DTVIG)
	 If M->FSC_VIGFIN <= M->FSC_DTVIG
	 	MsgInfo(STR0093)
	 	lRet := .F.
	 EndIf	
EndIf	 

If Empty(M->FSC_VIGFIN)
 	MsgInfo(STR0094)
 	lRet := .F.
EndIf	 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009WFatบAutor  ณ Alexandre B. Silva บ Data ณ  23/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ When do campo de horas/valor ja faturado nas condicoes     บฑฑ
ฑฑบ          ณ financeiras 02 e 03 (maximo e limite)                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
nTipoLim : 1=Valor,2=Horas
*/
Static Function GVA009WFat(nTipoLim)

Local nRet		:= 0
Local cQuery	:= ""
Local aArea		:= GetArea()
Local cAlias	:= GetNextAlias()

DEFAULT nTipoLim := 1

cQuery := "Select Sum(FTP_" + If(nTipoLim==1,"VLHONO","HRPFAT") + ") TOTAL "
cQuery += "  From " + RetSqlName("FTP") + " FTP "
cQuery += " Where FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "   And FTP_CONTRA = '" + M->FSC_CODIGO + "' "
cQuery += "   And FTP_ASSUNT = ' ' "
cQuery += "   And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )

TcSetField(cAlias,"TOTAL","N",14,2)

nRet := (cAlias)->TOTAL

(cAlias)->(DbCloseArea())

RestArea(aArea)

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVA009VFatบAutor  ณ Alexandre B. Silva บ Data ณ  23/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valid do campo de horas/valor ja faturado nas condicoes    บฑฑ
ฑฑบ          ณ financeiras 02 e 03 (maximo e limite)                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
// nTipoLim: 1=Valor,2=Horas
Static Function GVA009VFat(nValFat,nValLim,oValSaldo,nValSaldo,nTipoLim,nFlagLim)

Local lRet := .T.
Local nValFTP := 0

DEFAULT nTipoLim := 1
DEFAULT nFlagLim := 2

If nFlagLim == 2

	If !(lRet := nValFat >= 0)
	
		MsgStop(STR0099) // "O Valor Faturado nใo pode ser negativo."
	
	ElseIf !(lRet := nValLim >= nValFat)
	
		MsgStop(STR0097)//"O Valor Faturado nใo pode ser maior que o Limite."
		
	Else
	
		nValFTP := GVA009WFat(nTipoLim)
	
		If !(lRet := (nValFTP == 0 .Or. nValFat >= nValFTP))
	
			MsgStop(STR0100) // "O Valor Faturado tem que ser superior ao jแ faturado pelo sistema."
			
		Else
		
			nValSaldo := nValLim - nValFat
			oValSaldo:Refresh()
		
		EndIf
		
	EndIf

EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMenuDef   บAutor  ณJoeudo Santana		 บ Data ณ 31/10/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo utilizada para que seja possํvel                    บฑฑ
ฑฑบ          ณ identificar o menu funcional                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVA009                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/    

Static Function MenuDef()

Local aRotina := {	{STR0007   ,"AxPesqui" ,0,1,0 },;	//"Pesquisar"
							{STR0008   ,"GVA009Vis",0,2,0 },;	//"Visualizar"
							{STR0009   ,"GVA009Inc",0,3,0 },;	//"Incluir"
							{STR0010   ,"GVA009Alt",0,4,0 },;	//"Alterar"
							{STR0011   ,"GVA009Del",0,5,0 },;	//"Excluir"
							{STR0012   ,"GVA009Inc",0,4,0 },;	//"Copiar"
							{STR0058   ,"GVA009Ass",0,6,0 },;	//"Ass&untos"					
							{STR0013   ,"GVA009Leg",0,8,0 } }	//"Legenda"
							
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Ponto de entrada - Adiciona rotinas ao aRotina       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aRotina := BmkInsOpc( "GVA009MNU", aRotina )
	aRotina := BmkInsOpc( "GVA00901" , aRotina )

Return aRotina	      	                      
