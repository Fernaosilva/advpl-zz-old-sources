#INCLUDE "gavc002.ch"
#include "protheus.ch"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

// Defines para arrays de filtro
#define _NTAMFILTRO	6

#define _FLTGRPCLI	1
#define _FLTCODCLI	2
#define _FLTLOJCLI	3
#define _FLTCONTRA	4
#define _FLTASSUNT	5
#define _FLTTIMEK		6

// Defines para arrays de descricoes
#define _NTAMDESCRI	7

#define _DESGRPCLI	1
#define _DESCODCLI	2
#define _DESCONTRA	3
#define _DESASSUNT	4
#define _DESPERIOD	5
#define _DESMOEDA		6
#define _DESTIMEK		7

// Defines para painel de total faturado
#define _NTAMTOTFAT	6

#define _TOTFATVLPRE		1
#define _TOTFATVLBRU		2
#define _TOTFATVLCAN		3
#define _TOTFATVLSUB		4
#define _TOTFATVLIMP		5
#define _TOTFATVLLIQ		6

// Defines de array de impostos SE1
#define _IMPTAMARRAY	5 // Tamanho do array

#define _IMPIRRF		1 // IRRF
#define _IMPPIS			2 // PIS
#define _IMPCOFINS		3 // COFINS
#define _IMPCSLL		4 // CSLL
#define _IMPISS			5 // ISS

// Defines de array de detalhes de cancelamento
#define _FTDETTAMARRAY	6 // Tamanho do array

#define _FTDETHONOR		1 // Honorarios
#define _FTDETDESPE		2 // Despesas
#define _FTDETCFIN		3 // Condicoes Financeiras
#define _FTDETEVHON		4 // Eventos de Honorarios
#define _FTDETEVDES		5 // Eventos de Despesas
#define _FTDETABAT		6 // Abatimento Suplementar



// Defines de linhas da GetDados de Sumarios
#DEFINE _LTAMARRAY	25		// Tamanho do array

#DEFINE _LQTHORAPON	1		// Quantidade de horas apontadas
#DEFINE _LVLHORAPON	2		// Valor de horas apontadas
#DEFINE _LQTHORNFAT	3		// Quantidade de horas nao faturadas
#DEFINE _LVLHORNFAT	4		// Valor de horas nao faturadas
#DEFINE _LQTHORRETA	5		// Quantidade de horas retificadas (acrescimo)
#DEFINE _LVLHORRETA	6		// Valor de horas retificadas (acrescimo)
#DEFINE _LQTHORRETD	7		// Quantidade de horas retificadas (decrescimo)
#DEFINE _LVLHORRETD	8		// Valor de horas retificadas (decrescimo)
#DEFINE _LQTHORFAT	9		// Quantidade de horas faturadas
#DEFINE _LVLHORFAT	10		// Valor de horas faturadas
#DEFINE _LQTHORABER	11		// Quantidade de horas em aberto
#DEFINE _LVLHORABER	12		// Valor de horas em aberto
#DEFINE _LQTHORPFAT	13		// Quantidade de horas pre-faturadas
#DEFINE _LVLHORPFAT	14		// Valor de horas pre-faturadas
#DEFINE _LVLCFIAPON	15		// Valor de condicoes financeiras apontadas (em pre-faturas)
#DEFINE _LVLCFIFAT	16		// Valor de condicoes financeiras faturadas
#DEFINE _LVLEVEAPHR	17		// Valor de eventos apontados (honorarios)
#DEFINE _LVLEVEFTHR	18		// Valor de eventos faturados (honorarios)
#DEFINE _LVLEVEAPDE	19		// Valor de eventos apontados (despesas)
#DEFINE _LVLEVEFTDE	20		// Valor de eventos faturados (despesas)
#DEFINE _LVLDSPAPON	21		// Valor de despesas apontadas
#DEFINE _LVLDSPPFAT	22		// Valor de despesas em pre-faturas
#DEFINE _LVLDSPFAT	23		// Valor de despesas faturadas
#DEFINE _LVLDSPRETA	24		// Valor de despesas retificadas (acrescimo)
#DEFINE _LVLDSPRETD	25		// Valor de despesas retificadas (decrescimo)

// Tamanho da regua de processos para valores de apontamentos
#DEFINE _TAMREGUAAP 18

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGAVC002   บAutor  ณAlexandre B. Silva  บ Data ณ  08/03/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de Centra de Informa็๕es sobre faturamento do GAV     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGAV                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GAVC002

Local oDlgPrinc // Objeto do dialog principal

Local oFontArial	:= TFont():New("Arial",07,14,,.T.)

Local aButtons	:= {} // Array de botoes da enchoicebar
// Bloco de codigo do botao de OK, para recarregar dados de acordo com os parametros
Local bOk := { || If(oCbxCancel:nAt == 3,	(oBmpMaisSub:Hide(),oBmpPesqSub:Hide()),;
														(oBmpMaisSub:Show(),oBmpPesqSub:Show())) ,;
						Processa({ || CalcValAp(	oGetSum,dDataDe,dDataAte,lChkData,;
															AllTrim(Str(oCbxMoeda:nAt)),lChkMoeda,;
															aGetFiltro,oCbxCancel:nAT) },;
															STR0001,STR0002),; //"Aguarde..."###"Carregando valores de apontamentos."
						Processa({ || CalcTotFat(	aObjTotFat,aVlrTotFat,dDataDe,dDataAte,;
															AllTrim(Str(oCbxMoeda:nAt)),lChkMoeda,;
															aGetFiltro,aImpostos,;
															aValPre,aFTBruto,aFTLiquido,aFTCancela,oCbxCancel:nAT) },;
															STR0001,STR0003),; //"Aguarde..."###"Carregando valores de totalizadores."
						oFolderPar:nOption := 2, oFolderPar:Refresh() }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis para o painel de parametros                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local oFolderPar // Objeto para folder
Local aTitFldPar	:= { STR0004, STR0005 } //"Crit้rios"###"Informa็๕es"
Local aHdrFldPar	:= { "HEADER", "HEADER" }

// Get Gen้rica de Filtro
Local aGetFiltro	:= Array(_NTAMFILTRO)
Local aObjFiltro	:= Array(_NTAMFILTRO) 
Local aFiltroAnt	:= Array(_NTAMFILTRO) // Mantem valores anteriores de filtro para atualizacao de tela

// Bloco de codigo para funcao de validacao dos filtros
Local bValidaFil := { | _nItem | ValidaFil(aGetFiltro,_nItem,aObjFiltro,aFiltroAnt,aSayDescri,aObjDescri,;
															dDataDe,dDataAte,lChkData,aCbxMoeda[oCbxMoeda:nAt],lChkMoeda) }

// Objetos da tela de descricoes
Local aObjDescri	:= Array(_NTAMDESCRI)
Local aSayDescri	:= Array(_NTAMDESCRI)

// Periodo 
Local dDataDe	:= dDataBase // Data inicial
Local oDataDe // Objeto get
Local dDataAte	:= dDataBase // Data Final
Local oDataAte // Objeto get
Local bValidaDt := { | _nCampo | ValidaDt(dDataDe,oDataDe,dDataAte,oDataAte,_nCampo) }
Local oChkData // Objeto radiobutton
Local lChkData  := .F. // Variavel de controle do checkbox

// Moeda 
Local oCbxMoeda // Objeto combo
Local cCbxMoeda := "" 
Local aCbxMoeda := {} // Array de itens do combobox
Local oChkMoeda // Objeto radiobutton
Local lChkMoeda := .F. // Variavel de controle do checkbox

Local cFilSx6	:= ""

//Painel de sumarios
Local oPanelSum
				
Local bPesqPFat := { ||	PesqPFat(dDataDe,dDataAte,;
											AllTrim(Str(oCbxMoeda:nAt)),lChkMoeda,;
											aGetFiltro) }

Local bPesqFat := { |_nTip|	PesqFat(dDataDe,dDataAte,;
													AllTrim(Str(oCbxMoeda:nAt)),lChkMoeda,;
													aGetFiltro,oCbxCancel:nAt,_nTip) }

//Getdados de sumarios
Local aHeadSum	:= {} 
Local aColsSum	:= {}
Local oGetSum

Local oMenuSum // Menu pop-up da getdados de sumarios
Local aMenuSum := { {STR0006,	{ || MsAguarde( { || DlgToExcel({ {"GETDADOS",STR0007 + ; //"Exporta para Excel"###"Central de Informa็๕es - "
																										dtoc(dDataDe) + STR0008 + dtoc(dDataAte) +; //" a "
																										STR0009 + aCbxMoeda[oCbxMoeda:nAt],; //" Moeda: "
																										oGetSum:aHeader,oGetSum:aCols}}) },;
																					STR0010) } } , ;	 //"Aguarde... Exportando Dados"
							{STR0011, { || VerDetSum(oGetSum:oBrowse:nAt,dDataDe,dDataAte,lChkData,; //"Visualiza Detalhes"
																				AllTrim(Str(oCbxMoeda:nAt)),lChkMoeda,;
																				aGetFiltro) } } }

//Painel de totais
Local oFolderTot
//Local aTitFldTot	:= { "Faturamento", "Contas a Receber" }
//Local aHdrFldTot	:= { "HEADER", "HEADER" }
Local aTitFldTot	:= { STR0012 } //"Grupo / Cliente"
Local aHdrFldTot	:= { "HEADER" }

Local aObjTotFat	:= Array(_NTAMTOTFAT)
Local aVlrTotFat	:= Array(_NTAMTOTFAT)
Local aValPre		:= Array(_FTDETTAMARRAY) // Array com detalhes do total de pre-faturas
Local aImpostos		:= Array(_IMPTAMARRAY)
Local aFTBruto		:= Array(_FTDETTAMARRAY)
Local aFTLiquido	:= Array(_FTDETTAMARRAY)
Local aFtCancela	:= Array(_FTDETTAMARRAY)

//Combo para selecao de tipo de calculo de cancelamento
Local nOpcCancel := GetNewPar('MV_GVC02CC',1) // Opcao default do combo
Local oCbxCancel // Objeto combo
Local cCbxCancel := "" 
Local aCbxCancel := {STR0013,STR0014,STR0015} // Array de itens do combobox //"Canc. no perํodo"###"Canc. fora do perํodo"###"Canc. na compet๊ncia"

// Objetos para manipulacao dos bitmaps de subtotal
Local oBmpMaisSub // Objeto bitmap do '+'
Local oBmpPesqSub // Objeto bitmpa da 'lupa'

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o cabecalho da tela de atualizacoes                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cCadastro := STR0016 //"Central de Informa็๕es"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o tamanho dos DIALOG's padr๕es para todas as op็๕es   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utiliza็ใo de janela padrใo Microsiga

// Privates para consultas F3
Private cGrupoCli   := ""
Private cCliente	:= ""
Private cLoja		:= ""
Private cContrato	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o programa esta sendo executado p/modulo SIGAGAV ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ! AmIIn(65)
	Return .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcedimentos de inicializa็ใo geralณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
INCLUI := .F. // Para inicializadores padrao

// Inicializa array do combobox com as moedas existentes.

GetMv("MV_MOEDA1")
cFilSx6 := SX6->X6_FIL

While Substr(SX6->X6_VAR,1,8) == "MV_MOEDA" .And. ;
		SX6->(!Eof()) .And. SX6->X6_FIL == cFilSx6
		
	If Substr(SX6->X6_VAR,9,1) != "P"  // Desconsiderar plural
		Aadd( aCbxMoeda, GetMV(SX6->X6_VAR))
	Endif
	SX6->(DbSkip())
	
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Dialog Principal                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlgPrinc TITLE cCadastro FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFolder de criterios / informacoesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

oFolderPar := TFolder():New(C(015),C(002),aTitFldPar,aHdrFldPar,oDlgPrinc,,,, .T., .F.,C(437),C(060),)

// Painel de selecao de periodo

@ C(002),C(002) TO C(047),C(116) LABEL STR0017 OF oFolderPar:aDialogs[1] PIXEL //"Visใo"

@C(011),C(007) CHECKBOX oChkData VAR lChkData PROMPT STR0018 PIXEL SIZE 60, 09 OF oFolderPar:aDialogs[1] ;  //"Pelo faturamento"
ON CLICK (oChkData:cCaption := If(lChkData,STR0019,STR0018), oChkData:Refresh(),Eval(bValidaFil,0)) //"Pelo apontamento"###"Pelo faturamento"

@ C(020),C(007) SAY STR0020 COLOR CLR_BLUE PIXEL OF oFolderPar:aDialogs[1] //"De"
@ C(029),C(007) MSGET oDataDe VAR dDataDe VALID If(Eval(bValidaDt,1),Eval(bValidaFil,0),.F.) COLOR CLR_BLACK PIXEL OF oFolderPar:aDialogs[1]

@ C(020),C(057) SAY STR0021 COLOR CLR_BLUE PIXEL OF oFolderPar:aDialogs[1] //"At้"
@ C(029),C(057) MSGET oDataAte VAR dDataAte VALID If(Eval(bValidaDt,2),Eval(bValidaFil,0),.F.) COLOR CLR_BLACK PIXEL OF oFolderPar:aDialogs[1]

// Painel de selecao de moeda

@ C(002),C(121) TO C(047),C(177) LABEL STR0022 OF oFolderPar:aDialogs[1] PIXEL //"Moeda"

@C(011),C(125) CHECKBOX oChkMoeda VAR lChkMoeda PROMPT STR0023 FONT PIXEL SIZE 45, 09 OF oFolderPar:aDialogs[1] ;  //"Filtrar em"
	ON CLICK (oChkMoeda:cCaption := If(lChkMoeda,STR0024,STR0023), oChkMoeda:Refresh(),Eval(bValidaFil,0)) //"Converter em"###"Filtrar em"

@ C(029),C(125) MsComboBox oCbxMoeda Var cCbxMoeda Items aCbxMoeda PIXEL OF oFolderPar:aDialogs[1]

oCbxMoeda:bChange := { || Eval(bValidaFil,0) }
oCbxMoeda:nAt := 1
oCbxMoeda:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBox de filtros principaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

@ C(002),C(185) TO C(047),C(433) LABEL STR0025 OF oFolderPar:aDialogs[1] PIXEL //"Filtro"

aGetFiltro[_FLTGRPCLI] := Space(TamSX3('ACY_GRPVEN')[1])

@ C(007),C(193) SAY STR0026 COLOR CLR_BLUE PIXEL OF oFolderPar:aDialogs[1] //"Grupo Clientes"
@ C(014),C(193) MSGET aObjFiltro[_FLTGRPCLI] VAR aGetFiltro[_FLTGRPCLI] ;
			VALID Eval(bValidaFil,_FLTGRPCLI);
			COLOR CLR_BLACK F3 'ACY';
			SIZE 30,10 PIXEL OF oFolderPar:aDialogs[1]

aGetFiltro[_FLTCODCLI] := Space(TamSX3('A1_COD')[1])

@ C(007),C(263) SAY STR0027 COLOR CLR_BLUE PIXEL OF oFolderPar:aDialogs[1] //"Cliente"
@ C(014),C(263) MSGET aObjFiltro[_FLTCODCLI] VAR aGetFiltro[_FLTCODCLI] ;
			VALID Eval(bValidaFil,_FLTCODCLI);
			COLOR CLR_BLACK F3 'SA1CIG';
			SIZE 30,10 PIXEL OF oFolderPar:aDialogs[1]

aGetFiltro[_FLTLOJCLI] := Space(TamSX3('A1_LOJA')[1])

@ C(007),C(333) SAY STR0028 COLOR CLR_BLUE PIXEL OF oFolderPar:aDialogs[1] //"Loja"
@ C(014),C(333) MSGET aObjFiltro[_FLTLOJCLI] VAR aGetFiltro[_FLTLOJCLI] ;
			VALID Eval(bValidaFil,_FLTLOJCLI);
			COLOR CLR_BLACK ;
			SIZE 15,10 PIXEL OF oFolderPar:aDialogs[1]

aGetFiltro[_FLTCONTRA] := Space(TamSX3('FSC_CODIGO')[1])

@ C(027),C(193) SAY STR0029 COLOR CLR_BLUE PIXEL OF oFolderPar:aDialogs[1] //"Contrato"
@ C(034),C(193) MSGET aObjFiltro[_FLTCONTRA] VAR aGetFiltro[_FLTCONTRA] ;
			VALID Eval(bValidaFil,_FLTCONTRA);
			COLOR CLR_BLACK F3 'FSCCIG';
			SIZE 50,10 PIXEL OF oFolderPar:aDialogs[1]

aGetFiltro[_FLTASSUNT] := Space(TamSX3('FSB_CODIGO')[1])

@ C(027),C(263) SAY STR0030 COLOR CLR_BLUE PIXEL OF oFolderPar:aDialogs[1] //"Assunto"
@ C(034),C(263) MSGET aObjFiltro[_FLTASSUNT] VAR aGetFiltro[_FLTASSUNT] ;
			VALID Eval(bValidaFil,_FLTASSUNT);
			COLOR CLR_BLACK F3 'FSBCIG';
			SIZE 50,10 PIXEL OF oFolderPar:aDialogs[1]

aGetFiltro[_FLTTIMEK] := Space(TamSX3('FSA_CODIGO')[1])

@ C(027),C(333) SAY STR0031 COLOR CLR_BLUE PIXEL OF oFolderPar:aDialogs[1] //"Timekeeper"
@ C(034),C(333) MSGET aObjFiltro[_FLTTIMEK] VAR aGetFiltro[_FLTTIMEK] ;
			VALID Eval(bValidaFil,_FLTTIMEK);
			COLOR CLR_BLACK F3 'FSA';
			SIZE 50,10 PIXEL OF oFolderPar:aDialogs[1]

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPainel de descricoes das opcoes selecionadasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

aFill(aSayDescri,"")

@ C(005),C(002) SAY STR0032 SIZE 50,09 PIXEL OF oFolderPar:aDialogs[2] //"Grupo de Clientes: "
@ C(005),C(050) SAY aObjDescri[_DESGRPCLI] VAR aSayDescri[_DESGRPCLI] COLOR CLR_BLUE SIZE 60,09 PIXEL OF oFolderPar:aDialogs[2]

@ C(005),C(160) SAY STR0033 SIZE 20,09 PIXEL OF oFolderPar:aDialogs[2] //"Cliente: "
@ C(005),C(185) SAY aObjDescri[_DESCODCLI] VAR aSayDescri[_DESCODCLI] COLOR CLR_BLUE SIZE 160,09 PIXEL OF oFolderPar:aDialogs[2]

@ C(015),C(002) SAY STR0034  SIZE 30,09 PIXEL OF oFolderPar:aDialogs[2] //"Contrato: "
@ C(015),C(050) SAY aObjDescri[_DESCONTRA] VAR aSayDescri[_DESCONTRA] COLOR CLR_BLUE SIZE 160,09 PIXEL OF oFolderPar:aDialogs[2]

@ C(015),C(160) SAY STR0035  SIZE 30,09 PIXEL OF oFolderPar:aDialogs[2] //"Assunto: "
@ C(015),C(185) SAY aObjDescri[_DESASSUNT] VAR aSayDescri[_DESASSUNT] COLOR CLR_BLUE SIZE 200,09 PIXEL OF oFolderPar:aDialogs[2]

@ C(025),C(002) SAY STR0036 SIZE 30,09 PIXEL OF oFolderPar:aDialogs[2] //"Perํodo: "
@ C(025),C(050) SAY aObjDescri[_DESPERIOD] VAR aSayDescri[_DESPERIOD] COLOR CLR_BLUE SIZE 160,09 PIXEL OF oFolderPar:aDialogs[2]

@ C(025),C(160) SAY STR0037 SIZE 30,09 PIXEL OF oFolderPar:aDialogs[2] //"Moeda: "
@ C(025),C(185) SAY aObjDescri[_DESMOEDA] VAR aSayDescri[_DESMOEDA] COLOR CLR_BLUE SIZE 160,09 PIXEL OF oFolderPar:aDialogs[2]

@ C(035),C(002) SAY STR0038 SIZE 30,09 PIXEL OF oFolderPar:aDialogs[2] //"Timekeeper: "
@ C(035),C(050) SAY aObjDescri[_DESTIMEK] VAR aSayDescri[_DESTIMEK] COLOR CLR_BLUE SIZE 160,09 PIXEL OF oFolderPar:aDialogs[2]

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPainel de sumarios             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPanelSum := TPanel():New(C(80),C(02),,oDlgPrinc, NIL, .T., .F., NIL, NIL,;
									C(200),C(190), .T., .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem da getdados de resumosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

aHeadSum	:= MontaHSum()
aColsSum	:= MontaGSum(aHeadSum)

oGetSum := MsNewGetDados():New(1,1,1,316,0,,,,,,9999,,,,oPanelSum,aHeadSum,aColsSum)

oGetSum:oBrowse:bRClicked := { || MenuSum(oMenuSum,aMenuSum,oDlgPrinc,oGetSum) } 

AlignObject(oPanelSum,{oGetSum:oBrowse},1,1,{100})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem do painel de totais   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

oFolderTot := TFolder():New(C(80),C(210),aTitFldTot,aHdrFldTot,oDlgPrinc,,,, .T., .F.,C(227),C(190),)

aFill(aVlrTotFat,0.00)

@ C(015),C(005) SAY STR0039 FONT oFontArial COLOR CLR_BLUE OF oFolderTot:aDialogs[1] PIXEL //"Total pr้-f	aturado: "
@ C(013),C(090) MSGET aObjTotFat[_TOTFATVLPRE] VAR aVlrTotFat[_TOTFATVLPRE] PICTURE "@E 99,999,999,999.99" ;
					SIZE 50,10 COLOR CLR_BLACK PIXEL OF oFolderTot:aDialogs[1] READONLY
@ C(015),C(146) BITMAP RESOURCE "PMSMAIS" SIZE 07,07 NOBORDER ADJUST ON CLICK VerDetFat(aValPre,1) OF oFolderTot:aDialogs[1] PIXEL
@ C(015),C(161) BITMAP RESOURCE "PMSPESQ" SIZE 07,07 NOBORDER ADJUST ON CLICK Eval(bPesqPFat) OF oFolderTot:aDialogs[1] PIXEL

@ C(035),C(005) SAY STR0040 FONT oFontArial COLOR CLR_BLUE OF oFolderTot:aDialogs[1] PIXEL //"Total faturado (bruto): "
@ C(033),C(090) MSGET aObjTotFat[_TOTFATVLBRU] VAR aVlrTotFat[_TOTFATVLBRU] PICTURE "@E 99,999,999,999.99" ;
					SIZE 50,10 COLOR CLR_BLACK PIXEL OF oFolderTot:aDialogs[1] READONLY
@ C(035),C(146) BITMAP RESOURCE "PMSMAIS" SIZE 07,07 NOBORDER ADJUST ON CLICK VerDetFat(aFTBruto,2) OF oFolderTot:aDialogs[1] PIXEL
@ C(035),C(161) BITMAP RESOURCE "PMSPESQ" SIZE 07,07 NOBORDER ADJUST ON CLICK Eval(bPesqFat,1) OF oFolderTot:aDialogs[1] PIXEL
					
// Total cancelado
@ C(053),C(090) MSGET aObjTotFat[_TOTFATVLCAN] VAR aVlrTotFat[_TOTFATVLCAN] PICTURE "@E 99,999,999,999.99" ;
					SIZE 50,10 COLOR CLR_RED PIXEL OF oFolderTot:aDialogs[1] READONLY
@ C(055),C(146) BITMAP RESOURCE "PMSMAIS" SIZE 07,07 NOBORDER ADJUST ON CLICK VerDetFat(aFTCancela,3) OF oFolderTot:aDialogs[1] PIXEL
@ C(055),C(161) BITMAP RESOURCE "PMSPESQ" SIZE 07,07 NOBORDER ADJUST ON CLICK Eval(bPesqFat,2) OF oFolderTot:aDialogs[1] PIXEL

@ C(075),C(005) SAY STR0041 FONT oFontArial COLOR CLR_BLUE OF oFolderTot:aDialogs[1] PIXEL //"Subtotal: "
@ C(073),C(090) MSGET aObjTotFat[_TOTFATVLSUB] VAR aVlrTotFat[_TOTFATVLSUB] PICTURE "@E 99,999,999,999.99" ;
					SIZE 50,10 PIXEL OF oFolderTot:aDialogs[1] READONLY
@ C(075),C(146) BITMAP oBmpMaisSub RESOURCE "PMSMAIS" SIZE 07,07 NOBORDER ADJUST ON CLICK VerDetFat(aFTLiquido,4) OF oFolderTot:aDialogs[1] PIXEL
@ C(075),C(161) BITMAP oBmpPesqSub RESOURCE "PMSPESQ" SIZE 07,07 NOBORDER ADJUST ON CLICK Eval(bPesqFat,3) OF oFolderTot:aDialogs[1] PIXEL

@ C(095),C(005) SAY STR0042 FONT oFontArial COLOR CLR_RED OF oFolderTot:aDialogs[1] PIXEL  //"Total de impostos: "
@ C(093),C(090) MSGET aObjTotFat[_TOTFATVLIMP] VAR aVlrTotFat[_TOTFATVLIMP] PICTURE "@E 99,999,999,999.99" ;
					SIZE 50,10 COLOR CLR_RED PIXEL OF oFolderTot:aDialogs[1] READONLY
@ C(095),C(146) BITMAP RESOURCE "PMSMAIS" SIZE 07,07 NOBORDER ADJUST ON CLICK MostraImp(aImpostos) OF oFolderTot:aDialogs[1] PIXEL
					
@ C(115),C(005) SAY STR0043 FONT oFontArial COLOR CLR_BLUE OF oFolderTot:aDialogs[1] PIXEL  //"Total faturado (lํquido): "
@ C(113),C(090) MSGET aObjTotFat[_TOTFATVLLIQ] VAR aVlrTotFat[_TOTFATVLLIQ] PICTURE "@E 99,999,999,999.99" ;
					SIZE 50,10 COLOR CLR_BLACK PIXEL OF oFolderTot:aDialogs[1] READONLY

// Cria combobox de selecao de tipo de cancelamento - tem que ser o ultimo objeto, para nao ter problemas com 
// a avaliacao do bOk
@ C(053),C(005) MsComboBox oCbxCancel Var cCbxCancel Items aCbxCancel SIZE 70,10 PIXEL OF oFolderTot:aDialogs[1]

oCbxCancel:nAt := nOpcCancel
oCbxCancel:bChange :=bOk
oCbxCancel:Refresh()

// Inicializa array de impostos
aFill(aImpostos,0.00)

// Inicializa arrays de faturas
aFill(aValPre,0.00)
aFill(aFTBruto,0.00)
aFill(aFTLiquido,0.00)
aFill(aFTCancela,0.00)

ACTIVATE MSDIALOG oDlgPrinc ON INIT EnchoiceBar( oDlgPrinc,bOk, { || oDlgPrinc:End() },,aButtons)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณValidaFil บAutor  ณAlexandre B. Silva  บ Data ณ  09/03/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao dos filtros da C.I.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidaFil(aFiltro,nPosFilt,aObjFil,aFiltAnt,aSayDescri,aObjDescri,;
									dDataDe,dDataAte,lChkData,cDesMoeda,lChkMoeda)

Local lRet 		 := .T.
Local aTamFiltro := Array(_NTAMFILTRO)
Local cMensagem	 := ""

aTamFiltro[_FLTGRPCLI] := TamSX3('ACY_GRPVEN')[1]
aTamFiltro[_FLTCODCLI] := TamSX3('A1_COD')[1]
aTamFiltro[_FLTLOJCLI] := TamSX3('A1_LOJA')[1]
aTamFiltro[_FLTCONTRA] := TamSX3('FSC_CODIGO')[1]
aTamFiltro[_FLTASSUNT] := TamSX3('FSB_CODIGO')[1]
aTamFiltro[_FLTTIMEK]  := TamSX3('FSA_CODIGO')[1]

If nPosFilt != 0 // Chamadas que nao sao de validacao

	If !Empty(aFiltro[nPosFilt])
	
		Do Case
		
			Case nPosFilt == _FLTGRPCLI
			
				If (lRet := GavTemChav('ACY',aFiltro[_FLTGRPCLI],1,.F.,.T.))
				
					aSayDescri[_DESGRPCLI] := ACY->ACY_DESCRI
					cGrupoCli := ACY->ACY_GRPVEN
					
				EndIf
				
			Case nPosFilt == _FLTCODCLI
			
				If (lRet := GavTemChav('SA1',aFiltro[_FLTCODCLI],1,.F.,.T.))
	
					SA1->(DbSetOrder(1))
					SA1->(DbSeek(xFilial('SA1')+aFiltro[_FLTCODCLI]))
	
					If Empty(aFiltro[_FLTGRPCLI])
	
						aFiltro[_FLTGRPCLI] := SA1->A1_GRPVEN
	
						ACY->(DbSetOrder(1))
						ACY->(DbSeek(xFilial('ACY')+SA1->A1_GRPVEN))
	
						aSayDescri[_DESGRPCLI] := ACY->ACY_DESCRI
						cGrupoCli := ACY->ACY_GRPVEN
	
					ElseIf !Empty(SA1->A1_GRPVEN) .And. SA1->A1_GRPVEN != aFiltro[_FLTGRPCLI]
	
						cMensagem := STR0044 //"O cliente nใo pertence ao grupo informado"
	
					EndIf
					
					If Empty(cMensagem)
						
						aSayDescri[_DESCODCLI] := SA1->A1_NOME
						cCliente := SA1->A1_COD
						
					EndIf
	
				EndIf
		
			Case nPosFilt == _FLTLOJCLI
			
				If (lRet := GavTemChav('SA1',aFiltro[_FLTCODCLI]+aFiltro[_FLTLOJCLI],1,.F.,.T.,.F.))
	
					SA1->(DbSetOrder(1))
					SA1->(DbSeek(xFilial('SA1')+aFiltro[_FLTCODCLI]+aFiltro[_FLTLOJCLI]))
	
					If Empty(aFiltro[_FLTGRPCLI])
	
						aFiltro[_FLTGRPCLI] := SA1->A1_GRPVEN
						
						ACY->(DbSetOrder(1))
						ACY->(DbSeek(xFilial('ACY')+SA1->A1_GRPVEN))
	
						aSayDescri[_DESGRPCLI] := ACY->ACY_DESCRI
						cGrupoCli := ACY->ACY_GRPVEN
	
					ElseIf !Empty(SA1->A1_GRPVEN) .And. SA1->A1_GRPVEN != aFiltro[_FLTGRPCLI]
	
						cMensagem := STR0044 //"O cliente nใo pertence ao grupo informado"
	
					EndIf
					
					If Empty(cMensagem)
						
						aSayDescri[_DESCODCLI] := SA1->A1_NOME
						cCliente := SA1->A1_COD 
						cLoja		:= SA1->A1_LOJA
						
					EndIf
	
				EndIf
	
			Case nPosFilt == _FLTCONTRA
			
				If (lRet := GavTemChav('FSC',aFiltro[_FLTCONTRA],1,.F.,.T.))
	
					FSC->(DbOrderNickName('FSC_CODIGO'))
					FSC->(DbSeek(xFilial('FSC')+aFiltro[_FLTCONTRA]))
	
					If Empty(aFiltro[_FLTCODCLI])
	
						SA1->(DbSetOrder(1))
						SA1->(DbSeek(xFilial('SA1')+FSC->FSC_CODCLI+FSC->FSC_LOJA))
	
						If Empty(aFiltro[_FLTGRPCLI])
	
							aFiltro[_FLTGRPCLI] := SA1->A1_GRPVEN
							
							ACY->(DbSetOrder(1))
							ACY->(DbSeek(xFilial('ACY')+SA1->A1_GRPVEN))
		
							aSayDescri[_DESGRPCLI] := ACY->ACY_DESCRI
							cGrupoCli := ACY->ACY_GRPVEN
	
						ElseIf !Empty(SA1->A1_GRPVEN) .And. SA1->A1_GRPVEN != aFiltro[_FLTGRPCLI]
	
							cMensagem := STR0044 //"O cliente nใo pertence ao grupo informado"
	
						EndIf
	
						If Empty(cMensagem)
	
							aFiltro[_FLTCODCLI] := SA1->A1_COD
							aFiltro[_FLTLOJCLI] := SA1->A1_LOJA
						
							aSayDescri[_DESCODCLI] := SA1->A1_NOME
							
							cCliente := SA1->A1_COD 
							cLoja		:= SA1->A1_LOJA
	
						EndIf
	
					ElseIf FSC->FSC_CODCLI != aFiltro[_FLTCODCLI]
	
						cMensagem := STR0045 //"O contrato nใo pertence ao cliente informado"
	
					EndIf
					
					If Empty(cMensagem)
					
						aSayDescri[_DESCONTRA] := FSC->FSC_DESCRI
						cContrato := FSC->FSC_CODIGO
						
					EndIf
					
				EndIf
	
			Case nPosFilt == _FLTASSUNT
			
				If (lRet := GavTemChav('FSB',aFiltro[_FLTASSUNT],1,.F.,.T.))
	
					FSB->(DbOrderNickName('FSB_CODIGO'))
					FSB->(DbSeek(xFilial('FSB')+aFiltro[_FLTASSUNT]))
	
					If Empty(aFiltro[_FLTCONTRA])
					
						FSC->(DbOrderNickName('FSC_CODIGO'))
						FSC->(DbSeek(xFilial('FSC')+FSB->FSB_CONTRA))
	
						If Empty(aFiltro[_FLTCODCLI])
		
							SA1->(DbSetOrder(1))
							SA1->(DbSeek(xFilial('SA1')+FSC->FSC_CODCLI+FSC->FSC_LOJA))
		
							If Empty(aFiltro[_FLTGRPCLI])
		
								aFiltro[_FLTGRPCLI] := SA1->A1_GRPVEN
									
								ACY->(DbSetOrder(1))
								ACY->(DbSeek(xFilial('ACY')+SA1->A1_GRPVEN))
			
								aSayDescri[_DESGRPCLI] := ACY->ACY_DESCRI
								
								cGrupoCli := ACY->ACY_GRPVEN
		
							ElseIf !Empty(SA1->A1_GRPVEN) .And. SA1->A1_GRPVEN != aFiltro[_FLTGRPCLI]
		
								cMensagem := STR0044 //"O cliente nใo pertence ao grupo informado"
		
							EndIf
		
							If Empty(cMensagem)
		
								aFiltro[_FLTCODCLI] := SA1->A1_COD
								aFiltro[_FLTLOJCLI] := SA1->A1_LOJA
		
								aSayDescri[_DESCODCLI] := SA1->A1_NOME
								
								cCliente := SA1->A1_COD 
								cLoja		:= SA1->A1_LOJA
	
							EndIf
	
						ElseIf FSB->FSB_CODCLI != aFiltro[_FLTCODCLI]
		
							cMensagem := STR0046 //"O assunto nใo pertence ao cliente informado"
		
						EndIf
						
						If Empty(cMensagem)
						
							aFiltro[_FLTCONTRA] := FSC->FSC_CODIGO
							
							aSayDescri[_DESCONTRA] := FSC->FSC_DESCRI
							aSayDescri[_DESASSUNT] := FSB->FSB_DESCRI
							
							cContrato := FSC->FSC_CODIGO
							
						EndIf
						
					Else
					
						FSB->(DbOrderNickName('FSB_CONTRA'))
					
						If !FSB->(DbSeek(xFilial('FSB')+aFiltro[_FLTCONTRA]+aFiltro[_FLTASSUNT]))
					
							cMensagem := STR0047 //"O assunto nใo pertence ao contrato informado"

						Else
					
							aSayDescri[_DESASSUNT] := FSB->FSB_DESCRI
							
						EndIf
						
					EndIf
					
				EndIf
				
			Case nPosFilt == _FLTTIMEK
	
				If (lRet := GavTemChav('FSA',aFiltro[_FLTTIMEK],1,.F.,.T.))
	
					FSA->(DbOrderNickName('FSA_CODIGO'))
					FSA->(DbSeek(xFilial('FSA')+aFiltro[_FLTTIMEK]))
					
					aSayDescri[_DESTIMEK] := FSA->FSA_APELID
					
				EndIf

		EndCase
		
	Else // Empty(aFiltro[nPosFilt])
	
		Do Case
	
			Case nPosFilt == _FLTGRPCLI
	
				cGrupoCli := ''
				cCliente := ''
				cLoja		:= ''
				cContrato := ''
			
				aSayDescri[_DESGRPCLI] := ''
				aSayDescri[_DESCODCLI] := ''
				aSayDescri[_DESCONTRA] := ''
				aSayDescri[_DESASSUNT] := ''
	
			Case nPosFilt == _FLTCODCLI
			
				cCliente := ''
				cLoja		:= ''
				cContrato := ''
				aSayDescri[_DESCODCLI] := ''
				aSayDescri[_DESCONTRA] := ''
				aSayDescri[_DESASSUNT] := ''
				
			Case nPosFilt == _FLTLOJCLI
			
				cLoja := ''
				cContrato := ''
	
				aSayDescri[_DESCONTRA] := ''
				aSayDescri[_DESASSUNT] := ''
				
			Case nPosFilt == _FLTCONTRA
			
				cContrato := ''
				aSayDescri[_DESCONTRA] := ''
				aSayDescri[_DESASSUNT] := ''
				
			Case nPosFilt == _FLTASSUNT
			
				aSayDescri[_DESASSUNT] := ''
				
			Case nPosFilt == _FLTTIMEK
			
				aSayDescri[_DESTIMEK] := ''
				
		EndCase
		
	EndIf
	
EndIf // nPosFilt != 0

If lRet

	aSayDescri[_DESPERIOD] := STR0048 + dtoc(dDataDe) + STR0049 + dtoc(dDataAte) + ; //"De "###" at้ "
										" (" + If(lChkData,STR0019,STR0018) + ")" //"Pelo apontamento"###"Pelo faturamento"
	aObjDescri[_DESPERIOD]:Refresh()       	

	aSayDescri[_DESMOEDA] := cDesMoeda + " (" + If(lChkMoeda,STR0050,STR0051) + ")" //"Converter"###"Filtrar"
	aObjDescri[_DESMOEDA]:Refresh()

	If !Empty(cMensagem)
	
		MsgStop(cMensagem)
		lRet := .F.
	
	ElseIf (nPosFilt != 0) .and. (aFiltro[nPosFilt] != aFiltAnt[nPosFilt])
	
		aEval(aTamFiltro,{ | _nTam, _nInd | If(_nInd > nPosFilt .and. _nInd != _FLTTIMEK, aFiltro[_nInd] := Space(_nTam),Nil) } )
		aEval(aObjFil,{ | _oObj, _nInd | aObjFil[_nInd]:Refresh() } )
		aEval(aFiltro,{ | _cFiltro, _nInd | aFiltAnt[_nInd] := _cFiltro } )
		aEval(aObjDescri, { | _oObj, _nInd | aObjDescri[_nInd]:Refresh() } )
		
	EndIf
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณValidaDt  บAutor  ณAlexandre B. Silva  บ Data ณ  09/03/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao do periodo nos parametros da C.I.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidaDt(dDataDe,oDataDe,dDataAte,oDataAte,nCampo)

Local lRet 		:= .T.
Local cMensagem := ""                                 	

If nCampo == 1 // Data de

	If !Empty(dDataDe) .And. !Empty(dDataAte) .And. dDataDe > dDataAte
		cMensagem := STR0052 //"A Data Inicial nใo pode ser maior que a Final."
	EndIf

Else // Data Ate

	If !Empty(dDataAte) .And. !Empty(dDataDe) .And. dDataDe > dDataAte
		cMensagem := STR0053 //"A Data Final nใo pode ser menor que a Inicial."
	EndIf

EndIf

If !(lRet := Empty(cMensagem))

	MsgStop(cMensagem)
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณMontaHSum บAutor  ณAlexandre B. Silva  บ Data ณ  09/03/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta aHeader para GetDados de Sumarios                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaHSum

Local aHeadSum	:= Array(2)

aEval(aHeadSum,{ | _aH, _nInd | aHeadSum[_nInd] := Array(17), aFill(aHeadSum[_nInd],"") } )

aHeadSum[1][1] := STR0054 //"Descri็ใo"
aHeadSum[1][2] := "cDescSum"
aHeadSum[1][3] := " "
aHeadSum[1][4] := 40
aHeadSum[1][5] := 0
aHeadSum[1][8] := "C"

aHeadSum[2][1] := STR0055 //"Valor"
aHeadSum[2][2] := "nValSumPer"
aHeadSum[2][3] := "@E 99,999,999,999.99"
aHeadSum[2][4] := 16
aHeadSum[2][5] := 2
aHeadSum[2][8] := "N"                    

Return aHeadSum

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณMontaGSum บAutor  ณAlexandre B. Silva  บ Data ณ  09/03/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta aCols   para GetDados de Sumarios                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaGSum(aHeadSum)

Local aColsSum	:= Array(_LTAMARRAY)

aColsSum[_LQTHORAPON]	:= {STR0056,0.00,.F.} //"Quantidade de horas apontadas"
aColsSum[_LVLHORAPON]	:= {STR0057,0.00,.F.} //"Valor das horas apontadas"
aColsSum[_LQTHORNFAT]	:= {STR0058,0.00,.F.} //"Quantidade de horas nใo faturแveis"
aColsSum[_LVLHORNFAT]	:= {STR0059,0.00,.F.} //"Valor das horas nใo faturแveis"
aColsSum[_LQTHORRETA]	:= {STR0060,0.00,.F.} //"Quantidade de horas retificadas (acr้scimo)"
aColsSum[_LVLHORRETA]	:= {STR0061,0.00,.F.} //"Valor das horas retificadas (acr้scimo)"
aColsSum[_LQTHORRETD]	:= {STR0062,0.00,.F.} //"Quantidade de horas retificadas (decr้scimo)"
aColsSum[_LVLHORRETD]	:= {STR0063,0.00,.F.} //"Valor das horas retificadas (decr้scimo)"
aColsSum[_LQTHORFAT]	:= {STR0064,0.00,.F.} //"Quantidade de horas faturadas"
aColsSum[_LVLHORFAT]	:= {STR0065,0.00,.F.} //"Valor das horas faturadas"
aColsSum[_LQTHORABER]	:= {STR0066,0.00,.F.} //"Quantidade de horas em aberto"
aColsSum[_LVLHORABER]	:= {STR0067,0.00,.F.} //"Valor de horas em aberto"
aColsSum[_LQTHORPFAT]	:= {STR0068,0.00,.F.} //"Quantidade de horas em pr้-faturas"
aColsSum[_LVLHORPFAT]	:= {STR0069,0.00,.F.} //"Valor de horas em pr้-faturas"
aColsSum[_LVLCFIAPON]	:= {STR0070,0.00,.F.} //"Valor de cond. financeiras pr้-faturadas"
aColsSum[_LVLCFIFAT]	:= {STR0071,0.00,.F.} //"Valor de cond. financeiras faturadas"
aColsSum[_LVLEVEAPHR]	:= {STR0072,0.00,.F.} //"Valor dos eventos de honorแrios apontados"
aColsSum[_LVLEVEFTHR]	:= {STR0073,0.00,.F.} //"Valor dos eventos de honorแrios faturados"
aColsSum[_LVLEVEAPDE]	:= {STR0074,0.00,.F.} //"Valor dos eventos de despesas apontados"
aColsSum[_LVLEVEFTDE]	:= {STR0075,0.00,.F.} //"Valor dos eventos de despesas faturados"
aColsSum[_LVLDSPAPON]	:= {STR0076,0.00,.F.} //"Valor das despesas apontadas"
aColsSum[_LVLDSPPFAT]	:= {STR0077,0.00,.F.} //"Valor das despesas em pr้-faturas"
aColsSum[_LVLDSPFAT]	:= {STR0078,0.00,.F.} //"Valor das despesas faturadas"
aColsSum[_LVLDSPRETA]	:= {STR0079,0.00,.F.} //"Valor das despesas retificadas (acr้scimo)"
aColsSum[_LVLDSPRETD]	:= {STR0080,0.00,.F.} //"Valor das despesas retificadas (decr้scimo)"

Return aColsSum

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณMenuSum   บAutor  ณAlexandre B. Silva  บ Data ณ  11/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta menu    para GetDados de Sumarios                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuSum(oMenuSum,aMenuSum,oDlg,oGet)

Menu oMenuSum PopUp

	aEval(aMenuSum, { | _aMenu | MenuAddItem( _aMenu[1] ,,,.T.,,,,oMenuSum,_aMenu[2]) } )

EndMenu

Activate PopUp oMenuSum at MouseX(oDlg,oGet),MouseY(oDlg,oGet)

Return Nil


Static Function MouseX(oDlg,oGet)
Return oDlg:oCtlFocus:nLeft+( oGet:oBrowse:ColPos * 120 )

Static Function MouseY(oDlg,oGet)
Return oGet:oWnd:nTop+100+( oGet:oBrowse:nAt  * 15 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcValAp บAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega valores para GetDados de Sumarios                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkData := .F. para Faturamento, .T. para apontamento
lChkMoeda := .F. para filtrar, .T. para converter
nTipoCanc := 1 para canceladas no periodo, 2 para canceladas fora do periodo
*/
Static Function CalcValAp(oGetSum,dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro,nTipoCanc)

Local aTemp   := {}
Local nPosDel := Len(oGetSum:aHeader)+1

ProcRegua(_TAMREGUAAP)

// Valores de honorarios apontados
aTemp := CalcHorApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

oGetSum:aCols[_LQTHORAPON][2] := aTemp[1] // Horas apontadas no periodo
oGetSum:aCols[_LVLHORAPON][2] := aTemp[2] // Valor das horas apontadas no periodo

IncProc()

// Valores de honorarios nao faturaveis
aTemp := CalcHorNFa(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

oGetSum:aCols[_LQTHORNFAT][2] := aTemp[1] // Horas nao faturaveis no periodo
oGetSum:aCols[_LVLHORNFAT][2] := aTemp[2] // Valor das horas nao faturaveis no periodo

IncProc()

// Valores de honorarios retificados (acrescimo)
aTemp := CalcHorRet(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,1)

oGetSum:aCols[_LQTHORRETA][2] := aTemp[1] // Horas retificadas no periodo
oGetSum:aCols[_LVLHORRETA][2] := aTemp[2] // Valor das horas retificadas no periodo

IncProc()

// Valores de honorarios retificados (derescimo)
aTemp := CalcHorRet(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,2)

oGetSum:aCols[_LQTHORRETD][2] := aTemp[1] // Horas retificadas no periodo
oGetSum:aCols[_LVLHORRETD][2] := aTemp[2] // Valor das horas retificadas no periodo

IncProc()

// Valores de honorarios faturados
aTemp := CalcHorFat(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

oGetSum:aCols[_LQTHORFAT][2] := aTemp[1] // Horas faturadas no periodo
oGetSum:aCols[_LVLHORFAT][2] := aTemp[2] // Valor das horas faturadas no periodo

IncProc()

// Valores de honorarios em aberto
aTemp := CalcHorAbe(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

oGetSum:aCols[_LQTHORABER][2] := aTemp[1] // Horas em aberto no periodo
oGetSum:aCols[_LVLHORABER][2] := aTemp[2] // Valor das horas em aberto no periodo

IncProc()

// Valores de honorarios em pre-faturas
aTemp := CalcHorPFa(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

oGetSum:aCols[_LQTHORPFAT][2] := aTemp[1] // Horas em pre-faturas no periodo
oGetSum:aCols[_LVLHORPFAT][2] := aTemp[2] // Valor das horas em pre-faturas no periodo

IncProc()

// Valores de cond. financeiras pre-faturadas

If Empty(aFiltro[_FLTTIMEK]) // Somente calcula quando nao filtra timekeeper

	aTemp := CalcCFiApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)
	
	oGetSum:aCols[_LVLCFIAPON][2] := aTemp[1] // Valor das condicoes financeiras pre-faturadas no periodo
	oGetSum:aCols[_LVLCFIAPON][nPosDel] := .F.
	
Else

	oGetSum:aCols[_LVLCFIAPON][2] := 0 // Valor das condicoes financeiras pre-faturadas no periodo
	oGetSum:aCols[_LVLCFIAPON][nPosDel] := .T.

EndIf	

IncProc()

// Valores de cond. financeiras faturadas

If Empty(aFiltro[_FLTTIMEK]) // Somente calcula quando nao filtra timekeeper

	aTemp := CalcCFiFat(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)
	
	oGetSum:aCols[_LVLCFIFAT][2] := aTemp[1] // Valor das condicoes financeiras faturadas no periodo
	oGetSum:aCols[_LVLCFIFAT][nPosDel] := .F. // Marca como nao deletada
	
Else                                          

	oGetSum:aCols[_LVLCFIFAT][2] := 0 // Valor das condicoes financeiras pre-faturadas no periodo
	oGetSum:aCols[_LVLCFIFAT][nPosDel] := .T. // Marca como deletadas
	
EndIf

IncProc()

// Valores de eventos apontados (honorarios)
aTemp := CalcEveApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,'1')

oGetSum:aCols[_LVLEVEAPHR][2] := aTemp[1] // Valor dos eventos apontados no periodo

IncProc()

// Valores de eventos apontados (despesas)
aTemp := CalcEveApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,'2')

oGetSum:aCols[_LVLEVEAPDE][2] := aTemp[1] // Valor dos eventos apontados no periodo

IncProc()

// Valores de eventos faturados (honorarios)
aTemp := CalcEveFat(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro,'1')

oGetSum:aCols[_LVLEVEFTHR][2] := aTemp[1] // Valor dos eventos faturados no periodo

IncProc()

// Valores de eventos faturados (despesas)
aTemp := CalcEveFat(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro,'2')

oGetSum:aCols[_LVLEVEFTDE][2] := aTemp[1] // Valor dos eventos faturados no periodo

IncProc()

// Valores de despesas apontadas
aTemp := CalcDspApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

oGetSum:aCols[_LVLDSPAPON][2] := aTemp[1] // Valor das despesas apontadas no periodo

IncProc()

// Valores de despesas em pre-fatura
aTemp := CalcDspPFa(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

oGetSum:aCols[_LVLDSPPFAT][2] := aTemp[1] // Valor das despesas apontadas no periodo

IncProc()

// Valores de despesas faturadas
aTemp := CalcDspFat(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

oGetSum:aCols[_LVLDSPFAT][2] := aTemp[1] // Valor das despesas faturadas no periodo

IncProc()

// Valores de despesas (acrescimo)
aTemp := CalcDspRet(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,1)

oGetSum:aCols[_LVLDSPRETA][2] := aTemp[1] // Valor das despesas faturadas no periodo

IncProc()

// Valores de despesas retificadas (decrescimo)
aTemp := CalcDspRet(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,2)

oGetSum:aCols[_LVLDSPRETD][2] := aTemp[1] // Valor das despesas faturadas no periodo

IncProc()

oGetSum:Refresh()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcHorApoบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para honorarios apontados                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcHorApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= {0,0}
Local cQuery 	:= ""
Local cAliasQry	:= GetNextAlias()
Local aArea		:= GetArea()

cQuery := "SELECT SUM(FSL_HRCENT) QUANT, SUM(FSL_HRCENT * FSL_VLRUNI) VALOR, FSC_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
cQuery += "    ON FSC.FSC_CODIGO = FSL.FSL_CONTRA "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSC.FSC_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND ( FSL.FSL_DATA >= FSC.FSC_DTVERS "
cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSL.FSL_DATA <= FSC.FSC_VIGFIN ) ) "
cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' "
cQuery += "   AND FSL.FSL_IDPFAT = ' ' "
cQuery += FiltraFSL(aFiltro)
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSC.FSC_MOEDA "

cQuery += " UNION ALL "

cQuery += "SELECT SUM(FSL_HRCENT) QUANT, SUM(FSL_HRCENT * FSL_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' "
cQuery += "   AND FSL.FSL_IDPFAT != ' ' "
cQuery += FiltraFSL(aFiltro)
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"QUANT","N",12,2)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += (cAliasQry)->QUANT,;
									 aRet[2] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcHorNFaบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para honorarios apontados nao faturaveis  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcHorNFa(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= {0,0}
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FSL_HRCENT) QUANT, SUM(FSL_HRCENT * FSL_VLRUNI) VALOR, FSC_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
cQuery += "    ON FSC.FSC_CODIGO = FSL.FSL_CONTRA "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSC.FSC_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND ( FSL.FSL_DATA >= FSC.FSC_DTVERS "
cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSL.FSL_DATA <= FSC.FSC_VIGFIN ) ) "
cQuery += "         AND FSC.FSC_CONDFI = '04' "
cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' "
cQuery += "   AND FSL.FSL_IDPFAT = ' ' "
cQuery += FiltraFSL(aFiltro)
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSC.FSC_MOEDA "

cQuery += " UNION ALL "

cQuery += "SELECT SUM(FSL_HRCENT) QUANT, SUM(FSL_HRCENT * FSL_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND EXISTS (SELECT FTP_FILIAL "
cQuery += "                 FROM " + RetSqlName("FTP") + " FTP "
cQuery += "                WHERE FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "                  AND FTP_IDPFAT = FSP.FSP_IDPFAT "
cQuery += "                  AND FTP_CNDFIN = '04' "
cQuery += "                  AND FTP.D_E_L_E_T_ = ' ' ) "
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' "
cQuery += "   AND FSL.FSL_IDPFAT != ' ' "
cQuery += FiltraFSL(aFiltro)
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"QUANT","N",12,2)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += (cAliasQry)->QUANT,;
									 aRet[2] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcHorRetบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para honorarios apontados                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
nTipoRet => 1=Acrescimo,2=Decrescimo
*/
Static Function CalcHorRet(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,nTipoRet)

Local aRet 		:= {0,0}
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FS8_VLROP) QUANT, SUM(FS8_VLROP * FSL_VLRUNI) VALOR, FSC_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
cQuery += "    ON FSC.FSC_CODIGO = FSL.FSL_CONTRA "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSC.FSC_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND ( FSL.FSL_DATA >= FSC.FSC_DTVERS "
cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSL.FSL_DATA <= FSC.FSC_VIGFIN ) ) "
cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
cQuery += " INNER JOIN " + RetSqlName("FS8") + " FS8 "
cQuery += "    ON FS8.FS8_IDPAI = FSL.FSL_MSIDEN "
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_ALIAS = 'FSL' "
cQuery += "   AND FS8.FS8_FATUR " + If(nTipoRet==1," = ", " != ") + " '1' "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' "
cQuery += "   AND FSL.FSL_IDPFAT = ' ' "
cQuery += FiltraFSL(aFiltro)
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSC.FSC_MOEDA "

cQuery += " UNION ALL "

cQuery += "SELECT SUM(FS8_VLROP) QUANT, SUM(FS8_VLROP * FSL_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " INNER JOIN " + RetSqlName("FS8") + " FS8 "
cQuery += "    ON FS8.FS8_IDPAI = FSL.FSL_MSIDEN "
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_ALIAS = 'FSL' "
cQuery += "   AND FS8.FS8_FATUR " + If(nTipoRet==1," = ", " != ") + " '1' "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' "
cQuery += "   AND FSL.FSL_IDPFAT != ' ' "
cQuery += FiltraFSL(aFiltro)
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"QUANT","N",12,2)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || 	aRet[1] += (cAliasQry)->QUANT,;
									 	aRet[2] += If(lChkMoeda,;
									 							xMoeda((cAliasQry)->VALOR,;
									 										Val((cAliasQry)->MOEDA),;
									 										Val(cMoeda),;
									 										dDataBase),;
									 							(cAliasQry)->VALOR)} )) 

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcHorFatบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para honorarios Faturados                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkDada := .F. para faturamento, .T. para apontamento
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcHorFat(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= {0,0}
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FSL_SALDO) QUANT, SUM(FSL_SALDO * FSL_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_FFATU = '1' "

If lChkData // Periodo por apontamento
	cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
Else // periodo por faturamento
	cQuery += "   AND EXISTS (SELECT FTR_FILIAL
	cQuery += "                  FROM " + RetSqlName("FTR") + " FTR "
	cQuery += "                 WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
	cQuery += "                   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
	cQuery += "                   AND FTR.FTR_DTCANC = ' ' "
	cQuery += "                   AND FTR.FTR_IDFAT IN (SELECT FSX.FSX_IDFAT "
	cQuery += "                                           FROM " + RetSqlName("FSX") + " FSX " 
	cQuery += "                                          WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "' "
	cQuery += "                                            AND FSX.FSX_IDPFAT = FSL.FSL_IDPFAT "
	cQuery += "                                            AND FSX.D_E_L_E_T_ = ' ') ) "
EndIf

cQuery += FiltraFSL(aFiltro)

cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"QUANT","N",12,2)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += (cAliasQry)->QUANT,;
									 aRet[2] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcHorAbeบAutor  ณAlexandre B. Silva  บ Data ณ  22/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para honorarios em aberto                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/                        
Static Function CalcHorAbe(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= {0,0}
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FSL_SALDO) QUANT, SUM(FSL_SALDO * FSL_VLRUNI) VALOR, FSC_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
cQuery += "    ON FSC.FSC_CODIGO = FSL.FSL_CONTRA "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSC.FSC_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND ( FSL.FSL_DATA >= FSC.FSC_DTVERS "
cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSL.FSL_DATA <= FSC.FSC_VIGFIN ) ) "
cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSL.FSL_APPRIM != '1' "
cQuery += "   AND FSL.FSL_IDPFAT = ' ' "
cQuery += FiltraFSL(aFiltro)
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSC.FSC_MOEDA "

If !lChkData
                                                 
	cQuery += " UNION ALL "
	
	cQuery += "SELECT SUM(FSL_SALDO) QUANT, SUM(FSL_SALDO * FSL_VLRUNI) VALOR, FSP_MOEDA MOEDA "
	cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
	cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
	cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
	If !lChkMoeda // Filtra moeda
		cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
	EndIf
	cQuery += "   AND FSP.FSP_DATA > '" + DtoS(dDataAte) + "' "
	cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
	cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
	cQuery += "   AND FSL.FSL_APPRIM != '1' "
	cQuery += "   AND FSL.FSL_IDPFAT != ' ' "
	cQuery += FiltraFSL(aFiltro)
	cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
	cQuery += " GROUP BY FSP.FSP_MOEDA "
	
EndIf

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"QUANT","N",12,2)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += (cAliasQry)->QUANT,;
									 aRet[2] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcHorPFaบAutor  ณAlexandre B. Silva  บ Data ณ  22/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para honorarios em pre-faturas            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/                        
Static Function CalcHorPFa(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= {0,0}
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FSL_SALDO) QUANT, SUM(FSL_SALDO * FSL_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
If !lChkData // Faturamento
	cQuery += "   AND FSP.FSP_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
If lChkData // apontamento
	cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
EndIf
cQuery += "   AND FSL.FSL_APPRIM != '1' "
cQuery += "   AND FSL.FSL_IDPFAT != ' ' "
cQuery += "   AND FSL.FSL_FFATU != '1' "
cQuery += FiltraFSL(aFiltro)
cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"QUANT","N",12,2)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += (cAliasQry)->QUANT,;
									 aRet[2] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcCFiApoบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para cond. financeira pre-faturadas       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcCFiApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= { 0 }
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := " SELECT SUM(FTP_VLCFIN) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FTP") + " FTP "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FTP.FTP_IDPFAT "
cQuery += "   AND FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "   AND FSP.FSP_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
// Filtro de Grupo de Clientes e clientes e utilizado na pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FSP.FSP_CODCLI+FSP.FSP_LOJA IN  " 
	cQuery += "      ( SELECT A1_COD+A1_LOJA "
	cQuery += "          FROM " + RetSqlName("SA1") + " "
	cQuery += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FSP.FSP_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "

	If !Empty(aFiltro[_FLTLOJCLI])
		cQuery += "  AND FSP.FSP_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf

EndIf

cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "

// Contrato ou assunto recaem sobre o arquivo de controle
If !Empty(aFiltro[_FLTCONTRA]) // Contrato
	
		cQuery += "  AND FTP.FTP_CONTRA = '" + aFiltro[_FLTCONTRA] + "' "

EndIf

If !Empty(aFiltro[_FLTASSUNT]) // Assunto
	
		cQuery += "  AND FTP.FTP_ASSUNT = '" + aFiltro[_FLTASSUNT] + "' "
		
Else

		cQuery += " AND FTP.FTP_ASSUNT = ' ' "

EndIf
cQuery += " AND FTP.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA"

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcCFiFatบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para cond. financeira pre-faturadas       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcCFiFat(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= { 0 }
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := " SELECT SUM(FTP_VLCFIN) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FTP") + " FTP "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FTP.FTP_IDPFAT "
cQuery += "   AND FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "   AND FSP.FSP_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND EXISTS ( SELECT FSX_FILIAL "
cQuery += "                   FROM " + RetSqlName('FSX') + " FSX "
cQuery += "                  WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "' "
cQuery += "                    AND FSX.FSX_IDPFAT = FSP.FSP_IDPFAT "
cQuery += "                    AND FSX.D_E_L_E_T_ = ' ' ) "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
// Filtro de Grupo de Clientes e clientes e utilizado na pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FSP.FSP_CODCLI+FSP.FSP_LOJA IN  " 
	cQuery += "      ( SELECT A1_COD+A1_LOJA "
	cQuery += "          FROM " + RetSqlName("SA1") + " "
	cQuery += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FSP.FSP_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "

	If !Empty(aFiltro[_FLTLOJCLI])
		cQuery += "  AND FSP.FSP_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf

EndIf

cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "

// Contrato ou assunto recaem sobre o arquivo de controle
If !Empty(aFiltro[_FLTCONTRA]) // Contrato
	
		cQuery += "  AND FTP.FTP_CONTRA = '" + aFiltro[_FLTCONTRA] + "' "

EndIf

If !Empty(aFiltro[_FLTASSUNT]) // Assunto
	
		cQuery += "  AND FTP.FTP_ASSUNT = '" + aFiltro[_FLTASSUNT] + "' "
		
Else

		cQuery += " AND FTP.FTP_ASSUNT = ' ' "

EndIf

cQuery += " AND FTP.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcEveApoบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para eventos apontados                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcEveApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,cTipoEve)

Local aRet 		:= { 0 }
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

DEFAULT cTipoEve := '1' // Honorแrios

cQuery := "SELECT SUM(FSR_VLREAL) VALOR, " + If(cTipoEve == '2',"FSC_MOEDDE","FSC_MOEDA") + " MOEDA "
cQuery += "  FROM " + RetSqlName("FSR") + " FSR "
cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
cQuery += "    ON FSC.FSC_CODIGO = FSR.FSR_CONTRA "
If !lChkMoeda // Filtra moeda
	If cTipoEve = '2' // Despesas
		cQuery += "   AND FSC.FSC_MOEDDE = '" + cMoeda + "' "
	Else
		cQuery += "   AND FSC.FSC_MOEDA = '" + cMoeda + "' "
	EndIf
EndIf
cQuery += "   AND ( FSR.FSR_DATA >= FSC.FSC_DTVERS "
cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSR.FSR_DATA <= FSC.FSC_VIGFIN ) ) "
cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
cQuery += "   AND FSR.FSR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSR.FSR_ANTREC != '1' "
cQuery += "   AND FSR.FSR_TPAPON = '" + cTipoEve + "' "
cQuery += "   AND FSR.FSR_IDPFAT = ' ' "
cQuery += FiltraFSR(aFiltro)
cQuery += "   AND FSR.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY " + If(cTipoEve == '2',"FSC_MOEDDE ","FSC_MOEDA ")

cQuery += " UNION ALL "

cQuery += "SELECT SUM(FSR_VLREAL) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSR") + " FSR "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSR.FSR_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
cQuery += "   AND FSR.FSR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSR.FSR_ANTREC != '1' "
cQuery += "   AND FSR.FSR_TPAPON = '" + cTipoEve + "' "
cQuery += "   AND FSR.FSR_IDPFAT != ' ' "
cQuery += FiltraFSR(aFiltro)
cQuery += "   AND FSR.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcEveFatบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para eventos faturados                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkDada := .F. para faturamento, .T. para apontamento
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcEveFat(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro,cTipoEve)

Local aRet 		:= {0}
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

DEFAULT cTipoEve := '1' 

cQuery := "SELECT SUM(FSR_VLREAL) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSR") + " FSR "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSR.FSR_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
cQuery += "   AND FSR.FSR_FFATU = '1' "
cQuery += "   AND FSR.FSR_ANTREC != '1' "
cQuery += "   AND FSR.FSR_TPAPON = '" + cTipoEve + "' "
cQuery += "   AND FSR.FSR_IDPFAT != ' ' "
If lChkData // Periodo por apontamento
	cQuery += "   AND FSR.FSR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
Else // periodo por faturamento
	cQuery += "   AND EXISTS (SELECT FTR_FILIAL
	cQuery += "                  FROM " + RetSqlName("FTR") + " FTR "
	cQuery += "                 WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
	cQuery += "                   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
	cQuery += "                   AND FTR.FTR_DTCANC = ' ' "
	cQuery += "                   AND FTR.FTR_IDFAT IN (SELECT FSX.FSX_IDFAT "
	cQuery += "                                           FROM " + RetSqlName("FSX") + " FSX " 
	cQuery += "                                          WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "' "
	cQuery += "                                            AND FSX.FSX_IDPFAT = FSR.FSR_IDPFAT "
	cQuery += "                                            AND FSX.D_E_L_E_T_ = ' ') ) "
EndIf
cQuery += FiltraFSR(aFiltro)
cQuery += "   AND FSR.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcDspApoบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para despesas apontadas                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcDspApo(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= { 0 }
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FSI_QUANT * FSI_VLRUNI) VALOR, FSC_MOEDDE MOEDA "
cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
cQuery += "    ON FSC.FSC_CODIGO = FSI.FSI_CONTRA "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSC.FSC_MOEDDE = '" + cMoeda + "' "
EndIf
cQuery += "   AND ( FSI.FSI_DATA >= FSC.FSC_DTVERS "
cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSI.FSI_DATA <= FSC.FSC_VIGFIN ) )
cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSI.FSI_APPRIM != '1' "
cQuery += "   AND FSI.FSI_IDPFAT = ' ' "
cQuery += FiltraFSI(aFiltro)
cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSC.FSC_MOEDDE "

cQuery += " UNION ALL "

cQuery += "SELECT SUM(FSI_QUANT * FSI_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSI.FSI_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSI.FSI_APPRIM != '1' " 
cQuery += "   AND FSI.FSI_IDPFAT != ' ' "
cQuery += FiltraFSI(aFiltro)
cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcDspPFaบAutor  ณAlexandre B. Silva  บ Data ณ  13/09/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para despesas em pre-faturas              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/                        
Static Function CalcDspPFa(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= { 0 }
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FSI_SALDO * FSI_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSI.FSI_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
If !lChkData // Faturamento
	cQuery += "   AND FSP.FSP_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
If lChkData // apontamento
	cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
EndIf
cQuery += "   AND FSI.FSI_APPRIM != '1' "
cQuery += "   AND FSI.FSI_IDPFAT != ' ' "
cQuery += "   AND FSI.FSI_FFATU != '1' "
cQuery += FiltraFSI(aFiltro)
cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { ||aRet[1] += If(lChkMoeda,;
									 					xMoeda((cAliasQry)->VALOR,;
									 								Val((cAliasQry)->MOEDA),;
									 								Val(cMoeda),;
									 								dDataBase),;
									 					(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcDspFatบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para despesas faturadas                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkDada := .F. para faturamento, .T. para apontamento
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcDspFat(dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

Local aRet 		:= {0}
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FSI_SALDO * FSI_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSI.FSI_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   AND FSI.FSI_FFATU = '1' "
cQuery += "   AND FSI.FSI_IDPFAT != ' ' "
If lChkData // Periodo por apontamento
	cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
Else // periodo por faturamento
	cQuery += "   AND EXISTS (SELECT FTR_FILIAL
	cQuery += "                  FROM " + RetSqlName("FTR") + " FTR "
	cQuery += "                 WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
	cQuery += "                   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
	cQuery += "                   AND FTR.FTR_DTCANC = ' ' "
	cQuery += "                   AND FTR.FTR_IDFAT IN (SELECT FSX.FSX_IDFAT "
	cQuery += "                                           FROM " + RetSqlName("FSX") + " FSX " 
	cQuery += "                                          WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "' "
	cQuery += "                                            AND FSX.FSX_IDPFAT = FSI.FSI_IDPFAT "
	cQuery += "                                            AND FSX.D_E_L_E_T_ = ' ') ) "
EndIf

cQuery += FiltraFSI(aFiltro)

cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { || aRet[1] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcDspRetบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Totaliza valores para despesas retificadas                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcDspRet(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,nTipoRet)

Local aRet 		:= { 0 }
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

cQuery := "SELECT SUM(FS8_VLROP * FSI_VLRUNI) VALOR, FSC_MOEDDE MOEDA "
cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
cQuery += "    ON FSC.FSC_CODIGO = FSI.FSI_CONTRA "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSC.FSC_MOEDDE = '" + cMoeda + "' "
EndIf
cQuery += "   AND ( FSI.FSI_DATA >= FSC.FSC_DTVERS "
cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSI.FSI_DATA <= FSC.FSC_VIGFIN ) ) "
cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
cQuery += " INNER JOIN " + RetSqlName("FS8") + " FS8 "
cQuery += "    ON FS8.FS8_IDPAI = FSI.FSI_MSIDEN "
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_ALIAS = 'FSI' "
cQuery += "   AND FS8.FS8_FATUR " + If(nTipoRet==1," = ", " != ") + " '1' "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSI.FSI_APPRIM != '1' "
cQuery += "   AND FSI.FSI_IDPFAT = ' ' "
cQuery += FiltraFSI(aFiltro)
cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSC.FSC_MOEDDE "

cQuery += " UNION ALL "

cQuery += "SELECT SUM(FS8_VLROP * FSI_VLRUNI) VALOR, FSP_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "    ON FSP.FSP_IDPFAT = FSI.FSI_IDPFAT "
If !lChkMoeda // Filtra moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf
cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
cQuery += " INNER JOIN " + RetSqlName("FS8") + " FS8 "
cQuery += "    ON FS8.FS8_IDPAI = FSI.FSI_MSIDEN "
cQuery += "   AND FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   AND FS8.FS8_ALIAS = 'FSI' "
cQuery += "   AND FS8.FS8_FATUR " + If(nTipoRet==1," = ", " != ") + " '1' "
cQuery += "   AND FS8.D_E_L_E_T_ = ' ' "
cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
cQuery += "   AND FSI.FSI_APPRIM != '1' "
cQuery += "   AND FSI.FSI_IDPFAT != ' ' "
cQuery += FiltraFSI(aFiltro)
cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY FSP.FSP_MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"LINHA","N",1,0)
TcSetField(cAliasQry,"VALOR","N",15,2)

(cAliasQry)->(DbGoTop())

(cAliasQry)->(DbEval( { ||   aRet[1] += If(lChkMoeda,;
									 						xMoeda((cAliasQry)->VALOR,;
									 									Val((cAliasQry)->MOEDA),;
									 									Val(cMoeda),;
									 									dDataBase),;
									 						(cAliasQry)->VALOR) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcTotFatบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega valores para Totais de Faturamento                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkData := .F. para Faturamento, .T. para apontamento
lChkMoeda := .F. para filtrar, .T. para converter
nTipoCanc := 1 para canceladas no periodo, 2 para canceladas fora do periodo
*/
Static Function CalcTotFat(aObjTotFat,aVlrTotFat,dDataDe,dDataAte,;
									cMoeda,lChkMoeda,aFiltro,aImpostos,;
									aValPre,aFTBruto,aFTLiquido,aFTCancela,nTipoCanc)

ProcRegua(6)

// Total de pre-faturas do periodo
aVlrTotFat[_TOTFATVLPRE] := CalcTotPre(	dDataDe,dDataAte,cMoeda,lChkMoeda,;
														aFiltro,aVlrTotFat[_TOTFATVLPRE],aValPre )

IncProc()

// Total de faturas ativas do periodo
aVlrTotFat[_TOTFATVLBRU] := CalcTotFPe(	dDataDe,dDataAte,cMoeda,lChkMoeda,;
														aFiltro,aVlrTotFat[_TOTFATVLBRU],aFTBruto )

IncProc()

// Total de faturas canceladas do periodo
aVlrTotFat[_TOTFATVLCAN] := CalcTotFCa(	dDataDe,dDataAte,cMoeda,lChkMoeda,;
														aFiltro,aVlrTotFat[_TOTFATVLCAN],aFTCancela,nTipoCanc)

IncProc()

// Total de faturas (liquido) do periodo
If nTipoCanc != 3

	aVlrTotFat[_TOTFATVLSUB] := CalcTotFLi(	dDataDe,dDataAte,cMoeda,lChkMoeda,;
															aFiltro,aVlrTotFat[_TOTFATVLSUB],aFTLiquido,nTipoCanc)
Else

	aVlrTotFat[_TOTFATVLSUB] := aVlrTotFat[_TOTFATVLBRU] - aVlrTotFat[_TOTFATVLCAN]

EndIf

IncProc()

// Total de impostos ativos do periodo
aVlrTotFat[_TOTFATVLIMP] := CalcTotFIm(dDataDe,dDataAte,cMoeda,lChkMoeda,;
														aFiltro,aImpostos,nTipoCanc )

IncProc()

// Total liquido de faturas do periodo
aVlrTotFat[_TOTFATVLLIQ] := aVlrTotFat[_TOTFATVLSUB] - aVlrTotFat[_TOTFATVLIMP]

aEval(aObjTotFat, { | _oObj, _nInd | aObjTotFat[_nInd]:Refresh() } )

IncProc()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcTotPreบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega valores para Totais de Pre-Faturas                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcTotPre(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,nTotPre,aValPre)

Local nRet 		:= nTotPre
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

nRet := 0

cQuery := " SELECT FSP_VLRHON, FSP_VLDESP, FSP_VLEVCO, FSP_VLEVDE, FSP_VLRCFI, FSP_ABATSU, FSP_MOEDA MOEDA "
cQuery += "   FROM " + RetSqlName("FTP") + " FTP "
cQuery += "  INNER JOIN " + RetSqlName("FSP") + " FSP "
cQuery += "     ON FSP.FSP_IDPFAT = FTP.FTP_IDPFAT "
cQuery += "    AND FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "    AND FSP.FSP_STATUS IN ('1','2') "
cQuery += "    AND FSP.FSP_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
// Filtro de Grupo de Clientes e clientes e utilizado na pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FSP.FSP_CODCLI+FSP.FSP_LOJA IN  " 
	cQuery += "      ( SELECT A1_COD+A1_LOJA "
	cQuery += "          FROM " + RetSqlName("SA1") + " "
	cQuery += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FSP.FSP_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "

	If !Empty(aFiltro[_FLTLOJCLI])
		cQuery += "  AND FSP.FSP_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf

EndIf

If !lChkMoeda // Filtra por moeda
	cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
EndIf

cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "

cQuery += " WHERE FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "  AND FTP.FTP_ASSUNT = ' ' "
cQuery += " AND FTP.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"FSP_VLRHON","N",TamSX3("FSP_VLRHON")[1],TamSX3("FSP_VLRHON")[2])
TcSetField(cAliasQry,"FSP_VLDESP","N",TamSX3("FSP_VLDESP")[1],TamSX3("FSP_VLDESP")[2])
TcSetField(cAliasQry,"FSP_VLEVCO","N",TamSX3("FSP_VLEVCO")[1],TamSX3("FSP_VLEVCO")[2])
TcSetField(cAliasQry,"FSP_VLEVDE","N",TamSX3("FSP_VLEVDE")[1],TamSX3("FSP_VLEVDE")[2])
TcSetField(cAliasQry,"FSP_VLRCFI","N",TamSX3("FSP_VLRCFI")[1],TamSX3("FSP_VLRCFI")[2])
TcSetField(cAliasQry,"FSP_ABATSU","N",TamSX3("FSP_ABATSU")[1],TamSX3("FSP_ABATSU")[2])

aFill(aValPre,0.00)
	
While !(cAliasQry)->(Eof())

	aValPre[_FTDETHONOR] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FSP_VLRHON,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FSP_VLRHON)  

	aValPre[_FTDETDESPE] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FSP_VLDESP,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FSP_VLDESP) 

	aValPre[_FTDETCFIN] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FSP_VLRCFI,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FSP_VLRCFI) 

	aValPre[_FTDETEVHON] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FSP_VLEVCO,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FSP_VLEVCO) 

	aValPre[_FTDETEVDES] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FSP_VLEVDE,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FSP_VLEVDE) 
						 					
	aValPre[_FTDETABAT] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FSP_ABATSU,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FSP_ABATSU) 

	(cAliasQry)->(DbSkip())

EndDo	
	
(cAliasQry)->(DbCloseArea())

RestArea(aArea)

aEval(aValPre,{ | _nVlr, _nIt | nRet += If(_nIt!=_FTDETABAT,_nVlr,_nVlr * -1) } )

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcTotFPeบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega valores para Totais de Faturas ativas              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcTotFPe(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,nVlrBruto,aFTBruto)

Local nRet 		:= nVlrBruto
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

nRet := 0

cQuery := " SELECT FTR_VLRHON, FTR_VLDESP, FTR_VLEVCO, FTR_VLEVDE, FTR_VLRCFI, FTR_ABATSU, FTR_MOEDA MOEDA "
cQuery += "   FROM " + RetSqlName("FTR") + " FTR "
cQuery += " WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
cQuery += "   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
// Filtro de Grupo de Clientes e clientes e utilizado na pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FTR.FTR_CODCLI+FTR.FTR_LOJA IN  " 
	cQuery += "      ( SELECT A1_COD+A1_LOJA "
	cQuery += "          FROM " + RetSqlName("SA1") + " "
	cQuery += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FTR.FTR_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "

	If !Empty(aFiltro[_FLTLOJCLI])
		cQuery += "  AND FTR.FTR_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf

EndIf

If !lChkMoeda // Filtra por moeda
	cQuery += "   AND FTR.FTR_MOEDA = '" + cMoeda + "' "
EndIf

cQuery += "   AND FTR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"FTR_VLRHON","N",TamSX3("FTR_VLRHON")[1],TamSX3("FTR_VLRHON")[2])
TcSetField(cAliasQry,"FTR_VLDESP","N",TamSX3("FTR_VLDESP")[1],TamSX3("FTR_VLDESP")[2])
TcSetField(cAliasQry,"FTR_VLEVCO","N",TamSX3("FTR_VLEVCO")[1],TamSX3("FTR_VLEVCO")[2])
TcSetField(cAliasQry,"FTR_VLEVDE","N",TamSX3("FTR_VLEVDE")[1],TamSX3("FTR_VLEVDE")[2])
TcSetField(cAliasQry,"FTR_VLRCFI","N",TamSX3("FTR_VLRCFI")[1],TamSX3("FTR_VLRCFI")[2])
TcSetField(cAliasQry,"FTR_ABATSU","N",TamSX3("FTR_ABATSU")[1],TamSX3("FTR_ABATSU")[2])

aFill(aFTBruto,0.00)
	
While !(cAliasQry)->(Eof())

	aFTBruto[_FTDETHONOR] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLRHON,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLRHON)  

	aFTBruto[_FTDETDESPE] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLDESP,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLDESP) 

	aFTBruto[_FTDETCFIN] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLRCFI,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLRCFI) 

	aFTBruto[_FTDETEVHON] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLEVCO,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLEVCO) 

	aFTBruto[_FTDETEVDES] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLEVDE,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLEVDE) 
						 					
	aFTBruto[_FTDETABAT] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_ABATSU,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_ABATSU) 

	(cAliasQry)->(DbSkip())

EndDo

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

aEval(aFTBruto,{ | _nVlr, _nIt | nRet += If(_nIt!=_FTDETABAT,_nVlr,_nVlr * -1) } )

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcTotFCaบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega valores para Totais de Faturas canceladas          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcTotFCa(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,nVlrCanc,aFTCancela,nTipoCanc)

Local nRet 		:= nVlrCanc
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

nRet := 0

cQuery := " SELECT FTR_VLRHON, FTR_VLDESP, FTR_VLEVCO, FTR_VLEVDE, FTR_VLRCFI, FTR_ABATSU, FTR_MOEDA MOEDA "
cQuery += "   FROM " + RetSqlName("FTR") + " FTR "
cQuery += " WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
If nTipoCanc != 3
	cQuery += "   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
EndIf
If nTipoCanc != 2 // Canceladas no periodo ou por competencia
	cQuery += "   AND FTR.FTR_DTCANC BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
Else // Canceladas fora do periodo
	cQuery += "   AND FTR.FTR_DTCANC != ' ' "
EndIf
// Filtro de Grupo de Clientes e clientes e utilizado na pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FTR.FTR_CODCLI+FTR.FTR_LOJA IN  " 
	cQuery += "      ( SELECT A1_COD+A1_LOJA "
	cQuery += "          FROM " + RetSqlName("SA1") + " "
	cQuery += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FTR.FTR_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "

	If !Empty(aFiltro[_FLTLOJCLI])
		cQuery += "  AND FTR.FTR_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf

EndIf

If !lChkMoeda // Filtra por moeda
	cQuery += "   AND FTR.FTR_MOEDA = '" + cMoeda + "' "
EndIf

cQuery += "   AND FTR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"FTR_VLRHON","N",TamSX3("FTR_VLRHON")[1],TamSX3("FTR_VLRHON")[2])
TcSetField(cAliasQry,"FTR_VLDESP","N",TamSX3("FTR_VLDESP")[1],TamSX3("FTR_VLDESP")[2])
TcSetField(cAliasQry,"FTR_VLEVCO","N",TamSX3("FTR_VLEVCO")[1],TamSX3("FTR_VLEVCO")[2])
TcSetField(cAliasQry,"FTR_VLEVDE","N",TamSX3("FTR_VLEVDE")[1],TamSX3("FTR_VLEVDE")[2])
TcSetField(cAliasQry,"FTR_VLRCFI","N",TamSX3("FTR_VLRCFI")[1],TamSX3("FTR_VLRCFI")[2])
TcSetField(cAliasQry,"FTR_ABATSU","N",TamSX3("FTR_ABATSU")[1],TamSX3("FTR_ABATSU")[2])

aFill(aFTCancela,0.00)

While !(cAliasQry)->(Eof())

	aFTCancela[_FTDETHONOR] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLRHON,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLRHON)  

	aFTCancela[_FTDETDESPE] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLDESP,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLDESP) 

	aFTCancela[_FTDETCFIN] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLRCFI,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLRCFI) 

	aFTCancela[_FTDETEVHON] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLEVCO,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLEVCO) 

	aFTCancela[_FTDETEVDES] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLEVDE,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLEVDE) 
						 					
	aFTCancela[_FTDETABAT] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_ABATSU,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_ABATSU) 

	(cAliasQry)->(DbSkip())

EndDo

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

aEval(aFTCancela,{ | _nVlr, _nIt | nRet += If(_nIt!=_FTDETABAT,_nVlr,_nVlr * -1) } )
	
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcTotFLiบAutor  ณAlexandre B. Silva  บ Data ณ  18/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega valores para Totais de Faturas (liquidos)          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
lChkMoeda := .F. para filtrar, .T. para converter
*/
Static Function CalcTotFLi(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,nVlrLiq,aFTLiquido,nTipoCanc)

Local nRet 		:= nVlrLiq
Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

nRet := 0

cQuery := " SELECT FTR_VLRHON, FTR_VLDESP, FTR_VLEVCO, FTR_VLEVDE, FTR_VLRCFI, FTR_ABATSU, FTR_MOEDA MOEDA "
cQuery += "   FROM " + RetSqlName("FTR") + " FTR "
cQuery += " WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
cQuery += "   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
If nTipoCanc == 1 // Cancelados no periodo
	cQuery += "   AND FTR.FTR_DTCANC NOT BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
Else // Cancelados fora do periodo
	cQuery += "   AND FTR.FTR_DTCANC = ' ' "
EndIf
// Filtro de Grupo de Clientes e clientes e utilizado na pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FTR.FTR_CODCLI+FTR.FTR_LOJA IN  " 
	cQuery += "      ( SELECT A1_COD+A1_LOJA "
	cQuery += "          FROM " + RetSqlName("SA1") + " "
	cQuery += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FTR.FTR_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "

	If !Empty(aFiltro[_FLTLOJCLI])
		cQuery += "  AND FTR.FTR_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf

EndIf

If !lChkMoeda // Filtra por moeda
	cQuery += "   AND FTR.FTR_MOEDA = '" + cMoeda + "' "
EndIf

cQuery += "   AND FTR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0

	(cAliasQry)->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

TcSetField(cAliasQry,"FTR_VLRHON","N",TamSX3("FTR_VLRHON")[1],TamSX3("FTR_VLRHON")[2])
TcSetField(cAliasQry,"FTR_VLDESP","N",TamSX3("FTR_VLDESP")[1],TamSX3("FTR_VLDESP")[2])
TcSetField(cAliasQry,"FTR_VLEVCO","N",TamSX3("FTR_VLEVCO")[1],TamSX3("FTR_VLEVCO")[2])
TcSetField(cAliasQry,"FTR_VLEVDE","N",TamSX3("FTR_VLEVDE")[1],TamSX3("FTR_VLEVDE")[2])
TcSetField(cAliasQry,"FTR_VLRCFI","N",TamSX3("FTR_VLRCFI")[1],TamSX3("FTR_VLRCFI")[2])
TcSetField(cAliasQry,"FTR_ABATSU","N",TamSX3("FTR_ABATSU")[1],TamSX3("FTR_ABATSU")[2])

aFill(aFTLiquido,0.00)

While !(cAliasQry)->(Eof())

	aFTLiquido[_FTDETHONOR] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLRHON,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLRHON)  

	aFTLiquido[_FTDETDESPE] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLDESP,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLDESP) 

	aFTLiquido[_FTDETCFIN] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLRCFI,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLRCFI) 

	aFTLiquido[_FTDETEVHON] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLEVCO,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLEVCO) 

	aFTLiquido[_FTDETEVDES] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_VLEVDE,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_VLEVDE) 
						 					
	aFTLiquido[_FTDETABAT] += If(lChkMoeda,;
											xMoeda((cAliasQry)->FTR_ABATSU,;
						 								Val((cAliasQry)->MOEDA),;
						 								Val(cMoeda),;
						 								dDataBase),;
						 					(cAliasQry)->FTR_ABATSU) 

	(cAliasQry)->(DbSkip())

EndDo

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

aEval(aFTLiquido,{ | _nVlr, _nIt | nRet += If(_nIt!=_FTDETABAT,_nVlr,_nVlr * -1) } )

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณCalcTotFImบAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Traz os impostos de faturas                   	           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CalcTotFIm(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,aImpostos,nTipoCanc )

Local nRet 		:= 0
Local cQuery 	:= ""
Local aVlrImp	:= aClone(aImpostos)
Local cAliasQry := GetNextAlias()
Local aArea		:= GetArea()
Local nValAux 	:= 0

DbSelectArea("SE1") // Apenas para criar a tabela, caso nใo exista

aFill(aVlrImp,0.00)
                   
cQuery := "SELECT E1_VALOR VALOR, E1_TIPO TIPO, E1_MOEDA MOEDA "
cQuery += "  FROM " + RetSqlName("SE1") + " SE1 "
cQuery += " INNER JOIN " + RetSqlName("FTR") + " FTR "
cQuery += "    ON FTR.FTR_NUMFAT = SE1.E1_NUM "
cQuery += "   AND FTR.FTR_PREFIX = SE1.E1_PREFIXO "
cQuery += "   AND FTR.FTR_TIPO != SE1.E1_TIPO "
cQuery += "   AND FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
cQuery += "   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
If nTipoCanc == 1 // Cancelados no periodo
	cQuery += "   AND FTR.FTR_DTCANC NOT BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
Else // Cancelados fora do periodo
	cQuery += "   AND FTR.FTR_DTCANC = ' ' "
EndIf
// Filtro de Grupo de Clientes e clientes e utilizado na pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FTR.FTR_CODCLI+FTR.FTR_LOJA IN  " 
	cQuery += "      ( SELECT A1_COD+A1_LOJA "
	cQuery += "          FROM " + RetSqlName("SA1") + " "
	cQuery += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI])

	cQuery += "  AND FTR.FTR_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "

	If !Empty(aFiltro[_FLTLOJCLI])
		cQuery += "  AND FTR.FTR_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf

EndIf

If !lChkMoeda // Filtra por moeda
	cQuery += "   AND FTR.FTR_MOEDA = '" + cMoeda + "' "
EndIf

cQuery += "   AND FTR.D_E_L_E_T_ = ' ' "

cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "   AND SE1.D_E_L_E_T_ = ' ' "
cQuery += "   ORDER by E1_TIPO "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAliasQry, .F., .F. )

TcSetField(cAliasQry,'VALOR','N',TamSX3('E1_VALOR')[1],TamSX3('E1_VALOR')[2])
TcSetField(cAliasQry,'MOEDA','N',TamSX3('E1_MOEDA')[1],TamSX3('E1_MOEDA')[2])

(cAliasQry)->(DbGoTop())

While !(cAliasQry)->(Eof())

	nValAux :=  If(lChkMoeda,;
							xMoeda((cAliasQry)->VALOR,(cAliasQry)->MOEDA,Val(cMoeda),dDataBase),;
							(cAliasQry)->VALOR ) 

	Do Case
	
		Case (cAliasQry)->TIPO == 'IR-'
		
			aVlrImp[_IMPIRRF] += nValAux
			
		Case (cAliasQry)->TIPO == 'PI-'
		
			aVlrImp[_IMPPIS] += nValAux
			
		Case (cAliasQry)->TIPO == 'CF-'
		
			aVlrImp[_IMPCOFINS] += nValAux

		Case (cAliasQry)->TIPO == 'CS-'
		
			aVlrImp[_IMPCSLL] += nValAux

		Case (cAliasQry)->TIPO == 'IS-'
		
			aVlrImp[_IMPISS] += nValAux

	EndCase

	(cAliasQry)->(DbSkip())
	
EndDo

(cAliasQry)->(DbCloseArea())

aImpostos := aClone(aVlrImp)

RestArea(aArea)

aEval(aVlrImp, { | _nVImp | nRet += _nVimp } )

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณMostraImp บAutor  ณAlexandre B. Silva  บ Data ณ  20/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra detalhamento dos impostos              	           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MostraImp(aImpostos)

Local oDlg
Local oFontArial	:= TFont():New("Arial",07,14,,.T.)

DEFINE MSDIALOG oDlg TITLE STR0081 FROM C(350), C(600) TO C(500), C(800) OF oMainWnd PIXEL //"Impostos"

@ C(07),C(10) SAY "IRRF" FONT oFontArial COLOR CLR_BLUE SIZE 20,10 OF oDlg PIXEL
@ C(04),C(40) MSGET aImpostos[_IMPIRRF] PICTURE PesqPict('SE1','E1_IRRF') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(22),C(10) SAY "PIS" FONT oFontArial COLOR CLR_BLUE SIZE 20,10 OF oDlg PIXEL
@ C(19),C(40) MSGET aImpostos[_IMPPIS] PICTURE PesqPict('SE1','E1_PIS') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(37),C(10) SAY "COFINS" FONT oFontArial COLOR CLR_BLUE SIZE 25,10 OF oDlg PIXEL
@ C(34),C(40) MSGET aImpostos[_IMPCOFINS] PICTURE PesqPict('SE1','E1_COFINS') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(52),C(10) SAY "CSLL" FONT oFontArial COLOR CLR_BLUE SIZE 20,10 OF oDlg PIXEL
@ C(49),C(40) MSGET aImpostos[_IMPCSLL] PICTURE PesqPict('SE1','E1_CSLL') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(67),C(10) SAY "ISS" FONT oFontArial COLOR CLR_BLUE SIZE 20,10 OF oDlg PIXEL
@ C(64),C(40) MSGET aImpostos[_IMPISS] PICTURE PesqPict('SE1','E1_ISS') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

ACTIVATE MSDIALOG oDlg 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณPesqPFat  บAutor  ณAlexandre B. Silva  บ Data ณ  18/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra detalhamento das pre-faturas                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PesqPFat(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro)

Local cFiltro 	:= ""
Local cQuery	:= ""
Local aArea 	:= BMKArea()
Local aAreaAux 	:= {}
Local cCliGrp 	:= ""

cFiltro := "DtoS(FSP_DATA) >= '" + DtoS(dDataDe) + "' .AND. "
cFiltro += "DtoS(FSP_DATA) <= '" + DtoS(dDataAte) + "' .AND. "
cFiltro += "FSP_STATUS $ '1|2' "

// Filtro de Grupo de Clientes e clientes e utilizado na pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI])

	cQuery := " SELECT A1_COD+A1_LOJA CODCLI "
	cQuery += "   FROM " + RetSqlName("SA1") + " "
	cQuery += "   WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "     AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select('TMPCLI') > 0
		TMPCLI->(DbCloseArea())
	EndIf
	
	aAreaAux := GetArea()

	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'TMPCLI', .F., .F.)
	
	TMPCLI->(DbEval( { || cCliGrp += "|" + TMPCLI->CODCLI } ) )

	If !Empty(cCliGrp)
		cFiltro += "  .AND. FSP_CODCLI+FSP_LOJA $ '" + cCliGrp + "' "
	EndIf

	TMPCLI->(DbCloseArea())
	
	RestArea(aAreaAux)
	
ElseIf !Empty(aFiltro[_FLTCODCLI])

	cFiltro += " .AND. FSP_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "

	If !Empty(aFiltro[_FLTLOJCLI])
		cFiltro += " .AND. FSP_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf

EndIf

If !lChkMoeda // Filtra por moeda
	cFiltro += " .AND. FSP_MOEDA = '" + cMoeda + "' "
EndIf

GAVM009A(Nil,Nil,Nil,cFiltro)

BMKArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณPesqFat   บAutor  ณAlexandre B. Silva  บ Data ณ  18/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra detalhamento das faturas                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PesqFat(dDataDe,dDataAte,cMoeda,lChkMoeda,aFiltro,nTipoCanc,nTipo)

Local cFiltro 	:= ""
Local cQuery	:= ""
Local aArea 	:= BMKArea()
Local aAreaAux 	:= {}
Local cCliGrp 	:= ""

If nTipo != 2 .Or. nTipoCanc != 3 // Nao sao canceladas ou sao consideradas apenas as emitidas
	cFiltro := "DtoS(FTR_DATA) >= '" + DtoS(dDataDe) + "' .AND. "
	cFiltro += "DtoS(FTR_DATA) <= '" + DtoS(dDataAte) + "' "
EndIf
If nTipo == 2 // Canceladas
	If nTipoCanc == 1 .Or. nTipoCanc == 3 // No periodo
		cFiltro += If(!Empty(cFiltro)," .AND. ","") + " DtoS(FTR_DTCANC) >= '" + DtoS(dDataDe) + "' "
		cFiltro += " .AND. DtoS(FTR_DTCANC) <= '" + DtoS(dDataAte) + "' "
	Else // Fora do periodo
		cFiltro += If(!Empty(cFiltro)," .AND. ","") + " !Empty(FTR_DTCANC) "
	EndIf
ElseIf nTipo == 3 // Nao canceladas
	If nTipoCanc == 1 // No periodo
		cFiltro += " .AND. (DtoS(FTR_DTCANC) <= '" + DtoS(dDataDe) + "' "
		cFiltro += " .OR. DtoS(FTR_DTCANC) >= '" + DtoS(dDataAte) + "') "
	Else // Fora do periodo
		cFiltro += " .AND. Empty(FTR_DTCANC) "
	EndIf
EndIf
// Grupo de Clientes e Cliente: filtra pela pre-fatura
If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI]) // Grupo de clientes
		
	cQuery := " SELECT A1_COD+A1_LOJA CODCLI "
	cQuery += "   FROM " + RetSqlName("SA1") + " "
	cQuery += "   WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "     AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select('TMPCLI') > 0
		TMPCLI->(DbCloseArea())
	EndIf
	
	aAreaAux := GetArea()

	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'TMPCLI', .F., .F.)
	
	TMPCLI->(DbEval( { || cCliGrp += "|" + TMPCLI->CODCLI } ) )

	If !Empty(cCliGrp)
		cFiltro += "  .AND. FTR_CODCLI+FTR_LOJA $ '" + cCliGrp + "' "
	EndIf

	TMPCLI->(DbCloseArea())
	
	RestArea(aAreaAux)
			
ElseIf !Empty(aFiltro[_FLTCODCLI]) // Cliente
		
	cFiltro += " .AND. FTR_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "
		
	If !Empty(aFiltro[_FLTLOJCLI])
		cFiltro += " .AND. FTR_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf
			
EndIf

If !lChkMoeda // Filtra por moeda
	cFiltro += " .AND. FTR_MOEDA = '" + cMoeda + "' "
EndIf

GAVA031(Nil,Nil,Nil,cFiltro)

BMKArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณVerDetSum บAutor  ณAlexandre B. Silva  บ Data ณ  03/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra detalhamento dos sumarios                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerDetSum(nLinSum,dDataDe,dDataAte,lChkData,cMoeda,lChkMoeda,aFiltro)

Local oDlgDetSum

// Botoes para enchoicebar
Local aButtons		:= {	{"PMSSETATOP", {|| OrdDetSum(aGetsFld[oFldDetSum:nOption],1) },;
													STR0082,STR0083 },; //"Ordem Crescente"###"Ordenar"
								{"PMSSETABOT", {|| OrdDetSum(aGetsFld[oFldDetSum:nOption],2) },;
													STR0084,STR0083 },; //"Ordem Decrescente"###"Ordenar"
								{"PMSEXCEL",	{ || MsAguarde( { || DlgToExcel({ {"GETDADOS","",;
																									aGetsFld[oFldDetSum:nOption]:aHeader,;
																									aGetsFld[oFldDetSum:nOption]:aCols}}) },;
																			STR0010) },; //"Aguarde... Exportando Dados"
													STR0085,"Excel" }}//,; //"Exportar para Excel"
/*								{"PMSZOOMIN", {|| OrdDetSum(aGetsFld[oFldDetSum:nOption],1) },;
													"Det. Apontamentos","Detalhar" } }*/

// Variaveis para query
Local cQuery		:= ''
Local cAliasQry	:= GetNextAlias()
Local aArea			:= GetArea()

// Variaveis para paineis de subtotais
Local oFldDetSum
Local aTitles	:= {}
Local aPages	:= {}

Local aCposFld	:= {	{ STR0027, 'FSL_CODCLI','FSI_CODCLI','FSR_CODCLI' }, ; //"Cliente"
							{ STR0029, 'FSL_CONTRA', 'FSI_CONTRA', 'FSR_CONTRA' }, ; //"Contrato"
							{ STR0030, 'FSL_ASSUNT', 'FSI_ASSUNT', 'FSR_ASSUNT' }, ; //"Assunto"
							{ STR0086, 'FSL_LOCALI', 'FSI_LOCALI', 'XXXXX' }, ; //"Localidade"
							{ STR0087, 'FSL_AREAPR', 'XXXXX', 'XXXXX' }, ; //"Area de Pratica"
							{ STR0031, 'FSL_TIMEK', 'FSI_TIMEK', 'FSR_TIMEK' }, ; //"Timekeeper"
							{ STR0088, 'XXXXX', 'FSI_TIPOD', 'XXXXX' }, ; //"Tipo de Despesa"
							{ STR0089, 'XXXXX', 'XXXXX', 'FSR_TIPEVC' } } //"Tipo de Evento"

Local aGetsFld	:= {} // Array para objetos getdados
Local aColsFld	:= {} // Array para os acols originais

//array para definicao da query a ser utilizada dependendo da linha de sumario
Local aTipSum		:= { 	{ _LQTHORAPON, _LVLHORAPON, _LQTHORNFAT, _LVLHORNFAT }, ; // Horas Apontadas/Nao Faturadas
								{ _LQTHORRETA, _LVLHORRETA, _LQTHORRETD, _LVLHORRETD }, ; // Horas Retificadas acrescimo/decrescimo
								{ _LQTHORFAT, _LVLHORFAT }, ; // Horas Faturadas
								{ _LQTHORABER, _LVLHORABER}, ; // Horas Em Aberto
								{ _LQTHORPFAT, _LVLHORPFAT }, ;  // Horas Pre-Faturadas
								{ _LVLCFIAPON }, ; // Condicoes financeiras em pre-faturas
								{ _LVLCFIFAT }, ; // Condicoes financeiras faturadas
								{ _LVLEVEAPHR, _LVLEVEAPDE }, ; // Eventos de honorarios/despesas apontados
								{ _LVLEVEFTHR, _LVLEVEFTDE }, ; // Eventos de honorแrios/despesas faturados
								{ _LVLDSPAPON }, ; // Valor de Despesas apontadas
								{ _LVLDSPPFAT }, ; // Valor de Despesas pre-faturadas
								{ _LVLDSPFAT}, ; // Valor de Despesas faturadas
								{ _LVLDSPRETA, _LVLDSPRETD } } // Valor de despesas retificadas acrescimo/decrescimo

Local cAliasSum	:= ''
Local aStru			:= {}

Local cTitDetSum 	:= STR0090 //"Detalhamento de Sumแrios"

Local nLoop			:= 0
Local nPosComp		:= 0

// Selecao da linha de chamada 
Do Case

	Case aScan(aTipSum[1],nLinSum) > 0  // Horas apontadas/nao faturadas
	
		cTitDetSum += If(nLinSum == _LQTHORNFAT .Or. nLinSum == _LVLHORNFAT,;
								STR0091,; //" - Horas Nใo Faturadas"
								STR0092 ) //" - Horas Apontadas "

		cQuery := "SELECT FSL.*, FSC_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
		cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
		cQuery += "    ON FSC.FSC_CODIGO = FSL.FSL_CONTRA "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSC.FSC_MOEDA = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND ( FSL.FSL_DATA >= FSC.FSC_DTVERS "
		cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSL.FSL_DATA <= FSC.FSC_VIGFIN ) ) "
		// Condicao para nao faturados
		If nLinSum == _LQTHORNFAT .Or. nLinSum == _LVLHORNFAT
			cQuery += "         AND FSC.FSC_CONDFI = '04' "
		EndIf

		cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
		cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		cQuery += "   AND FSL.FSL_APPRIM != '1' "
		cQuery += "   AND FSL.FSL_IDPFAT = ' ' "
		cQuery += FiltraFSL(aFiltro)
		cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
		
		cQuery += " UNION ALL "
		
		cQuery += "SELECT FSL.*, FSP_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
		cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
		cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "

		If nLinSum == _LQTHORNFAT .Or. nLinSum == _LVLHORNFAT // Nao Faturadas
			cQuery += "   AND EXISTS (SELECT FTP_FILIAL "
			cQuery += "                 FROM " + RetSqlName("FTP") + " FTP "
			cQuery += "                WHERE FTP_FILIAL = '" + xFilial("FTP") + "' "
			cQuery += "                  AND FTP_IDPFAT = FSP.FSP_IDPFAT "
			cQuery += "                  AND FTP_CNDFIN = '04' "
			cQuery += "                  AND FTP.D_E_L_E_T_ = ' ' ) "
		EndIf
		
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
		cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		cQuery += "   AND FSL.FSL_APPRIM != '1' "
		cQuery += "   AND FSL.FSL_IDPFAT != ' ' "
		cQuery += FiltraFSL(aFiltro)
		cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "

		cAliasSum := 'FSL'
		
	Case aScan(aTipSum[2],nLinSum) > 0  // Horas retificadas acrescimo/decrescimo
	
	Case aScan(aTipSum[3],nLinSum) > 0  // Horas faturadas

		cTitDetSum += " - Horas Faturadas"

		cQuery := "SELECT FSL.*, FSP_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
		cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
		cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
		cQuery += "   AND FSL.FSL_FFATU = '1' "
		
		If lChkData // Periodo por apontamento
			cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		Else // periodo por faturamento
			cQuery += "   AND EXISTS (SELECT FTR_FILIAL
			cQuery += "                  FROM " + RetSqlName("FTR") + " FTR "
			cQuery += "                 WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
			cQuery += "                   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
			cQuery += "                   AND FTR.FTR_DTCANC = ' ' "
			cQuery += "                   AND FTR.FTR_IDFAT IN (SELECT FSX.FSX_IDFAT "
			cQuery += "                                           FROM " + RetSqlName("FSX") + " FSX " 
			cQuery += "                                          WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "' "
			cQuery += "                                            AND FSX.FSX_IDPFAT = FSL.FSL_IDPFAT "
			cQuery += "                                            AND FSX.D_E_L_E_T_ = ' ') ) "
		EndIf
		
		cQuery += FiltraFSL(aFiltro)
		
		cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "

		cAliasSum := 'FSL'

	Case aScan(aTipSum[4],nLinSum) > 0  // Horas em aberto
	
		cTitDetSum += " - Horas Em Aberto"

		cQuery := "SELECT FSL.*, FSC_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
		cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
		cQuery += "    ON FSC.FSC_CODIGO = FSL.FSL_CONTRA "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSC.FSC_MOEDA = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND ( FSL.FSL_DATA >= FSC.FSC_DTVERS "
		cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSL.FSL_DATA <= FSC.FSC_VIGFIN ) ) "
		cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
		cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		cQuery += "   AND FSL.FSL_APPRIM != '1' "
		cQuery += "   AND FSL.FSL_IDPFAT = ' ' "
		cQuery += FiltraFSL(aFiltro)
		cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
		
		If !lChkData
		                                                 
			cQuery += " UNION ALL "
			cQuery += "SELECT FSL.*, FSP_MOEDA MOEDA "
			cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
			cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
			cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
			If !lChkMoeda // Filtra moeda
				cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
			EndIf
			cQuery += "   AND FSP.FSP_DATA > '" + DtoS(dDataAte) + "' "
			cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
			cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
			cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
			cQuery += "   AND FSL.FSL_APPRIM != '1' "
			cQuery += "   AND FSL.FSL_IDPFAT != ' ' "
			cQuery += FiltraFSL(aFiltro)
			cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "
			
		EndIf
		
		cAliasSum := 'FSL'

	Case aScan(aTipSum[5],nLinSum) > 0 // Horas pre-faturadas

		cTitDetSum += " - Horas Pr้-Faturadas"

		cQuery := "SELECT FSL.*, FSP_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSL") + " FSL "
		cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
		cQuery += "    ON FSP.FSP_IDPFAT = FSL.FSL_IDPFAT "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
		EndIf
		If !lChkData // Faturamento
			cQuery += "   AND FSP.FSP_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		EndIf
		cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
		If lChkData // apontamento
			cQuery += "   AND FSL.FSL_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		EndIf
		cQuery += "   AND FSL.FSL_APPRIM != '1' "
		cQuery += "   AND FSL.FSL_IDPFAT != ' ' "
		cQuery += "   AND FSL.FSL_FFATU != '1' "
		cQuery += FiltraFSL(aFiltro)
		cQuery += "   AND FSL.D_E_L_E_T_ = ' ' "

		cAliasSum := 'FSL'

	Case aScan(aTipSum[8],nLinSum) > 0  // Eventos honorarios/despesas apontados
	
		cTitDetSum += " - Eventos de " + If(nLinSum == _LVLEVEFTHR,"Honorแrios","Despesas") + " Apontados"

		cQuery := "SELECT FSR.*, " + If(nLinSum == _LVLEVEAPDE,"FSC_MOEDDE","FSC_MOEDA") + " MOEDA "
		cQuery += "  FROM " + RetSqlName("FSR") + " FSR "
		cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
		cQuery += "    ON FSC.FSC_CODIGO = FSR.FSR_CONTRA "
		If !lChkMoeda // Filtra moeda
			If nLinSum == _LVLEVEAPDE
				cQuery += "   AND FSC.FSC_MOEDDE = '" + cMoeda + "' "
			Else
				cQuery += "   AND FSC.FSC_MOEDA = '" + cMoeda + "' "
			EndIf
		EndIf
		cQuery += "   AND ( FSR.FSR_DATA >= FSC.FSC_DTVERS "
		cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSR.FSR_DATA <= FSC.FSC_VIGFIN ) ) "
		cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
		cQuery += "   AND FSR.FSR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		cQuery += "   AND FSR.FSR_ANTREC != '1' "
		cQuery += "   AND FSR.FSR_TPAPON = " + If(nLinSum==_LVLEVEAPHR,"'1' ","'2' ")
		cQuery += "   AND FSR.FSR_IDPFAT = ' ' "
		cQuery += FiltraFSR(aFiltro)
		cQuery += "   AND FSR.D_E_L_E_T_ = ' ' "
		
		cQuery += " UNION ALL "
		
		cQuery += "SELECT FSR.*, FSP_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSR") + " FSR "
		cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
		cQuery += "    ON FSP.FSP_IDPFAT = FSR.FSR_IDPFAT "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
		cQuery += "   AND FSR.FSR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		cQuery += "   AND FSR.FSR_ANTREC != '1' "
		cQuery += "   AND FSR.FSR_TPAPON = " + If(nLinSum==_LVLEVEAPHR,"'1' ","'2' ")
		cQuery += "   AND FSR.FSR_IDPFAT != ' ' "
		cQuery += FiltraFSR(aFiltro)
		cQuery += "   AND FSR.D_E_L_E_T_ = ' ' "

		cAliasSum := 'FSR'

	Case aScan(aTipSum[9],nLinSum) > 0  // Eventos honorarios/despesas faturados
	
		cTitDetSum += " - Eventos de " + If(nLinSum==_LVLEVEFTHR,"Honorแrios","Despesas") + " Faturados"

		cQuery := "SELECT FSR.*, FSP_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSR") + " FSR "
		cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
		cQuery += "    ON FSP.FSP_IDPFAT = FSR.FSR_IDPFAT "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
		cQuery += "   AND FSR.FSR_FFATU = '1' "
		cQuery += "   AND FSR.FSR_ANTREC != '1' "
		cQuery += "   AND FSR.FSR_TPAPON = " + If(nLinSum==_LVLEVEFTHR,"'1' ","'2' ")
		cQuery += "   AND FSR.FSR_IDPFAT != ' ' "
		If lChkData // Periodo por apontamento
			cQuery += "   AND FSR.FSR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		Else // periodo por faturamento
			cQuery += "   AND EXISTS (SELECT FTR_FILIAL
			cQuery += "                  FROM " + RetSqlName("FTR") + " FTR "
			cQuery += "                 WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
			cQuery += "                   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
			cQuery += "                   AND FTR.FTR_DTCANC = ' ' "
			cQuery += "                   AND FTR.FTR_IDFAT IN (SELECT FSX.FSX_IDFAT "
			cQuery += "                                           FROM " + RetSqlName("FSX") + " FSX " 
			cQuery += "                                          WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "' "
			cQuery += "                                            AND FSX.FSX_IDPFAT = FSR.FSR_IDPFAT "
			cQuery += "                                            AND FSX.D_E_L_E_T_ = ' ') ) "
		EndIf
		cQuery += FiltraFSR(aFiltro)
		cQuery += "   AND FSR.D_E_L_E_T_ = ' ' "
		
		cAliasSum := 'FSR'

	Case aScan(aTipSum[10],nLinSum) > 0  // despesas apontadas
	
		cTitDetSum += STR0093 //" - Despesas Apontadas"

		cQuery := "SELECT FSI.*, FSC_MOEDDE MOEDA "
		cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
		cQuery += " INNER JOIN " + RetSqlName("FSC") + " FSC "
		cQuery += "    ON FSC.FSC_CODIGO = FSI.FSI_CONTRA "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSC.FSC_MOEDDE = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND ( FSI.FSI_DATA >= FSC.FSC_DTVERS "
		cQuery += "         AND ( FSC.FSC_VIGFIN = ' ' OR FSI.FSI_DATA <= FSC.FSC_VIGFIN ) )
		cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
		cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		cQuery += "   AND FSI.FSI_APPRIM != '1' "
		cQuery += "   AND FSI.FSI_IDPFAT = ' ' "
		cQuery += FiltraFSI(aFiltro)
		cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "
		
		cQuery += " UNION ALL "
		
		cQuery += "SELECT FSI.*, FSP_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
		cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
		cQuery += "    ON FSP.FSP_IDPFAT = FSI.FSI_IDPFAT "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
		cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		cQuery += "   AND FSI.FSI_APPRIM != '1' " 
		cQuery += "   AND FSI.FSI_IDPFAT != ' ' "
		cQuery += FiltraFSI(aFiltro)
		cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "

		cAliasSum := 'FSI'

	Case aScan(aTipSum[11],nLinSum) > 0 // Despesas pre-faturadas 

		cTitDetSum += " - Despesas Pr้-Faturadas"

		cQuery := "SELECT FSI.*, FSP_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
		cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
		cQuery += "    ON FSP.FSP_IDPFAT = FSI.FSI_IDPFAT "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
		EndIf
		If !lChkData // Faturamento
			cQuery += "   AND FSP.FSP_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		EndIf
		cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSL") + "' "
		If lChkData // apontamento
			cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		EndIf
		cQuery += "   AND FSI.FSI_APPRIM != '1' "
		cQuery += "   AND FSI.FSI_IDPFAT != ' ' "
		cQuery += "   AND FSI.FSI_FFATU != '1' "
		cQuery += FiltraFSI(aFiltro)
		cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "

		cAliasSum := 'FSI'

	Case aScan(aTipSum[12],nLinSum) > 0  // Despesas faturadas
	
		cTitDetSum += " - Despesas Faturadas"
		
		cQuery := "SELECT FSI.*, FSP_MOEDA MOEDA "
		cQuery += "  FROM " + RetSqlName("FSI") + " FSI "
		cQuery += " INNER JOIN " + RetSqlName("FSP") + " FSP "
		cQuery += "    ON FSP.FSP_IDPFAT = FSI.FSI_IDPFAT "
		If !lChkMoeda // Filtra moeda
			cQuery += "   AND FSP.FSP_MOEDA = '" + cMoeda + "' "
		EndIf
		cQuery += "   AND FSP.D_E_L_E_T_ = ' ' "
		cQuery += " WHERE FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
		cQuery += "   AND FSI.FSI_FFATU = '1' "
		cQuery += "   AND FSI.FSI_IDPFAT != ' ' "
		If lChkData // Periodo por apontamento
			cQuery += "   AND FSI.FSI_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
		Else // periodo por faturamento
			cQuery += "   AND EXISTS (SELECT FTR_FILIAL
			cQuery += "                  FROM " + RetSqlName("FTR") + " FTR "
			cQuery += "                 WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
			cQuery += "                   AND FTR.FTR_DATA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' "
			cQuery += "                   AND FTR.FTR_DTCANC = ' ' "
			cQuery += "                   AND FTR.FTR_IDFAT IN (SELECT FSX.FSX_IDFAT "
			cQuery += "                                           FROM " + RetSqlName("FSX") + " FSX " 
			cQuery += "                                          WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "' "
			cQuery += "                                            AND FSX.FSX_IDPFAT = FSI.FSI_IDPFAT "
			cQuery += "                                            AND FSX.D_E_L_E_T_ = ' ') ) "
		EndIf

		cQuery += FiltraFSI(aFiltro)

		cQuery += "   AND FSI.D_E_L_E_T_ = ' ' "

		cAliasSum := 'FSI'

EndCase

If !Empty(cQuery)

	cQuery := ChangeQuery(cQuery)

	// Estutura para tcsetfield()
	aStru := (cAliasSum)->(DbStruct())

	If Select(cAliasQry) > 0
		(cAliasQry)->(DbCloseArea)
	EndIf

	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

	If !(cAliasQry)->(Eof())

		// seta tipos de campo
		aEval(aStru,{ | _Stru | If(_Stru[2] != "C",TcSetField(cAliasQry,_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
		TcSetField(cAliasQry,'R_E_C_N_O_','N',10,0)

		// Define dialogo principal
		DEFINE MSDIALOG oDlgDetSum TITLE cTitDetSum FROM C(001),C(001)  TO C(470),C(850) of oMainWnd PIXEL

		//Folder de subtotais
		// Posicao do nome do campo no array generico
		nPosComp := If( cAliasSum == 'FSL', 2, If( cAliasSum == 'FSI', 3, 4 ) )

		For nLoop := 1 To Len(aCposFld)
		
			// Verifica se o campo esta em exibicao
			If (cAliasQry)->(FieldPos(aCposFld[nLoop][nPosComp])) > 0
			
				aAdd(aTitles,aCposFld[nLoop][1])
				aAdd(aPages,aCposFld[nLoop][nPosComp])
			
			EndIf
		
		Next nLoop

		oFldDetSum := TFolder():New(,,aTitles,aPages,oDlgDetSum,,,, .T., .F.,1,316,) // Folder de subtotais

		// Montagem das getdados de subtotais
		GDFldSum(cAliasSum,oFldDetSum,aGetsFld)

		// Chama a funcao de carga das getdados
		AtuFldSum(cAliasSum,cAliasQry,oFldDetSum,aGetsFld,aColsFld,aPages,lChkMoeda)
		
		// Chama a funcao de totalizacao das getdados
		CalcTotSum(aGetsFld,aColsFld,cAliasSum)
		
		AlignObject(oDlgDetSum,{oFldDetSum},1,1,{100})
		
		ACTIVATE MSDIALOG oDlgDetSum ON INIT EnchoiceBar( oDlgDetSum, { || oDlgDetSum:End() },;
																						 { || oDlgDetSum:End() },,aButtons) CENTERED
                          
		(cAliasQry)->(DbCloseArea())
		
	Else
	
		MsgAlert(STR0094) //"Nใo existem dados para esta linha de sumแrio"

	EndIf // (cAliasQry)->(Eof())

Else
	
	MsgAlert(STR0095) //"Nใo existe detalhamento para esta linha de sumแrio."

EndIf // !Empty(cQuery)

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGDFldSum  ณ Autor ณ Alexandre B. Silva    ณ Data ณ 10/08/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Cria getdados para folder de subtotais                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ GDFldSum(cAliasSum,oFldDetSum,aGetsFld)           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVC002A                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function GDFldSum(cAliasSum,oFldDetSum,aGetsFld)

Local nLoop	:= 0

Local aHeadSum	:= Array(If(cAliasSum=='FSR',2,5))

aEval(aHeadSum,{ | _aH, _nInd | aHeadSum[_nInd] := Array(17), aFill(aHeadSum[_nInd],"") } )

aHeadSum[1][1] := STR0096 //"C๓digo"
aHeadSum[1][2] := "cCodDet"
aHeadSum[1][3] := " "
aHeadSum[1][4] := 40
aHeadSum[1][5] := 0
aHeadSum[1][8] := "C"

nLoop := 1

If cAliasSum != 'FSR'

	aHeadSum[++nLoop][1] := STR0097 //"Quant. Apontada"
	aHeadSum[nLoop][2] := "nQtApon"
	aHeadSum[nLoop][3] := "@E 99,999,999,999.99"
	aHeadSum[nLoop][4] := 16
	aHeadSum[nLoop][5] := 2
	aHeadSum[nLoop][8] := "N"                    

	aHeadSum[++nLoop][1] := STR0098 //"Valor Apontado"
	aHeadSum[nLoop][2] := "nValApon"
	aHeadSum[nLoop][3] := "@E 99,999,999,999.99"
	aHeadSum[nLoop][4] := 16
	aHeadSum[nLoop][5] := 2
	aHeadSum[nLoop][8] := "N"                    

	aHeadSum[++nLoop][1] := STR0099 //"Saldo Quantidade"
	aHeadSum[nLoop][2] := "nQtSaldo"
	aHeadSum[nLoop][3] := "@E 99,999,999,999.99"
	aHeadSum[nLoop][4] := 16
	aHeadSum[nLoop][5] := 2
	aHeadSum[nLoop][8] := "N"                    
	
	aHeadSum[++nLoop][1] := STR0100 //"Saldo de Valor"
	aHeadSum[nLoop][2] := "nValSaldo"
	aHeadSum[nLoop][3] := "@E 99,999,999,999.99"
	aHeadSum[nLoop][4] := 16
	aHeadSum[nLoop][5] := 2
	aHeadSum[nLoop][8] := "N"
	
Else

	aHeadSum[++nLoop][1] := STR0098 //"Valor Apontado"
	aHeadSum[nLoop][2] := "nValApon"
	aHeadSum[nLoop][3] := "@E 99,999,999,999.99"
	aHeadSum[nLoop][4] := 16
	aHeadSum[nLoop][5] := 2
	aHeadSum[nLoop][8] := "N"                    

EndIf

aGetsFld := Array(Len(oFldDetSum:aDialogs))

For nLoop := 1 To Len(oFldDetSum:aDialogs)

	// GetDados de Detalhamento
	aGetsFld[nLoop] := MsNewGetDados():New(1,1,1,316,0,,,,,,9999,,,,;
															oFldDetSum:aDialogs[nLoop],aHeadSum,{})
															
	AlignObject(oFldDetSum:aDialogs[nLoop],{aGetsFld[nLoop]:oBrowse},1,1,{100})
	
Next nLoop

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณAtuFldSum ณ Autor ณ Alexandre B. Silva    ณ Data ณ 10/08/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza valores das getdados de subtotais                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ GDFldSum(cAliasSum,oFldDetSum,aGetsFld,aPages,oGetDet)     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVC002A                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AtuFldSum(cAliasSum,cAliasQry,oFldDetSum,aGetsFld,aColsFld,aPages,lChkMoeda)

Local nLoopGet	:= 0
Local nLoopFld	:= 0

Local nPosQtd	:= If(cAliasSum == 'FSR',0,(cAliasQry)->(FieldPos(If(cAliasSum == 'FSL','FSL_HRCENT','FSI_QUANT'))))
Local nPosSld	:= If(cAliasSum == 'FSR',0,(cAliasQry)->(FieldPos(If(cAliasSum == 'FSL','FSL_SALDO','FSI_SALDO'))))
Local nPosVlr	:= (cAliasQry)->(FieldPos(If(cAliasSum == 'FSR', 'FSR_VLREAL', cAliasSum+'_VLRUNI')))
Local aPosCod	:= {}

Local nLenCpo	:= Len(aPages)

Local aColsTmp	:= Array(nLenCpo)
Local nPosTmp	:= 0

Local nVlrUnit	:= 0.00 //Valor unitario do apontamento na moeda do contrato

// Carrego array de posicoes dos campos que tem abas de subtotais
aEval(aPages,{ | _cCpo | aAdd(aPosCod,(cAliasQry)->(FieldPos(_cCpo))) } )
aEval(aColsTmp, { | _aCol, _nInd | aColsTmp[_nInd] := {} } )

While !(cAliasQry)->(Eof())

	For nLoopFld := 1 To nLenCpo
	
		If Len(aColsTmp[nLoopFld]) == 0 .Or. ;
				(nPosTmp := aScan(aColsTmp[nLoopFld],{ | _x | _x[1] == (cAliasQry)->(FieldGet(aPosCod[nLoopFld])) } ) ) == 0

			// Se nao existe o codigo no acols correspondente, crio		
			aAdd(aColsTmp[nLoopFld],Array(If(cAliasSum == 'FSR',2,5)))
			nPosTmp := Len(aColsTmp[nLoopFld])
			
			aFill(aColsTmp[nLoopFld][nPosTmp],0) // Inicializa todos os campos com 0
			aColsTmp[nLoopFld][nPosTmp][1] := (cAliasQry)->(FieldGet(aPosCod[nLoopFld])) //Atualiza o codigo
			aAdd(aColsTmp[nLoopFld][nPosTmp],.F.) // Set flag de deleted
		
		EndIf
		
		nVlrUnit	:= If(nPosVlr > 0, (cAliasQry)->(FieldGet(nPosVlr)), 0)

		If cAliasSum == 'FSR' // Eventos so possuem uma coluna de valor
		
			aColsTmp[nLoopFld][nPosTmp][2] += nVlrUnit
			
		Else
		
			aColsTmp[nLoopFld][nPosTmp][2] += If(nPosQtd == 0, 0, (cAliasQry)->(FieldGet(nPosQtd))) // qtde ap.
			
			aColsTmp[nLoopFld][nPosTmp][3] += If(nPosVlr == 0 .Or. nPosQtd == 0, 0, ; // vlr. ap.
																	nVlrUnit * (cAliasQry)->(FieldGet(nPosQtd)))	
																	
			aColsTmp[nLoopFld][nPosTmp][4] += If(nPosSld == 0, 0, (cAliasQry)->(FieldGet(nPosSld))) // saldo qtde.
			
			aColsTmp[nLoopFld][nPosTmp][5] += If(nPosVlr == 0 .Or. nPosSld == 0, 0, ; // saldo vlr.
																	nVlrUnit * (cAliasQry)->(FieldGet(nPosSld)))	
																	
		EndIf
	
	Next nLoopFld
	
	(cAliasQry)->(DbSkip())

EndDo

aEval(aColsTmp,{ | _aCol, _nFld | aGetsFld[_nFld]:SetArray(_aCol),aGetsFld[_nFld]:Refresh() } )
aColsFld := aClone(aColsTmp)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณCalcTotSumณ Autor ณ Alexandre B. Silva    ณ Data ณ 01/10/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Totaliza GetDados de Sumarios                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ CalcTotSum                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVC002A                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function CalcTotSum(aGetsFld,aColsFld,cAliasSum)

Local nLoopFld 	:= 0
Local nLenGet	:= Len(aGetsFld)
//Array de linhas de totais 
Local aLinTot	:= Array(nLenGet)
Local aColsTmp 	:= {}

//Crio as linhas de totais
aEval(aLinTot, { | _aLin, _nLin | ;
						aLinTot[_nLin] := If(cAliasSum=='FSR',;
														{STR0101,0.00,.F.},; //"TOTAL"
														{STR0101,0.00,0.00,0.00,0.00,.F.} ) } ) //"TOTAL"

For nLoopFld := 1 To nLenGet

	aColsTmp := aClone(aGetsFld[nLoopFld]:aCols)

	// Ordeno por codigo
	aColsTmp := aSort(aColsTmp,,, { | _x, _y | _x[1] < _y[1] } )

	// Totalizo as colunas na linha de totais correspondente
	aEval(aColsTmp, { | _aCol | ; // percorre linhas do acols
								aEval(_aCol, { | _aC, _nPos | ; // percorre elementos da linha
													If(ValType(_aC)=='N',aLinTot[nLoopFld][_nPos]+=_aC,Nil) } ) } )

	// Acrescento a linha de totais ao acols
	aAdd(aColsTmp,aClone(aLinTot[nLoopFld]))

	aGetsFld[nLoopFld]:SetArray(aColsTmp)
	aGetsFld[nLoopFld]:Refresh()
	
Next nLoopFld

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณOrdDetSum ณ Autor ณ Alexandre B. Silva    ณ Data ณ 03/07/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Ordena getdados                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ OrdDetSum(oGet)                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVC002A                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OrdDetSum(oGet,nTipo)

Local aColsTmp 	:= {}
Local nPosCol	:= 0

aColsTmp := oGet:aCols
nPosCol	:= oGet:oBrowse:ColPos
	
// Ordena acols de acordo com opcao (1=Crescente, 2=Decrescente)
oGet:aCols := aSort( aColsTmp,1,Len(aColsTmp)-1,;
							{ | _x, _y | If(nTipo==1,_x,_y)[nPosCol] < If(nTipo==1,_y,_x)[nPosCol] } )
oGet:Refresh()
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFiltDetSumณ Autor ณ Alexandre B. Silva    ณ Data ณ 03/07/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Filtra getdados                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ FiltDetSum(oGet,cAlias,aColsOri)                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVC002A                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
/*
Static Function FiltDetSum(oGet,cAlias,aColsOri)

Local cFiltro	:= ""
Local nPosCol	:= 0
Local aCposFil	:= {}
Local nLoop		:= 0
Local nLenCols	:= 0
Local bFiltro	:= { || .T. }

// Carrega campos visiveis na getdados para disponibilizacao no filtro
aEval(oGet:aHeader, { | _aH | aAdd(aCposFil,_aH[2]) } )

// Recebe filtro do usuario
cFiltro := BuildExpr(cAlias,,cFiltro,.F.,,,aCposFil)
	
If !Empty(cFiltro) // Existe filtro?

	// Traduz os campos de filtro em posicoes para macro na getdados
	aEval(aCposFil,{ | _cCpo, _nInd | ;
							cFiltro := StrTran(cFiltro,AllTrim(_cCpo),"aColsOri[nLoop]["+;
											AllTrim(Str(_nInd))+"]") } )
	
	nLenCols := Len(aColsOri)
	
	bFiltro := &("{ || " + cFiltro + " }")

	oGet:aCols := {}

	For nLoop := 1 to nLenCols
	
		If Eval(bFiltro) // Atende ao criterio de filtro?
		
			aAdd(oGet:aCols,aClone(aColsOri[nLoop])) // Adiciona aos dados a serem exibidos
			
		EndIf
	
	Next nLoop
	
Else // !Empty(cFiltro) -- Nao tem filtro ou limpou, traz todos os dados

	oGet:aCols := aClone(aColsOri)

EndIf

oGet:Refresh()
	
Return Nil
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณVerDetFat บAutor  ณAlexandre B. Silva  บ Data ณ  17/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Mostra detalhamento de faturas                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerDetFat(aValFat,nTipoFat)

Local oDlg
Local oFontArial	:= TFont():New("Arial",07,14,,.T.)
Local aTitulo 		:= { 	STR0102, ; //"Total pr้-faturado"
							STR0103, ; //"Total faturado (bruto)"
							STR0104, ; //"Total cancelado"
							STR0105 }  //"Subtotal"
Local nTotHon	:= aValFat[_FTDETHONOR] + aValFat[_FTDETEVHON] + aValFat[_FTDETCFIN]
Local nTotDesp	:= aValFat[_FTDETDESPE] + aValFat[_FTDETEVDES]
Local nTotGeral := nTotHon + nTotDesp
Local nTotLiq	:= nTotGeral - aValFat[_FTDETABAT]
							
DEFINE MSDIALOG oDlg TITLE aTitulo[nTipoFat] FROM C(350), C(600) TO C(660), C(850) OF oMainWnd PIXEL

@ C(07),C(05) SAY STR0106 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Honorแrios"
@ C(04),C(70) MSGET aValFat[_FTDETHONOR] PICTURE PesqPict('FTR','FTR_VLRHON') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(22),C(05) SAY STR0107 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Eventos Honor."
@ C(19),C(70) MSGET aValFat[_FTDETEVHON] PICTURE PesqPict('FTR','FTR_VLEVCO') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(37),C(05) SAY STR0108 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Cond. Financeiras"
@ C(34),C(70) MSGET aValFat[_FTDETCFIN] PICTURE PesqPict('FTR','FTR_VLRCFI') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(52),C(05) SAY STR0109 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Total Honorแrios"
@ C(49),C(70) MSGET nTotHon PICTURE PesqPict('FTR','FTR_VLRCFI') FONT oFontArial WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(67),C(05) SAY STR0110 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Despesas"
@ C(64),C(70) MSGET aValFat[_FTDETDESPE] PICTURE PesqPict('FTR','FTR_VLDESP') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(82),C(05) SAY STR0111 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Eventos Despesas"
@ C(79),C(70) MSGET aValFat[_FTDETEVDES] PICTURE PesqPict('FTR','FTR_VLEVDE') WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(97),C(05) SAY STR0112 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Total Despesas"
@ C(94),C(70) MSGET nTotDesp PICTURE PesqPict('FTR','FTR_VLEVDE') FONT oFontArial WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(112),C(05) SAY STR0113 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Total Bruto"
@ C(109),C(70) MSGET nTotGeral PICTURE PesqPict('FTR','FTR_VLEVDE') FONT oFontArial COLOR CLR_HBLUE WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(127),C(05) SAY STR0114 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Abat. Suplementar"
@ C(125),C(70) MSGET aValFat[_FTDETABAT] PICTURE PesqPict('FTR','FTR_ABATSU') COLOR CLR_RED WHEN .F. SIZE 60,10 OF oDlg PIXEL 

@ C(142),C(05) SAY STR0115 FONT oFontArial COLOR CLR_BLUE SIZE 60,10 OF oDlg PIXEL //"Total Lํquido"
@ C(139),C(70) MSGET nTotLiq PICTURE PesqPict('FTR','FTR_VLEVDE') FONT oFontArial COLOR CLR_HBLUE WHEN .F. SIZE 60,10 OF oDlg PIXEL 

ACTIVATE MSDIALOG oDlg 

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ   C()   ณ Autores ณ Norbert/Ernani/Mansano ณ Data ณ10/05/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Funcao responsavel por manter o Layout independente da       ณฑฑ
ฑฑณ           ณ resolucao horizontal do Monitor do Usuario.                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function C(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     

	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                               
	//ณTratamento para tema "Flat"ณ                                               
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                               
/*	If "MP8" $ oApp:cVersion
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild() */
			nTam *= 0.90                                                            
/*		EndIf
	EndIf*/

Return Int(nTam)                                                                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFiltraFSL บAutor  ณAlexandre B. Silva  บ Data ณ  18/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta filtro para FSL                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FiltraFSL(aFiltro)

Local cRet := ""

If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI]) // Grupo de clientes
	
	cRet += "  AND FSL.FSL_CODCLI+FSL.FSL_LOJA IN  " 
	cRet += "      ( SELECT A1_COD+A1_LOJA "
	cRet += "          FROM " + RetSqlName("SA1") + " "
	cRet += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cRet += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cRet += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI]) // Cliente
	
	cRet += "  AND FSL.FSL_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "
		
	If !Empty(aFiltro[_FLTLOJCLI])
		cRet += "  AND FSL.FSL_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf
	     
EndIf

If !Empty(aFiltro[_FLTCONTRA]) // Contrato
	
	cRet += "  AND FSL.FSL_CONTRA = '" + aFiltro[_FLTCONTRA] + "' "
	
EndIf

If !Empty(aFiltro[_FLTASSUNT]) // Assunto
	
	cRet += "  AND FSL.FSL_ASSUNT = '" + aFiltro[_FLTASSUNT] + "' "

EndIf

If !Empty(aFiltro[_FLTTIMEK]) // Timekeeper

	cRet += "  AND FSL.FSL_TIMEK = '" + aFiltro[_FLTTIMEK] + "' "
	
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFiltraFSR บAutor  ณAlexandre B. Silva  บ Data ณ  18/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta filtro para FSR                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FiltraFSR(aFiltro)

Local cRet := ""

If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI]) // Grupo de clientes
	
	cRet += "  AND FSR.FSR_CODCLI+FSR.FSR_LOJA IN  " 
	cRet += "      ( SELECT A1_COD+A1_LOJA "
	cRet += "          FROM " + RetSqlName("SA1") + " "
	cRet += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cRet += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cRet += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI]) // Cliente
	
	cRet += "  AND FSR.FSR_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "
		
	If !Empty(aFiltro[_FLTLOJCLI])
		cRet += "  AND FSR.FSR_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf
	     
EndIf

If !Empty(aFiltro[_FLTCONTRA]) // Contrato
	
	cRet += "  AND FSR.FSR_CONTRA = '" + aFiltro[_FLTCONTRA] + "' "
	
EndIf

If !Empty(aFiltro[_FLTASSUNT]) // Assunto
	
	cRet += "  AND FSR.FSR_ASSUNT = '" + aFiltro[_FLTASSUNT] + "' "

EndIf

If !Empty(aFiltro[_FLTTIMEK]) // Timekeeper

	cRet += "  AND FSR.FSR_TIMEK = '" + aFiltro[_FLTTIMEK] + "' "
	
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFiltraFSI บAutor  ณAlexandre B. Silva  บ Data ณ  18/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta filtro para FSI                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FiltraFSI(aFiltro)

Local cRet := ""

If !Empty(aFiltro[_FLTGRPCLI]) .And. Empty(aFiltro[_FLTCODCLI]) // Grupo de clientes
	
	cRet += "  AND FSI.FSI_CODCLI+FSI.FSI_LOJA IN  " 
	cRet += "      ( SELECT A1_COD+A1_LOJA "
	cRet += "          FROM " + RetSqlName("SA1") + " "
	cRet += "         WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
	cRet += "           AND A1_GRPVEN = '" + aFiltro[_FLTGRPCLI] + "' "
	cRet += "           AND D_E_L_E_T_ = ' ') "
	
ElseIf !Empty(aFiltro[_FLTCODCLI]) // Cliente
	
	cRet += "  AND FSI.FSI_CODCLI = '" + aFiltro[_FLTCODCLI] + "' "
		
	If !Empty(aFiltro[_FLTLOJCLI])
		cRet += "  AND FSI.FSI_LOJA = '" + aFiltro[_FLTLOJCLI] + "' "
	EndIf
	     
EndIf

If !Empty(aFiltro[_FLTCONTRA]) // Contrato
	
	cRet += "  AND FSI.FSI_CONTRA = '" + aFiltro[_FLTCONTRA] + "' "
	
EndIf
           
If !Empty(aFiltro[_FLTASSUNT]) // Assunto
	
	cRet += "  AND FSI.FSI_ASSUNT = '" + aFiltro[_FLTASSUNT] + "' "

EndIf

If !Empty(aFiltro[_FLTTIMEK]) // Timekeeper

	cRet += "  AND FSI.FSI_TIMEK = '" + aFiltro[_FLTTIMEK] + "' "
	
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVC002F3CTบAutor  ณAlexandre B. Silva  บ Data ณ  28/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta filtro para consulta padrao FSCCIG                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVC002F3CT

Local cRet := ''

If Empty(cCliente)

	cRet := '@#"1"=="1"@#'
	
ElseIf Empty(cLoja)

	cRet := '@#FSC->FSC_CODCLI == "' + cCliente + '"@#'
	
Else

	cRet := '@#FSC->FSC_CODCLI == "' + cCliente + '" .And. FSC->FSC_LOJA == "' + cLoja + '"@#'

EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVC002F3ASบAutor  ณAlexandre B. Silva  บ Data ณ  28/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta filtro para consulta padrao FSBCIG                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVC002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVC002F3AS

Local cRet := ''

If Empty(cContrato)

	If Empty(cCliente)
	
		cRet := '@#"1"=="1"@#'
		
	ElseIf Empty(cLoja)
	
		cRet := '@#FSB->FSB_CODCLI == "' + cCliente + '"@#'
		
	Else
	
		cRet := '@#FSB->FSB_CODCLI == "' + cCliente + '" .And. FSB->FSB_LOJA == "' + cLoja + '"@#'
	
	EndIf

Else

	cRet := '@#FSB->FSB_CONTRA == "' + cContrato + '"@#'
	
EndIf

Return cRet
