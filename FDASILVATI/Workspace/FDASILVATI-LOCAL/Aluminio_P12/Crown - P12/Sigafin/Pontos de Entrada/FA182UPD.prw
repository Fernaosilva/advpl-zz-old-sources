#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA182UPD  º Autor ³ Luis Alberto       º Data ³  07/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada utilizado na rotina de apropriacao de     º±±
±±º          ³ operacoes financeiras(FINA182).                            º±±
±±º          ³ O programa mostra os valores calculados pelo sistema e     º±±
±±º          ³ permite a sua alteracao.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS                            			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto    ³07/05/07³ Gravar data do mv_par01 na apropriacao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto    ³29/05/07³ Calcular IR para emprestimo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto    ³25/09/07³ Calcular valor variacao cambial longo prazo     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto    ³24/10/07³ Nao gravar       apropriacoes se estiver zerado ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FA182UPD 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LOCAL   ocBanco
LOCAL   ocNum
LOCAL   ocTipo
LOCAL   odData
LOCAL   oEdit1
LOCAL   onIOF
LOCAL   onIR
Local   onJur
Local onTaxas
Local onValor
Local onVCCP
Local onVCJR
Local onVCLP
Local _nAcIR2 := 0
Local _nAcIR1 := 0

Private _cSeq      := SEI->EI_SEQ
PRIVATE dData    := LastDay(MV_PAR01)
PRIVATE _cBanco	 := EH_BANCO +"-"+EH_AGENCIA+"-"+EH_CONTA+"-"+EH_NBANCO
PRIVATE _cNum	 := EH_NUMERO
PRIVATE _cTipo	 := EH_TIPO
PRIVATE _dData	 := EH_DATA
PRIVATE _cRevisao:= EH_REVISAO
PRIVATE _nIOF	 := EH_VALIOF
PRIVATE _nIR	 := EH_VALIRF
PRIVATE _nJur	 := EH_VALJUR
PRIVATE _nTaxas	 := EH_VALOUTR
PRIVATE _nValor	 := EH_VALOR
PRIVATE _nVCCP	 := (EH_VALVCCP /(EH_A_VLCP +EH_A_VLLP))* EH_A_VLCP
PRIVATE _nVCJR	 := EH_VALVCJR
*--------------------------------------------------------------*
*  Alterado por Alberto - 25/09/2007                           *
*--------------------------------------------------------------*
PRIVATE _nVCLP	 := (EH_VALVCCP /(EH_A_VLCP +EH_A_VLLP))* EH_A_VLLP
*--------------------------------------------------------------*
PRIVATE lContabil  := If(MV_PAR04==1,.T.,.F.)
PRIVATE _dUltApr := SEH->EH_ULTAPR
//PRIVATE _nVCLP	 := EH_VALVCLP

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

//Calcula IR para emprestimo
*--------------------------------------------------------------*
*  Alterado por Alberto - 29/05/2007                          *
*--------------------------------------------------------------*

If SEH->EH_TAXAIRF > 0 .and. SEH->EH_APLEMP='EMP'
	_nIR := _nJur * (SEH->EH_TAXAIRF /100)
	// Acrescentar a variacao cambial do IR a variacao cambial dos juros
	dbSelectArea("SEI")
	dbSetOrder(1)
	dbSeek(XFILIAL("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO)
	While ( !Eof() .And. SEI->EI_FILIAL == XFILIAL("SEI") .And.;
		SEI->EI_APLEMP == SEH->EH_APLEMP .And.;
		SEI->EI_NUMERO == SEH->EH_NUMERO .And.;
		SEI->EI_REVISAO== SEH->EH_REVISAO )
		If ( SEI->EI_DATA <= _dUltApr .And. SEI->EI_STATUS!="C" .AND. SEI->EI_TIPODOC=='I1' )
			If ( SEI->EI_MOTBX=="APR" )
					_nAcIR2 += SEI->EI_VLMOED2
					_nAcIR1 += SEI->EI_VALOR
			Else
					_nAcIR2 -= SEI->EI_VLMOED2
					_nAcIR1 -= SEI->EI_VALOR
			EndIf
		EndIf
		dbSelectArea("SEI")
		dbSkip()
	EndDo

	_nVlMoeda  := RecMoeda(MV_PAR01,SEH->EH_MOEDA)

	_nVlIRVC := Round(((_nAcIR2 * _nVlMoeda)-_nAcIR1),TamSX3("EH_SALDO")[2])

	_nVCJR	+= _nVlIRVC
Endif
*--------------------------------------------------------------*

DEFINE MSDIALOG _oDlg TITLE "Apropriação de Operações Financeiras" FROM C(178),C(181) TO C(633),C(650) PIXEL

// Cria as Groups do Sistema
@ C(000),C(007) TO C(083),C(230) LABEL "Dados da Aplicação" PIXEL OF _oDlg
@ C(085),C(007) TO C(201),C(229) LABEL "Valores Apropriação" PIXEL OF _oDlg

// Cria Componentes Padroes do Sistema
@ C(010),C(015) Say "Número" Size C(020),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(010),C(048) MsGet ocNum Var _cNum Size C(050),C(009) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F. PICTURE PesqPict('SEH','EH_NUMERO')
@ C(010),C(134) Say "Revisão" Size C(021),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(010),C(160) MsGet oEdit1 Var _cRevisao Size C(025),C(009) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F. PICTURE PesqPict('SEH','EH_REVISAO')
@ C(025),C(015) Say "Tipo" Size C(012),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(025),C(047) MsGet ocTipo Var _cTipo Size C(050),C(009) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F. PICTURE PesqPict('SEH','EH_TIPO')
@ C(040),C(015) Say "Banco" Size C(017),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(040),C(047) MsGet ocBanco Var _cBanco Size C(175),C(009) COLOR CLR_BLACK PIXEL OF _oDlg  WHEN .F.
@ C(055),C(015) Say "Data" Size C(013),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(055),C(047) MsGet odData Var _dData Size C(050),C(009) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F. PICTURE PesqPict('SEH','EH_DATA')
@ C(070),C(015) Say "Valor" Size C(014),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(070),C(047) MsGet onValor Var _nValor Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F. PICTURE PesqPict('SEH','EH_VALOR')
@ C(095),C(015) Say "IR" Size C(007),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(095),C(105) MsGet onIR Var _nIR Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg PICTURE PesqPict('SEH','EH_VALIRF')
@ C(110),C(015) Say "IOF" Size C(010),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(110),C(105) MsGet onIOF Var _nIOF Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg PICTURE PesqPict('SEH','EH_VALIOF')
@ C(125),C(015) Say "Comissão" Size C(050),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(125),C(105) MsGet onTaxas Var _nTaxas Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg PICTURE PesqPict('SEH','EH_VALOUTR')
@ C(140),C(015) Say "Juros" Size C(014),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(140),C(105) MsGet onJur Var _nJur Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg  PICTURE PesqPict('SEH','EH_VALJUR')
@ C(155),C(015) Say "Variação Cambial Longo Prazo" Size C(074),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(155),C(105) MsGet onVCLP Var _nVCLP Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg PICTURE PesqPict('SEH','EH_VALVCLP')
@ C(170),C(015) Say "Variação Cambial Curto Prazo" Size C(072),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(170),C(105) MsGet onVCCP Var _nVCCP Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg PICTURE PesqPict('SEH','EH_VALVCCP')
@ C(185),C(015) Say "Variação Cambial Juros" Size C(057),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(185),C(105) MsGet onVCJR Var _nVCJR Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg PICTURE PesqPict('SEH','EH_VALVCJR')
DEFINE SBUTTON FROM C(210),C(105) TYPE 1 ENABLE OF _oDlg ACTION (U_GRAVASEH(),_oDlg:End())
DEFINE SBUTTON FROM C(210),C(158) TYPE 2 ENABLE OF _oDlg ACTION (Close(_oDlg))

ACTIVATE MSDIALOG _oDlg CENTERED

Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GRAVASEH  ºAutor  ³Microsiga           º Data ³  12/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GravaSEH

dbSelectArea("SEH")
RecLock("SEH",.F.)
SEH->EH_VALIRF  := _nIR
SEH->EH_VALIOF  := _nIOF
SEH->EH_VALOUTR := _nTaxas
SEH->EH_VALJUR  := _nJur
SEH->EH_VALVCLP := _nVCLP
SEH->EH_VALVCCP := _nVCCP
SEH->EH_VALVCJR := _nVCJR
SEH->EH_VALJUR2 := xMoeda(_nJUR,1,2,dData)

_nVCCP := _nVCLP+_nVCCP
_nVCLP := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Valor do IRF                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SEI")
dbSetOrder(2)
//If _nIR <> 0
	If ( dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+;
		SEH->EH_REVISAO+"APR"+Dtos(dData)+"I1",.F.) )
		RecLock("SEI",.F.)
		SEI->EI_VALOR  := _nIR
		SEI->EI_VLMOED2 := xMoeda(_nIR,1,2,dData)
		SEI->EI_SEQ     := _cSeq //'01'
		*-------------------------------------*
		*  Alterado por Alberto - 07/05/2007      *
		*-------------------------------------*
		If dData <> MV_PAR01
			SEI->EI_DATA    := MV_PAR01
			SEI->EI_DTDIGIT := MV_PAR01
			SEI->EI_ULTAPR  := MV_PAR01
		Endif
		*-------------------------------------*
	Else
		If _nIR <> 0
			RecLock("SEI",.T.)
			SEI->EI_FILIAL  := xFilial("SEI")
			SEI->EI_NUMERO  := SEH->EH_NUMERO
			SEI->EI_REVISAO := SEH->EH_REVISAO
			SEI->EI_TIPODOC := "I1"
			SEI->EI_DATA    := MV_PAR01 //dData
			SEI->EI_TIPO	 := SEH->EH_TIPO
			SEI->EI_APLEMP  := SEH->EH_APLEMP
			SEI->EI_VALOR  := _nIR
			SEI->EI_DTDIGIT := MV_PAR01 //dData
			SEI->EI_LA		 := If(lContabil,"S","")
			SEI->EI_SEQ     := _cSeq //'01'
			SEI->EI_VLMOED2 := xMoeda(_nIR,1,2,dData)
			SEI->EI_MOTBX   := "APR"
			SEI->EI_HISTOR  := "Apropriacao Mensal"
			SEI->EI_ULTAPR  := MV_PAR01 //dData
			SEI->EI_TXMOEDA := RecMoeda(dData,SEH->EH_MOEDA)
			SEI->EI_TAXA 	 := SEH->EH_TAXA
       Endif
	Endif
//Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Valor do IOF                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If _nIOF <> 0
	If ( dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+;
		SEH->EH_REVISAO+"APR"+Dtos(dData)+"I2",.F.) )
		RecLock("SEI",.F.)
		SEI->EI_VALOR  := _nIOF
		If dData <> MV_PAR01
			SEI->EI_DATA    := MV_PAR01
			SEI->EI_DTDIGIT := MV_PAR01
			SEI->EI_ULTAPR  := MV_PAR01
		Endif
	Else
		If _nIOF <> 0
			RecLock("SEI",.T.)
			SEI->EI_FILIAL  := xFilial("SEI")
			SEI->EI_NUMERO  := SEH->EH_NUMERO
			SEI->EI_REVISAO := SEH->EH_REVISAO
			SEI->EI_TIPODOC := "I2"
			SEI->EI_DATA    := MV_PAR01 //dData
			SEI->EI_TIPO	 := SEH->EH_TIPO
			SEI->EI_APLEMP  := SEH->EH_APLEMP
			SEI->EI_VALOR  := _nIOF
			SEI->EI_DTDIGIT := MV_PAR01 //dData
			SEI->EI_LA		 := If(lContabil,"S","")
			SEI->EI_SEQ     := _cSeq //'01'
			SEI->EI_VLMOED2 := 0
			SEI->EI_MOTBX   := "APR"
			SEI->EI_HISTOR  := "Apropriacao Mensal"
			SEI->EI_ULTAPR  := MV_PAR01 //dData
			SEI->EI_TXMOEDA := RecMoeda(dData,SEH->EH_MOEDA)
			SEI->EI_TAXA 	 := SEH->EH_TAXA
    	Endif
	Endif
//Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Valor das Taxas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If _nTaxas <> 0
	If ( dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+;
		SEH->EH_REVISAO+"APR"+Dtos(dData)+"I4",.F.) )
		RecLock("SEI",.F.)
		SEI->EI_VALOR  := _nTaxas
		SEI->EI_VLMOED2 := xMoeda(_nTaxas,1,2,dData)
		SEI->EI_SEQ     := _cSeq //'01'
		If dData <> MV_PAR01
			SEI->EI_DATA    := MV_PAR01
			SEI->EI_DTDIGIT := MV_PAR01
			SEI->EI_ULTAPR  := MV_PAR01
		Endif
	Else
		If _nTaxas <> 0
			RecLock("SEI",.T.)
			SEI->EI_FILIAL  := xFilial("SEI")
			SEI->EI_NUMERO  := SEH->EH_NUMERO
			SEI->EI_REVISAO := SEH->EH_REVISAO
			SEI->EI_TIPODOC := "I4"
			SEI->EI_DATA    := MV_PAR01 //dData
			SEI->EI_TIPO	 := SEH->EH_TIPO
			SEI->EI_APLEMP  := SEH->EH_APLEMP
			SEI->EI_VALOR  := _nTaxas
			SEI->EI_DTDIGIT := MV_PAR01 //dData
			SEI->EI_LA		 := If(lContabil,"S","")
			SEI->EI_SEQ     := _cSeq //'01'
			SEI->EI_VLMOED2 := xMoeda(_nTaxas,1,2,dData)
			SEI->EI_MOTBX   := "APR"
			SEI->EI_HISTOR  := "Apropriacao Mensal"
			SEI->EI_ULTAPR  := MV_PAR01 //dData
			SEI->EI_TXMOEDA := RecMoeda(dData,SEH->EH_MOEDA)
			SEI->EI_TAXA 	 := SEH->EH_TAXA
    	Endif 
	Endif
//Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Valor do Juros                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If _nJUR <> 0
	If ( dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+;
		SEH->EH_REVISAO+"APR"+Dtos(dData)+"JR",.F.) )
		RecLock("SEI",.F.)
		SEI->EI_VALOR  := _nJUR
		SEI->EI_VLMOED2 := xMoeda(_nJUR,1,2,dData)
		If dData <> MV_PAR01
			SEI->EI_DATA    := MV_PAR01
			SEI->EI_DTDIGIT := MV_PAR01
			SEI->EI_ULTAPR  := MV_PAR01
		Endif
	Else
		If _nJUR <> 0
			RecLock("SEI",.T.)
			SEI->EI_FILIAL  := xFilial("SEI")
			SEI->EI_NUMERO  := SEH->EH_NUMERO
			SEI->EI_REVISAO := SEH->EH_REVISAO
			SEI->EI_TIPODOC := "JR"
			SEI->EI_DATA    := MV_PAR01 //dData
			SEI->EI_TIPO	 := SEH->EH_TIPO
			SEI->EI_APLEMP  := SEH->EH_APLEMP
			SEI->EI_VALOR  := _nJUR
			SEI->EI_DTDIGIT := MV_PAR01 //dData
			SEI->EI_LA		 := If(lContabil,"S","")
			SEI->EI_SEQ     := _cSeq //'01'
			SEI->EI_VLMOED2 := 	xMoeda(_nJUR,1,2,dData)
			SEI->EI_MOTBX   := "APR"
			SEI->EI_HISTOR  := "Apropriacao Mensal"
			SEI->EI_ULTAPR  := MV_PAR01 //dData
			SEI->EI_TXMOEDA := RecMoeda(dData,SEH->EH_MOEDA)
			SEI->EI_TAXA 	 := SEH->EH_TAXA
    	Endif
	Endif
//Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Valor da Variacao Cambial a Longo Prazo    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If _nVCLP <> 0
	If ( dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+;
		SEH->EH_REVISAO+"APR"+Dtos(dData)+"V1",.F.) )
		RecLock("SEI",.F.)
		SEI->EI_VALOR  := _nVCLP
		If dData <> MV_PAR01
			SEI->EI_DATA    := MV_PAR01
			SEI->EI_DTDIGIT := MV_PAR01
			SEI->EI_ULTAPR  := MV_PAR01
		Endif
	Else
		*--------------------------------------------------------------*
		*  Alterado por Alberto - 25/09/2007                           *
		*--------------------------------------------------------------*
		If _nVCLP <> 0
		*--------------------------------------------------------------*
			RecLock("SEI",.T.)
			SEI->EI_FILIAL  := xFilial("SEI")
			SEI->EI_NUMERO  := SEH->EH_NUMERO
			SEI->EI_REVISAO := SEH->EH_REVISAO
			SEI->EI_TIPODOC := "V1"
			SEI->EI_DATA    := MV_PAR01 //dData
			SEI->EI_TIPO	 := SEH->EH_TIPO
			SEI->EI_APLEMP  := SEH->EH_APLEMP
			SEI->EI_VALOR  := _nVCLP
			SEI->EI_DTDIGIT := MV_PAR01 //dData
			SEI->EI_LA		 := If(lContabil,"S","")
			SEI->EI_SEQ     := _cSeq //'01'
			SEI->EI_VLMOED2 := 0
			SEI->EI_MOTBX   := "APR"
			SEI->EI_HISTOR  := "Apropriacao Mensal"
			SEI->EI_ULTAPR  := MV_PAR01 //dData
			SEI->EI_TXMOEDA := RecMoeda(dData,SEH->EH_MOEDA)
			SEI->EI_TAXA 	 := SEH->EH_TAXA
    	Endif
	Endif
//Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Valor da Variacao Cambial a Curto Prazo    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If _nVCCP <> 0
	If ( dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+;
		SEH->EH_REVISAO+"APR"+Dtos(dData)+"V2",.F.) )
		RecLock("SEI",.F.)
		SEI->EI_VALOR  := _nVCCP
		If dData <> MV_PAR01
			SEI->EI_DATA    := MV_PAR01
			SEI->EI_DTDIGIT := MV_PAR01
			SEI->EI_ULTAPR  := MV_PAR01
		Endif
	Else
		If _nVCCP <> 0
			RecLock("SEI",.T.)
			SEI->EI_FILIAL  := xFilial("SEI")
			SEI->EI_NUMERO  := SEH->EH_NUMERO
			SEI->EI_REVISAO := SEH->EH_REVISAO
			SEI->EI_TIPODOC := "V2"
			SEI->EI_DATA    := MV_PAR01 //dData
			SEI->EI_TIPO	 := SEH->EH_TIPO
			SEI->EI_APLEMP  := SEH->EH_APLEMP
			SEI->EI_VALOR  := _nVCCP
			SEI->EI_DTDIGIT := MV_PAR01 //dData
			SEI->EI_LA		 := If(lContabil,"S","")
			SEI->EI_SEQ     := _cSeq//'01'
			SEI->EI_VLMOED2 := 0
			SEI->EI_MOTBX   := "APR"
			SEI->EI_HISTOR  := "Apropriacao Mensal"
			SEI->EI_ULTAPR  := MV_PAR01 //dData
			SEI->EI_TXMOEDA := RecMoeda(dData,SEH->EH_MOEDA)
			SEI->EI_TAXA 	 := SEH->EH_TAXA
		Endif
	Endif
//Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Valor da Variacao Cambial dos Juros        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If _nVCJR <> 0
	If ( dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+;
		SEH->EH_REVISAO+"APR"+Dtos(dData)+"V3",.F.) )
		RecLock("SEI",.F.)
		SEI->EI_VALOR  := _nVCJR
		If dData <> MV_PAR01
			SEI->EI_DATA    := MV_PAR01
			SEI->EI_DTDIGIT := MV_PAR01
			SEI->EI_ULTAPR  := MV_PAR01
		Endif
	Else
		If _nVCJR <> 0
			RecLock("SEI",.T.)
			SEI->EI_FILIAL  := xFilial("SEI")
			SEI->EI_NUMERO  := SEH->EH_NUMERO
			SEI->EI_REVISAO := SEH->EH_REVISAO
			SEI->EI_TIPODOC := "V3"
			SEI->EI_DATA    := MV_PAR01 //dData
			SEI->EI_TIPO	 := SEH->EH_TIPO
			SEI->EI_APLEMP  := SEH->EH_APLEMP
			SEI->EI_VALOR  := _nVCJR
			SEI->EI_DTDIGIT := MV_PAR01 //dData
			SEI->EI_LA		 := If(lContabil,"S","")
			SEI->EI_SEQ     := _cSeq //'01'
			SEI->EI_VLMOED2 := 0
			SEI->EI_MOTBX   := "APR"
			SEI->EI_HISTOR  := "Apropriacao Mensal"
			SEI->EI_ULTAPR  := MV_PAR01 //dData
			SEI->EI_TXMOEDA := RecMoeda(dData,SEH->EH_MOEDA)
			SEI->EI_TAXA 	 := SEH->EH_TAXA
        Endif
	Endif
//Endif

Return(.t.)



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTam *= 0.8
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
	nTam *= 1
Else	// Resolucao 1024x768 e acima
	nTam *= 1.28
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "MP8" $ oApp:cVersion
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
		nTam *= 0.90
	EndIf
EndIf
Return Int(nTam)
