#include "protheus.ch"
#include "gavm003.ch"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definições das posições do array com informação das pré-faturas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define _TAMARRAYPF 	4

#define _PFRECNO	1 // Recno da pre-fatura
#define _PFNUMPFA	2 // Numero da pre-fatura
#define _PFIDPFAT	3 // Id da Pre-fatura
#define _PFPONT		4 // Ponteiro para array de aglutinação

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definições das posições do array com informação das faturas     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define _TAMARRAYFT		14

#define _FTCODCLI		1 // Codigo do cliente
#define _FTLOJA  		2 // Loja do cliente
#define _FTCONTAT		3 // Codigo do contato
#define _FTNATURE		4 // Natureza
#define _FTMOEDA		5 // Moeda
#define _FTVLRHON		6 // Valor dos Honorários
#define _FTVLRDES		7 // Valor das Despesas
#define _FTVLREVE		8 // Valor dos Eventos Contratuais
#define _FTVLREVD		9 // Valor dos Eventos de Despesas
#define _FTVLRCFI		10 // Valor das Condições Financeiras
#define _FTABATSU		11 // Valor do abatimento suplementar
#define _FTCNDPAG		12 // Condição de pagamento
#define _FTDISTRI		13 // Código da distribuição de contratos (FTN), quando houver
#define _FTCNDFIN		14	// Codigo da condicao financeira para comparacao de aglutinacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com os dados de impostos		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define _ITAMARRAY		6

#define _IIRRF			1 // Elemento com o valor do IRRF
#define _IISS			2 // Elemento com o valor do ISS
#define _IINSS			3 // Elemento com o valor do INSS
#define _ICSLL			4 // Elemento com o valor do CSLL
#define _IPIS			5 // Elemento com o valor do PIS
#define _ICOFINS		6 // Elemento com o valor do COFINS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definições das posições do array com informação de adiantamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define _TAMARRAYRA 6

#define _RANUMFAT		1 // Numero da fatura que gerou o titulo 
#define _RASALDO 		2 // Saldo do titulo
#define _RARECTIT		3 // Recno do titulo no SE1
#define _RATIPENT		4 // Tipo de Entidade que gerou o titulo (1=Cliente,2=Contrato,3=Assunto)
#define _RACODENT		5 // Codigo da Entidade que gerou o titulo
#define _RATIPAPO		6 // Tipo de apontamentos que pode ser abatido pela RA (1=Honorarios,2=Despesas,3=Ambos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM003   ºAutor  ³Alexandre B. Silva  º Data ³  14/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de geração de  faturas.                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVM003()

Local cFiltro 	:= ""
Local aIndFSP	:= {}
Local lGVM003FL	:= ExistBlock("GVM003FL")
Local cFilAux	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição de variáveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := 	MenuDef()

PRIVATE cCadastro	:= STR0015 // "Manutenção de Faturas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga

Private cPerg 	:= 'GVM03A' // Pergunta padrão (SX1).

Private bFiltro	:= {|| }

Private aRecFSP	:= {}

// Privates para Lancamentos Contabeis
Private lMostraLC	:= .F.
Private lAglutLC	:= .F.
Private lOnLineLC	:= .F.

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Pre-fatura De                            ³
³ mv_par02        //  Pre-fatura Ate                           ³
³ mv_par03        //  Cliente De                               ³
³ mv_par04        //  Loja    De                               ³
³ mv_par05        //  Cliente Ate                              ³
³ mv_par06        //  Loja Ate                                 ³
³ mv_par07        //  Aglutina por cliente  (1) ou não   (2)   ³
³ mv_par08        //  Somente Liberadas? Sim(1) ou não   (2)   ³
| mv_par09  	  // Lan‡.Contab.On-Line? Sim(1) ou não  (2)   ³
³ mv_par10        //  Aglut. Lan‡amentos ? Sim(1) ou não (2)   ³
³ mv_par11        //  Mostra Lanç. Contab ?  Sim(1) ou não (2) ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! AmIIn(65)
	Return .F.
endif

If !Pergunte(cPerg,.T.)
	Return NIL
EndIf

lOnLineLC	:= mv_par09 == 1
lAglutLC	:= mv_par10 == 1
lMostraLC	:= mv_par11 == 1

If lOnLineLC .and. __TTSInUse
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	HELP(" ",1,"460TTSLANC")
	Return(.T.)
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := "FSP_FILIAL == '" + xFilial("FSP") + "' .and. "
cFiltro += "FSP_NUMPFA >= '" + mv_par01 + "' .and. "
cFiltro += "FSP_NUMPFA <= '" + mv_par02 + "' .and. "
cFiltro += "FSP_CODCLI >= '" + mv_par03 + "' .and. " 
cFiltro += "FSP_CODCLI <= '" + mv_par05 + "' .and. " 
cFiltro += "FSP_LOJA >= '"  + mv_par04 + "' .and. "
cFiltro += "FSP_LOJA <= '"  + mv_par06 + "' .and. "
cFiltro += If(mv_par08==1,"FSP_STATUS == '2' .and. ","")
cFiltro += If(GetNewPar("MV_GAVVSVL","1")=="2","FSP_STATUS != '4' ",".T. ")

If lGVM003FL .And. ValType(cFilAux := ExecBlock("GVM003FL",.F.,.F.,cFiltro)) == "C"

	cFiltro += " " + cFilAux
	
EndIf

bFiltro := {|| FilBrowse( "FSP", @aIndFSP, @cFiltro ) }

MsAguarde({ || Eval(bFiltro) },STR0016) // "Aguarde. Filtrando registros."

FSP->(DbGoTop())

If FSP->(Eof())

	MsgStop(STR0037) // "Não existem Pré-Faturas liberadas para faturamento que atendam aos parâmetros informados."

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Envia para processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MarkBrow("FSP","FSP_OK","FSP_STATUS<>'2'",,,GetMark(,"FSP","FSP_OK"),"GVM003MAll()",,,,"GVM003Mark()")
	
EndIf

EndFilBrw("FSP",aIndFSP)

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM003MAll  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 13/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, de todos os registros do Browse      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003MAll()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM003MAll()

Local aAreaFSP	:= FSP->(GetArea())

FSP->(DbSeek(xFilial("FSP")))

While !FSP->(Eof()) .and. FSP->FSP_FILIAL == xFilial("FSP")
	
	GVM003Mark()
	
	FSP->(DbSkip())
	
Enddo

RestArea(aAreaFSP)

MarkBRefresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM003Mark  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 13/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, do registro atual do Browse          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003Mark()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM003Mark()

Local cMarca 	:= ThisMark()
Local nPosRec	:= 0
Local nTamOK	:= TamSX3("FSP_OK")[1]

If FSP->FSP_STATUS == "2" // Só grava marca para as pre-faturas liberadas para faturamento
	
	FSP->(RecLock("FSP",.F.))
	
	If FSP->(IsMark("FSP_OK",cMarca))
		
		FSP->FSP_OK := Space(nTamOK)
		
		nPosRec := aScan(aRecFSP,{|x| x[1] == FSP->(Recno()) } )
		aDel(aRecFSP,nPosRec)
		aSize(aRecFSP,Len(aRecFSP)-1)
		
	Else
		
		FSP->FSP_OK := cMarca
		
		aAdd(aRecFSP,Array(_TAMARRAYPF))
		
		aRecFSP[Len(aRecFSP)][_PFRECNO]	:= FSP->(Recno()) // Recno para agilizar posicionamento
		aRecFSP[Len(aRecFSP)][_PFNUMPFA]:= FSP->FSP_NUMPFA // Numero da pre-fatura
		aRecFSP[Len(aRecFSP)][_PFIDPFAT]:= FSP->FSP_IDPFAT // Id da pre-fatura
		aRecFSP[Len(aRecFSP)][_PFPONT]	:= 0  // Ponteiro para aglutinação (utilizado na rotina de geração)
		
	EndIf
	
	FSP->(MsUnlock())
	
EndIf

MarkBRefresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM003Pesq | Autor ³ Alexandre B. Silva  ³ Data ³13/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa pré-faturas                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003Pesq()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM003                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM003Pesqui( cAlias, nReg, nOpc)

Local nOrder := FSP->(IndexOrd())
Local nRecno

AxPesqui(cAlias,nReg,nOpc)

nRecno := FSP->(Recno())
FSP->(DbSetOrder(nOrder))
MsAguarde({ || eval(bFiltro) },STR0016) // "Aguarde. Filtrando registros."
FSP->(DbGoto(nRecno))

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM003Fatu | Autor ³ Alexandre B. Silva  ³ Data ³14/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de Faturas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003Fatu()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM003                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM003Fatu()

Local oProcess

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia para processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oProcess	:=	MsNewProcess():New({|| GVM003Gera(oProcess) })
oProcess:Activate()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM003Gera | Autor ³ Alexandre B. Silva  ³ Data ³14/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de Faturas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003Gera(oProcess)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM003                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM003Gera(oProcess)

Local aArea			:= BMKArea("FTN,FSN,FSP,FSI,FSL,FSR,FTI,FSC,FTH")
Local nLenRecFSP	:= Len(aRecFSP)
Local nLoop			:= 0
Local nLoop2		:= 0
Local aParcelas		:= {}
Local aParcHon		:= {}
Local aParcDes		:= {}
Local aParcEve		:= {}
Local aParcEvD		:= {}
Local aParcCFi		:= {}
Local aParcAux		:= {}
Local lDivImp		:= .T. // Divisao de impostos nas parcelas do titulo no financeiro
Local cIdFat		:= ""
Local cNumFat		:= "" //Left(GetNewPar("MV_GAVNRFT",""),TamSX3("FTR_NUMFAT")[1]) // Numero da proxima fatura
Local cPrefixo		:= GetNewPar("MV_GAVPRCR","") // Prefixo padrão do título
Local cTipoTit		:= Left(GetNewPar("MV_GAVTPCR",Space(TamSX3("E1_TIPO")[1])),TamSX3("E1_TIPO")[1]) // Tipo de título padrão

Local nVlrMinimo 	:= GetNewPar("MV_GAVVMIN",0) // Valor mínimo para faturamento
Local nVlrComp		:= 0 // Valor minimo de comparacao (cliente ou parametro)
Local nVlrMinH		:= 0 // Valor minimo honorarios
Local nVlrMinD		:= 0 // Valor minimo despesas
Local lMinCliH		:= SA1->(FieldPos("A1_GVFHMIN")) > 0 // Verifica se existe o campo de valor minimo honor. no SA1
Local lMinCliD		:= SA1->(FieldPos("A1_GVFDMIN")) > 0 // Verifica se existe o campo de valor minimo desp. no SA1
Local lUsaMinCli	:= .F.
Local aCliVlr		:= {} // Array de buffer para armazenar clientes e valores minimos
Local nPosCliVlr	:= 0 // Ponteiro do array de buffer

Local lErro			:= .F.
Local aRecFTI		:= {} // Array com os Recnos da FTI para verificação/atualização de status para faturado
Local nLenRecFTI	:= 0
Local nIndFTI		:= 0
Local lFat			:= .T.
Local aLogErr    	:= {}          
Local nLenFatur		:= 0 // Tamanho do array de capas de fatura
Local aFatura		:= {} // Array de capas de faturas
Local nPosFat		:= 0 // Ponteiro para capa de faturas
Local cCodDist		:= "" // Código da distribuição de contratos
Local nInicio		:= 1 // Posição de início para aScan
Local lAchouFat		:= .F. // Flag para indicar se encontrou fatura para aglutinação
Local nLenFtMin		:= 0 // Tamanho do array de Faturas abaixo do valor mínimo
Local aFatVlMin		:= {} // Array temporário com as faturas em fase de montagem que estão abaixo do valor mínimo
Local cMensagem		:= "" // Variável temporária para mensagens de aviso ou geração de log
Local nContPF		:= 0 // Acumulador do número de pre-faturas em uma determinada fatura (1 significa não aglutinada)
Local aTotDistri	:= {0,0,0,0,0,0} // Valor total distribuido, para ajuste da última parcela
Local nPercHon		:= 0.00 // Percentual já distribuído de honorários (para consolidar última parcela)
Local nPercDesp		:= 0.00 // Percentual já distribuído de despesas (para consolidar última parcela)

Local lGVM003FT		:= ExistBlock("GVM003FT") // Verifica se existe P.E. para cálculo do número da fatura
Local lGVM003GR		:= ExistBlock("GVM003GR") // Ponto de entrada após a gravação das faturas
Local lGVM003DF		:= ExistBlock("GVM003DF") // Ponto de Entrada para selecao de distribuicao de faturas
Local cAuxRetPE		:= "" // Variável auxiliar que recebe o retorno do P.E.

Local lHono			:= .T. // Variável auxiliar para verificar se honorários fazem parte da distribuição
Local lDesp			:= .T. // Variável auxiliar para verificar se despesas fazem parte da distribuição

// Controle de compensação automática de títulos com adiantamentos (1=Automática,2=Manual)
Local lCompAut		:= (GetNewPar("MV_GAVCMPA","1") == "1")
Local aRecnoFTR		:= {} // Array para armazenar recnos das faturas geradas, para chamar a função de compensacao automatica
Local aIdFTR		:= {} // Array para armazenar ID's, posteriormente liberados

// Controle de lancamentos contabeis
Local lLancPad70	:= lOnLineLC .And. VerPadrao("970") // LP Cabeçalho de Fatura
Local lLancPad71	:= lOnLineLC .And. VerPadrao("971") // LP Itens (honorários)
Local lLancPad72	:= lOnLineLC .And. VerPadrao("972") // LP Itens (despesas)
Local lLancPad73	:= lOnLineLC .And. VerPadrao("973") // LP Itens (eventos)

Local nHdlPrv		:= 0
Local cLoteFat		:= ""
Local cArqFat		:= ""
Local nTotalLC		:= 0.00
Local aFlagCTB		:= {}
Local lUsaFlag 		:= GetNewPar("MV_CTBFLAG",.F.) .And. CtbInUse() // Utiliza flag contabil

If lLancPad70 .Or. lLancPad71 .Or. lLancPad72 .Or. lLancPad73

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Posiciona numero do lote para lancamentos do fatur. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLoteFat := If(SX5->(DbSeek(cFilial+"09FAT")),Trim(X5Descri()),"FAT ")

	If (nHdlPrv := HeadProva(cLoteFat,"GAVM003",Subs(cUsuario,7,6),@cArqFat)) <= 0
	
		HELP(" ",1,"HDLNAOGERA")
		Return .T.
		
	EndIf
	
EndIf

/*
If Empty(cNumFat)

	cNumIniFat := StrZero(1,TamSX3("FTR_NUMFAT")[1])

EndIf
*/
oProcess:SetRegua1(3)
oProcess:IncRegua1(STR0021) // Andamento Global

oProcess:SetRegua2(nLenRecFSP)

FSC->(DbOrderNickName("FSC_CODIGO"))
FTH->(DbOrderNickName("FTH_CODIGO"))
FSN->(DbOrderNickName("FSN_CODIGO"))
FTI->(DbOrderNickName("FTI_CODIGO"))
FT7->(DbOrderNickName("FT7_CODIGO"))
FSB->(DbOrderNickName("FSB_CODIGO"))
FTP->(DbOrderNickName("FTP_IDPFAT"))
FS4->(DbOrderNickName("FS4_CONTRA"))
SA1->(DbSetOrder(1))

// Percorre o array de pré-faturas selecionadas para inicializar montagem das capas de faturas
For nLoop := 1 to nLenRecFSP

	oProcess:IncRegua2(STR0022+" "+aRecFSP[nLoop][2]) // "Processando Pré-Fatura " ####

	FSP->(DbGoTo(aRecFSP[nLoop][_PFRECNO]))
	
	// Procura por codigo e sequencia de distribuição
	cCodDist := GVM003Dist(FSP->FSP_ENTIDA,FSP->FSP_CODENT)
	
	// Ponto de entrada para alteracao do codigo de distribuicao
	If lGVM003DF .And. ;
		ValType(cAuxRetPE := ExecBlock("GVM003DF",.F.,.F.,{cCodDist,FSP->FSP_ENTIDA,FSP->FSP_CODENT})) == "C"
		
		cCodDist := cAuxRetPE
		
	EndIf
	
	lAchouFat := .F.

	// Inicializa variaveis de comparacao de valores minimos
	nVlrComp 	:= 0
	nVlrMinH	:= 0
	nVlrMinD	:= 0
	lUsaMinCli	:= .F.

	If lMinCliH .or. lMinCliD // Valor minimo no cliente

		// Verifica se o cliente ja esta no buffer
		If (nPosCliVlr := aScan(aCliVlr,{ | _aCli | _aCli[1] == FSP->FSP_CODCLI+FSP->FSP_LOJA}) ) > 0
		
			nVlrMinH	:= aCliVlr[nPosCliVlr][2] // Valor minimo de honorarios
			nVlrMinD := aCliVlr[nPosCliVlr][3] // Valor minimo de despesas
			
		ElseIf SA1->(DbSeek(xFilial("SA1")+FSP->FSP_CODCLI+FSP->FSP_LOJA))
				
			nVlrMinH := If(lMinCliH,SA1->A1_GVFHMIN,0.00) // Valor Minimo de Honorarios
			nVlrMinD := If(lMinCliD,SA1->A1_GVFDMIN,0.00) // Valor Minimo de Despesas
			aAdd(aCliVlr,{SA1->A1_COD+SA1->A1_LOJA,nVlrMinH,nVlrMinD}) // Guarda cliente no buffer

		EndIf
		
		// Se existir valor minimo de honorarios ou despesas, usa valores do cliente
		If (lUsaMinCli := nVlrMinH + nVlrMinD > 0)   
		
			// Se nao houver valor de honorarios/eventos/cond.financeira, usa valor minimo de despesas
			If (FSP->FSP_VLRHON + FSP->FSP_VLEVCO + FSP->FSP_VLRCFI) == 0
			
				nVlrComp := nVlrMinD
				
			// Caso haja valor de hon. E de despesas, usa menor valor minimo 
			ElseIf (FSP->FSP_VLDESP + FSP->FSP_VLEVDE) > 0
			
				nVlrComp := If(nVlrMinH < nVlrMinD, nVlrMinH, nVlrMinD)
				
			// So existe valor de honorarios
			Else
			
				nVlrComp := nVlrMinH
				
			EndIf
		
		EndIf

	EndIf
	
	// Verifica se usa valor minimo do cliente ou do parametro global
	nVlrComp := If(lUsaMinCli,nVlrComp,nVlrMinimo)

	nInicio := 1

	// Se foi solicitada a aglutinação ou se a pré-fatura estiver abaixo do valor mínimo
	If mv_par07 == 1 .or. ;
		FSP->(FSP_VLRHON+FSP_VLDESP+FSP_VLEVCO+FSP_VLEVDE+FSP_VLRCFI-FSP->FSP_ABATSU) < nVlrComp

		// Varre array de faturas para verificar se existe alguma em que possa aglutinar a atual
		While nInicio <= nLenFatur .and. ;
				(nPosFat	:= aScan(aFatura, { | _Fat | ;
										_Fat[_FTCODCLI]+_Fat[_FTLOJA] == FSP->FSP_CODCLI+FSP->FSP_LOJA },nInicio ) ) > 0
									
			If lAchouFat := GVM003VFat(nPosFat,aFatura[nPosFat],aRecFSP[nLoop],cCodDist)
         	
				// Chama função para atualizar array de faturas abaixo do valor mínimo
				GVM003FMin(nPosFat,aFatura[nPosFat],aFatVlMin,nVlrComp)

         	Exit // Sai do loop
         	
    		EndIf
    		
    		nInicio := nPosFat + 1
    		
    	EndDo        
    	
    Else // Não foi solicitada aglutinação e o valor da pré-fatura é superior ao valor mínimo.
    		// Vai procurar por faturas que estejam abaixo do mínimo para verificar se pode ser utilizada como aglutinação
    		
    	nLenFtMin := Len(aFatVlMin)
    		
		For nLoop2 := 1 to nLenFtMin

			If lAchouFat := GVM003VFat(aFatVlMin[nLoop2],aFatura[aFatVlMin[nLoop2]],aRecFSP[nLoop],cCodDist)
         	
				// Chama função para atualizar array de faturas abaixo do valor mínimo
//				GVM003FMin(nPosFat,aFatura[aFatVlMin[nLoop2]],aFatVlMin,nVlrComp)
				GVM003FMin(nLoop2,aFatura[aFatVlMin[nLoop2]],aFatVlMin,nVlrComp)

         	Exit // Sai do loop               
         	
    		EndIf
				
		Next nLoop2		         	
								    	    		
    EndIf                                               
    
    If !lAchouFat // Não aglutinou a pré-fatura em nenhuma fatura pré-existente, vai criar uma nova
    
		FTP->(DbSeek(xFilial('FTP')+FSP->FSP_IDPFAT))

		aAdd(aFatura,Array(_TAMARRAYFT))
		
		nLenFatur := Len(aFatura)

		aFatura[nLenFatur][_FTCODCLI]	:= FSP->FSP_CODCLI
		aFatura[nLenFatur][_FTLOJA]		:= FSP->FSP_LOJA
		aFatura[nLenFatur][_FTCONTAT]	:= FSP->FSP_CONTAT
		aFatura[nLenFatur][_FTNATURE]	:= If(!Empty(FSP->FSP_NATHON),FSP->FSP_NATHON,FSP->FSP_NATDES)
		aFatura[nLenFatur][_FTMOEDA]	:= FSP->FSP_MOEDA
		aFatura[nLenFatur][_FTVLRHON]	:= FSP->FSP_VLRHON
		aFatura[nLenFatur][_FTVLRDES]	:= FSP->FSP_VLDESP
		aFatura[nLenFatur][_FTVLREVE]	:= FSP->FSP_VLEVCO  
		aFatura[nLenFatur][_FTVLREVD]	:= FSP->FSP_VLEVDE
		aFatura[nLenFatur][_FTVLRCFI]	:= FSP->FSP_VLRCFI
		aFatura[nLenFatur][_FTABATSU]	:= FSP->FSP_ABATSU
		aFatura[nLenFatur][_FTCNDPAG]	:= FSP->FSP_CNDPAG
		aFatura[nLenFatur][_FTDISTRI]	:= cCodDist
		aFatura[nLenFatur][_FTCNDFIN]	:= FTP->FTP_CNDFIN
				
		aRecFSP[nLoop][_PFPONT]	:= nLenFatur

		GVM003FMin(nLenFatur,aFatura[nLenFatur],aFatVlMin,nVlrComp)

    EndIf
		
Next nLoop

oProcess:IncRegua1(STR0021) // Andamento Global

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analiza o array de capas de fatura para gravação das faturas³
//³e atualização do sistema                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oProcess:SetRegua2(nLenFatur)

For nLoop := 1 to nLenFatur

	oProcess:IncRegua2(STR0036) // "Gerando Fatura(s)."

	lErro := .F.
		
	If aScan(aFatVlMin,nLoop) > 0 // A fatura não atingiu o valor mínimo de faturamento.
	
		cMensagem := STR0034 // "O Valor Total da(s) Pré-Fatura(s) "
		
		// Adiciona os número da(s) pre-fatura(s) à mensagem de log
		aEval(aRecFSP, { | _x | cMensagem += If(_x[_PFPONT]==nLoop,_x[_PFNUMPFA] + " ","") } )
		
		cMensagem += STR0035 // " não atingiu o valor mínimo permitido para gerar Fatura."
		
		aAdd(aLogErr,cMensagem)
		
	Else // Atingiu o valor, vai gerar o arquivo de fatura

		aRecnoFTR := {}
		aIdFTR	:= {}

   	Begin Transaction
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe distribuição de faturas                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aFatura[nLoop][_FTDISTRI])
			
				aTotDistri	:= {0,0,0,0,0,0} // Zera o totalizador de distribuição
				nPercHon	:= 0
				nPercDesp := 0
	
				FSN->(DbSeek(xFilial("FSN")+aFatura[nLoop][_FTDISTRI]))
				
				While !FSN->(Eof()) .and. FSN->FSN_FILIAL+FSN->FSN_CODIGO+FSN->FSN_SEQUEN == xFilial("FSN")+aFatura[nLoop][_FTDISTRI] 
				
					// Verifica se existem valores para o tipo de apontamento do item da distribuição
					If (FSN->FSN_TIPAPO == "1" .and. ;
						(aFatura[nLoop][_FTVLRHON]+aFatura[nLoop][_FTVLREVE]+aFatura[nLoop][_FTVLRCFI] == 0) ) .or. ;
					 	(FSN->FSN_TIPAPO == "2" .and. (aFatura[nLoop][_FTVLRDES]+aFatura[nLoop][_FTVLREVD]== 0) )
					 	
					 	FSN->(DbSkip())
					 	
					 	Loop
					
					EndIf

					nContPF := 0 // Zera contador de pre-faturas
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Gera a(s) Fatura(s)³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cNumFat	:= GVM003NrFt(cPrefixo)
					If lGVM003FT // Tem ponto de entrada para calculo do número da fatura
					
						cAuxRetPE := ExecBlock("GVM003FT",.F.,.F.,{cNumFat,aClone(aFatura),nLoop})
						
						If ValType(cAuxRetPE) == "C" .and. !Empty(cAuxRetPE) // Caracter e não vazio
						
							cNumFat := PadR(cAuxRetPE,TamSX3("FTR_NUMFAT")[1]," ") // Adequa tamanho do campo
							
						EndIf

					EndIf
					
					lHono := FSN->FSN_TIPAPO$"1|3"
					lDesp := FSN->FSN_TIPAPO$"2|3"

					cIdFat	:= GVM003IDFT()
					
					aAdd(aIDFTR,cIdFat)
					
					RecLock("FTR", .T.)
					FTR->FTR_FILIAL	:= xFilial("FTR")
					FTR->FTR_NUMFAT	:= cNumFat
					FTR->FTR_IDFAT 	:= cIdFat
					FTR->FTR_DATA 	:= dDataBase
					FTR->FTR_CODCLI	:= FSN->FSN_CODCLI	//aFatura[nLoop][_FTCODCLI]
					FTR->FTR_LOJA	:= FSN->FSN_LOJA	//aFatura[nLoop][_FTLOJA]
					FTR->FTR_CONTAT	:= FSN->FSN_CONTAT	//aFatura[nLoop][_FTCONTAT]
					FTR->FTR_PREFIX	:= cPrefixo
					FTR->FTR_TIPO	:= cTipoTit
					FTR->FTR_NATURE	:= aFatura[nLoop][_FTNATURE] // Verificar multiplas naturezas ???????????????
					FTR->FTR_MOEDA	:= If(!Empty(FSN->FSN_MOEDA),FSN->FSN_MOEDA,aFatura[nLoop][_FTMOEDA])

					If lHono
					
						FTR->FTR_VLRHON	:= NoRound(aFatura[nLoop][_FTVLRHON] * FSN->FSN_PERC / 100,2)
						FTR->FTR_VLEVCO	:= NoRound(aFatura[nLoop][_FTVLREVE] * FSN->FSN_PERC / 100,2)
						FTR->FTR_VLRCFI	:= NoRound(aFatura[nLoop][_FTVLRCFI] * FSN->FSN_PERC / 100,2)
						FTR->FTR_ABATSU	:= NoRound(aFatura[nLoop][_FTABATSU] * FSN->FSN_PERC / 100,2)
						
					EndIf

					If lDesp
					
						FTR->FTR_VLDESP	:= NoRound(aFatura[nLoop][_FTVLRDES] * FSN->FSN_PERC / 100,2)
						FTR->FTR_VLEVDE	:= NoRound(aFatura[nLoop][_FTVLREVD] * FSN->FSN_PERC / 100,2)
						
					EndIf

					FTR->FTR_CNDPAG	:= aFatura[nLoop][_FTCNDPAG]
					FTR->FTR_DISTRI	:= aFatura[nLoop][_FTDISTRI]
					FTR->FTR_STATUS	:= "1"
					FTR->FTR_ORIGEM	:= "GAVM003"
					
					nPercHon += If(lHono,FSN->FSN_PERC,0)
					nPercDesp += If(lDesp,FSN->FSN_PERC,0)
	
					If nPercHon == 100 .and. lHono// Gerou a última parcela de honorarios, faz o ajuste fino dos arredondamentos
					
						FTR->FTR_VLRHON := aFatura[nLoop][_FTVLRHON] - aTotDistri[1]
						FTR->FTR_VLEVCO := aFatura[nLoop][_FTVLREVE] - aTotDistri[3]
						FTR->FTR_VLRCFI := aFatura[nLoop][_FTVLRCFI] - aTotDistri[4]
						FTR->FTR_ABATSU := aFatura[nLoop][_FTABATSU] - aTotDistri[5]
						
					EndIf
					
					If nPercDesp == 100 .and. lDesp// Gerou a última parcela de despesas, faz o ajuste fino dos arredondamentos
					
						FTR->FTR_VLDESP := aFatura[nLoop][_FTVLRDES] - aTotDistri[2]
						FTR->FTR_VLEVDE := aFatura[nLoop][_FTVLREVD] - aTotDistri[6]
						
					EndIf					
	
					// Acumulo totais para ajuste final
					If lHono

						aTotDistri[1] += FTR->FTR_VLRHON
						aTotDistri[3] += FTR->FTR_VLEVCO
						aTotDistri[4] += FTR->FTR_VLRCFI
						aTotDistri[5] += FTR->FTR_ABATSU
						
						// Conversao de moeda
						If FTR->FTR_MOEDA != aFatura[nLoop][_FTMOEDA] // Moedas diferentes
							
							FTR->FTR_VLRHON := xMoeda(FTR->FTR_VLRHON,val(aFatura[nLoop][_FTMOEDA]),val(FTR->FTR_MOEDA),dDataBase)
							FTR->FTR_VLEVCO := xMoeda(FTR->FTR_VLEVCO,val(aFatura[nLoop][_FTMOEDA]),val(FTR->FTR_MOEDA),dDataBase)
							FTR->FTR_VLRCFI := xMoeda(FTR->FTR_VLRCFI,val(aFatura[nLoop][_FTMOEDA]),val(FTR->FTR_MOEDA),dDataBase)
							FTR->FTR_ABATSU := xMoeda(FTR->FTR_ABATSU,val(aFatura[nLoop][_FTMOEDA]),val(FTR->FTR_MOEDA),dDataBase)
								
						EndIf

					EndIf
					
					If lDesp

						aTotDistri[2] += FTR->FTR_VLDESP	
						aTotDistri[6] += FTR->FTR_VLEVDE
					
						// Conversao de moeda
						If FTR->FTR_MOEDA != aFatura[nLoop][_FTMOEDA] // Moedas diferentes

							FTR->FTR_VLDESP := xMoeda(FTR->FTR_VLDESP,val(aFatura[nLoop][_FTMOEDA]),val(FTR->FTR_MOEDA),dDataBase)
							FTR->FTR_VLEVDE := xMoeda(FTR->FTR_VLEVDE,val(aFatura[nLoop][_FTMOEDA]),val(FTR->FTR_MOEDA),dDataBase)
							
						EndIf

					EndIf

					FTR->(MsUnlock())
					
					FTR->(FKCommit())
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Contabilização OnLine - Cabecalho  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lLancPad70
					
						nTotalLC += DetProva(nHdlPrv,"970","GAVM003",cLoteFat)						

						If lUsaFlag
						
							aAdd(aFlagCTB,{"FTR_DTLANC",dDataBase,"FTR",FTR->(Recno()),0,0,0})
							
						Else
						
							FTR->(RecLock("FTR",.F.))
							FTR->FTR_DTLANC := dDataBase
							FTR->(MsUnlock())
							
						EndIf
					
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Cria titulos no contas a receber   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aParcelas := Condicao(FTR->FTR_VLRHON + FTR->FTR_VLDESP + FTR->FTR_VLEVCO + FTR->FTR_VLRCFI ;
													- FTR->FTR_ABATSU, ;
												 FTR->FTR_CNDPAG,,FTR->FTR_DATA)
					
					If lDivImp // Impostos divididos, calcula valores dos apontamentos de cada parcela
					
						aParcAux := Condicao(FTR->FTR_VLRHON - FTR->FTR_ABATSU,FTR->FTR_CNDPAG,,FTR->FTR_DATA)

						If Len(aParcAux) > 0
							aParcHon := {}
							aEval(aParcAux, { | _aPar | aAdd(aParcHon,_aPar[2]) })
						Else
							aParcHon := Array(Len(aParcelas))
							AFIll( aParcHon,0)
						EndIf
	
						aParcAux := Condicao(FTR->FTR_VLDESP,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						If Len(aParcAux) > 0
							aParcDes := {}
							aEval(aParcAux, { | _aPar | aAdd(aParcDes,_aPar[2]) })					
						Else
							aParcDes := Array(Len(aParcelas))
							AFIll( aParcDes, 0)
						EndIf
												
						aParcAux := Condicao(FTR->FTR_VLEVCO,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						If Len(aParcAux) > 0
							aParcEve := {}
							aEval(aParcAux, { | _aPar | aAdd(aParcEve,_aPar[2]) })
						Else
							aParcEve := Array(Len(aParcelas))
							AFIll( aParcEve, 0)
						EndIf
												
						aParcAux := Condicao(FTR->FTR_VLEVDE,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						If Len(aParcAux) > 0
							aParcEvD := {}
							aEval(aParcAux, { | _aPar | aAdd(aParcEvD,_aPar[2]) })
						Else
							aParcEvD := Array(Len(aParcelas))
							AFIll( aParcEvD, 0)
						EndIf

						aParcAux := Condicao(FTR->FTR_VLRCFI,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						If Len(aParcAux) > 0
							aParcCFi := {}
							aEval(aParcAux, { | _aPar | aAdd(aParcCFi,_aPar[2]) })
						Else
							aParcCFi := Array(Len(aParcelas))
							AFIll( aParcCFi, 0)
						EndIf
						
					Else // Impostos na primeira parcela, cria o array com valores 0.00 e armazena valor total na primeira
					
						aParcHon := Array( Len(aParcelas) )
						aParcDes := Array( Len(aParcelas) )
						aParcEve := Array( Len(aParcelas) )
						aParcEvD := Array( Len(aParcelas) )
						aParcCFi := Array( Len(aParcelas) )
						
						aFill(aParcHon,0.00)
						aFill(aParcDes,0.00)
						aFill(aParcEve,0.00)
						aFill(aParcEvD,0.00)
						aFill(aParcCFi,0.00)
					
						aParcHon[1] := FTR->FTR_VLRHON - FTR->FTR_ABATSU
						aParcDes[1] := FTR->FTR_VLDESP
						aParcEve[1] := FTR->FTR_VLEVCO
						aParcEvD[1] := FTR->FTR_VLEVDE
						aParcCFi[1] := FTR->FTR_VLRCFI
						
					EndIf
	
					lErro := GVM003CRec(aParcelas,aParcHon,aParcDes,aParcEve,aParcEvD,aParcCFi,3)
					
					If lErro

						DisarmTransaction()
						Exit

					Else

						// Gera o arquivo de relacionamento pre-faturas x fatura				
						aEval(aRecFSP, { | _aFSP | ;
												If(_aFSP[_PFPONT] == nLoop, ;
													(	FSX->(RecLock("FSX",.T.)), ;
														FSX->FSX_FILIAL	:= xFilial("FSX"), ;
														FSX->FSX_IDPFAT	:= _aFSP[_PFIDPFAT], ;
														FSX->FSX_NUMPFA	:= _aFSP[_PFNUMPFA], ;
														FSX->FSX_NUMFAT	:= cNumFat, ;
														FSX->FSX_IDFAT		:= cIdFat, ;
														FSX->(MsUnlock()),;
														nContPF++ ), ;
													Nil) } )
																						
						FSX->(FkCommit())
						
					EndIf
					
					aAdd(aRecnoFTR,FTR->(Recno()))
					
					FSN->(DbSkip())
					
				Enddo
				
				aEval(aIdFTR,{ | _cId | UnLockByName("FTRID"+_cId,.T.,.T.) } )
				
			Else // Não tem distribuição de Faturas
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera a(s) Fatura(s)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nContPF := 0 // Zera contador de pre-faturas
	
				cNumFat	:= GVM003NrFt(cPrefixo)

				If lGVM003FT // Tem ponto de entrada para calculo do número da fatura
				
					cAuxRetPE := ExecBlock("GVM003FT",.F.,.F.,{cNumFat,aClone(aFatura),nLoop})
					
					If ValType(cAuxRetPE) == "C" .and. !Empty(cAuxRetPE) // Caracter e não vazio
					
						cNumFat := PadR(cAuxRetPE,TamSX3("FTR_NUMFAT")[1]," ") // Adequa tamanho do campo
						
					EndIf

				EndIf

				cIdFat	:= GVM003IDFT()
				
				aAdd(aIdFTR,cIdFat)
				
				RecLock("FTR", .T.)
				FTR->FTR_FILIAL	:= xFilial("FTR")
				FTR->FTR_NUMFAT	:= cNumFat
				FTR->FTR_IDFAT 	:= cIdFat
				FTR->FTR_DATA 	:= dDataBase
				FTR->FTR_CODCLI	:= aFatura[nLoop][_FTCODCLI]
				FTR->FTR_LOJA	:= aFatura[nLoop][_FTLOJA]
				FTR->FTR_CONTAT	:= aFatura[nLoop][_FTCONTAT]
				FTR->FTR_PREFIX	:= cPrefixo
				FTR->FTR_TIPO	:= cTipoTit
				FTR->FTR_NATURE	:= aFatura[nLoop][_FTNATURE] // Verificar multiplas naturezas ???????????????
				FTR->FTR_MOEDA	:= aFatura[nLoop][_FTMOEDA]
				FTR->FTR_VLRHON	:= aFatura[nLoop][_FTVLRHON]
				FTR->FTR_VLDESP	:= aFatura[nLoop][_FTVLRDES]
				FTR->FTR_VLEVCO	:= aFatura[nLoop][_FTVLREVE]
				FTR->FTR_VLEVDE	:= aFatura[nLoop][_FTVLREVD]
				FTR->FTR_VLRCFI	:= aFatura[nLoop][_FTVLRCFI]
				FTR->FTR_ABATSU	:= aFatura[nLoop][_FTABATSU]
				FTR->FTR_CNDPAG	:= aFatura[nLoop][_FTCNDPAG]
				FTR->FTR_DISTRI	:= " "
				FTR->FTR_ORIGEM	:= "GAVM003"
				FTR->FTR_STATUS	:= "1"
								
				FTR->(MsUnlock())
				
				FTR->(FKCommit())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Contabilização OnLine - Cabecalho  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lLancPad70
				
					nTotalLC += DetProva(nHdlPrv,"970","GAVM003",cLoteFat)						

					If lUsaFlag
					
						aAdd(aFlagCTB,{"FTR_DTLANC",dDataBase,"FTR",FTR->(Recno()),0,0,0})
						
					Else
					
						FTR->(RecLock("FTR",.F.))
						FTR->FTR_DTLANC := dDataBase
						FTR->(MsUnlock())
						
					EndIf
				
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria titulos no contas a receber   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aParcelas := Condicao(FTR->FTR_VLRHON + FTR->FTR_VLDESP + FTR->FTR_VLEVCO + FTR->FTR_VLRCFI ;
												- FTR->FTR_ABATSU, ;
										FTR->FTR_CNDPAG,,FTR->FTR_DATA)
		
				If lDivImp // Impostos divididos, calcula valores dos apontamentos de cada parcela
				
						aParcAux := Condicao(FTR->FTR_VLRHON - FTR->FTR_ABATSU,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						aParcHon := {}
						aEval(aParcAux, { | _aPar | aAdd(aParcHon,_aPar[2]) })
						If Len(aParcHon) == 0
							aParcHon := Array(Len(aParcelas))
							AFIll( aParcHon,0)
						EndIf
	
						aParcAux := Condicao(FTR->FTR_VLDESP,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						aParcDes := {}
						aEval(aParcAux, { | _aPar | aAdd(aParcDes,_aPar[2]) })					
						If Len(aParcDes) == 0
							aParcDes := Array(Len(aParcelas))
							AFIll( aParcDes,0)
						EndIf
						
						aParcAux := Condicao(FTR->FTR_VLEVCO,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						aParcEve := {}
						aEval(aParcAux, { | _aPar | aAdd(aParcEve,_aPar[2]) })
						If Len(aParcEve) == 0
							aParcEve := Array(Len(aParcelas))
							AFIll( aParcEve,0)
						EndIf
						     
						aParcAux := Condicao(FTR->FTR_VLEVDE,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						aParcEvD := {}
						aEval(aParcAux, { | _aPar | aAdd(aParcEvD,_aPar[2]) })
						If Len(aParcEvD) == 0
							aParcEvD := Array(Len(aParcelas))
							AFIll( aParcEvD,0)
						EndIf
						
						aParcAux := Condicao(FTR->FTR_VLRCFI,FTR->FTR_CNDPAG,,FTR->FTR_DATA)
						aParcCFi := {}
						aEval(aParcAux, { | _aPar | aAdd(aParcCFi,_aPar[2]) })
						If Len(aParcCFi) == 0
							aParcCFi := Array(Len(aParcelas))
							AFIll( aParcCFi,0)
						EndIf
						
				Else // Impostos na primeira parcela, cria o array com valores 0.00 e armazena valor total na primeira
				
					aParcHon := Array( Len(aParcelas) )
					aParcDes := Array( Len(aParcelas) )
					aParcEve := Array( Len(aParcelas) )
					aParcEvD := Array( Len(aParcelas) )
					aParcCFi := Array( Len(aParcelas) )
					
					aFill(aParcHon,0.00)
					aFill(aParcDes,0.00)
					aFill(aParcEve,0.00)
					aFill(aParcEvD,0.00)
					aFill(aParcCFi,0.00)

					aParcHon[1] := FTR->FTR_VLRHON - FTR->FTR_ABATSU
					aParcDes[1] := FTR->FTR_VLDESP
					aParcEve[1] := FTR->FTR_VLEVCO
					aParcEvD[1] := FTR->FTR_VLEVDE
					aParcCFi[1] := FTR->FTR_VLRCFI
					
				EndIf
	
				lErro := GVM003CRec(aParcelas,aParcHon,aParcDes,aParcEve,aParcEvD,aParcCFi,3)
				
				If lErro
				
					DisarmTransaction()
				
				Else
				
					// Gera o arquivo de relacionamento pre-faturas x fatura
					
					aEval(aRecFSP, { | _aFSP | ;
											If(_aFSP[_PFPONT] == nLoop, ;
												(	FSX->(RecLock("FSX",.T.)), ;
													FSX->FSX_FILIAL	:= xFilial("FSX"), ;
													FSX->FSX_IDPFAT	:= _aFSP[_PFIDPFAT], ;
													FSX->FSX_NUMPFA	:= _aFSP[_PFNUMPFA], ;
													FSX->FSX_IDFAT		:= cIdFat, ;
													FSX->FSX_NUMFAT	:= cNumFat, ;
													FSX->(MsUnlock()),;
													nContPF++), ;
												Nil) } )
											
					FSX->(FkCommit())	
					
					aAdd(aRecnoFTR,FTR->(Recno()))
					
				EndIf
				
			Endif
			
			If !lErro
				
				For nLoop2 := 1 to nLenRecFSP
	
					If aRecFSP[nLoop2][_PFPONT] == nLoop // Pertence à capa de fatura atualmente em processamento
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza apontamentos de honorários³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
						FSL->(DbOrderNickName("FSL_IDPFAT"))
						
						FSL->(DbSeek(xFilial("FSL")+aRecFSP[nLoop2][_PFIDPFAT]))
						
						While !FSL->(Eof()) .and. FSL->FSL_FILIAL+FSL->FSL_IDPFAT == xFilial("FSL")+aRecFSP[nLoop2][_PFIDPFAT]
							
							RecLock("FSL",.F.)
							FSL->FSL_FFATU := "1"
							FSL->FSL_DATFAT := dDataBase
							FSL->(MsUnlock())
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Contabilização OnLine - Itens (Hon)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lLancPad71
							
								nTotalLC += DetProva(nHdlPrv,"971","GAVM003",cLoteFat)
		
								If lUsaFlag
								
									aAdd(aFlagCTB,{"FSL_DTLCFT",dDataBase,"FSL",FSL->(Recno()),0,0,0})
									
								Else
								
									FSL->(RecLock("FSL",.F.))
									FSL->FSL_DTLCFT := dDataBase
									FSL->(MsUnlock())
									
								EndIf
							
							EndIf

							FSL->(DbSkip())
							
						Enddo
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza apontamentos de despesas  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
						FSI->(DbOrderNickName("FSI_IDPFAT"))
						
						FSI->(DbSeek(xFilial("FSI")+aRecFSP[nLoop2][_PFIDPFAT]))
						
						While !FSI->(Eof()) .and. FSI->FSI_FILIAL+FSI->FSI_IDPFAT == xFilial("FSI")+aRecFSP[nLoop2][_PFIDPFAT]
							
							RecLock("FSI",.F.)						
							FSI->FSI_FFATU := "1"
							FSI->FSI_DATFAT := dDataBase
							FSI->(MsUnlock())
							
							// Adiciona Grupo de Apontamentos para posterior atualizacao do flag de faturamento
							FTI->(DbSeek(xFilial("FTI")+FSI->FSI_REFER))
							
							If aScan(aRecFTI,{|x| x == FTI->(Recno()) }) == 0 // Verifica se já não consta da relação
								
								aAdd(aRecFTI,FTI->(Recno()))
								
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Contabilização OnLine - Itens (Dsp)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lLancPad72
							
								nTotalLC += DetProva(nHdlPrv,"972","GAVM003",cLoteFat)						
		
								If lUsaFlag
								
									aAdd(aFlagCTB,{"FSI_DTLCFT",dDataBase,"FSI",FSI->(Recno()),0,0,0})
									
								Else
								
									FSI->(RecLock("FSI",.F.))
									FSI->FSI_DTLCFT := dDataBase
									FSI->(MsUnlock())
									
								EndIf
							
							EndIf
							
							FSI->( DbSkip() )
							
						Enddo
						
						nLenRecFTI := Len(aRecFTI)
						
						FSI->(DbOrderNickName("FSI_REFER"))
						
						For nIndFTI := 1 to nLenRecFTI
							
							FTI->(DbGoTo(aRecFTI[nLenRecFTI])) // Posiciona FTI
							
							FSI->(DbSeek(xFilial("FSI")+FTI->FTI_CODIGO))  // Posiciona FSI
							
							lFat := .T.
							
							FSI->(DbEval( 	{ || lFat := .F. }, ;
											{ || FSI->FSI_FFATU=="2" } , ;
											{ || FSI->FSI_FILIAL == xFilial("FSI") .and. FSI->FSI_REFER == FTI->FTI_CODIGO .and. lFat }, ;
											Nil, Nil, .T.) ) // Avalia se todas as despesas do grupo já estão faturadas
							
							If lFat // Todas as despesas do grupo estão faturadas
								
								FTI->(RecLock("FTI", .F.))
								FTI->FTI_STATUS := "5" // Atualiza Status do Grupo para "Faturado"
								FTI->(MsUnlock())
								
							EndIf
							
						Next nIndFTI
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza apontamentos de Eventos   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						FSR->(DbOrderNickName("FSR_IDPFAT"))
						
						FSR->(DbSeek(xFilial("FSR")+aRecFSP[nLoop2][_PFIDPFAT]))
						
						While !FSR->(Eof()) .and. FSR->FSR_FILIAL+FSR->FSR_IDPFAT == xFilial("FSR")+aRecFSP[nLoop2][_PFIDPFAT]
							
							RecLock("FSR",.F.)
							FSR->FSR_FFATU := "1"
							FSR->FSR_DATFAT := dDataBase
							FSR->(MsUnlock())
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Contabilização OnLine - Itens (Ev.)³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lLancPad73
							
								nTotalLC += DetProva(nHdlPrv,"973","GAVM003",cLoteFat)						
		
								If lUsaFlag
								
									aAdd(aFlagCTB,{"FSR_DTLCFT",dDataBase,"FSR",FSR->(Recno()),0,0,0})
									
								Else
								
									FSR->(RecLock("FSR",.F.))
									FSR->FSR_DTLCFT := dDataBase
									FSR->(MsUnlock())
									
								EndIf
							
							EndIf

							FSR->(DbSkip())
							
						Enddo
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza pré-fatura  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
						FSP->(DbGoTo(aRecFSP[nLoop2][_PFRECNO]))
		
						FSP->(RecLock("FSP",.F.))
						
						FSP->FSP_STATUS 	:= If(nContPF>1,"5","3") // Aglutinada ou Faturada
						
						FSP->(MsUnlock())
						
						FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT))
						
						While !FTP->(Eof()) .And. FTP->FTP_FILIAL == xFilial("FTP") .And. FTP->FTP_IDPFAT == FSP->FSP_IDPFAT
						
							If Empty(FTP->FTP_ASSUNT)
							
								FSC->(DbGoTo(GavContrato(FTP->FTP_CONTRA,FTP->FTP_DATFIM)))
								
								FS4->(DbSeek(xFilial("FS4")+FSC->FSC_CODIGO+FSC->FSC_SEQ))
								
								While !FS4->(Eof()) .And. FS4->FS4_FILIAL == xFilial("FS4") .And. ;
										FS4->FS4_CONTRA == FSC->FSC_CODIGO .And. FS4->FS4_SEQ == FSC->FSC_SEQ
										
										If FS4->FS4_NUMPFA == FSP->FSP_NUMPFA
											
											FS4->(RecLock("FS4",.F.))
											FS4->FS4_DTFAT := FTR->FTR_DATA
											FS4->FS4_NUMFAT := FTR->FTR_NUMFAT
											FS4->(MsUnlock())
											
										EndIf
										
										FS4->(DbSkip())
										
								EndDo
								
							EndIf
							
							FTP->(DbSkip())
							
						EndDo
						
					EndIf // aRecFSP[nLoop2][_PFPONT] == nLoop // Pertence à capa de fatura atualmente em processamento
					
				Next nLoop2
				
			EndIf // !lErro
			
		End Transaction
		
		aEval(aIdFTR,{ | _cID | UnLockByName("FTRID"+_cId,.T.,.T.) } )

		If !lErro 
		

			If lCompAut
			
				aEval(aRecnoFTR,{ | _nRec | GVM003CmpA(_nRec)}) // Chama rotina de compensação automática de títulos
							
			EndIf
			
			// Finalização da contabilização online
			If (lLancPad70 .Or. lLancPad71 .Or. lLancPad72 .Or. lLancPad73) .And. nTotalLC > 0
			
				RodaProva(nHdlPrv,nTotalLC)
				cA100Incl(cArqFat,nHdlPrv,3,cLoteFat,lMostraLC,lAglutLC,,,,aFlagCTB)

			EndIf
			
			If lGVM003GR // Chama P.E. após finalizar gravação
			
				aEval(aRecnoFTR, { | _nRec | ;
											FTR->(DbGoTo(_nRec)),;
											ExecBlock("GVM003GR",.F.,.F.) } )
	
			EndIf
						
		EndIf
	
	EndIf // aScan(aFatVlMin,nLoop) == 0 // A fatura não atingiu o valor mínimo de faturamento.
	
Next nLoop

oProcess:IncRegua1(STR0021) // Andamento Global

BMKArea(aArea)

//Imprime erros de processamento
If Len( aLogErr ) > 0
	BMKLogErr(aLogErr, .T.)
EndIf

aEval(aRecFSP,{ | _aFSP | 	FSP->(DbGoTo(_aFSP[_PFRECNO])), ;
									FSP->(RecLock("FSP",.F.)),;
									FSP->FSP_OK := Space(TamSX3("FSP_OK")[1]),; 
									FSP->(MsUnlock()) } )

aRecFSP := {} // Limpa o array de seleção

MsAguarde({ || Eval(bFiltro) },STR0016) // "Aguarde. Filtrando registros."

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM003VFat³ Autor ³ Alexandre B. Silva    ³ Data ³ 15/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a Fatura passada como parametro pode ser       ³±±
±±³          ³ utilizada para aglutinação e faz os ajustes necessários    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM003VFat(nPosFat,aFatura,aRecFSP)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM003                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM003VFat(nPosFat,aFatura,aRecFSP,cCodDist)

Local lRet 		:= .F.
Local cNatur 	:= If(!Empty(FSP->FSP_NATHON),FSP->FSP_NATHON,FSP->FSP_NATDES)
Local lAgluCFI	:= GetNewPar("MV_GVAGCFI",.F.)

FTP->(DbSeek(xFilial('FTP')+FSP->FSP_IDPFAT))

// Verifica se é possível utilizar esta Fatura para aglutinação
If FSP->FSP_CONTAT == aFatura[_FTCONTAT] .and. ; // Contatos iguais
  	cNatur == aFatura[_FTNATURE] .and. ; // Naturezas iguais
  	FSP->FSP_CNDPAG == aFatura[_FTCNDPAG] .and. ; // Condições de pagamento iguais
  	cCodDist == aFatura[_FTDISTRI] .and. ;// Nenhuma distribuição de contrato ou distribuições iguais
  	(lAgluCFI .Or. (FTP->FTP_CNDFIN == aFatura[_FTCNDFIN])) // Permite condicoes fin. diferentes ou sao iguais
         	
  	lRet := .T. // Flag de fatura encontrada

	// Atualiza valores da fatura         	
	aFatura[_FTVLRHON] += FSP->FSP_VLRHON
	aFatura[_FTVLRDES] += FSP->FSP_VLDESP
	aFatura[_FTVLREVE] += FSP->FSP_VLEVCO
	aFatura[_FTVLREVD] += FSP->FSP_VLEVDE
 	aFatura[_FTVLRCFI] += FSP->FSP_VLRCFI
 	aFatura[_FTABATSU] += FSP->FSP_ABATSU

	// Atualiza ponteiro da pre-fatura         	
	aRecFSP[_PFPONT]	:= nPosFat 
	
EndIf
         	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM003FMin³ Autor ³ Alexandre B. Silva    ³ Data ³ 15/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica e atualiza o array de faturas abaixo do vlr.minimo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM003FMin(nPos,aFatura,aFatVlMinn,nVlrMinimo)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GVM003FMin(nPos,aFatura,aFatVlMin,nVlrMinimo)

Local nPosFtMin	:= 0

// Verifica se o total da fatura é menor que o valor mínimo de faturamento
If aFatura[_FTVLRHON] + aFatura[_FTVLRDES] + ;
	aFatura[_FTVLREVE] + aFatura[_FTVLREVD] + aFatura[_FTVLRCFI] - aFatura[_FTABATSU] < nVlrMinimo 

	If aScan(aFatVlMin,nPos) == 0 // Se ainda não consta do array de faturas abaixo do mínimo
	
		aAdd(aFatVlMin,nPos) // Adiciona ponteiro para a fatura
		
	EndIf
	
Else // Fatura atinge ou ultrapassa o valor mínimo de faturamento

	If (nPosFtMin := aScan(aFatVlMin,nPos)) > 0 // Se consta do array de faturas abaixo do mínimo
	
		aDel(aFatVlMin,nPosFtMin) // Exclui ponteiro para a fatura
		aSize(aFatVlMin,Len(aFatVlMin)-1) // Ajusta tamanho do array
		
	EndIf
	
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM003CRec   ³Autor ³  Alexandre B. Silva  ³Data³ 10/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Lançamentos no Contas a Receber                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GVM003CRec(aParcelas,aParcHon,aParcDes,aParcEve,aParcEvD,aParcCFi,nOpcA)

Local nLenParc	:= Len(aParcelas)
Local nLoop		:= 0
Local nTamParc	:= TamSX3("E1_PARCELA")[1]
Local cParcela	:= chr(asc(GetMV("MV_1DUP"))-1)
Local cNatHon	:= SuperGetMv("MV_GAVNTHO",.F.,"") // Natureza padrão para honorários
Local cNatDes	:= SuperGetMv("MV_GAVNTDE",.F.,"") // Natureza padrão para despesas
Local aImpostos := {}
Local nIRRF		:= 0.00
Local nISS		:= 0.00
Local nINSS		:= 0.00
Local nCSLL		:= 0.00
Local nPIS		:= 0.00
Local nCOFINS	:= 0.00
local cNatTitE1	:= Space(TamSX3("E1_NATUREZ")[1])
Local lGVM003NT	:= ExistBlock("GVM003NT")
Local cGVM003NT	:= Space(TamSX3("E1_NATUREZ")[1])

Local aTitulo := {	{"E1_FILIAL"	,,Nil}, ;
							{"E1_PREFIXO"	,,Nil}, ;
							{"E1_NUM"		,,Nil}, ;
							{"E1_PARCELA"	,,Nil}, ;
							{"E1_TIPO"		,,Nil}, ;
							{"E1_NATUREZ"	,,Nil}, ;
							{"E1_CLIENTE"	,,Nil}, ;
							{"E1_LOJA"		,,Nil}, ;
							{"E1_EMISSAO"	,,Nil}, ;
							{"E1_VENCTO"	,,Nil}, ;
							{"E1_VENCREA"	,,Nil}, ;
							{"E1_VALOR"		,,Nil}, ;
							{"E1_IRRF"		,,Nil}, ;
							{"E1_ISS"		,,Nil}, ;
							{"E1_INSS"		,,Nil}, ;
							{"E1_CSLL"		,,Nil}, ;
							{"E1_COFINS"	,,Nil}, ;
							{"E1_PIS"		,,Nil}, ;
							{"E1_ORIGEM"	,,Nil}, ;
							{"E1_MOEDA"		,,Nil} }

// Verifica se existe natureza cadastrada no cliente (sobrepõe a natureza padrão de honorários)
SA1->( DbSetOrder(1) )
SA1->( DbSeek(xFilial("SA1")+FTR->FTR_CODCLI+FTR->FTR_LOJA) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definindo variaveis de natureza ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNatHon		:= If(!Empty(SA1->A1_NATUREZ),SA1->A1_NATUREZ,cNatHon)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para tratamento da natureza financeira ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGVM003NT
	cGVM003NT := ExecBlock( "GVM003NT",.F.,.F.,{cNatHon} )
	If ValType(cGVM003NT) == "C" .and. !Empty(cGVM003NT)
		cGVM003NT := PadR(cGVM003NT, TamSX3("ED_CODIGO")[1])
		SED->( dbSetOrder(1) )
		If SED->( MSSeek(xFilial("SED")+cGVM003NT) )
			cNatHon := cGVM003NT
		EndIf
	EndIf
EndIf

cNatTitE1	:= cNatHon

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para identificacao da natureza financeira ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(aParcHon[1]+aParcCFi[1]+aParcEve[1] > 0)

	cNatTitE1 := cNatDes

endif

// Percorre as parcelas
For nLoop := 1 to nLenParc
	
	aImpostos := {}

	If cNatHon != cNatDes 

		aAdd(aImpostos,GavCalcImp(aParcHon[nLoop]+aParcEve[nLoop]+aParcCFi[nLoop],;
				cNatHon,FTR->FTR_CODCLI,FTR->FTR_LOJA,aParcelas[nLoop,1]))

		aAdd(aImpostos,GavCalcImp(aParcDes[nLoop]+aParcEvD[nLoop],cNatDes,FTR->FTR_CODCLI,FTR->FTR_LOJA,aParcelas[nLoop,1]))
		
	Else
	
		aAdd(aImpostos,GavCalcImp(aParcHon[nLoop]+aParcDes[nLoop]+aParcEve[nLoop]+aParcEvD[nLoop]+aParcCFi[nLoop],;
				cNatHon,FTR->FTR_CODCLI,FTR->FTR_LOJA,aParcelas[nLoop,1]))

		aAdd(aImpostos,Array(_ITAMARRAY)) // Apenas para compatibilizar segundo elemento

		aFill(aImpostos[2],0.00)
		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se há parcelamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if nLenParc > 1
		cParcela := GavNumParc( cParcela )
	else
		cParcela := Space(nTamParc)
	endif
	
	aTitulo[01,2] := xFilial("SE1")						// E1_FILIAL
	aTitulo[02,2] := FTR->FTR_PREFIX  					// E1_PREFIXO
	aTitulo[03,2] := FTR->FTR_NUMFAT           			// E1_NUM
	aTitulo[04,2] := cParcela         	       			// E1_PARCELA
	aTitulo[05,2] := FTR->FTR_TIPO						// E1_TIPO
	aTitulo[06,2] := cNatTitE1		               		// E1_NATUREZ
	aTitulo[07,2] := FTR->FTR_CODCLI             		// E1_CLIENTE
	aTitulo[08,2] := FTR->FTR_LOJA               		// E1_LOJA
	aTitulo[09,2] := FTR->FTR_DATA               		// E1_EMISSAO
	aTitulo[10,2] := aParcelas[nLoop,1]           		// E1_VENCTO
	aTitulo[11,2] := DataValida(aParcelas[nLoop,1])	// E1_VENCREA
	aTitulo[12,2] := aParcelas[nLoop,2]            	// E1_VALOR

	aTitulo[13,2] := aImpostos[1,_IIRRF] +	;	  		// E1_IRRF
							aImpostos[2,_IIRRF] 

	aTitulo[14,2] := aImpostos[1,_IISS] +	;				// E1_ISS
							aImpostos[2,_IISS] 

	aTitulo[15,2] := aImpostos[1,_IINSS] +	;			// E1_INSS
							aImpostos[2,_IINSS]

	aTitulo[16,2] := aImpostos[1,_ICSLL] +	;			// E1_CSLL
							aImpostos[2,_ICSLL] 

	aTitulo[17,2] := aImpostos[1,_ICOFINS] +	;			// E1_COFINS
							aImpostos[2,_ICOFINS] 

	aTitulo[18,2] := aImpostos[1,_IPIS] +	;				// E1_PIS
							aImpostos[2,_IPIS] 
							
	aTitulo[19,2] := "GAVM003"									// E1_ORIGEM
	aTitulo[20,2] := Val(FTR->FTR_MOEDA)					// E1_MOEDA
	
	// Inclui o título
	
	lMsErroAuto := .F.
	
	MSExecAuto({|x,y| FINA040(x,y)},aTitulo,nOpcA)
	
	if lMsErroAuto
		
		MostraErro()
		
		Exit
		
	else
	
		FTR->(RecLock("FTR",.F.))
		FTR->FTR_NATURE := cNatTitE1
		FTR->(MsUnlock())

	endif
	
Next nLoop

Return lMsErroAuto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM003View³ Autor ³ Alexandre B. Silva    ³ Data ³ 15/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para visualizacao de faturas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM003View()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION GVM003View(cAlias,nReg,nOpc)

Local cTitulo := STR0023 // "Consulta de Faturas"

Local oDlgFTR
Local oGetFTR

Local aRecnos 	:= {}
Local aTemp 	:= {}
Local aButtons 	:= {}

// Definição das variáveis para GetDados
Private aCols	:= {}
Private aHeader := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader e aCols - FSO                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FillGetDados( nOpc, 'FTR', 1, ' ',{ || .F. }, Nil, Nil, Nil, Nil, Nil, { || GVM003MCOL(aRecnos)} )

If Len(aCols) > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array com o botão de pesquisa da GetDados                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aButtons,{"BMPCONS"     ,{|| GdSeek(oGetFTR) },STR0011} ) // "Pesquisar"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abertura dos Objetos                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgFTR TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
	
	oGetFTR := MsGetDados():New( 1, 1, 1, 316, nOpc, "AllWaysTrue", "AllWaysTrue",, .T.,,,, 99,,,,,oDlgFTR)
	
	AlignObject( oDlgFTR, { oGetFTR:oBrowse }, 1, 1, { 100 } )

	ACTIVATE MSDIALOG oDlgFTR ON INIT EnchoiceBar( oDlgFTR, { || FTR->(DbGoTo(aRecnos[n])), AxVisual("FTR",,4) },	;
											{ || oDlgFTR:End() },,aButtons )

Else

	MsgStop(STR0013) // "Não existem faturas referentes à esta pré-fatura"

EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM003MCOL | Autor ³ Alexandre B. Silva  ³ Data ³09/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aCols para consulta de faturas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003MCOL()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM003                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM003MCOL(aRecnos)

Local nLoop := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols - FTR                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTR->(DbOrderNickName("FTR_IDFAT"))

FSX->(DbOrderNickName("FSX_IDPFAT"))
FSX->(DbSeek(xFilial("FSX")+FSP->FSP_IDPFAT))

While !FSX->(Eof()) .and. FSX->FSX_FILIAL+FSX->FSX_IDPFAT == xFilial("FSX")+FSP->FSP_IDPFAT

	FTR->(DbSeek(xFilial("FTR")+FSX->FSX_IDFAT))

	aAdd(aCols,{})   
	aAdd(aRecnos,FTR->(Recno()))
	
	For nLoop := 1 To Len(aHeader)

		If AllTrim(aHeader[nLoop][2]) == 'FTR_ALI_WT'
		
			aAdd(aCols[Len(aCols)],'FTR')
			
		ElseIf AllTrim(aHeader[nLoop][2]) == 'FTR_REC_WT'
		
			aAdd(aCols[Len(aCols)],FTR->(Recno()))
			
		Else
	
			aAdd(aCols[Len(aCols)],FTR->(FieldGet(FieldPos(aHeader[nLoop][2]))))
		
		EndIf
		
	Next nLoop

	aAdd(aCols[Len(aCols)],.F.)

	FSX->(DbSkip())
	
EndDo

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM003LEG  | Autor ³ Alexandre B. Silva  ³ Data ³13/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status das pré-faturas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM003                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM003LEG()

Local aLegenda := { 	{"BR_VERDE", 	STR0017 },; //"Liberada para faturamento."
							{"BR_VERMELHO", 	STR0018 } } //"Não liberada, já faturada ou sem valor."

BrwLegenda( STR0019, STR0020, aLegenda )	 //"Status de Pré-Faturas"###"Legenda"

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM003DistºAutor  ³Alexandre B. Silva  º Data ³  28/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para verificacao de utilização ou não de distribuiçãoº±±
±±º          ³de faturas.                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVM003Dist(cEntidade,cCodEnt)

Local cDistrib 	:= "" // Codigo da distribuiçao + sequencia
Local cDistEnt	:= "" // Codigo da distribuicao cadastrada na juncao ou no contrato

// Verifica se existe distribuição de faturas
Do Case

	Case cEntidade == "1" // Junção de Contratos
	
		FTH->(DbSeek(xFilial("FTH")+cCodEnt))
		cDistEnt := FTH->FTH_DISTRI
		
	Case cEntidade $ "2|5"	 // Contrato ou junção virtual
	
		FSC->(DbSeek(xFilial("FSC")+cCodEnt))
		cDistEnt := FSC->FSC_DISTRI
		
	Case cEntidade == "3"	 // Junção de Assunto
	
		FT7->(DbSeek(xFilial("FT7")+cCodEnt))
		FSC->(DbSeek(xFilial("FSC")+FT7->FT7_CONTRA))
		cDistEnt := FSC->FSC_DISTRI
	
	Case cEntidade == "4" // Assunto

		FSB->(DbGoto(GAVRecAssu(cCodEnt,dDataBase)[1]))
		FSC->(DbSeek(xFilial("FSC")+FSB->FSB_CONTRA))
		cDistEnt := FSC->FSC_DISTRI
		
EndCase

// Faz a verificação de versão de distribuição de faturas válida para a data
If FTN->(DbSeek(xFilial("FTN")+cDistEnt))

	While !FTN->(Eof()) .and. FTN->FTN_FILIAL+FTN->FTN_CODIGO == xFilial("FTN")+cDistEnt
	
		If FTN->FTN_VIGINI <= dDataBase .and. ;
			(Empty(FTN->FTN_VIGFIN) .or. FTN->FTN_VIGFIN >= dDataBase) .and. ;
			(Empty(FTN->FTN_VALIDA) .or. FTN->FTN_VALIDA >= dDataBase)
			
				cDistrib := FTN->FTN_CODIGO + FTN->FTN_SEQUEN
				Exit
				
		EndIf

		FTN->(DbSkip())
		
	EndDo
	
Else

	cDistrib := ""
	
EndIf

Return cDistrib

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM003CmpAºAutor  ³Alexandre B. Silva  º Data ³  19/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para compensação automática de adiantamentos         º±±
±±º          ³de faturas.                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVM003CmpA(nRecFTR)
/*
Local cQuery 	:= ""
Local aArea	 	:= BMKArea("FTR,FSR,FSX")
Local aAreaAux	:= {}
Local aTitRA	:= {} // Array com os titulos de RA
Local nLoop		:= 0
Local nLenRA	:= 0

FTR->(DbGoTo(nRecFTR)) // Posiciona fatura

aAreaAux := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a seleção de títulos de RA do cliente, que tenham saldo a ser compensado.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("TRBSE1") > 0

	TRBSE1->(DbCloseArea())
	
EndIf

cQuery := " SELECT  E1_NUM, E1_SALDO, R_E_C_N_O_ E1_REC " 
cQuery += "   FROM "+RetSqlName("SE1")+" SE1 "
cQuery += "  WHERE SE1.D_E_L_E_T_ = ' ' AND "
cQuery += "    SE1.E1_FILIAL  = '"+xFilial("SE1")+"'  AND "
cQuery += "    SE1.E1_CLIENTE = '" + FTR->FTR_CODCLI + "' AND " 
cQuery += "    SE1.E1_LOJA    = '" + FTR->FTR_LOJA + "' AND " 
cQuery += "    SE1.E1_TIPO    = 'RA' AND "
cQuery += "    SE1.E1_ORIGEM  = 'GAVM027' AND "
cQuery += "    SE1.E1_SALDO  > 0 "

cQuery := ChangeQuery(cQuery)

dbUseArea(.t.,"TOPCONN",TcGenQry(,,cQuery),"TRBSE1",.F.,.T. )
TcSetField("TRBSE1","E1_REC","N",12,0)
TcSetField("TRBSE1","E1_SALDO","N",14,2)

TRBSE1->(DbGoTop())

While !TRBSE1->(Eof())
	
	aAdd(aTitRA,Array(_TAMARRAYRA))

	aTitRA[Len(aTitRa)][_RANUMFAT] := TRBSE1->E1_NUM 		// Numero da fatura que gerou a RA
	aTitRA[Len(aTitRa)][_RASALDO]  := TRBSE1->E1_SALDO	// Saldo da RA
	aTitRA[Len(aTitRa)][_RARECTIT] := TRBSE1->E1_REC		// Recno() do SE1
		
	TRBSE1->(DbSkip())
		
EndDo
	
TRBSE1->(DbCloseArea())

RestArea(aAreaAux)

nLenRA := Len(aTitRA)

If nLenRA > 0 //  Encontrou RA's com saldo para este cliente

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta demais informacoes do array de titulos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	FTR->(DbOrderNickName("FTR_NUMFAT"))

	aEval(aTitRA, { 	|_aTit, _nLin | ;
							FTR->(DbSeek(xFilial("FTR")+_aTit[_RANUMFAT])), ; // Posiciona na fatura de origem
							aTitRA[_nLin][_RATIPENT] := FTR->FTR_ADENTI, ; // Tipo de entidade geradora
							aTitRA[_nLin][_RACODENT] := FTR->FTR_ADCOD, ; // Codigo da entidade geradora
							aTitRA[_nLin][_RATIPAPO] := FTR->FTR_ADTIPO } ) // Tipo de apontamento que pode ser abatido

	FTR->(DbGoTo(nRecFTR)) // Reposiciona fatura
		

EndIf // nLenRA > 0

BMKArea(aArea)
*/
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM003NrFtºAutor  ³Alexandre B. Silva  º Data ³  08/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para calculo de numercao da fatura                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM003NrFt(cPrefixo)

Local cRet := ""
Local nTamNum := TamSX3("FTR_NUMFAT")[1]
Local aArea := BMKArea("FTR,SE1")

While !LockByName("GAVGERNRNF",.T.,.T.)
EndDo

cRet := Left(GetMV("MV_GAVNRFT",,""),nTamNum)
cRet := If(!Empty(cRet),cRet,Replicate("0",nTamNum))

FTR->(DbOrderNickName("FTR_NUMFAT"))
SE1->(DbSetOrder(1))
While FTR->(DbSeek(xFilial("FTR")+(cRet := Soma1(cRet,nTamNum)))) ;
		.Or. SE1->(DbSeek(xFilial("SE1")+cPrefixo+cRet))
EndDo

PutMV("MV_GAVNRFT",cRet)

BMKArea(aArea)
UnLockByName("GAVGERNRNF",.T.,.T.)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM003IDFT | Autor ³ Alexandre B. Silva  ³ Data ³27/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Traz proximo ID de fatura                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM003IDFT()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM003                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM003IDFT

Local cProxID		:= Replicate("0",TamSX3("FTR_IDFAT")[1])
Local cQuery		:= ""
Local aArea			:= GetArea()
Local cAliasQry		:= GetNextAlias()

cQuery := "Select Max(FTR_IDFAT) ULTNUM "
//cQuery += "  From " + RetSqlName("FTR") + " FTR " + " With (NOLOCK) "
cQuery += "  From " + RetSqlName("FTR") + " FTR " //Retirada do With (NOLOCK) e Descomentar a ChangeQuery para rodar em ORACLE
cQuery += " Where FTR.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
//cQuery := ChangeQuery(cQuery)

cAliasQry	:= GetNextAlias()

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	                           
EndIf

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasQry, .F., .T. )

If ValType((cAliasQry)->ULTNUM) == "C" .And. !Empty((cAliasQry)->ULTNUM)

	cProxID := Soma1((cAliasQry)->ULTNUM,TamSX3("FTR_IDFAT")[1])

Else // Nao existem registros ainda, vai somar em 000000

	cProxID := Soma1(cProxID,TamSX3("FTR_IDFAT")[1])
	
EndIf
	
(cAliasQry)->(DbCloseArea())

While !LockByName( "FTRID"+cProxId,.T.,.T.)  //verifica se esta na memoria, sendo usado
	// busca o proximo numero disponivel 
	cProxID := Soma1(cProxID,TamSX3("FTR_IDFAT")[1])
EndDo

RestArea(aArea)

Return cProxID

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Cleiton A Souza     º Data ³ 31/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para que seja possível                    º±±
±±º          ³ identificar o menu funcional                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM003                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Static Function MenuDef()

Local aRotina   := {	{ STR0011,"GVM003Pesq"	, 0, 1, 0},;  //"Pesquisar"
						{ STR0012,"GVM003Fatu"	, 0, 4, 0},;  //"Gerar"
						{ STR0014,"GVM003View"	, 0, 2, 0, .F.},;  //"Faturas"
						{ STR0020,"GVM003Leg"	, 0, 0, 0} } // "Legenda"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada - Adiciona rotinas ao aRotina       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRotina := BmkInsOpc( "GVM003MNU", aRotina )
	
Return aRotina						
