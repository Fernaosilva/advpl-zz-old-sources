#include "gavm019.ch"
#include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM019  ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de adianamento para o caixinha.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM019()						                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ SIGAGAV 							                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM019()

Local aRotAdic
Local lGvm01903		:= ExistBlock( "GVM01903" )	//Ponto de entrada para adicionar rotinas
Local aCores		:= {	{"FTF_TIPO=='01' .and. FTF_SLDADTO >0", "ENABLE" },;	// Adiantamento
								{"FTF_TIPO=='01' .and. FTF_SLDADTO==0", "DISABLE"},;	// Adinatamento Finalizado
								{"FTF_TIPO=='02' .and. FTF_SLDADTO==0", "BR_PRETO"} }	// Dev. Adiantamento
Local cFiltro		:= ""			//Expressao de filtro a ser utilizada pela FilBrowse, retornada pela funcao Gvm019FlBrw()

Private aIndFTF 	:= {}			//Parametro obrigatorio para FilBrowse
Private bFiltro 	:= {|| }		//Bloco de Codigo a ser passado para FilBrowse, juntamente com a expressao cFiltro
Private cCadastro 	:= STR0001 		//"Mov. Caixinha - Adiantamento."
Private cCbCaixa	:= ""
Private aRotina		:= MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a expressao para o filtro do mBrowse. Caso o retorno         ³
//³para cFiltro seja uma string vazia, significa que nao ha' caixinhas³
//³cadastrados para o usuario atual, e sendo assim, nao devera'       ³
//³acessar a rotina.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := Gvm019FlBrw()
If cFiltro == ""	// O usuario Gestor pode acessar a rotina, mesmo nao tendo amarracao Usuario X Caixinha
   Aviso(STR0042, STR0043 + ".", {"OK"} ) //"Acesso não permitido","Você não possui nenhum código de caixinha vinculado! Não será permitido acessar esta rotina."
	Return Nil
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado pelo             ³
//³ modulo SIGAGAV(65) ou pelo modulo SIGAFIN(06)                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !AmIIn(65) .and. !AmIIn(06) 
// if !AmIIn(65)
	Return .F.
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se usuario tiver permissao, adiciona o botao "Ver Saldo"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Gvm019Sld()
	 aAdd( aRotina, {STR0037 , "GVM019VSld", 0, 6} ) // "Ver Saldo"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aCores ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lGvm01903
	if ValType( aRotAdic := execblock( "GVM01903", .F., .F. ) ) == "A"
		aEval( aRotAdic, { | _x | aAdd( aCores, _x ) } )
	endIf
endIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra a mBrowse, de acordo com a amarracao Caixinha X Usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bFiltro := { || FilBrowse( "FTF", @aIndFTF, @cFiltro ) }
Eval(bFiltro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(06,01,22,75,"FTF",,,,,,aCores)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm019Inc ³ Autor ³ Adilson Gomes      ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de inclusao para o adiantamento.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019Inc()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm019Inc(cAlias, nReg, nOpc)
Local aGetArea	:= GetArea()
Local nOpcA		:= 0
Local cNumCx	:= ""

Private aTela[0][0]
Private aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da rotina com os caixinhas liberados para o³
//³usuário atual do sistema                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCbCaixa := gvm018NrCx()

if Empty(cCbCaixa)
	return
endif

cNumCx := Left(cCbCaixa,03)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para verificacao do saldo limite para reposicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
gvm017SldMin(cNumCx)

nOpcA := 0
nOpcA := AxInclui( cAlias, nReg, nOpc,,,,"Gvm019VldInc('"+cNumCx+"')")

If nOpcA == 1
	RecLock("FTF", .f.)
	FTF->FTF_CODCX		:= cNumCx
	FTF->FTF_TIPO		:= "01"
	FTF->FTF_SLDADTO	:= FTF->FTF_VALOR
	FTF->FTF_DTDIG		:= dDataBase
	FTF->FTF_SEQRP		:= Posicione("FTD",1,xFilial("FTD")+cNumCx,"FTD_SEQRP")
	FTF->( MsUnLock() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina para atualizacao do saldo no cadastro de caixinha³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	gvm017Sld(cNumCx, FTF->FTF_VALOR, "-")
Endif

RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm019Del ³ Autor ³ Adilson Gomes      ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de exclusao do adiantamento ou devolucao.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019Del()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm019Del(cAlias, nReg, nOpc)
Local aGetArea	:= GetArea()
Local aGetFTF	:= FTF->( GetArea() )
Local bCampo	:= {|nCPO| Field(nCPO) }
Local cNumAdto	:= ""
Local lOk		:= .t.
Local nOpcA		:= 0
Local nVlrSld	:= 0
Local oDlg
Local cSeqRep	:= Posicione("FTD",1,xFilial("FTD")+FTF->FTF_CODCX,"FTD_SEQRP")
Local cTxHelp	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0]
Private aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Permite a exclusão do caixinha fechado e sem movimentação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !Empty(FTF->FTF_DTBX) .and. FTF->FTF_TIPO=="01"
	MsgStop(STR0008) //"Já houve baixa para esse adiantamento."
	return
endif

if FTF->FTF_VALOR != FTF->FTF_SLDADTO .and. FTF->FTF_TIPO=="01"
	MsgStop(STR0009) //"Houve movimentação para esse adiantamento"
	return
endif

if !Empty(FTF->FTF_NRDEV)
	MsgStop(STR0010) //"Houve uma devolução para esse adiantamento."
	return
endif

if FTF->FTF_DEVADT == "1"
	MsgStop(STR0011) //"Essa devolução foi originada por outra rotina. Exclua o movimento original."
	return
endif

if cSeqRep != FTF->FTF_SEQRP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³String usada na função help()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTxHelp := STR0012+CHR(13)+CHR(10) //"Não será possível excluir esse"
	cTxHelp += STR0013+CHR(13)+CHR(10) //"movimento, uma vez que este faz"
	cTxHelp += STR0014+FTF->FTF_SEQRP+"." //"parte da reposição nº "
	Help(" ",1,"NVAZIO","Gm020SeqRep",cTxHelp,1,0)
	return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpcA := 0
SoftLock("FTF")
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd
nOpcA := EnChoice( cAlias, nReg, nOpc, ,"AC",STR0015) //"Quanto à exclusão?"
nOpcA := 1
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 2,oDlg:End()},{|| nOpca := 1,oDlg:End()})

If nOpcA == 2
	if FTF->FTF_TIPO == "02"
		cNumAdto := FTF->FTF_NRADTO	
		nVlrSld  := FTF->FTF_VALOR

		FTF->( dbSetOrder(1) )
		FTF->( dbGotop() )
		FTF->( dbSeek(xFilial("FTF")+cNumAdto) )
		Begin Transaction
		RecLock("FTF", .f.)
		FTF->FTF_NRDEV		:= ""
		FTF->FTF_DTBX		:= stod("")
		FTF->FTF_SLDADTO	:= nVlrSld
		FTF->( MsUnLock() )
		End Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no registro original³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RestArea( aGetFTF )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina para atualizacao do saldo no cadastro de caixinha³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		gvm017Sld(FTF->FTF_CODCX, FTF->FTF_VALOR, "-")
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina para atualizacao do saldo no cadastro de caixinha³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		gvm017Sld(FTF->FTF_CODCX, FTF->FTF_VALOR, "+")	
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ apos passar por todas as verificacoes , deleta o registro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
	dbSelectArea("FTF")
	RecLock("FTF",.f.,.t.)
	dbDelete()
	FTD->( MsUnLock() )
	End Transaction
Else
	MsUnLock()
EndIf

RestArea( aGetArea )
return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm019Dev ³ Autor ³ Adilson Gomes      ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de devolucao total do adianmento.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019Inc()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm019Dev(cAlias, nReg, nOpc)
Local aGetArea	:= GetArea()
Local aGetFTF	:= FTF->( GetArea() )
Local aGetOld	:= {}
Local aCpoUso	:= {}
Local aCpoAlt	:= {}
Local cNumAdto	:= FTF->FTF_NUM
Local cNumCx	:= FTF->FTF_CODCX
Local cNumDev	:= ""
Local nOpcA		:= 0
Local lGvm01902	:= ExistBlock( "GVM01902" )	//Ponto de entrada para adicionar Campos
Local aCpoAdic	:= {}

Private aTela[0][0]
Private aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o movimento é de adiantamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FTF->FTF_TIPO != "01"
	msgStop(STR0016,STR0017) //"Posicione sobre um título de adiantamento para efetuar a devolução"###"Atenção"
	return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o adiantamento esta em aberto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FTF->FTF_SLDADTO==0
	msgStop(STR0018,STR0017) //"Esse adiantamento esta com a saldo zero, o mesmo não poderá ser devolvido"###"Atenção"
	return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Permite a alteracao do campo de historico³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCpoAlt,"FTF_HISTOR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para permitir outros campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lGvm01902
	if ValType( aCpoAdic := execblock( "GVM01902", .F., .F.,{nOpc,nReg} ) ) == "A"
		aEval( aCpoAdic, { | _x | aAdd( aCpoAlt, _x ) } )
	endIf
endIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a rotina de inclusao pelo axinclui³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpcA 	:= 0
nOpcA 	:= AxInclui( cAlias, nReg, nOpc,,"Gvm018CpReg()",aCpoAlt,".T.")
aGetOld	:= FTF->( GetArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o usuario confirmou a tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro de devolucao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("FTF", .f.)
	FTF->FTF_SLDADTO	:= 0
	FTF->FTF_TIPO		:= "02"
	FTF->FTF_NRADTO		:= cNumAdto
	FTF->FTF_DTDIG		:= dDataBase
	FTF->FTF_DTEMIS		:= dDataBase
	FTF->FTF_DTBX		:= dDataBase
	FTF->FTF_SEQRP		:= Posicione("FTD",1,xFilial("FTD")+cNumCx,"FTD_SEQRP")
	FTF->( MsUnLock() )
	cNumDev := FTF->FTF_NUM

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro selecionado para devolucao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea( aGetFTF )
	RecLock("FTF", .f.)
	FTF->FTF_CODCX		:= cNumCx
	FTF->FTF_SLDADTO	:= 0
	FTF->FTF_NRDEV		:= cNumDev
	FTF->FTF_DTBX		:= dDataBase
	FTF->( MsUnLock() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina para atualizacao do saldo no cadastro de caixinha³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	gvm017Sld(FTF->FTF_CODCX, FTF->FTF_VALOR, "+")
Endif

RestArea( aGetOld )
RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm018CpReg³ Autor ³ Adilson Gomes      ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para autopreencimento dos campos na devolucao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm018CpReg()                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm018CpReg()
Local bCampo := {|nCPO| Field(nCPO) }
Local nLoop	 := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("FTF")
For nLoop := 1 TO FCount()
	If !AllTrim(FieldName(nLoop)) $ "FTF_NUM/FTF_HISTOR/FTF_VALOR"
		M->&(EVAL(bCampo,nLoop)) := FieldGet(nLoop)
	Endif
Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acerto o valor do titulo com o saldo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->FTF_VALOR := FTF->FTF_SLDADTO
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ gvm019Leg ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda do mBrowse		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gvm019Leg()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function gvm019Leg()
Local lGvm01904	:= ExistBlock( "GVM01904" )		//Ponto de entrada para Legenda
Local aRotAdic	:= nil
Local aLegenda := {	{"ENABLE"	, STR0019	},;	//"Adiantamento em Aberto."
							{"DISABLE"	, STR0020	},;	//"Adiantamento Finalizado."
							{"BR_PRETO"	, STR0021	} }	//"Dev. Total de Adiantamento."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aCores ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGvm01904
	If ValType( aRotAdic := execblock( "GVM01904", .F., .F. ) ) == "A"
		aEval( aRotAdic, { | _x | aAdd( aLegenda, _x ) } )
	endIf
endIf

BrwLegenda(cCadastro,STR0007,aLegenda) //"Legenda"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm019VldInc  ³ Autor ³ Adilson Gomes   ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a inclusao do adiantamento.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019VldInc(cExp1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GVM019INC()      				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm019VldInc(cCodigoCx)
Local lRetFun	:= .t.
Local aGetArea	:= GetArea()
Local aGetFTD	:= FTD->( GetArea() )

FTD->( dbSetOrder(1) )
FTD->( dbGotop() )
FTD->( dbSeek(xFilial("FTD")+cCodigoCx) )

if FTD->FTD_SALDO < M->FTF_VALOR
	msgStop(STR0022) //"Não há saldo suficiente para a inclusão desse adiantamento"
	lRetFun := .f.
endif

RestArea( aGetFTD )
RestArea( aGetArea )
Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm019Tmk ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a quantida de adiantamento em aberto.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019Tmk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GVM019INC()      				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm019Tmk()
Local lRetFun	:= .t.
Local aGetArea	:= GetArea()
Local nTotAdto	:= 0
Local nVlrAdto	:= 0
Local cReadVar	:= ReadVar()
Local nContVar	:= Iif(Empty(cReadVar), 0, &(cReadVar))
Local cTxHelp	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se as variaveis foram preenchidas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(M->FTF_TIMEK)
	Return .t.
Endif             

cQuery := "select * from "+RetSqlName("FTF")
cQuery += " where FTF_FILIAL = '"+xFilial("FTF")+"'"
cQuery += " and FTF_TIMEK = '"+M->FTF_TIMEK+"'"
cQuery += " and FTF_CODCX = '"+Left(cCbCaixa,03)+"'"
cQuery += " and FTF_TIPO='01'"
cQuery += " and FTF_SLDADT != 0"
cQuery += " and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)

if Select("TTRB") > 0
	TTRB->( dbCloseArea() )
endif

MsAguarde({|| dbUseArea(.t., "TOPCONN", TCGenQry(,,cQuery), "TTRB", .f., .t. ) },;
				STR0023,STR0024) //"Aguarde..."###"Selecionando registros de Adiantamentos..."

TTRB->( dbGotop() )
dbEval( { || nTotAdto++, nVlrAdto += TTRB->FTF_SLDADT} )
nTotAdto++
nVlrAdto += nContVar

FSA->( dbSetOrder(1) )
FSA->( dbGotop() )
if FSA->( dbSeek(xFilial("FSA")+M->FTF_TIMEK) )
	If FSA->FSA_QTDEAD != 0 .and. FSA->FSA_QTDEAD < nTotAdto
		cTxHelp := STR0025+chr(13)+chr(10) //"Quantidade de adiantamento em aberto"
		cTxHelp += STR0026 //"é superior ao permitido."

		Help(" ",1,"NVAZIO","Gm019QdtAd",cTxHelp,1,0)
		lRetFun := .f.
	Endif
	
	If FSA->FSA_TETOAD != 0 .and. FSA->FSA_TETOAD < nVlrAdto
		cTxHelp := STR0027+chr(13)+chr(10) //"Valor de adiantamento em aberto"
		cTxHelp += STR0026 //"é superior ao permitido."

		Help(" ",1,"NVAZIO","Gm019VlrAd",cTxHelp,1,0)
		lRetFun := .f.
	Endif
endif

TTRB->( dbCloseArea() )
RestArea( aGetArea )
Return lRetFun


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm019Lst³ Autor ³ Ronald Piscioneri   ³ Data ³ 18/12/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Lista Adiantamentos (Em Aberto / Encerrados)  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019Lst()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ SIGAGAV - Adiantamentos - Caixinha      				        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm019Lst()

Local aVetor 	:= {}										// Vetor para listbox
Local cQuery	:= ""										//	Guarda sentenca SQL
Local cFilFSA	:= xFilial("FSA")						// Filial da tabela FSA (TimeKeepers)
Local cPictVal := PesqPict("FTF","FTF_VALOR")	// Picture para campos valor ($)
Local nTotAdto := 0										// Valor total do adiantamento
Local oDlg													// Objeto principal - dialog
Local oLbx													// Objeto listbox

PutSx1(  "GVM019    " ,"01","Listar Adiantamentos?"	, "" , "" , "mv_ch1" , "N" , 01 , 0 , 0 , "C" , "" , "" , "" , "" , "MV_PAR01"	,"Em Aberto"	, "" , "" , ""	, "Encerrados"	, "" , "" , ""	, "" , "" , "" , "" , "" , "" , "" , "" )
Pergunte("GVM019    ",.T.)

cQuery += "SELECT DISTINCT"
cQuery += 	" FTK.FTK_CODCX AS CODCX, "
cQuery += 	" FTF.FTF_TIMEK AS CODTIMEK, "
cQuery += 	" FTF.FTF_DTEMIS AS DTEMISSAO, "
cQuery += 	" FTF.FTF_NUM AS NUMADTO, "
cQuery += 	" FTF.FTF_VALOR AS VALOR "
cQuery += "FROM "
cQuery += 		RetSqlName("FTK") + " FTK, "
cQuery += 		RetSqlName("FTF") + " FTF, "
cQuery +=		RetSqlName("FSA") + " FSA "
cQuery += "WHERE "
cQuery += 	" FTK.FTK_FILIAL = '" + xFilial("FTK") + "' AND "
cQuery += 	" FTF.FTF_FILIAL = '" + xFilial("FTF") + "' AND "
cQuery += 	" FSA.FSA_FILIAL = '" + xFilial("FSA") + "' AND "
cQuery += 	" FSA.FSA_CODIGO = FTF.FTF_TIMEK AND "
cQuery += 	" FTK.FTK_CDUSER = '" + __cUserID + "' AND "
cQuery += 	" FTF.FTF_CODCX  = FTK.FTK_CODCX AND "

//ÚÄÄÄÄÄÄÄÄÄ¿
//³Em aberto³
//ÀÄÄÄÄÄÄÄÄÄÙ
If mv_par01 == 1
	cQuery += " FTF.FTF_TIPO = '01' AND "
	cQuery += " FTF.FTF_SLDADT > 0 AND "

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³Encerrados³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
Else
	cQuery += " FTF.FTF_SLDADT = 0 AND "
EndIf	

cQuery += 	" FTF.D_E_L_E_T_ <> '*' AND "
cQuery += 	" FTK.D_E_L_E_T_ <> '*' AND "
cQuery += 	" FSA.D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
TCSetField("TRB","DTEMISSAO"	,"D", 8 , 0	)

While TRB->(!EOF())
  	aAdd( aVetor, { TRB->CODCX, TRB->CODTIMEK , Posicione("FSA",1,cFilFSA+TRB->CODTIMEK,"FSA_NOME") , DtoC(TRB->DTEMISSAO), Transform(TRB->VALOR,cPictVal) } )
	nTotAdto += TRB->VALOR
	TRB->(dbSkip())
EndDo
TRB->(dbCloseArea())

// Monta dialogo com a listbox
If Len(aVetor) > 0
	DEFINE MSDIALOG oDlg TITLE STR0030 FROM 0,0 TO 250,585 PIXEL //"Lista Adiantamentos"

   If mv_par01 == 1 	// Em Aberto
		@ 109,05 Say STR0031 + Transform(nTotAdto,cPictVal) PIXEL OF oDlg //"Total dos adiantamentos em aberto:"
	Else				   // Encerrados
		@ 109,05 Say STR0032 + Transform(nTotAdto,cPictVal) PIXEL OF oDlg //"Total dos adiantamentos encerrados:"
	EndIf

   @ 05,05 LISTBOX oLbx FIELDS HEADER  STR0040, STR0033, STR0034, STR0035, STR0036 SIZE 285,095 OF oDlg PIXEL // "Caixinha", "Timekeeper", "Nome", "Data", "Valor"
   oLbx:SetArray( aVetor )
   oLbx:bLine := {|| {	aVetor[oLbx:nAt,1] , aVetor[oLbx:nAt,2] , aVetor[oLbx:nAt,3], aVetor[oLbx:nAt,4], aVetor[oLbx:nAt,5]}}

	DEFINE SBUTTON FROM 107,261 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Else
	Alert(STR0029) //"Não há informações a listar"
Endif


Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm019Sld³ Autor ³ Ronald Piscioneri   ³ Data ³ 18/12/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o usuario pode ver o saldo do caixinha         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019Sld()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ SIGAGAV - Adiantamentos - Caixinha      				        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm019Sld()

Local lRet 		:= .F.					// Retorno: se .T., habilita botao que executa a rotina Gvm019VSld, que exibe o saldo atual do caixinha
Local aAreaFTK := FTK->(GetArea())	// Guarda area do alias FTK

dbSelectArea("FTK")
dbSetOrder(1) // FTK_FILIAL+FTK_CDUSER
If dbSeek( xFilial("FTK") + __cUserId )
	While FTK->(!EOF()) .And. FTK->FTK_CDUSER == __cUserID
		If FTK->FTK_VERSLD == "1"
			lRet := .T.
		EndIf
		FTK->(dbSkip())
	EndDo
EndIf

RestArea(aAreaFTK)
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm019VSld³ Autor ³ Ronald Piscioneri   ³ Data ³ 18/12/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe o saldo do caixinha. E' habilitada pela funcao       ³±±
±±³          ³ Gvm019Sld, que verifica se o usuario pode ver o saldo.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019VSld()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ SIGAGAV - Adiantamentos - Caixinha      				        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm019VSld()

Local cQuery	:= ""										// Guarda Sentenca SQL
Local aSaldo	:= {}										// Saldo de cada caixa do usuario ativo
Local cPictVal := PesqPict("FTD","FTD_SALDO")	// Picture para valor, usada pela funcao Transform
Local cNome		:= Substr(cUsuario,7,15)			// Nome do caixa
Local oDlg													// Objeto Dialog principal
Local oLbx													// Objeto Listbox, dentro de oDlg
                           
cQuery += "SELECT "
cQuery += 	"FTD.FTD_CODIGO AS COD, FTD.FTD_NOME AS NOME, FTD.FTD_SALDO AS SALDO "
cQuery += "FROM "
cQuery += 	RetSqlName("FTD") + " FTD, " + RetSqlName("FTK") + " FTK "
cQuery += "WHERE "
cQuery += 	"FTK.FTK_FILIAL = '" + xFilial("FTK") + "' AND "
cQuery +=	"FTD.FTD_FILIAL = '" + xFilial("FTD") + "' AND "
cQuery +=	"FTK.FTK_CDUSER = '" + __cUserID + "' AND "
cQuery +=	"FTK.FTK_VERSLD = '1' AND "
cQuery +=	"FTK.FTK_CODCX  = FTD_CODIGO AND "
cQuery +=	"FTK.D_E_L_E_T_ <> '*' AND "
cQuery +=	"FTD.D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
TCSetField("TRB","SALDO","N",TamSx3("FTD_SALDO")[1],TamSx3("FTD_SALDO")[2])

While TRB->(!EOF())
	aAdd(aSaldo,{ TRB->COD, TRB->NOME, Transform(TRB->SALDO,cPictVal)})
	TRB->(dbSkip())
EndDo
TRB->(dbCloseArea())

If Len(aSaldo) > 0
	DEFINE FONT oBold NAME "Arial" SIZE 0,-14 BOLD
	DEFINE MSDIALOG oDlg TITLE STR0038 FROM 0,0 TO 240,500 PIXEL //"Saldo atual de cada caixa"

   @ 04,10 Say STR0039 PIXEL OF oDlg //"Caixinhas do usuário:"
	@ 14,10 Say cNome PIXEL OF oDlg FONT oBold
  	@ 30,10 LISTBOX oLbx FIELDS HEADER STR0040, STR0041, STR0036 SIZE 230,65 OF oDlg PIXEL //"Cód. Caixa","Descrição","Valor"
  	oLbx:SetArray( aSaldo )
  	oLbx:bLine := {|| {	aSaldo[oLbx:nAt,1] , aSaldo[oLbx:nAt,2] , aSaldo[oLbx:nAt,3] }} 

	DEFINE SBUTTON FROM 102,213 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Else
	Alert(STR0029)//"Não há informacções a exibir."
EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GVM019Pesq³ Autor ³Ronald Piscioneri      ³ Data ³21/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Pesquisa na tela de browse - necessário por causa do filtro ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM019Pesq()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GAVM019 - Manutencao de Caixinha                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM019Pesq(cAlias,nReg,nOpc)

Local nOrder := FTF->(IndexOrd())
Local nRecno

AxPesqui(cAlias,nReg,nOpc)     

nRecno := FTF->(Recno())
FTF->(DbSetOrder(nOrder))
Eval(bFiltro)
FTF->(DbGoto(nRecno))
	
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gvm019FlBrwºAutor  ³Ronald Piscioneri   º Data ³ 21/12/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se o usuario possui caixinhas vinculados, permitindoº±±
±±º          ³o acesso a rotina. Caso possua, ja' retorna a string com a   º±±
±±º          ³expressao do filtro para o mBrowse. Caso nao possua, a stringº±±
±±º          ³e' retornada vazia.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GAVM019 - Adiantamentos / Caixinha                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Gvm019FlBrw()

Local aCaixas	 	:= {}						//	Guarda o codigo do caixinha habilitado para o usuario corrente, em cada dimensao
Local cFiltroFTF	:= ""						// Retorno da Funcao: string contendo o filtro para o mBrowse
Local nX				:= 0						// Contador para For-Next

aCaixas := GavCodCx()

If Len(aCaixas) > 0
	cFiltroFTF := "FTF->FTF_FILIAL == '" + xFilial("FTF") + "'"
	For nX := 1 to Len(aCaixas)
		If nX == 1
			cFiltroFTF += " .AND. FTF->FTF_CODCX == '" + aCaixas[nX] + "'"
		Else
			cFiltroFTF += " .OR. FTF->FTF_CODCX == '" + aCaixas[nX] + "'"
		EndIf
	Next
EndIf


Return cFiltroFTF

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

Local aRotina := {	{STR0002	, "Gvm017Pesq" , 0, 1},;	//"Pesquisar"
					{STR0003	, "AxVisual" 	, 0, 2},;	//"Visualizar"
					{STR0004	, "Gvm019Inc"	, 0, 3},;	//"Incluir"
					{STR0005	, "Gvm019Dev"	, 0, 6},; 	//"Dev. Adto."
					{STR0006	, "Gvm019Del"	, 0, 5},; 	//"Excluir"
					{STR0028	, "Gvm019Lst"	, 0, 6},; 	//"Lista Adtos
					{STR0007	, "GVM019Leg"	, 0, 6, 0, .F.}}		//"Legenda"
								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRotina := BmkInsOpc( "GVA019MNU", aRotina )
	aRotina := BmkInsOpc( "GVM01901", aRotina )

Return aRotina