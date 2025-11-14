#INCLUDE "PLSRPRO02.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PLSMGER.CH"
//#INCLUDE "RPTDEF.CH"
#INCLUDE "PLSRPRO02.CH"
#INCLUDE "TBICONN.CH"
#include "msgraphi.ch"
#include "colors.ch"


#DEFINE RESETLIN nLinha := 550


Static __RtStusRo02 := 	""
Static _cArqDest	:=	""
Static _cArqOrig	:=	""
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ PLSRPRO02 ณ Autor ณ 					    ณ Data ณ 		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ 					   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
/*/
Function PLSRPRO02(	)

Local nHeiPag    := 2300
Local nLin       := nHeiPag + 1
PRIVATE cTamanho    := "M"
PRIVATE cTitulo     := STR0001 //"Relatorio Macro Geral da Promo็ใo a Sa๚de"
PRIVATE cDesc1      :=STR0002 //"Emissao de Macro Geral da Promocao de acordo com os parametros selecionados."
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BOA"
PRIVATE cPerg       := "PLRPRO02  "
PRIVATE cRel        := "PLSRPRO02"
PRIVATE nli         := 80
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {}
PRIVATE aReturn     := { "", 1, "", 1, 1, 1, "",1 }
PRIVATE lAbortPrint := .F.
Private nTweb		:= 1
Private oPrn
private aHdadoR:={}
Private cProgDe
Private cProgTodo
Private cSetorDe
Private cSetorAte
Private cDataI
Private cDataF
Private cTpRel
Private cGrafi
Private nTipo := GRP_BAR
Private nTipG:=5
Private cFile
Private cPath := GetSrvProfString("Startpath","")
Private lSucesso:=.F.

PRIVATE aColors:={}

AAdd( aColors,  CLR_HBLUE     )
AAdd( aColors,  CLR_HGREEN    )
AAdd( aColors,  CLR_HCYAN     )
AAdd( aColors,  CLR_HRED      )
AAdd( aColors,  CLR_HMAGENTA  )
AAdd( aColors,  CLR_YELLOW    )
AAdd( aColors,  CLR_WHITE     )
AAdd( aColors,  CLR_MAGENTA   )
AAdd( aColors,  CLR_BROWN     )
AAdd( aColors,  CLR_HGRAY     )
AAdd( aColors,  CLR_LIGHTGRAY )
AAdd( aColors,  CLR_BLUE      )
AAdd( aColors,  CLR_GREEN     )
AAdd( aColors,  CLR_CYAN      )
AAdd( aColors,  CLR_RED       )
AAdd( aColors,  CLR_GRAY      )
AAdd( aColors,  CLR_BLACK     )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Testa ambiente do relatorio somente top...                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !PLSRelTop()
	Return .F.
Endif

Pergunte(cPerg,.F.)

cRel := SetPrint(	cAlias ,cRel ,cPerg ,@cTitulo ,cDesc1 ,cDesc2 ,cDesc3 ,lDicion ,aOrderns ,lCompres	,cTamanho ,{} ,lFiltro ,lCrystal)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se foi cancelada a operacao (padrao)                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nLastKey == 27
	Return .F.
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros                         				ณ
//ณ mv_par01 // Programa de?                                      				ณ
//ณ mv_par02 // Programa Ate?                                      				ณ
//ณ mv_par03 // Setor de?                                        				ณ
//ณ mv_par04 // Setor ate?                                        				ณ
//ณ mv_par05 // Data inicial?                                        				ณ
//ณ mv_par06 // Data Final ?                                       				ณ
//ณ mv_par07 // Tipo Relatorio                                           				ณ
//ณ mv_par08 // Grafico                                     				ณ
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ

cProgDe 	:=mv_par01
cProgTodo 	:=mv_par02
cSetorDe 	:= mv_par03
cSetoTodo 	:= mv_par04
cDataI 		:= mv_par05
cDataF 		:= mv_par06
cTpRel 		:= mv_par07
cGrafi 		:= mv_par08


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Configura impressora (padrao)                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SetDefault(aReturn,cAlias)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Emite relatขrio                                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

MsAguarde({|| PRO02Imp(nLin,nHeiPag) }, cTitulo, "", .T.)

MS_FLUSH()             // Libera fila de relatorios em spool

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fim da rotina                                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ PRO02  ณ Autor ณ                         ณ Data ณ 05.12.12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Imprime detalhe do relatorio...                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
/*/
Static Function PRO02Imp(nLin,nHeiPag)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณCria obj
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ

oPrn:= TMSPrinter():New( STR0003 ) // //"Relatorio Macro Geral da promocao"

oprn:SETPAPERSIZE(9) // <==== ajuste para papel A4
oPrn:Setlandscape()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณVerifica se as configuracoes de impressora foram definidas para
//ณque o objeto possa ser trabalhado.
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
If  !(oPrn:IsPrinterActive())
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
	//ณ"Impressora"###"As configura็๕es da impressora nใo foram encontradas. Por favor, verifique as configura็๕es para utilizar este relat๓rio. "
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
	Aviso(STR0004,STR0005,{STR0006}) //"Impressora"###"As configura็๕es da impressora nใo foram encontradas. Por favor, verifique as configura็๕es para utilizar este relat๓rio. "###"OK"
	oPrn:Setup()
	Return (.F.)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณ Ordena arquivos envolvidos...
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
BOA->(DbSetOrder(01))
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta query...                                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If ("01" $ cTpRel)
	
	nlin:=PRO02Rel01(nlin,nHeiPag)
Endif

If ("02" $ cTpRel)
	nlin:=PRO02Rel02(nlin,nHeiPag)
Endif

If ("03" $ cTpRel)
	nlin:=	PRO02Rel03(nlin,nHeiPag)
Endif

If ("04" $ cTpRel)
	nlin:=	PRO02Rel04(nlin,nHeiPag)
Endif

If ("05" $ cTpRel)
	nlin:=	PRO02Rel05(nlin,nHeiPag)
Endif

If ("06" $ cTpRel)
	nlin:=	PRO02Rel06(nlin,nHeiPag)
Endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณFecha arquivo
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณFinaliza o relatorio
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
oPrn:EndPage()
//oPrint:Print ( )
oPrn:Preview()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณFim do Relatขrio
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ PRO02Graf ณ Autor ณ Rafael M. Quadrotti   ณ Data ณ 08.10.03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Imprime Boleto em modo texto                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
/*/

Static Function PRO02Graf01(aGuias,aHdadoR,nLin,nHeiPag,lnext,oGraphic)
Local nCont      := 0
Local nLenPag    := 2300
Local nColStart  := 0050
Local nColEnd    := nLenPag - 0050
Local nEntreLin  := 30
Local nLenVetDes := 0
Local lStPag     := .T.


Private aVetDes    := {}
Private aVetCir    := {}
Private oFontBody  := TFont():New("Courier New", 09, 08,, .F.,,,,,.F.) //cTitulos dos Campos
Private nMargX     := 0050
ProcRegua(Len(aGuias))


aVetDes:=aclone(aGuias)

IF lnext
	If nLin > nHeiPag
		oPrn:EndPage()
		oPrn:StartPage()
		lStPag := .F.
		nLin :=  HS_CabGraf(oPrn, nLenPag, "PLSRPRO02", 0800, cTitulo)
		nLin += nEntreLin
	EndIf
	oPrn:Box  (nLin,nColStart,nLin,nColEnd)  //retangulo
	//nLin += nEntreLin
	oPrn:Say(nLin, nMargX+0000, aHdadoR[1][1], oFontBody, 100)
	oPrn:Say(nLin, nMargX+0273, aHdadoR[1][2], oFontBody, 100)
	oPrn:Say(nLin, nMargX+0707, aHdadoR[1][3], oFontBody, 100)
	oPrn:Say(nLin, nMargX+0980, aHdadoR[1][4], oFontBody, 100)
	IF cProgTodo == 1
		oPrn:Say(nLin, nMargX+1240, aHdadoR[1][5], oFontBody, 100)
		oPrn:Say(nLin, nMargX+1440, aHdadoR[1][6], oFontBody, 100)
		oPrn:Say(nLin, nMargX+1740, aHdadoR[1][7], oFontBody, 100)
	endif
	
	//	nLin += nEntreLin
	nLin += 2 * nEntreLin
Endif

nLenVetDes := Len(aVetDes)
For nCont := 1 To nLenVetDes
	
	If nLin > nHeiPag
		If nLin > nHeiPag
			If !lStPag
				oPrn:EndPage()
			EndIf
			oPrn:StartPage()
			lStPag := .F.
		EndIf
		nLin :=  HS_CabGraf(oPrn, nLenPag, "PLSRPRO02", 0800, cTitulo)
		nLin += nEntreLin
		oPrn:Say(nLin, nMargX+0000, aHdadoR[1][1], oFontBody, 100)
		oPrn:Say(nLin, nMargX+0273, aHdadoR[1][2], oFontBody, 100)
		oPrn:Say(nLin, nMargX+0707, aHdadoR[1][3], oFontBody, 100)
		oPrn:Say(nLin, nMargX+0980, aHdadoR[1][4], oFontBody, 100)
		IF cProgTodo == 1
			oPrn:Say(nLin, nMargX+1240, aHdadoR[1][5], oFontBody, 100)
			oPrn:Say(nLin, nMargX+1440, aHdadoR[1][6], oFontBody, 100)
			oPrn:Say(nLin, nMargX+1740, aHdadoR[1][7], oFontBody, 100)
		Endif
		//	nLin += nEntreLin
		nLin += 2 * nEntreLin
		
	Endif
	
	
	oPrn:Line(nLin, nColStart, nLin,  nColEnd)
	nLin += nEntreLin
	oPrn:Say(nLin, nMargX+0000, iif(valtype(aVetDes[nCont, 1])=="N" ,str(aVetDes[nCont, 1]),aVetDes[nCont, 1]),   oFontBody, 100)
	oPrn:Say(nLin, nMargX+0273, iif(valtype(aVetDes[nCont, 2])=="N" ,str(aVetDes[nCont, 2]),aVetDes[nCont, 2]),   oFontBody, 100)
	oPrn:Say(nLin, nMargX+0707, iif(valtype(aVetDes[nCont, 3])=="N" ,str(aVetDes[nCont, 3]),aVetDes[nCont, 3]),   oFontBody, 100)
	oPrn:Say(nLin, nMargX+0980, iif(valtype(aVetDes[nCont, 4])=="N" ,str(aVetDes[nCont, 4]),aVetDes[nCont, 4]),   oFontBody, 100)
	IF cProgTodo == 1
		oPrn:Say(nLin, nMargX+1240,iif(valtype(aVetDes[nCont, 5])=="N" ,str(aVetDes[nCont, 5]),aVetDes[nCont, 5]),   oFontBody, 100)
		oPrn:Say(nLin, nMargX+1440,iif(valtype(aVetDes[nCont, 6])=="N" ,str(aVetDes[nCont, 6]),aVetDes[nCont, 6]),   oFontBody, 100)
		oPrn:Say(nLin, nMargX+1740,iif(valtype(aVetDes[nCont, 7])=="N" ,str(aVetDes[nCont, 7]),aVetDes[nCont, 7]),   oFontBody, 100)
	Endif
	nLin += 2 * nEntreLin
	
Next

nLin += nEntreLin
//             linha  colu     tam  largura
If cGrafi ==1
	oPrn:Saybitmap(nLin,0000,cFile,1200,600)
	nLin +=900
Endif

Return (nLin)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPRO02Rel01 บAutor  ณMicrosiga           บ Data ณ  12/17/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function PRO02Rel01(nlin,nHeiPag)
local cFiltro:=""
local adados:={}
Local n:=1

oGraphic := TMSGraphic():New( 01,01,,,,RGB(239,239,239),375,200)
nSerie := oGraphic:CreateSerie( nTipo    )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSelects ...             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If cProgTodo == 1
	cFiltro := " SELECT BOA.BOA_CODPRO,BOA.BOA_DESPRO, "
Else
	cFiltro := " SELECT "
Endif

If cSetoTodo ==1
	cFiltro += " BD1.BD1_CODLOC,BD1.BD1_DESLOC,"
Else
	cFiltro += " "
Endif

cFiltro += "  COUNT(BOM.BOM_VIDA) QTDVIDA ,BOA.BOA_META,(BOA.BOA_META/COUNT(BOM.BOM_VIDA))  PERCET "
cFiltro += "  FROM "+RetSqlName("BOA")+ " BOA "
cFiltro += "  INNER JOIN "+RetSqlName("BOM")+" BOM ON BOA.BOA_CODPRO = BOM.BOM_CODPRO AND BOM.BOM_FILIAL = '" + xFilial("BOM") + "'   AND BOM.D_E_L_E_T_ = ' ' "
cFiltro += "  INNER JOIN  "+RetSqlName("BD1")+" BD1 ON BOM.BOM_CODLOC = BD1.BD1_CODLOC  AND BD1.BD1_FILIAL = '" + xFilial("BD1") + "' AND BD1.D_E_L_E_T_ = ' '"
cFiltro += 	" WHERE  BOA.BOA_FILIAL = '" + xFilial("BOA") + "'  "
cFiltro += 	" AND BOM.BOM_DATINI >= '"+DTOS(cDataI) +"'	  AND BOM.BOM_DATFIM >= '"+DTOS(cDataF)+"' "
If cProgTodo == 1
	cFiltro += 	" AND BOA.BOA_CODPRO = '"+cProgDe+"'	 "
Endif

cFiltro += 	" AND BOM.BOM_CODLOC = '"+cSetorDe+"'	 "
cFiltro += 	" AND BOM.BOM_STATUS = '1' "

cFiltro += 	" AND BOA.D_E_L_E_T_ = ' '	"

If cProgTodo == 1
	cFiltro += " GROUP BY BOA.BOA_CODPRO,BOA.BOA_DESPRO, "
Else
	cFiltro += " GROUP BY "
Endif

If cSetoTodo ==1
	cFiltro += " BD1.BD1_CODLOC,BD1.BD1_DESLOC,"
Else
	cFiltro += " "
Endif


cFiltro +=" BOA.BOA_META"

cFiltro	:= ChangeQuery(cFiltro)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFiltro),"TRB1",.T.,.F.)

DbSelectArea("TRB1")



If Eof()
	TRB1->( dbCloseArea() )
	return(nlin)
endif



TRB1->( dbGotop() )
While !TRB1->(Eof())
	If cProgTodo == 1
		Aadd(adados, { TRB1->BOA_CODPRO,TRB1->BOA_DESPRO,TRB1->BD1_CODLOC,TRB1->BD1_DESLOC ,TRB1->QTDVIDA, TRB1->BOA_META, TRB1->PERCET })
	Else
		Aadd(adados, { TRB1->BD1_CODLOC,TRB1->BD1_DESLOC ,TRB1->QTDVIDA, TRB1->BOA_META, TRB1->PERCET })
	Endif
	
	If n<=17
		oGraphic:Add(nSerie, TRB1->BOA_META, TRB1->BD1_DESLOC, aColors[n] )
		n++
	Endif
	TRB1->(DbSkip())
	
EndDo

aHdador:={}
If cProgTodo == 1
	Aadd(aHdadoR, { STR0007, STR0008,STR0009 ,STR0010 ,STR0011, STR0012, STR0013 }) //"Programa"###"Desc Program"###"Setor"###" Desc Setor"###"Acumulado"###"Meta"###"Realizado por Meta"
Else
	Aadd(aHdadoR, { STR0009 ,STR0010 ,STR0011, STR0012, STR0013 }) //"Setor"###" Desc Setor"###"Acumulado"###"Meta"###"Realizado por Meta"
endif
//	SetTitle(cTitulo, "", CLR_HRED, A_LEFTJUST, GRP_TITLE )


lSucesso := oGraphic:saveToImage(STR0014,"\","JPEG") //"Imprime1.JPEG"
If lSucesso
	_cArqDest := cPath + "IMPRIME1.JPEG"
	_cArqOrig := "\IMPRIME1.JPEG"
	
	copy file &_cArqOrig to &_cArqDest
	delete file &_cArqOrig
EndIf

If !lSucesso
	MsgInfo(STR0033)//"Nao Foi Possivel a Cria็ใo do Arquivo de Imagem do Grafico"
	Return .f.
Endif

cFile := cPath + "Imprime1.JPEG"





nlin:=PRO02Graf01(adados,aHdadoR,nlin,nHeiPag,.t.,oGraphic)

TRB1->( dbCloseArea() )
Return(nlin)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSRPRO02 บAutor  ณMicrosiga           บ Data ณ  12/13/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/



Static Function PRO02Rel02(nlin,nHeiPag)

local cFiltro:=""
local adados:={}
Local n:=1
oGraphic := TMSGraphic():New( 01,01,,,,RGB(239,239,239),375,200)
nSerie := oGraphic:CreateSerie( nTipo    )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSelects ...             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


/*cFiltro := "SELECT     BOG.BOG_CODPRO, SUW.UW_CODEVE, SUW.UW_DESCEVE,  ACD.ACD_LOCAL,ACE.ACE_DATA,COUNT(DISTINCT(ACE.ACE_GRADE)) PALESTRAS,COUNT(DISTINCT(AG5.AG5_CODCO)) PARTICIP "
cFiltro += " 	FROM "+RetSqlName("SUW")+ " SUW "
cFiltro += " 	INNER JOIN "+RetSqlName("BOG")+" BOG ON SUW.UW_CODCAMP = BOG.BOG_CODCAM AND BOG.BOG_FILIAL = '" + xFilial("BOG") + "' AND BOG.D_E_L_E_T_ = ' ' "
cFiltro += " 	INNER JOIN "+RetSqlName("ACD")+" ACD ON SUW.UW_CODEVE  = ACD.ACD_CODIGO AND ACD.ACD_FILIAL = '" + xFilial("ACD") + "' AND ACD.D_E_L_E_T_ = ' ' "
cFiltro += " 	INNER JOIN "+RetSqlName("ACE")+" ACE ON ACD.ACD_CODIGO = ACE.ACE_CODIGO AND ACE.ACE_FILIAL = '" + xFilial("ACE") + "' AND ACE.D_E_L_E_T_ = ' ' "
cFiltro += " 	INNER JOIN "+RetSqlName("AG5")+" AG5 ON ACE.ACE_GRADE  = AG5.AG5_GRADE  AND ACE_CODIGO = AG5_EVENT  AND AG5.AG5_FILIAL = '" + xFilial("AG5") + "' AND AG5.D_E_L_E_T_ = ' ' "
cFiltro += " 	WHERE BOG_CODPRO = '"+cProgDe+"'  AND SUW.UW_FILIAL = '" + xFilial("SUW") + "' AND SUW.D_E_L_E_T_   = ' '	 "
//cFiltro += " 	AND BOG_CODPRO <= '"+cProgTodo+"'	"
cFiltro += "	GROUP BY BOG.BOG_CODPRO, SUW.UW_CODEVE, SUW.UW_DESCEVE,  ACD.ACD_LOCAL,ACE.ACE_DATA" */


cFiltro := "SELECT "
cFiltro += "BOA_CODPRO,BOA_DESPRO, UW_CODEVE, UW_DESCEVE,  ACD_LOCAL,ACE_DATA,COUNT(DISTINCT(ACE_GRADE)) PALESTRAS,COUNT(DISTINCT(AG5_CODCO)) PARTICIP "
cFiltro += "	FROM "
cFiltro += 		RetSQLName("AG5")
cFiltro += "			INNER JOIN "+RetSQLName("BA1")+" ON "
cFiltro += "				BA1_FILIAL = '"+xFilial("BA1")+"' AND "
cFiltro += "				BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPUSU+BA1_TIPREG+BA1_DIGITO = AG5_CODEN OR "
cFiltro += "				BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO = AG5_CODEN AND "
cFiltro += 				RetSQLName("BA1")+".D_E_L_E_T_ = ' ' "
cFiltro += "			INNER JOIN "+RetSQLName("ACE")+" ON "
cFiltro += "				ACE_FILIAL = '"+xFilial("ACE")+"' AND "
cFiltro += "				ACE_CODIGO = AG5_EVENT AND "
cFiltro += "				ACE_GRADE  = AG5_GRADE AND "
cFiltro += "				ACE_DATA   >= '"+DTOS(cDataI)+"' AND "
cFiltro += "				ACE_DATA   < '"+DTOS(cDataF)+"' AND "
cFiltro +=  				RetSQLName("ACE")+".D_E_L_E_T_ = ' ' "
cFiltro += "			INNER JOIN "+RetSQLName("ACD")+" ON "
cFiltro += "				ACD_FILIAL = '"+xFilial("ACD")+"' AND "
cFiltro += "				ACD_CODIGO = ACE_CODIGO AND "
cFiltro += 				RetSQLName("ACD")+".D_E_L_E_T_ = ' ' "
cFiltro += "			INNER JOIN "+RetSQLName("BOM")+" ON "
cFiltro += "				BOM_FILIAL = '"+xFilial("BOM")+"' AND "
cFiltro += "				BOM_VIDA = BA1_MATVID AND "
cFiltro += "				BOM_STATUS = '1'  AND "
cFiltro += 				RetSQLName("BOM")+".D_E_L_E_T_ = ' ' "
cFiltro += "			INNER JOIN "+RetSQLName("BOG")+" ON "
cFiltro += "			 	BOG_FILIAL = '"+xFilial("BOG")+"' AND "
cFiltro += "			 	BOG_CODPRO = BOM_CODPRO AND "
cFiltro += 				RetSQLName("BOG")+".D_E_L_E_T_ = ' '
cFiltro += "			INNER JOIN "+RetSQLName("BOA")+" ON "
cFiltro += "			 	BOA_FILIAL = '"+xFilial("BOA")+"' AND "
cFiltro += "			 	BOA_CODPRO = BOM_CODPRO AND "
cFiltro += 				RetSQLName("BOA")+".D_E_L_E_T_ = ' '
cFiltro += "			INNER JOIN "+RetSQLName("SUW")+" ON "
cFiltro += "			 	UW_FILIAL = '"+xFilial("SUW")+"' AND "
cFiltro += "			 	UW_CODCAMP = BOG_CODCAM AND "
cFiltro += 				RetSQLName("BOG")+".D_E_L_E_T_ = ' '
cFiltro += "		WHERE "
cFiltro += "			AG5_PRESE = '2'   AND "
cFiltro += "			AG5_ENTID = 'BA1' AND "
cFiltro += " 			BOG_CODPRO = '"+cProgDe+"'  AND  "
cFiltro +=  			RetSQLName("AG5")+".D_E_L_E_T_ = ' ' "
cFiltro += "	GROUP BY BOA_CODPRO,BOA_DESPRO, UW_CODEVE, UW_DESCEVE,  ACD_LOCAL,ACE_DATA"



cFiltro	:= ChangeQuery(cFiltro)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFiltro),"TRB2",.T.,.F.)

DbSelectArea("TRB2")



If Eof()
	TRB2->( dbCloseArea() )
	return(nlin)
endif


TRB2->( dbGotop() )
While !TRB2->(Eof())
	Aadd(adados, { TRB2->BOA_CODPRO,TRB2->BOA_DESPRO,TRB2->UW_CODEVE ,TRB2->UW_DESCEVE, TRB2->ACD_LOCAL, TRB2->ACE_DATA , TRB2->PALESTRAS , TRB2->PARTICIP })
	
	If n<=17
		oGraphic:Add(nSerie, TRB2->PALESTRAS, TRB2->ACD_LOCAL, aColors[n] )
		n++
	Endif
	
	TRB2->(DbSkip())
	
EndDo
TRB2->( dbCloseArea() )
aHdadoR:={}
Aadd(aHdadoR, { STR0007, STR0008,STR0040,STR0041,STR0042,STR0043,STR0044,STR0045 })//"Programa","Desc Program","Cod. Evento","Descr. Evento" ,"Local","Data", "Palestras", "Num Partic."

lSucesso := oGraphic:saveToImage("Imprime2.JPEG","\","JPEG")
If lSucesso
	_cArqDest := cPath + "IMPRIME2.JPEG"
	_cArqOrig := "\IMPRIME2.JPEG"
	
	copy file &_cArqOrig to &_cArqDest
	delete file &_cArqOrig
EndIf

If !lSucesso
	MsgInfo(STR0033) //"Nao Foi Possivel a Cria็ใo do Arquivo de Imagem do Grafico"
	Return .f.
Endif

cFile := cPath + "Imprime2.JPEG"


nlin:=PRO02Graf01(adados,aHdadoR,nlin,nHeiPag,.t.,oGraphic)

Return(nlin)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSRPRO02 บAutor  ณMicrosiga           บ Data ณ  12/13/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio Nบ de Consultas Promo็ใo da Sa๚de por Perํodo    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/




Static Function PRO02Rel03(nlin,nHeiPag)

local cFiltro:=""
local adados:={}
Local n:=1


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSelects ...             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cFiltro := " Select BOA.BOA_CODPRO,BOA.BOA_DESPRO,BD1.BD1_CODLOC,BD1.BD1_DESLOC,COUNT(BD6.BD6_CODPRO) QTDPROC "
cFiltro += "  FROM "+RetSqlName("BOA")+ " BOA "
cFiltro += " INNER JOIN "+RetSqlName("BOM")+" BOM ON BOA.BOA_CODPRO = BOM.BOM_CODPRO "
cFiltro += " AND BOM.BOM_FILIAL = '" + xFilial("BOM") + "'  AND BOM.D_E_L_E_T_ = ' ' "
cFiltro += " INNER JOIN "+RetSqlName("BD6")+" BD6 ON BOM.BOM_VIDA = BD6.BD6_MATVID "
cFiltro += " AND BOA.BOA_CONPAD =BD6.BD6_CODPRO AND BD6.BD6_FILIAL = '" + xFilial("BD6") + "'  AND BD6.D_E_L_E_T_ = ' ' "
cFiltro += " INNER JOIN  "+RetSqlName("BD1")+" BD1 ON BD6.BD6_CODLOC = BD1.BD1_CODLOC "
cFiltro += "AND BD1.BD1_FILIAL = '" + xFilial("BD1") + "' AND BD1.D_E_L_E_T_ = ' '"
cFiltro += 	" WHERE BOA_CODPRO = '"+cProgDe+"'	  AND BOA.D_E_L_E_T_ = ' '"
//cFiltro += 	" AND BOA_CODPRO <= '"+cProgTodo+"'	"


cFiltro += 	" GROUP BY BOA.BOA_CODPRO,BOA.BOA_DESPRO,BD1.BD1_CODLOC,BD1.BD1_DESLOC "

cFiltro	:= ChangeQuery(cFiltro)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFiltro),"TRB3",.T.,.F.)

DbSelectArea("TRB3")



If Eof()
	TRB3->( dbCloseArea() )
	return(nlin)
endif

oGraphic := TMSGraphic():New( 01,01,,,,RGB(239,239,239),375,200)
nSerie := oGraphic:CreateSerie( nTipo    )


TRB3->( dbGotop() )
While !TRB3->(Eof())
	
	Aadd(adados, { TRB3->BOA_CODPRO,TRB3->BOA_DESPRO ,TRB3->BD1_CODLOC,TRB3->BD1_DESLOC ,TRB3-> QTDPROC, "Percent","" })
	
	If n<=17
		oGraphic:Add(nSerie, TRB2->QTDPROC, TRB2->BOA_DESPRO, aColors[n] )
		n++
	Endif
	
	TRB3->(DbSkip())
	
EndDo
TRB3->( dbCloseArea() )
aHdadoR:={}

Aadd(aHdadoR, { STR0007, STR0008,STR0009 ,STR0010 ,STR0038, STR0039, "" }) //"Programa", "Desc Program","Setor" ," Desc Setor" ,"Numero consulta", "Percentual"

lSucesso := oGraphic:saveToImage("Imprime3.JPEG","\","JPEG")
If lSucesso
	_cArqDest := cPath + "IMPRIME3.JPEG"
	_cArqOrig := "\IMPRIME3.JPEG"
	
	copy file &_cArqOrig to &_cArqDest
	delete file &_cArqOrig
EndIf

If !lSucesso
	MsgInfo(STR0033) //"Nao Foi Possivel a Cria็ใo do Arquivo de Imagem do Grafico"
	Return .f.
Endif

cFile := cPath + "Imprime3.JPEG"




nlin:=PRO02Graf01(adados,aHdadoR,nlin,nHeiPag,.t.,oGraphic)

Return(nlin)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSRPRO02 บAutor  ณMicrosiga           บ Data ณ  12/13/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/



Static Function PRO02Rel04(nlin,nHeiPag)

local cFiltro:=""
local adados:={}
Local n:=1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSelects ...             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//cFiltro += "			AND  GM8.GM8_PROMO  = '1'   "

cFiltro := " SELECT     BOA.BOA_CODPRO, BOA.BOA_DESPRO, GM8.GM8_PROGRA,  BD1.BD1_CODLOC,BD1.BD1_DESLOC, GBJ.GBJ_RDAPLS, "
cFiltro += "            BD1.BD1_CODINT,GM8.GM8_STATUS "
cFiltro += "  FROM      "+RetSqlName("GM8")+" GM8  "
cFiltro += "			INNER JOIN	 "+RetSqlName("BOA")+" BOA ON GM8.GM8_PROGRA = BOA.BOA_CODPRO AND GM8.GM8_CODPRO = BOA.BOA_CONPAD AND BOA.BOA_FILIAL = '" + xFilial("BOA") + "' AND BOA.D_E_L_E_T_ = ' '  "
cFiltro += " 			INNER JOIN 	 "+RetSqlName("BOM")+" BOM ON BOA.BOA_CODPRO = BOM.BOM_CODPRO  AND BOM.BOM_FILIAL = '" + xFilial("BOM") + "' AND BOM.D_E_L_E_T_ = ' '  "
cFiltro += "			AND  BOM.BOM_STATUS  = '3'   "
cFiltro += " 			INNER JOIN   "+RetSqlName("GBJ")+" GBJ ON GM8.GM8_CODCRM = GBJ.GBJ_CRM  AND GBJ.GBJ_FILIAL = '" + xFilial("GBJ") + "' AND GBJ.D_E_L_E_T_ = ' ' "
cFiltro += " 			INNER JOIN   "+RetSqlName("BD1")+" BD1 ON GBJ.GBJ_RDAESP = BD1.BD1_CODLOC AND BD1.BD1_FILIAL = '" + xFilial("BD1") + "' AND BD1.D_E_L_E_T_ = ' '  "
cFiltro += "			WHERE GM8_DATAGE < '"+DTOS(cDataF)+"' AND GM8.GM8_FILIAL = '" + xFilial("GM8") + "' AND  GM8.D_E_L_E_T_ = ' ' "
cFiltro += "			AND  BOA.BOA_CODPRO = '"+cProgDe+"'	 "
//cFiltro += " 			AND BOA.BOA_CODPRO <= '"+cProgTodo+"'	"

cFiltro	:= ChangeQuery(cFiltro)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFiltro),"TRB4",.T.,.F.)

DbSelectArea("TRB4")

If Eof()
	TRB4->( dbCloseArea() )
	return(nlin)
endif


oGraphic := TMSGraphic():New( 01,01,,,,RGB(239,239,239),375,200)
nSerie := oGraphic:CreateSerie( nTipo    )

TRB4->( dbGotop() )
While !TRB4->(Eof())
	
	Aadd(adados, { TRB4->BOA_CODPRO,TRB4->BOA_DESPRO ,TRB4->BD1_CODLOC, TRB4->GM8_STATUS , TRB4->BD1_CODINT,"","" })
	
	If n<=17
		oGraphic:Add(nSerie, TRB4->BOA_CODPRO, TRB4->BOA_DESPRO, aColors[n] )
		n++
	Endif
	
	TRB4->(DbSkip())
EndDo

TRB4->( dbCloseArea() )
aHdadoR:={}

Aadd(aHdadoR, { STR0007, STR0008,STR0009 ,STR0010 ,STR0034, STR0035, STR0036,STR0037 }) //"Programa", "Desc Program","Setor" ," Desc Setor" ,"Especialidade", "N Consulta", "Faltas","%Perct"


lSucesso := oGraphic:saveToImage("Imprime4.JPEG","\","JPEG")
If lSucesso
	_cArqDest := cPath + "IMPRIME4.JPEG"
	_cArqOrig := "\IMPRIME4.JPEG"
	
	copy file &_cArqOrig to &_cArqDest
	delete file &_cArqOrig
EndIf

If !lSucesso
	MsgInfo(STR0033) //"Nao Foi Possivel a Cria็ใo do Arquivo de Imagem do Grafico"
	Return .f.
Endif

cFile := cPath + "Imprime4.JPEG"




nlin:=PRO02Graf01(adados,aHdadoR,nlin,nHeiPag,.t.,oGraphic)

Return(nlin)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSRPRO02 บAutor  ณMicrosiga           บ Data ณ  12/13/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ4	Relat๓rio Beneficiแrios Desligados dos Programas de       บฑฑ
ฑฑบ          ณPromo็ใo da Sa๚de por Perํodo                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/




Static Function PRO02Rel05(nlin,nHeiPag)

local cFiltro:=""
local adados:={}
Local n:=1


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSelects ...             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cFiltro := " SELECT BOA.BOA_CODPRO,BOA.BOA_DESPRO,BD1.BD1_CODLOC,BD1.BD1_DESLOC,BOM_MOTALT,count(BOM.BOM_VIDA) QTDVIDA "

cFiltro += "  FROM "+RetSqlName("BOA")+ " BOA "
cFiltro += " INNER JOIN "+RetSqlName("BOM")+" BOM ON BOA.BOA_CODPRO = BOM.BOM_CODPRO AND BOM.BOM_FILIAL = '" + xFilial("BOM") + "' AND  BOM.D_E_L_E_T_ = ' '  "
cFiltro += "  INNER JOIN  "+RetSqlName("BD1")+" BD1 ON BOM.BOM_CODLOC = BD1.BD1_CODLOC  AND BD1.BD1_FILIAL = '" + xFilial("BD1") + "' AND BD1.D_E_L_E_T_ = ' '"
cFiltro += 	" WHERE BOA_CODPRO = '"+cProgDe+"'	 AND BOA.BOA_FILIAL = '" + xFilial("BOA") + "' AND  BOA.D_E_L_E_T_ = ' ' ""
//	cFiltro += 	" AND BOA_CODPRO <= '"+cProgTodo+"'	"
cFiltro += 	" GROUP BY BOA.BOA_CODPRO,BOA.BOA_DESPRO,BOA.BOA_META,BD1.BD1_CODLOC,BD1.BD1_DESLOC,BOM_MOTALT "
cFiltro	:= ChangeQuery(cFiltro)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFiltro),"TRB5",.T.,.F.)


DbSelectArea("TRB5")


If Eof()
	TRB5->( dbCloseArea() )
	return(nlin)
endif


oGraphic := TMSGraphic():New( 01,01,,,,RGB(239,239,239),375,200)
nSerie := oGraphic:CreateSerie( nTipo    )

TRB5->( dbGotop() )
While !TRB5->(Eof())
	
	Aadd(adados, { TRB5->BOA_CODPRO,TRB5->BOA_DESPRO ,TRB5->BD1_CODLOC,TRB5->BD1_DESLOC,TRB5->BOM_MOTALT, TRB5->QTDVIDA,""})
	
	If n<=17
		oGraphic:Add(nSerie, TRB5->QTDVIDA, TRB5->BOA_DESPRO, aColors[n] )
		n++
	Endif
	
	
	TRB5->(DbSkip())
	
EndDo
TRB5->( dbCloseArea() )
aHdadoR:={}

Aadd(aHdadoR, { STR0007, STR0008,STR0009 ,STR0010 ,STR0015, STR0016, "","" }) //"Programa"###"Desc Program"###"Setor"###" Desc Setor"###"Motivo Desligamento"###"Num Desligamentos"

lSucesso := oGraphic:saveToImage("Imprime5.JPEG","\","JPEG")
If lSucesso
	_cArqDest := cPath + "IMPRIME5.JPEG"
	_cArqOrig := "\IMPRIME5.JPEG"
	
	copy file &_cArqOrig to &_cArqDest
	delete file &_cArqOrig
EndIf

If !lSucesso
	MsgInfo(STR0033) //"Nao Foi Possivel a Cria็ใo do Arquivo de Imagem do Grafico"
	Return .f.
Endif

cFile := cPath + "Imprime5.JPEG"




nlin:=PRO02Graf01(adados,aHdadoR,nlin,nHeiPag,.t.,oGraphic)

Return(nlin)



Static Function PRO02Rel06(nlin,nHeiPag)

local cFiltro:=""
local adados:={}
Local n:=1


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSelects ...             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cFiltro := " SELECT BOA.BOA_CODPRO,BOA.BOA_DESPRO,BD1.BD1_CODLOC,BD1.BD1_DESLOC,count(BOM.BOM_VIDA) QTDVIDA "

cFiltro += "  FROM "+RetSqlName("BOA")+ " BOA "
cFiltro += "  INNER JOIN 	"+RetSqlName("BOM")+" BOM ON BOA.BOA_CODPRO = BOM.BOM_CODPRO "
cFiltro += " 		AND BOM.BOM_FILIAL = '" + xFilial("BOM") + "' AND  BOM.D_E_L_E_T_ = ' '  "

cFiltro += "  INNER JOIN 	"+RetSqlName("BOV")+" BOV ON BOA.BOA_CODPRO = BOV.BOV_CODPRO "
cFiltro += " 		AND BOV.BOV_FILIAL = '" + xFilial("BOV") + "' AND  BOV.D_E_L_E_T_ = ' '  "

cFiltro += "  INNER JOIN 	"+RetSqlName("GFK")+" GFK ON GFK.GFK_CODPER = BOV.BOV_CODPER "
cFiltro += " 		AND GFK.GFK_FILIAL = '" + xFilial("GFK") + "' AND  GFK.D_E_L_E_T_ = ' '  "

cFiltro += "  INNER JOIN  	"+RetSqlName("BD1")+" BD1 ON BOM.BOM_CODLOC = BD1.BD1_CODLOC   "
cFiltro += "		AND BD1.BD1_FILIAL = '" + xFilial("BD1") + "' AND BD1.D_E_L_E_T_ = ' '"
cFiltro += 	" WHERE BOA_CODPRO = '"+cProgDe+"'	 AND BOA.BOA_FILIAL = '" + xFilial("BOA") + "' AND  BOA.D_E_L_E_T_ = ' ' "

/*
cFiltro += " INNER JOIN [RetSqlName('GFU')] GFU ON GFU_FILIAL = '[xFilial('GFU')]' AND GFU_REGGER = GBH_CODPAC AND GFU.D_E_L_E_T_ <> '*' "
cFiltro += " JOIN [RetSqlName('GFK')] GFK ON GFK_FILIAL = '[xFilial('GFK')]' AND GFK_CDANAM = GFU_CDANAM AND GFK.D_E_L_E_T_ <> '*' "
cFiltro += " JOIN [RetSqlName('GCY')] GCY ON GCY_FILIAL = '[xFilial('GCY')]' AND GCY_REGATE = GFU_REGATE AND GCY.D_E_L_E_T_ <> '*' "
*/
cFiltro += 	" GROUP BY BOA.BOA_CODPRO,BOA.BOA_DESPRO,BOA.BOA_META,BD1.BD1_CODLOC,BD1.BD1_DESLOC "
cFiltro	:= ChangeQuery(cFiltro)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFiltro),"TRB6",.T.,.F.)



DbSelectArea("TRB6")


If Eof()
	TRB6->( dbCloseArea() )
	return(nlin)
endif

oGraphic := TMSGraphic():New( 01,01,,,,RGB(239,239,239),375,200)
nSerie := oGraphic:CreateSerie( nTipo    )
TRB6->( dbGotop() )
While !TRB6->(Eof())
	
	Aadd(adados, { TRB6->BOA_CODPRO,TRB6->BOA_DESPRO ,TRB6->BD1_CODLOC,TRB6->BD1_DESLOC, TRB6->QTDVIDA,"",""})
	
	If n<=17
		oGraphic:Add(nSerie, TRB6->QTDVIDA, TRB6->BOA_DESPRO, aColors[n] )
		n++
	Endif
	
	TRB6->(DbSkip())
	
EndDo
TRB6->( dbCloseArea() )
aHdadoR:={}
Aadd(aHdadoR, { STR0007,STR0009 ,STR0015, STR0016, "","","" }) //"Programa"###"Setor"###"Motivo Desligamento"###"Num Desligamentos"

lSucesso := oGraphic:saveToImage(STR0017,"\","JPEG") //"Imprime6.JPEG"
If lSucesso
	_cArqDest := cPath + "IMPRIME6.JPEG"
	_cArqOrig := "\IMPRIME6.JPEG"
	
	copy file &_cArqOrig to &_cArqDest
	delete file &_cArqOrig
EndIf

If !lSucesso
	MsgInfo(STR0018) //"Nao Foi Possivel a Cria็ใo do Arquivo de Imagem do Grafico"
	Return .f.
Endif

cFile := cPath + "Imprime6.JPEG"




nlin:=PRO02Graf01(adados,aHdadoR,nlin,nHeiPag,.t.,oGraphic)

Return(nlin)





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSRO02CBX   บAutor  ณMicrosiga           บ Data ณ  06/19/12 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que Monta a Janela de Pergunta para exibicao do F3  บฑฑ
ฑฑบ          ณ Parametro MV_Par04                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Function PLSRO02CBX()
Local aArea   := getArea()
Local aHDados := {}
Local aCDados := {}
Local nCont   := 0
Local nOpca   := 0
Local nPos    := 0
Local cRet    := ""

Local cTitulo := STR0019 //"Selecione os Status para o filtro"

Aadd(aHDados, {"", "cMark", "@BMP" , 5, 0, ".F.", "", "C", "", "V" ,"" , "","","V"})
Aadd(aHDados, {STR0032, "cStatus", "@!" , 1, 0, ".F.", "", "C", "", "V" ,"" , "","","V"}) //"Status"
Aadd(aHDados, {STR0020, "cDesc", "@!" , 40, 0, ".F.", "", "C", "", "V" ,"" , "","","V"})  //"Descri็ใo"
aAdd(aCDados,{"LBTIK","01",STR0021,.F.}) //"A็๕es Consolidadas (Nบ Participantes) da Promo็ใo da Sa๚de por Perํodo"
aAdd(aCDados,{"LBTIK","02",STR0022,.F.}) //"Palestras Promo็ใo da Sa๚de por Perํodo"
aAdd(aCDados,{"LBTIK","03",STR0023,.F.}) //"Nบ de Absenteismo Promo็ใo da Sa๚de por Perํodo"
aAdd(aCDados,{"LBTIK","04",STR0024,.F.}) //"Beneficiแrios Desligados dos Programas de Promo็ใo da Sa๚de por Perํodo"
aAdd(aCDados,{"LBTIK","05",STR0025,.F.}) //"Programa MelhorAR por Periodo"
aAdd(aCDados,{"LBTIK","06",STR0026,.F.}) //"Programa Nutri็ใo e Sa๚de por Periodo"
aAdd(aCDados,{"LBTIK","07",STR0027,.F.}) //"Programa Vida Nova Gestante por Periodo"
aAdd(aCDados,{"LBTIK","08",STR0028,.F.}) //"Programa Vida Nova Beb๊ por Periodo"
aAdd(aCDados,{"LBTIK","09",STR0029,.F.}) //"Programa RespirAR por Periodo"
aAdd(aCDados,{"LBTIK","10",STR0030,.F.}) //"Programa Bate Cora็ใo por Periodo"
aAdd(aCDados,{"LBTIK","11",STR0031,.F.}) //"Programa Planejamento Familiar por Periodo"

DEFINE MSDIALOG oDlgStatus TITLE cTitulo From 000, 000 To 180, 350 Of oMainWnd Pixel

oGdStatus := MsNewGetDados():New(000, 000, 200, 200,0,,,,,,,,,, oDlgStatus, aHDados, aCDados)
oGdStatus:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGdStatus:oBrowse:blDblClick:= {|| PLSRO02STA(oGdStatus) } //Marca os Relatorios

ACTIVATE MSDIALOG oDlgStatus CENTERED ON INIT EnchoiceBar(oDlgStatus, {||nOpca := 1, oDlgStatus:End()}, {|| nOpca := 0, oDlgStatus:End()})


If nOpca == 1
	cRet := ""
	For nCont := 1 to Len(oGdStatus:aCols)
		If oGdStatus:aCols[nCont, 1] == "LBTIK"
			cRet += IIF(Empty(cRet),"","/")+AllTrim(oGdStatus:aCols[nCont, 2])
		EndIf
	Next
EndIf

__RtStusRo02 := cRet
RestArea(aArea)
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR22RCB บAutor  ณMicrosiga           บ Data ณ  06/19/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorno dos Campos selecionados na Consulta F3 do Parametro บฑฑ
ฑฑบ          ณMV_Par04                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP     	                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLSRO02RCB()
&(Readvar()) := __RtStusRo02
Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  PLSR22STA  บAutor  ณMicrosiga           บ Data ณ  06/19/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca e Desmarca  os Campos da Consulta F3                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PLSRO02STA(oObj, nPos)

Default nPos := 1

If oObj:aCols[oObj:nAt, nPos] == "LBTIK"
	oObj:aCols[oObj:nAt, nPos] := "LBNO"
Else
	oObj:aCols[oObj:nAt, nPos] := "LBTIK"
EndIf

Return(nil)


