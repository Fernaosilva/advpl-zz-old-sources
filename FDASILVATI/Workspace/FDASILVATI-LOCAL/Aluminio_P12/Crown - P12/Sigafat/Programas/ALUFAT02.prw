#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ ALUFAT02 ณ Autor ณ Adriano Marion        ณ Data ณ 04/04/2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Rotina de geracao de NCC de Rebate                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ                                                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ SIGAFAT                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Faturamento                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Atualizacoes sofridas desde a Construcao Inicial.                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Programador  ณ Data   ณ Motivo da Alteracao                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Luiz Cesar   ณ04/10/07ณ Corrigida gravacao de NCC Outros                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Luis Alberto ณ22/10/07ณ Correcao no calculo do valor da NCC             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Luis Alberto ณ05/12/07ณ Titulo prefixo ACC deve ser gerado em real e    ณฑฑ
ฑฑณ              ณ        ณ nao em dolar. Chamado 65060.                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Marion       ณ27/10/08ณ Titulo Outros deve ser gerado em real.          ณฑฑ
ฑฑณ              ณ        ณ Chamado 109877                                  ณฑฑ
ฑฑณ Cristiane    ณ03/02/09ณ Alterei o nome da pergunta para 10 dํgitos, con-ณฑฑ
ฑฑณ              ณ        ณ forme o protheus 10                             ณฑฑ 
ฑฑณ J.Francisco  ณ14/06/10ณ Gerar titulo NCC Rebate 3 e 4 e geracao de      ณฑฑ
ฑฑณ              ณ        ณ NDC quando Rebate for negativo                  ณฑฑ
ฑฑณ              ณ        ณ efetuado alteracao no historio E1_HIST          ณฑฑ
ฑฑณ              ณ        ณ para melhor entendimento e posterior            ณฑฑ
ฑฑณ              ณ        ณ contabilizacao                                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

USER FUNCTION ALUFAT02()

Private cPerg := "REBF000002"                 
Private oGeraNCC
Private cString	:= "PB1"
Private _nValor   := 0

dbSelectArea("PB1")
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de processamento.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

CriaPerg()
Pergunte(cPerg,.f.)

@ 200,1 TO 390,390 DIALOG oGeraNCC TITLE OemToAnsi("Gerao de NCC via Rebate")
@ 02,10 TO 080,180
@ 10,018 Say " Este programa ira gerar NCCs no financeiro baseada nos Rebates"
@ 18,018 Say " e nos parametros definidos  pelo usuario.                     "

@ 80,098 BMPBUTTON TYPE 01 ACTION OkGeraNCC()
@ 80,128 BMPBUTTON TYPE 02 ACTION Close(oGeraNCC)
@ 80,158 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.T.)

Activate Dialog oGeraNCC Centered

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ OKGERANCCบ Autor ณ Adriano Marion     บ Data ณ  11/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao chamada pelo botao OK na tela inicial de processamenบฑฑ
ฑฑบ          ณ to. Executa a geracao de NCCs.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OkGeraNCC

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa a regua de processamento                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Processa({|| RunCont() },"Processando...")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ RUNCONT  บ Autor ณ Adriano Marion     บ Data ณ  11/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunCont()

Local _cNumNCC   := ""
Local _nAno      := Year(dDatabase)
Local _cDtVenc   := "31/12/" + Substr(Str(_nAno,4),3,2)

*--------------------------------------*
* Incluido por J.Francisco em 14/06/10 *
*--------------------------------------*
Local cCpo, oDlg, oMark
Local _cQuery, aCpoBrow, aArqBrw
Local cMarca	:= GetMark()
Local nOpc		:= 0
Local lInverte	:= .f.
lMsErroAuto := .t.
// Executa a sele็ใo dos registros
_cQuery	:= "SELECT ' ' OK, PB1_NUM NUM, PB1_CODCLI CODCLI, PB1_LOJACL LOJACL, PB1_ANOMES ANOMES, PB1_TOTRE1 VALOR, PB1_NCCR1 TITULO"
_cQuery	+= " FROM "+RetSqlName("PB1")
_cQuery	+= " WHERE PB1_ANOMES = '" + MV_PAR01 + MV_PAR02 + "'"
_cQuery	+= " AND   PB1_FILIAL = '" + XFILIAL("PB1") + "'" 
_cQuery	+= " AND   PB1_STATUS <> 'F'"
_cQuery	+= " AND   PB1_NCCR1  = ' ' "
_cQuery	+= " AND   PB1_NCCR2  = ' ' "
_cQuery	+= " AND   PB1_NCCR3  = ' ' "
_cQuery	+= " AND   PB1_NCCR4  = ' ' "
_cQuery	+= " AND   PB1_NCCAC  = ' ' "
_cQuery	+= " AND   PB1_NCCOU  = ' ' "
_cQuery	+= " AND   D_E_L_E_T_ <> '*'"
_cQuery := ChangeQuery(_cQuery)
//memowrit(CurDir()+"Query\alufat02"+cEmpant+".sql",_cQuery)//monta query de sql
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRBPB1", .T., .T.)

// array contendo a formata็ใo dos campos que serใo vistos na markbrowse
aCpoBrw := {{ "TRB_OK"     ,, " "         , "@!"					},;
{ "TRB_NUM"     ,, "Numero"    , "@!"               	},;
{ "TRB_ANOMES"  ,, "Ano/Mes"   , "9999/99" 			    },;
{ "TRB_VALOR"   ,, "Valor"     , "@E 999,999,999.99"    },;
{ "TRB_CLIENT" ,, "Cliente"   , "@!"                   },;
{ "TRB_LOJA"    ,, "Loja"      , "@!"                   },;
{ "TRB_TITULO"  ,, "Titulo"    , "@!"                   }}

// array contendo os campos que serใo vistos na markbrowse
aArqBrw := {{ "TRB_OK"      ,"C", 02, 00},;
{ "TRB_NUM"     ,"C", 06, 00},;
{ "TRB_ANOMES"  ,"N", 06, 00},;
{ "TRB_VALOR"   ,"N", 17, 02},;
{ "TRB_CLIENT" ,"C", 06, 00},;
{ "TRB_LOJA"    ,"C", 02, 00},;
{ "TRB_TITULO"  ,"C", 12, 00}}
*--------------------------------------*
* Alterado por J.Francisco em 14/06/10 Alterado tamanho campo titulo de 9 para 12 acima
*--------------------------------------*

cArqBrw := CriaTrab(aArqBrw,.t.)
dbUseArea(.T., ,cArqBrw, 'TRB', .T., .F.)

// Grava os campos selecionados no arquivo de trabalho
dbSelectArea("TRBPB1")
dbGoTop()
While ! Eof()
	RecLock("TRB",.T.)
	TRB->TRB_OK			:= "  "
	TRB->TRB_NUM		:= TRBPB1->NUM
	TRB->TRB_ANOMES   	:= TRBPB1->ANOMES
	TRB->TRB_VALOR   	:= TRBPB1->VALOR
	TRB->TRB_CLIENT   	:= TRBPB1->CODCLI
	TRB->TRB_LOJA   	:= TRBPB1->LOJACL
	TRB->TRB_TITULO   	:= TRBPB1->TITULO
	MsUnlock()
	dbSelectArea("TRBPB1")
	dbSkip()
Enddo

// Fecha a query
dbCloseArea()
dbSelectArea("TRB")
dbgotop()

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := "Selecione Clientes a ser gerado NCC"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 728
oDlg:nHeight := 312
oDlg:lShowHint := .F.
oDlg:lCentered := .F.

oMark := MsSelect():New("TRB","TRB_OK",,aCpoBrw,@lInverte,cMarca,{0,0,0,0},,,oDlg)
oMark:oBrowse:Refresh()
oMark:oBrowse:nLeft := 5
oMark:oBrowse:nTop := 7
oMark:oBrowse:nWidth := 710
oMark:oBrowse:nHeight := 225
oMark:bAval               := { || Cr02Marca(cMarca) }
oMark:oBrowse:lhasMark    := .T.
oMark:oBrowse:lCanAllmark := .F.

oSbtnOk := SBUTTON():Create(oDlg)
oSbtnOk:cName := "oSbtnOk"
oSbtnOk:nLeft := 662
oSbtnOk:nTop := 245
oSbtnOk:nWidth := 52
oSbtnOk:nHeight := 22
oSbtnOk:lShowHint := .F.
oSbtnOk:lReadOnly := .F.
oSbtnOk:Align := 0
oSbtnOk:lVisibleControl := .T.
oSbtnOk:nType := 1
oSbtnOk:bAction := {|| nOpc := 1, oDlg:End() }

oSBtnSair := SBUTTON():Create(oDlg)
oSBtnSair:cName := "oSBtnSair"
oSBtnSair:nLeft := 604
oSBtnSair:nTop := 245
oSBtnSair:nWidth := 52
oSBtnSair:nHeight := 22
oSBtnSair:lShowHint := .F.
oSBtnSair:lReadOnly := .F.
oSBtnSair:Align := 0
oSBtnSair:lVisibleControl := .T.
oSBtnSair:nType := 2
oSBtnSair:bAction := {|| oDlg:end() }

oDlg:lCentered := .t.
oDlg:bInit	:= {|| oMark:oBrowse:Refresh() }
oDlg:Activate()

dbSelectArea("TRB")
dbGoTop()

ProcRegua(RecCount()) // Numero de registros a processar

Begin Transaction

While !EOF()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Incrementa a regua                                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	IncProc()
	
	IF Empty(TRB->TRB_OK)
		dbSkip()
		Loop
	EndIf
	
	
	dbSelectArea("PB1")
	DbSetOrder(1)
	If DbSeek(xFilial("PB1") + TRB->TRB_NUM + TRB->TRB_CLIENT + TRB->TRB_LOJA + STRZERO(TRB->TRB_ANOMES,6) )
		
		If PB1->PB1_STATUS == "F"
			
			Alert("Processo ja foi encerrado.")
			
		Else
			
			Begin Transaction
			
			//Gera NCC Rebate 1
			If PB1->PB1_TOTRE1 > 0
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				*----------------------------------------------------
				* Alberto - 22/10/07 - Correcao no calculo do valor da NCC
				*----------------------------------------------------
				aTitulo := {{"E1_PREFIXO"	    ,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                ,Nil},;
				{"E1_TIPO"		    ,"NCC"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"	    ,(((PB1->PB1_TOTRE1*PB1->PB1_PTAX) + ((PB1->PB1_VLIPI + PB1->PB1_VLPCOF)*PB1->PB1_PTAXFA))/PB1->PB1_PTAX),Nil},;
				{"E1_MOEDA"	    ,2                   ,Nil},;
				{"E1_TXMOEDA"	,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	    ,Alltrim(PB1->PB1_DESRE1) +" "+ STRZERO(PB1->PB1_TAMRE1,2)+"Oz."    ,Nil}}
				//			     {"E1_VALOR"	    ,(PB1->PB1_TOTRE1 + PB1->PB1_VLIPI + PB1->PB1_VLPCOF),Nil},;
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCR1 := "REB" + _cNumNCC
					MsUnlock()
				Endif
				*--------------------------------------*
				* Incluido por J.Francisco em 14/06/10 *
				*--------------------------------------*
			ElseIf PB1->PB1_TOTRE1 < 0 // titulo a receber NDC
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	    ,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                ,Nil},;
				{"E1_TIPO"		    ,"PR"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"	    ,(( ( (PB1->PB1_TOTRE1*-1) * PB1->PB1_PTAX) + ((PB1->PB1_VLIPI + PB1->PB1_VLPCOF)*PB1->PB1_PTAXFA))/PB1->PB1_PTAX),Nil},;
				{"E1_MOEDA"	    ,2                   ,Nil},;
				{"E1_TXMOEDA"	,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	    ,Alltrim(PB1->PB1_DESRE1) +" "+ STRZERO(PB1->PB1_TAMRE1,2)+"Oz."    ,Nil}}
				//			     {"E1_VALOR"	    ,(PB1->PB1_TOTRE1 + PB1->PB1_VLIPI + PB1->PB1_VLPCOF),Nil},;
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCR1 := "REB" + _cNumNCC
					MsUnlock()
				Endif
				*--------------------------------------*
			Endif
			
			//Gera NCC Rebate 2
			If PB1->PB1_TOTRE2 > 0
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                ,Nil},;
				{"E1_TIPO"		    ,"NCC"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,PB1->PB1_TOTRE2   	 ,Nil},;
				{"E1_MOEDA"	        ,2                   ,Nil},;
				{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	        ,Alltrim(PB1->PB1_DESRE2) +" "+ STRZERO(PB1->PB1_TAMRE2,2)+"Oz."    ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCR2 := "REB" + _cNumNCC
					MsUnlock()
				Endif
				*--------------------------------------*
				* Incluido por J.Francisco em 14/06/10 *
				*--------------------------------------*
			ElseIf PB1->PB1_TOTRE2 < 0 // titulo a receber NDC
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                ,Nil},;
				{"E1_TIPO"		    ,"PR"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,(PB1->PB1_TOTRE2 * -1),Nil},;
				{"E1_MOEDA"	        ,2                   ,Nil},;
				{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	        ,Alltrim(PB1->PB1_DESRE2) +" "+ STRZERO(PB1->PB1_TAMRE2,2)+"Oz."    ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCR2 := "REB" + _cNumNCC
					MsUnlock()
				Endif
				*--------------------------------------*
			Endif
			
			*--------------------------------------*
			* Incluido por J.Francisco em 14/06/10 *
			*--------------------------------------*
			
			//Gera NCC Rebate 3
			If PB1->PB1_TOTRE3 > 0
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                ,Nil},;
				{"E1_TIPO"		    ,"NCC"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,PB1->PB1_TOTRE3   	 ,Nil},;
				{"E1_MOEDA"	        ,2                   ,Nil},;
				{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	        ,Alltrim(PB1->PB1_DESRE3) +" "+ STRZERO(PB1->PB1_TAMRE3,2)+"Oz."    ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCR3 := "REB" + _cNumNCC
					MsUnlock()
				Endif
			ElseIf PB1->PB1_TOTRE3 < 0 // titulo a receber NDC
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                ,Nil},;
				{"E1_TIPO"		    ,"PR"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,(PB1->PB1_TOTRE3 * -1),Nil},;
				{"E1_MOEDA"	        ,2                   ,Nil},;
				{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	        ,Alltrim(PB1->PB1_DESRE3) +" "+ STRZERO(PB1->PB1_TAMRE3,2)+"Oz."    ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCR3 := "REB" + _cNumNCC
					MsUnlock()
				Endif
			Endif
			
			//Gera NCC Rebate 4
			If PB1->PB1_TOTRE4 > 0
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                ,Nil},;
				{"E1_TIPO"		    ,"NCC"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,PB1->PB1_TOTRE4   	 ,Nil},;
				{"E1_MOEDA"	        ,2                   ,Nil},;
				{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	        ,Alltrim(PB1->PB1_DESRE4) +" "+ STRZERO(PB1->PB1_TAMRE4,2)+"Oz."    ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCR4 := "REB" + _cNumNCC
					MsUnlock()
				Endif
			ElseIf PB1->PB1_TOTRE4 < 0 // titulo a receber NDC
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                ,Nil},;
				{"E1_TIPO"		    ,"PR"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,(PB1->PB1_TOTRE4 * -1),Nil},;
				{"E1_MOEDA"	        ,2                   ,Nil},;
				{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	        ,Alltrim(PB1->PB1_DESRE4) +" "+ STRZERO(PB1->PB1_TAMRE4,2)+"Oz."    ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCR4 := "REB" + _cNumNCC
					MsUnlock()
				Endif
			Endif
			
			*--------------------------------------*
			
			
			//Gera Acerto Cambial
			If PB1->PB1_CAMBIA > 0 //NCC
				_cNumNCC := GetMv("CE_ACCTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"ACC"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                 ,Nil},;
				{"E1_TIPO"		    ,"NCC"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,PB1->PB1_CAMBIA   	 ,Nil},;
				{"E1_MOEDA"	        ,1                   ,Nil},;
				{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	        ,"ACERTO CAMBIAL "   ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCAC  := "ACC" + _cNumNCC
					MsUnlock()
				Endif
			ElseIf PB1->PB1_CAMBIA < 0 //titulo a receber provisorio
				_cNumNCC := GetMv("CE_ACCTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"ACC"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                 ,Nil},;
				{"E1_TIPO"		    ,"PR"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,PB1->PB1_CAMBIA*-1  ,Nil},;
				{"E1_MOEDA"	        ,1                   ,Nil},;
				{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil},;
				{"E1_HIST"	        ,"ACERTO CAMBIAL "   ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCAC  := "ACC" + _cNumNCC
					MsUnlock()
				Endif
			Endif
			
			//Gera Outros Rebates
			If PB1->PB1_OUTROS > 0 //NCC
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				*----------------------------------------------------
				* Alberto - 22/10/07 - Usar ptax faturamento
				*----------------------------------------------------
				//--------------------------------
				// Marion 27/10/08 - Titulo em R$
				//--------------------------------
				aTitulo := {{"E1_PREFIXO"	,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                 ,Nil},;
				{"E1_TIPO"		    ,"NCC"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,PB1->PB1_OUTROS   	 ,Nil},;
				{"E1_MOEDA"	        ,1                   ,Nil},;
				{"E1_HIST"	        ,"ACERTO OUTROS  "   ,Nil}}
				//        	{"E1_MOEDA"	        ,2                   ,Nil},;
				//			{"E1_TXMOEDA"	    ,PB1->PB1_PTAXFA       ,Nil}}
				//			{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					
					*------------------------------------------------------------------------------------------------------*
					* Alterado em 04/10/07 por Luiz Cesar - Gravacao correta de NCC OUTROS
					*------------------------------------------------------------------------------------------------------*
					
					//            PB1->PB1_NCCAC  := "REB" + _cNumNCC
					PB1->PB1_NCCOU  := "REB" + _cNumNCC
					MsUnlock()
				Endif
			ElseIf PB1->PB1_OUTROS < 0 //titulo a receber provisorio
				//--------------------------------
				// Marion 27/10/08 - Titulo em R$
				//--------------------------------
				_cNumNCC := GetMv("CE_REBTIT")
				dbSelectArea("SX6")
				RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_cNumNCC)+1,6)
				MsUnlock()
				lMsErroAuto := .f.
				aTitulo := {{"E1_PREFIXO"	,"REB"               ,Nil},;
				{"E1_NUM"		    ,_cNumNCC			 ,Nil},;
				{"E1_PARCELA"	    ,"1"                 ,Nil},;
				{"E1_TIPO"		    ,"PR"    			 ,Nil},;
				{"E1_NATUREZ"	    ,"101"          	 ,Nil},;
				{"E1_CLIENTE"	    ,TRB->TRB_CLIENT  	 ,Nil},;
				{"E1_LOJA"		    ,TRB->TRB_LOJA    	 ,Nil},;
				{"E1_EMISSAO"	    ,dDataBase  		 ,Nil},;
				{"E1_VENCTO"	    ,Ctod(_cDtVenc)		 ,Nil},;
				{"E1_VALOR"		    ,PB1->PB1_OUTROS*-1  ,Nil},;
				{"E1_MOEDA"	        ,1                   ,Nil},;
				{"E1_HIST"	        ,"ACERTO OUTROS  "   ,Nil}}
				//        	{"E1_MOEDA"	        ,2                   ,Nil},;
				//			{"E1_TXMOEDA"	    ,PB1->PB1_PTAX       ,Nil}}
				MSExecAuto({|x,z,y| FINA040(x,z,y)},aTitulo,,3)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Endif
				If Reclock("PB1",.f.)
					PB1->PB1_NCCOU := "REB" + _cNumNCC
					MsUnlock()
				Endif
			Endif
			
			If Reclock("PB1",.f.)
				PB1->PB1_STATUS  := "F"
				MsUnlock()
			Endif
			
			End Transaction

		Endif
		
	Else
		
		Alert("Processo de Provisao/Rebate nao encontrado.")
		
	Endif
	dbSelectArea("TRB")
	dbSkip()
EndDo

End Transaction

If !lMsErroAuto
   Alert("NCCs geradas com sucesso.")
Endif

DBSELECTAREA("TRB")
dbCloseArea()

Close(oGeraNCC)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ CriaPerg บ Autor ณ J.Francisco        บ Data ณ  14/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria as perguntas                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaPerg()

Local aPerg := {}


If SX1->(MsSeek(cPerg+"01")) .And. AllTrim(SX1->X1_PERGUNT) $ "Numero Processo"
   While !SX1->(EOF()) .AND. cPerg==SX1->X1_GRUPO 
            RecLock("SX1",.F.)       
            Dbdelete()
            MsUnlock()
            DbSkip()
   EndDo         
Endif 
/*
AAdd( aPerg, {"Numero Processo", "mv_ch1", "C", 6, "G", ""    ,"MV_PAR01"} )
AAdd( aPerg, {"Cliente"        , "mv_ch2", "C", 6, "G", "SA1" ,"MV_PAR02"} )
AAdd( aPerg, {"Loja"           , "mv_ch3", "C", 2, "G", ""    ,"MV_PAR03"} )
*/
AAdd( aPerg, {"Ano (AAAA)"     , "mv_ch1", "C", 4, "G", ""    ,"MV_PAR01"} )
AAdd( aPerg, {"Mes (MM)"       , "mv_ch2", "C", 2, "G", ""    ,"MV_PAR02"} )

dbSelectArea("SX1")
For nI := 1 to Len( aPerg )
	cOrdem := StrZero(nI,2)
	If ! dbSeek( cPerg + cOrdem )
		RecLock("SX1",.T.)
		SX1->X1_GRUPO		:= cPerg
		SX1->X1_ORDEM		:= cOrdem
		SX1->X1_PERGUNT	    := aPerg[nI,1]
		SX1->X1_VARIAVL	    := aPerg[nI,2]
		SX1->X1_TIPO		:= aPerg[nI,3]
		SX1->X1_TAMANHO	    := aPerg[nI,4]
		SX1->X1_GSC			:= aPerg[nI,5]
		SX1->X1_F3			:= aPerg[nI,6]
		SX1->X1_VAR01   	:= aPerg[nI,7]
		MsUnlock()
	EndIf
Next nI

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบFuno    ณ Cr02Marcaบ Autor ณ J.Francisco        บ Data ณ  14/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca, desmarca os valores de rebates                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Cr02Marca(cMarca)

Local lMarca	:= IF( TRB->TRB_OK == cMarca, .f., .t.)

RecLock("TRB",.F.)
TRB->TRB_OK := if(lMarca, cMarca, "  ")
MsUnlock()

Return(.t.)
