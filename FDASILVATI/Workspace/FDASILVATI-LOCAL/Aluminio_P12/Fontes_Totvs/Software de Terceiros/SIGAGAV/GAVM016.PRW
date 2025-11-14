#include "protheus.ch"
#include "gavm016.ch"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM016   ºAutor  ³Alexandre B. Silva  º Data ³  18/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de manutenção de faturas.                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVM016

Local cFiltro	:= ""
Local aIndFTR	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {	{ "FTR_STATUS == '1'", "BR_VERDE_OCEAN" }, ;
					 	{ "FTR_STATUS == '2'", "BR_PRETO_OCEAN" }, ;
					 	{ "FTR_STATUS == '3'", "BR_AZUL_OCEAN" }, ;
					 	{ "FTR_STATUS == '4'", "BR_VERMELHO_OCEAN" } }

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição de variáveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
PRIVATE aRotina   := MenuDef()

PRIVATE cCadastro	:= STR0001 // "Cancelamento de Faturas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga

Private bFiltro := { || }

Private cPerg   := 'GVM16A    ' // Pergunta padrão (SX1).

// Privates para lancamentos padrao

Private lOnLineLC := .F.
Private lAglutLC  := .F.
Private lMostraLC := .F.

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis utilizadas para parametros                                           ³
  ³ mv_par01        //  Fatura de                                                  ³
  ³ mv_par02        //  Fatura ate                                                 ³
  ³ mv_par03        //  Cliente de                                                 ³
  ³ mv_par04        //  Loja de                                                    ³
  ³ mv_par05        //  Cliente ate                                                ³
  ³ mv_par06        //  Loja ate                                                   ³  
  ³ mv_par07        //  Lan‡.Contab.On-Line?                                       ³  
  ³ mv_par08        //  Aglutina lanc. padrao?                                     ³
  ³ mv_par09        //  Mostra Lancamentos contabeis?                              ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! AmIIn(65)
	Return .F.
endif

AjustaSX1()

If Pergunte(cPerg,.T.)

	lOnLineLC := mv_par07 == 1
	lAglutLC  := mv_par08 == 1
	lMostraLC := mv_par09 == 1

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o filtro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	cFiltro := "FTR_FILIAL == '" + xFilial("FTR") + "' .and. "
	cFiltro += "FTR_NUMFAT >= '" + mv_par01 + "' .and. "
	cFiltro += "FTR_NUMFAT <= '" + mv_par02 + "' .and. "
	cFiltro += "FTR_CODCLI+FTR_LOJA >= '" + mv_par03+mv_par04 +"' .and. "
	cFiltro += "FTR_CODCLI+FTR_LOJA <= '" + mv_par05+mv_par06 +"'"
	
	bFiltro := {|| FilBrowse( "FTR", @aIndFTR, @cFiltro ) }
	
	MsAguarde( { || eval(bFiltro) } ,STR0002 ) // "Aguarde. Filtrando registros."	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse(,,,,"FTR",,,,,,aCores)

	EndFilBrw("FTR",aIndFTR)	
	
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM016Pesq | Autor ³ Alexandre B. Silva  ³ Data ³22/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa faturas                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM016Pesq()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM016                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM016Pesq( cAlias, nReg, nOpc)

Local nOrder := FTR->(IndexOrd())
Local nRecno

AxPesqui(cAlias,nReg,nOpc)

nRecno := FTR->(Recno())
FTR->(DbSetOrder(nOrder))
MsAguarde({ || eval(bFiltro) },STR0002) // "Aguarde. Filtrando registros."
FTR->(DbGoto(nRecno))

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM016Vis   ³ Autor ³ Alexandre B. Silva    ³ Data ³ 22/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualização de fatura (axvisual)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM016Vis()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM016                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                         
Function GVM016Vis(cAlias,nReg,nOpc)

AxVisual(cAlias,nReg,nOpc)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM016Canc | Autor ³ Alexandre B. Silva  ³ Data ³22/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz o cancelamento de faturas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM016Canc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM016                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                    
Function GVM016Canc(cAlias,nReg,nOpc)   

Local oProcess  // Objeto do processo 

FTR->(DbGoTo(nReg)) // Posiciona fatura

If lOnLineLC .and. __TTSInUse
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	HELP(" ",1,"460TTSLANC")
	Return(.T.)
	
Endif

If FTR->FTR_STATUS == "2" // Fatura já cancelada

	MsgStop(STR0022) // "Fatura já cancelada"

// AJUSTAR POSTERIORMENTE QUANDO A INTEGRACAO COM O FINANCEIRO ESTIVER CONCLUIDA
ElseIf !VerBaixaE1() //FTR->FTR_STATUS $ "3|4" 

	MsgStop(STR0023) // "Não é possível cancelar a fatura pois a mesma já possui baixa no Contas a Receber"

ElseIf MsgYesNo(STR0016) // "Confirma cancelamento da Fatura?"

	oProcess:=	MsNewProcess():New( {|| GVM016CFat(nReg,1)})
	oProcess:Activate()                            
				
EndIf
	
Return NIL     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM016Exc  | Autor ³ Alexandre B. Silva  ³ Data ³28/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a exclusão de faturas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM016Exc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM016                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                    
Function GVM016Exc(cAlias,nReg,nOpc)   

Local oProcess  // Objeto do processo 

FTR->(DbGoTo(nReg)) // Posiciona fatura

If FTR->FTR_STATUS == "2" // Fatura já cancelada

	MsgStop(STR0022) // "Fatura já cancelada"

// AJUSTAR POSTERIORMENTE QUANDO A INTEGRACAO COM O FINANCEIRO ESTIVER CONCLUIDA
ElseIf !VerBaixaE1() //FTR->FTR_STATUS $ "3|4" 

	MsgStop(STR0029) // "Não é possível excluir a fatura pois a mesma já possui baixa no Contas a Receber"

ElseIf MsgYesNo(STR0030) // "Confirma cancelamento da Fatura?"

	oProcess:=	MsNewProcess():New( {|| GVM016CFat(nReg,2)})
	oProcess:Activate()                            
				
EndIf
	
Return NIL     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM016CFat | Autor ³ Alexandre B. Silva  ³ Data ³22/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz o cancelamento/exclusao de faturas                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM016CFat(nReg,nTipo)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM016                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros: nReg => numero do recno da fatura a ser cancelada/excluida
				nTipo => tipo de operacao: 1=cancelamento;2=exclusao
*/                             
Function GVM016CFat(nReg,nTipo)

Local aFaturas		:= {} // Array com os ID's de Faturas a serem canceladas
Local aPreFat		:= {} // Array com os ID's de Pre-Faturas a serem atualizadas
Local aRelac		:= {} // Array com os Recno's da tabela de relacionamento (FSX) a serem excluídos
Local nLenAux		:= 0 // Variável auxiliar para controle de limite de loop nos arrays
Local nLoop			:= 0 // Variável auxiliar para controle de loop nos arrays
Local nLoopAux		:= 0
Local lCancela		:= .T. // Flag para confimar cancelamento
Local cMensagem		:= "" 
Local aRecFTP		:= {}
Local aRefFTI		:= {} // Array com referências de grupos de despesa para atualização de status
Local aRecsFS4		:= {}
Local aRecApo		:= {}
Local cFatAux		:= ""
// Flags para contabilizacao
Local lLancPad74	:= If(ntipo == 1, lOnLineLC .And. VerPadrao("974") ,VerPadrao("974")) // Cabecalho          
Local lLancPad75	:= If(ntipo == 1, lOnLineLC .And. VerPadrao("975") ,VerPadrao("975")) // Honorarios        
Local lLancPad76	:= If(ntipo == 1, lOnLineLC .And. VerPadrao("976") ,VerPadrao("976")) // Despesas           
Local lLancPad77	:= If(ntipo == 1, lOnLineLC .And. VerPadrao("977") ,VerPadrao("977")) // Eventos              

Local nHdlPrv		:= 0
Local cLoteFat		:= ""
Local cArqFat		:= ""
Local nTotalCTB		:= 0.00
Local aFlagCTB		:= {}
Local lUsaFlag 		:= GetNewPar("MV_CTBFLAG",.F.) .And. CtbInUse() // Utiliza flag contabil

aAdd(aFaturas,{FTR->(Recno()),FTR->FTR_NUMFAT,FTR->FTR_STATUS}) // Acrescenta ID da fatura selecionada 

FSX->(DbOrderNickName("FSX_IDFAT")) // Seta ordem de relacionamento

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre tabela de relacionamento Faturas x Pre-Faturas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

FSX->(DbSeek(xFilial("FSX")+FTR->FTR_IDFAT)) 

FSX->(DbEval( 	{ || aAdd(aPreFat,FSX->FSX_IDPFAT), aAdd(aRelac,FSX->(Recno())) }, Nil, ;
					{ || FSX->FSX_FILIAL+FSX->FSX_IDFAT == xFilial("FSX")+FTR->FTR_IDFAT }, Nil, Nil, .T.) )

FSX->(DbOrderNickName("FSX_IDPFAT"))
FTR->(DbOrderNickName("FTR_IDFAT"))

nLenAux := Len(aPreFat)

For nLoop := 1 to nLenAux // Percorre array de pre-faturas para selecionar faturas de distribuição
          
	FSX->(DbSeek(xFilial("FSX")+aPreFat[nLoop]))
	
	// Percorre tabela de relacionamento
	While !FSX->(Eof()) .and. FSX->FSX_FILIAL+FSX->FSX_IDPFAT == xFilial("FSX")+aPreFat[nLoop]
	
		FTR->(DbSeek(xFilial("FTR")+FSX->FSX_IDFAT))

		If aScan(aFaturas,{ |_aFat| _aFat[1]==FTR->(Recno())}) == 0 // Fatura ainda não selecionada?

			aAdd(aFaturas,{FTR->(Recno()),FTR->FTR_NUMFAT,FTR->FTR_STATUS}) // Adiciona fatura no array de cancelamento
			
		EndIf

		If aScan(aRelac,FSX->(Recno())) == 0 // Relacionamento não selecionado?
		
			aAdd(aRelac,FSX->(Recno())) // Adiciona recno no array de exclusão
			
		EndIf
	
		FSX->(DbSkip())
		
	EndDo

Next nLoop

nLenAux := Len(aFaturas)                                                                    

If nLenAux > 1 // Mais de uma fatura a ser cancelada (distribuição)

	If aScan(aFaturas, { | _aFat | _aFat[3]=="3" .or. _aFat[3] == "4"}) > 0
	
		MsgStop(If(nTipo==1,STR0024, ; // "Não é possível efetuar o cancelamento, pois uma ou mais faturas gerada(s) em virtude de Distribuição"
						STR0031) + ; // "Não é possível efetuar a exclusão, pois uma ou mais faturas gerada(s) em virtude de Distribuição"
					STR0025) // " já possui baixa no Contas a Receber"

		lCancela := .F.

	Else

		cMensagem := If(nTipo==1,STR0018,STR0032) + ; // "O cancelamento da Fatura "###"A Exclusão da Fatura "
					 	aFaturas[1][2] + ;
					 	 If(nTipo==1,STR0019,STR0033) // #####" implicará também no cancelamento da(s) Fatura(s) "###" implicará também na exclusão da(s) Fatura(s) "
	
		For nLoop := 2 to nLenAux
		
			cMensagem += aFaturas[nLoop][2]+ ", "
			
		Next nLoop
		
		cMensagem += STR0020+chr(10)+chr(13) // "gerada(s) em virtude de Distribuição de Faturas."
		cMensagem += If(nTipo==1,STR0016,STR0034) // "Confirma cancelamento da Fatura?"###"Confirma a exclusão da Fatura?"
	
		lCancela := MsgYesNo(cMensagem,STR0017) // cMensagem + "Atenção!"
		
	EndIf
	
EndIf

If lCancela 	// Efetiva o cancelamento

	Begin Transaction
	
		nLenAux := Len(aFaturas)

		// Tenta fazer a baixa de todos os titulos no contas a receber

		aEval(aFaturas, { | _aFat | ;
								FTR->(DbGoTo(_aFat[1])),;
								lCancela := If(lCancela,GVM016BxCR(nTipo),lCancela) } ) // Chama função de baixa do contas a receber

		If lCancela // Não houve erros na baixa do contas a receber

			// Verifica lancamentos padrao
			If lLancPad74 .Or. lLancPad75 .Or. lLancPad76 .Or. lLancPad77
			
				If (nHdlPrv := HeadProva(cLoteFat,"GAVM016",Subs(cUsuario,7,6),@cArqFat)) <= 0

					HELP(" ",1,"HDLNAOGERA")
					lCancela := .F.
					
				Else
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³  Posiciona numero do lote para lancamentos do fatur. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cLoteFat := If(SX5->(DbSeek(cFilial+"09FAT")),Trim(X5Descri()),"FAT ")
					
				EndIf
			
			EndIf
			
		EndIf
		
		// Não houve erros na geracao do Header de contabilizacao
		If lCancela

			nLenAux := Len(aRelac)
			
			For nLoop := 1 to nLenAux // Percorre array de relacionamentos
	
				FSX->(DbGoTo(aRelac[nLoop])) // Posiciona registro
				FSX->(RecLock("FSX",.F.)) // Trava registro para atualização
				FSX->(DbDelete()) // Exclui registro de relacionamento
				FSX->(MsUnLock()) // Destrava registro
				
			Next nLoop
								
			FSX->(FkCommit()) // Aplica atualizaçães para controle de integridade referencial
					
			FSP->(DbOrderNickName("FSP_IDPFAT"))
			FTP->(DbOrderNickName("FTP_IDPFAT"))
			FSL->(DbOrderNickName("FSL_IDPFAT"))
			FSI->(DbOrderNickName("FSI_IDPFAT"))
			FSR->(DbOrderNickName("FSR_IDPFAT"))
	        FS4->(DbOrderNickName("FS4_NUMFAT"))
			
			aRecsFS4 := {}

			// Atualiza tabela de condicoes financeiras
			aEval(aFaturas, { | _aFat |,;
									cFatAux := _aFat[2],;
									FS4->(DbSeek(xFilial("FS4")+cFatAux)),;
									FS4->(DbEval( { || aAdd(aRecsFS4,FS4->(Recno())) }, Nil, ;
														{ || FS4->FS4_FILIAL+FS4->FS4_NUMFAT == xFilial("FS4")+cFatAux },;
														Nil, Nil, .T. )) } )
											
			aEval(aRecsFS4, { | _nRec | ;
									FS4->(DbGoTo(_nRec)),;
									FS4->(RecLock("FS4",.F.)),;
									FS4->FS4_DTFAT := ctod("  /  /  "),;
									FS4->FS4_NUMFAT := "" ,;
									FS4->(MsUnlock()) } )
			

			nLenAux := Len(aPreFat)
			
			For nLoop := 1 to nLenAux // Percorre array de pre-faturas
			
				FSP->(DbSeek(xFilial("FSP")+aPreFat[nLoop])) // Posiciona no registro de pre-fatura

				aRecApo := {}

				FSL->(DbSeek(xFilial("FSL")+aPreFat[nLoop])) // Posiciona no primeiro apontamento de horas da pre-fatura				
	
				FSL->(DbEval( { || aAdd(aRecApo,FSL->(Recno())) }, Nil, ;
									{ || FSL->FSL_FILIAL+FSL->FSL_IDPFAT == xFilial("FSL")+aPreFat[nLoop] }, Nil, Nil, .T. ))

				// Percorre tabela de honorários
				For nLoopAux := 1 To Len(aRecApo)
				
					FSL->(DbGoTo(aRecApo[nLoopAux]))

					FSL->(RecLock("FSL",.F.)) // Trava registro para atualização
					FSL->FSL_FFATU := "2" // Atualiza flag de fatura para não faturado
					FSL->FSL_DATFAT := ctod(" ")
					If FSP->FSP_ORIGEM = "GAVM027" // Pre-fatura avulsa, elimina o relacionamento pois vai ser deletada
						FSL->FSL_IDPFAT := " "
					EndIf
					
					FSL->(MsUnLock()) // Destrava registro

					If lLancPad75 // Estorno item de honorarios
					
						nTotalCtb += DetProva(nHdlPrv,"975","GAVM016",cLoteFat)
					
						If lUsaFlag
						
							aAdd(aFlagCTB,{"FSL_DTLCFT",ctod(" "),"FSL",FSL->(Recno()),0,0,0})
													
						Else
						
							FSL->(RecLock("FSL",.F.))
							FSL->FSL_DTLCFT := ctod(" ")
							FSL->(MsUnlock())
							
						EndIf
					
					EndIf

					FSL->(DbSkip())
					
				Next nLoopAux
				
				aRecApo := {}

				FSI->(DbSeek(xFilial("FSI")+aPreFat[nLoop])) // Posiciona no primeiro apontamento de despesas da pre-fatura
				
				FSI->(DbEval( { || aAdd(aRecApo,FSI->(Recno())) }, Nil, ;
									{ || FSI->FSI_FILIAL+FSI->FSI_IDPFAT == xFilial("FSI")+aPreFat[nLoop] }, Nil, Nil, .T. ))

				For nLoopAux := 1 To Len(aRecApo)
				
					FSI->(DbGoTo(aRecApo[nLoopAux]))
								
					FSI->(RecLock("FSI",.F.)) // Trava registro para atualização
					FSI->FSI_FFATU := "2" // Atualiza flag de fatura para não faturado
					FSI->FSI_DATFAT := ctod(" ")
					If FSP->FSP_ORIGEM = "GAVM027" // Pre-fatura avulsa, elimina o relacionamento pois vai ser deletada
						FSI->FSI_IDPFAT := " "
					EndIf
					FSI->(MsUnLock()) // Destrava registro
					
					If lLancPad76 // Estorno item de despesas
					
						nTotalCtb += DetProva(nHdlPrv,"976","GAVM016",cLoteFat)
					
						If lUsaFlag
						
							aAdd(aFlagCTB,{"FSI_DTLCFT",ctod(" "),"FSI",FSI->(Recno()),0,0,0})
													
						Else
						
							FSI->(RecLock("FSI",.F.))
							FSI->FSI_DTLCFT := ctod(" ")
							FSI->(MsUnlock())
							
						EndIf
					
					EndIf

					If aScan(aRefFTI,FSI->FSI_REFER) == 0 // O grupo da despesa ainda não consta da relação de rev. de status
					
						aAdd(aRefFTI,FSI->FSI_REFER)
						
					EndIf

					FSI->(DbSkip())
					
				Next nLoopAux
					  
   			aRecApo := {}
	
				FSR->(DbSeek(xFilial("FSR")+aPreFat[nLoop])) // Posiciona no primeiro apontamento de eventos da pre-fatura
				
				FSR->(DbEval( { || aAdd(aRecApo,FSR->(Recno())) }, Nil, ;
									{ || FSR->FSR_FILIAL+FSR->FSR_IDPFAT == xFilial("FSR")+aPreFat[nLoop] }, Nil, Nil, .T. ))

				For nLoopAux := 1 To Len(aRecApo)
				
					FSR->(DbGoTo(aRecApo[nLoopAux]))
				
					FSR->(RecLock("FSR",.F.)) // Trava registro para atualização
					FSR->FSR_FFATU := "2" // Atualiza flag de fatura para não faturado
					FSR->FSR_DATFAT := ctod(" ")
					If FSP->FSP_ORIGEM = "GAVM027" // Pre-fatura avulsa, elimina o relacionamento pois vai ser deletada
						FSR->FSR_IDPFAT := " "
					EndIf
					
					FSR->(MsUnLock()) // Destrava registro
					
					If lLancPad77 // Estorno item de honorarios
					
						nTotalCtb += DetProva(nHdlPrv,"977","GAVM016",cLoteFat)
					
						If lUsaFlag
						
							aAdd(aFlagCTB,{"FSR_DTLCFT",ctod(" "),"FSR",FSR->(Recno()),0,0,0})
													
						Else
						
							FSR->(RecLock("FSR",.F.))
							FSR->FSR_DTLCFT := ctod(" ")
							FSR->(MsUnlock())
							
						EndIf
					
					EndIf
					
					FSR->(DbSkip())
					
				Next nLoopAux
				
				If AllTrim(FSP->FSP_ORIGEM)=="GAVM027" // Tem que excluir controle

					aRecFTP := {}

					FTP->(DbSeek(xFilial("FTP")+aPreFat[nLoop])) // Posiciona no registro de pre-fatura
	
					FTP->(DbEval( { || aAdd(aRecFTP,FTP->(Recno())) }, Nil, ;
										{ || xFilial("FTP")+aPreFat[nLoop] == FTP->FTP_FILIAL + FTP->FTP_IDPFAT },;
										Nil, Nil, .T. ))

					aEval(aRecFTP,{ | _nRec | ;
										FTP->(DbGoTo(_nRec)),;
										FTP->(RecLock("FTP",.F.)),;
										FTP->(DbDelete()),;
										FTP->(MsUnlock()) } )
										
					FTP->(FkCommit())
					
				EndIf

				FSP->(RecLock("FSP",.F.)) // Trava registro para atualização
				If AllTrim(FSP->FSP_ORIGEM) == "GAVM027" // Fatura avulsa
					FSP->(DbDelete())
				Else
					FSP->FSP_STATUS := "2" // Atualiza status para liberada para faturamento
				EndIf
				FSP->(MsUnLock()) // Destrava registro

			Next nLoop
			
			If lLancPad74 // Contabilizacao de estorno de cabecalho

				For nLoop := 1 To Len(aFaturas)
				
					FTR->(DbGoTo(aFaturas[nLoop][1]))

					nTotalCtb += DetProva(nHdlPrv,"974","GAVM016",cLoteFat)
				
					/* 03/08/2007 - Roberto - Alteracao para permitir a contabilizacao off-line dos cancelamentos */
					If nTipo == 1 // Cancelamento, vai limpar flag (nao e necessario na exclusao)

						If lUsaFlag
						
							aAdd(aFlagCTB,{"FTR_DTLNCA",dDataBase,"FTR",FTR->(Recno()),0,0,0})
													
						Else
						
							FTR->(RecLock("FTR",.F.))
							FTR->FTR_DTLNCA := dDataBase
							FTR->(MsUnlock())
							
						EndIf
						
					EndIf
				
				Next nLoop
				
			EndIf

			If nTipo == 1 // Cancelamento
			
				aEval(aFaturas, { | _aFat | ;
									FTR->(DbGoTo(_aFat[1])),;	// Posiciona registro de fatura
									FTR->(RecLock("FTR",.F.)),; // Trava registro para atualização
									FTR->FTR_STATUS := "2",; // Atualiza status para cancelado
									FTR->FTR_DTCANC := dDataBase,; // Atualiza data de cancelamento
									FTR->(MsUnLock()) } ) // Destrava registro

			Else // // Exclusao, vai apagar agora os registros da FTR

				aEval(aFaturas, { | _aFat | ;
							FTR->(DbGoTo(_aFat[1])),;	// Posiciona registro de fatura
							FTR->(RecLock("FTR",.F.)),; // Trava registro para atualização
							FTR->(DbDelete()),; // Exclui o registro
							FTR->(MsUnLock()) } ) // Destrava registro
							
			EndIf
			
			FTR->(FkCommit())
			
		Else // Houve problema no cancelamento do ctas. receber ou na geracao do header de contabilizacao
		
			DisarmTransaction()
			
		EndIf
		
		If nTotalCtb > 0 // Houve contabilizacao
		
			RodaProva(nHdlPrv,nTotalCTB)
			cA100Incl(cArqFat,nHdlPrv,3,cLoteFat,lMostraLC,lAglutLC,,,,aFlagCTB)

		EndIf
		
	End Transaction
								
	// Reverte grupo de despesas, se já estava com status de "Faturado"  

	FTI->(DbOrderNickName("FTI_CODIGO"))

	aEval(aRefFTI, { | _cRef | ;
							FTI->(DbSeek(xFilial("FTI")+_cRef)), ;
							FTI->(RecLock("FTI",.F.)), ;
							FTI->FTI_STATUS := GAVStGrDes(FTI->FTI_CODIGO), ;
							FTI->(MsUnlock())	 } )

EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM016LEG  | Autor ³ Alexandre B. Silva  ³ Data ³22/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status das faturas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM016LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM016                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM016LEG  

Local aLegenda := { 	{"BR_VERDE_OCEAN", 	STR0013 },; //"Fatura em Aberto"
							{"BR_PRETO_OCEAN", 	STR0014 },; //"Fatura Cancelada"
							{"BR_AZUL_OCEAN", 	STR0026}, ; // "Baixada Parcialmente"
							{"BR_VERMELHO_OCEAN",STR0027} } // "Baixada Totalmente"

BrwLegenda( STR0015, STR0012, aLegenda )	 //"Status de Faturas"###"Legenda"

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  Alexandre B. Silva  ³Data³ 22/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1 para cancelamento de faturas       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1

PutSx1(cPerg, "01",STR0003,STR0003,STR0003,"mv_ch1","C",06,0,0,"G",;
					"","FTR","","","mv_par01") // 	"Fatura De :"       
					
PutSx1(cPerg, "02",STR0004,STR0004,STR0004,"mv_ch2","C",06,0,0,"G",;
					"","FTR","","","mv_par02") 	 // 	"Fatura Até:"
					
PutSx1(cPerg, "03",STR0005,STR0005,STR0005,"mv_ch3","C",06,0,0,"G",;
					"","SA1","","","mv_par03") //  "Cliente de  :"
					
PutSx1(cPerg, "04",STR0006,STR0006,STR0006,"mv_ch4","C",02,0,0,"G",;
					"","   ","","","mv_par04") 	 // 	"Loja De     :"
					
PutSx1(cPerg, "05",STR0007,STR0007,STR0007,"mv_ch5","C",06,0,0,"G",;
					"","SA1","","","mv_par05") 	// "Cliente Até :"
					
PutSx1(cPerg, "06",STR0008,STR0008,STR0008,"mv_ch6","C",02,0,0,"G",;
					"","   ","","","mv_par06") 	 // 	"Loja Até    :"
					
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM016BxCR | Autor ³ Alexandre B. Silva  ³ Data ³07/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua baixa do(s) títulos da(s) fatura(s) no Contas a     ³±±
±±³          ³ Receber                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM016BxCr(nTipo)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM016                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametro: nTipo => Indica a operacao a ser feita: 1=Baixar o titulo por cancelamento;2=Excluir o titulo
*/
Static Function GVM016BxCR(nTipo)

Local lRet			:= .T.
Local aArea			:= GetArea()
Local cQuery		:= ""
Local aTributos		:= {}
Local aStruSE1		:= SE1->(DbStruct())
// Variavel para verificar se o sistema esta tratando a lei 10925.
Local lContrAbt := !Empty( SE1->( FieldPos( "E1_SABTPIS" ) ) ) .AND. !Empty( SE1->( FieldPos( "E1_SABTCOF" ) ) ) .AND. !Empty( SE1->( FieldPos( "E1_SABTCSL" ) ) )

Private lMsHelpAuto := .T. 
Private lMsErroAuto := .F. 
Private lc050Auto   := .T. // Indica que eh uma rotina automatica.

// Verifica se a área temporária já está aberta
If Select("TMPSE1") > 0

	TMPSE1->(DbCloseArea())
	
EndIf

cQuery := "Select E1_FILIAL, E1_PREFIXO, E1_NUM, E1_SERIE, E1_PARCELA, E1_TIPO, E1_SALDO, "
cQuery += "       E1_CLIENTE, E1_LOJA, E1_EMISSAO, E1_VALLIQ, E1_MOEDA, R_E_C_N_O_ NUMREC "
cQuery += "  From " + RetSqlName("SE1") + " SE1 "
cQuery += " Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "   And SE1.E1_PREFIXO = '" + FTR->FTR_PREFIX + "' "
cQuery += "   And SE1.E1_NUM = '" + FTR->FTR_NUMFAT + "' "
cQuery += "   And SE1.E1_TIPO = '" + FTR->FTR_TIPO + "' "
cQuery += "   And SE1.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"TRBSE1", .F., .F. )

aEval(aStruSE1,{ | _Stru | If(_Stru[2] != "C",TcSetField("TRBSE1",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
TcSetField('TRBSE1','NUMREC','N',12,0)

TRBSE1->(DbGoTop())

While !TRBSE1->(Eof())

	aTitulos := {}

	If nTipo == 1 // Cancelamento

		// Cria o array para baixar o título a receber quando houver o cancelamento de fatura no GAV
		
		//Baixa Titulos a Receber
		
		AADD(aTitulos , {"E1_NUM"		,TRBSE1->E1_NUM		,NIL})
		AADD(aTitulos , {"E1_PREFIXO"	,TRBSE1->E1_PREFIXO	,NIL})
		AADD(aTitulos , {"E1_SERIE"		,TRBSE1->E1_SERIE	,NIL})
		AADD(aTitulos , {"E1_PARCELA"	,TRBSE1->E1_PARCELA	,NIL})
		AADD(aTitulos , {"E1_TIPO"		,TRBSE1->E1_TIPO	,NIL})
		AADD(aTitulos , {"E1_CLIENTE"	,TRBSE1->E1_CLIENTE	,NIL})
		AADD(aTitulos , {"E1_LOJA"		,TRBSE1->E1_LOJA	,NIL})
		AADD(aTitulos , {"AUTMOTBX"		,"CNF"				,Nil})
		AADD(aTitulos , {"AUTBANCO"		,"001"				,Nil})
		AADD(aTitulos , {"AUTAGENCIA"	,"001  "			,Nil})
		AADD(aTitulos , {"AUTCONTA"		,"001       "		,Nil})
		AADD(aTitulos , {"AUTDTBAIXA"	,dDataBase			,Nil})
		AADD(aTitulos , {"AUTDTCREDITO"	,dDataBase			,Nil})
		AADD(aTitulos , {"AUTHIST"		,STR0021			,Nil}) // 'Baixa por Cancelamento de Fatura'
		AADD(aTitulos , {"AUTDESCONT"	,0					,Nil})
		AADD(aTitulos , {"AUTACRESC"	,0					,Nil})
		AADD(aTitulos , {"AUTDECRESC"	,0					,Nil})
		AADD(aTitulos , {"AUTMULTA"		,0					,Nil})
		AADD(aTitulos , {"AUTJUROS"		,0					,Nil})
		AADD(aTitulos , {"AUTVALREC"	,TRBSE1->E1_VALLIQ	,Nil})
		//Quando o titulo nao for em real
		If TRBSE1->E1_MOEDA != 1
	
			AADD(aTitulos , {"AUTTXMOEDA"	, 3				,Nil })
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa a Baixa do Titulo                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSExecAuto({|x, y| FINA070(x, y)}, aTitulos, 3)
		
		If  lMsErroAuto
	
			MostraErro()
		                 
		 	lRet := .F.
		 	
		Else
		
			//Atualizo Saldo das Duplicatas em clientes, valor acumulado e saldo bancario
			SE1->(DbGoTo(TRBSE1->NUMREC))
			FaAvalSE1(2,"GAVM016")
	
			If lContrAbt // Trata lei 10925
			
				//Limpo referencias de apuracao de impostos.
				aRecSE1 := FImpExcTit("SE1",TRBSE1->E1_PREFIXO,TRBSE1->E1_NUM,TRBSE1->E1_PARCELA,;
												TRBSE1->E1_TIPO,TRBSE1->E1_CLIENTE,TRBSE1->E1_LOJA)
		
				aEval(aRecSE1, { | _nRec | SE1->(DbGoTo(_nRec)), FaAvalSE1(4) } )
		
				FImpExcSFQ("SE1",TRBSE1->E1_PREFIXO,TRBSE1->E1_NUM,TRBSE1->E1_PARCELA,;
								TRBSE1->E1_TIPO,TRBSE1->E1_CLIENTE,TRBSE1->E1_LOJA)		
			
			EndIf
	
		EndIf
		
	Else // Exclusao do titulo
	
		AADD(aTitulos , {"E1_PREFIXO"		,TRBSE1->E1_PREFIXO	,NIL})
		AADD(aTitulos , {"E1_NUM"			,TRBSE1->E1_NUM		,NIL})
		AADD(aTitulos , {"E1_PARCELA"		,TRBSE1->E1_PARCELA	,NIL})
		AADD(aTitulos , {"E1_TIPO"			,TRBSE1->E1_TIPO	,NIL})

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa a Exclusão do Titulo                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSExecAuto({|x,y| FINA040(x,y)},aTitulos,5)
		
		If  lMsErroAuto
	
			MostraErro()
		                 
		 	lRet := .F.
		 	
		EndIf

	EndIf

	TRBSE1->(DbSkip())

EndDo

TRBSE1->(DbCloseArea())

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerBaixaE1 | Autor ³ Alexandre B. Silva  ³ Data ³09/02/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica baixa do(s) títulos da(s) fatura(s) no Contas a   ³±±
±±³          ³ Receber                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VerBaixaE1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM016                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerBaixaE1

Local lRet := .T.
Local aArea := GetArea()

Local cQuery := ""

cQuery := "Select Count(*) TOTAL "
cQuery += "  From " + RetSqlName("SE1") + " SE1 "
cQuery += " Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "   And SE1.E1_PREFIXO = '" + FTR->FTR_PREFIX + "' "
cQuery += "   And SE1.E1_NUM = '" + FTR->FTR_NUMFAT + "' "
cQuery += "   And SE1.E1_TIPO = '" + FTR->FTR_TIPO + "' "
cQuery += "   And (    (Round(SE1.E1_SALDO,2)=0) "
cQuery += "         Or (Round(E1_SALDO,2) = Round(E1_VALOR,2) And E1_NUMBOR <> ' ') "
cQuery += "         Or (Round(E1_SALDO,2) <> Round(E1_VALOR,2)) "
cQuery += "         Or (Round(E1_SALDO,2) = Round(E1_VALOR,2) And E1_SITUACA = 'F') ) "
cQuery += "   And SE1.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select("TRBSE1") > 0
	TRBSE1->(DbCloseArea())
EndIf

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"TRBSE1", .F., .F. )
TcSetField("TRBSE1","TOTAL","N",10,0)

lRet := TRBSE1->TOTAL == 0

TRBSE1->(DbCloseArea())

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local aRotina := {	{ STR0009,"gvm016Pesq"	, 0, 1, 0},;  		//"Pesquisar"
								{ STR0010,"GVM016Vis"	, 0, 2, 0},;  //"Visualizar"
								{ STR0011,"GVM016Canc"	, 0, 0, 0},;  //"Cancelar"
								{ STR0028,"GVM016Exc"	, 0, 5, 0},;  // "Excluir"
								{ STR0012,"GVM016Leg"	, 0, 0, 0 } } // "Legenda"
								
Return aRotina