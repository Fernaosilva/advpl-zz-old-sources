#include "apwizard.ch"
#include "fivewin.ch"
#include "KEXAA30.CH"

#DEFINE _PICTURE 	19
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KEXAA30  ³ Autor ³Ronaldo Ricardo        ³ Data ³ 03/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de fechamento e troca de turno do caixa.		     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXAA30()                               					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															              ³±±
±±³          ³ 															              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXAA30()

Local lRet:=.F.
Local _lAllAcesso := .F.
Local _oAllAcesso
Local _oCaixa, _oCaixa1, _oNomCaixa, _oLeituraX
Local _oReducaoZ, _oCritFch, _oAcuDiario,_oMoeda

Private oWizard
Private _cCaixa 	 := xNumCaixa()
//Private _nCaixa    := 1
Private _cNomCaixa := Space(15), _cFechCaixa := Space(1)
Private _nCritFch  := 1
Private _nAcuDiario:= 1
Private _nLeituraX := 2
Private _nReducaoZ := 2
Private _cReducaoZ := Space(1)
Private _oBitMap

Private _cUsaFiscal:= Space(1)
Private _lImpFis   := .F.
Private _lLibFch   := .F., _lLibGav := .F., _lLibFis := .F., _lLibReZ := .F.
Private _cHoraAbr, _dDataAbr, _cHoraFch, _dDataFch
Private _oSay1

//variaveis para batimento de caixa
Private N := 1
PRIVATE cCaixa, cAgCx,cNomeCx
PRIVATE dDtFecha := dDataBase, dDtAtual := dDataBase
PRIVATE aDataDia := {}
PRIVATE aCols := {}, aHeader := {}
PRIVATE nOp, nTot, nVlTotal := 0
PRIVATE oDlg, oVltotal
Private aDevolucoes :={}
Private aCreditoV   :={}
Private aDuplicata  :={}
Private aOutros     :={}
Private cMoeda      := IIF(cPaisLoc=="BRA","M1","01")
Private cMoedaAnt   := Space(2)
Private cNomMoeda
Private nDevolucao :=0
Private nValor     :=0
Private cKAltBat   := GetNewPar("MV_KALTBAT","N")
Private oGet, oBrowse
Private _aDataDia := {},_aDuplicata := {},_aCreditoV := {},_aDevolucoes := {},_aOutros := {}	
Private _cTipBat := "I"

Private _lFecha := .T.

//variaveis da sangria
Private _aSangrias := {{NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL}}
Private _oSangrias
Private _cSangria  := Space(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Veriricar se o usuario e um caixa		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(_cCaixa)
	MsgInfo(OemToAnsi(STR0001),OemToAnsi(STR0000))
	//"Este usuario nao esta cadastrado na tabela de caixas." ### "Atencao!"
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar se existe estacao cadastrada  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cEstacao)
	cEstacao := "001"
EndIf
DbSelectArea("SLG")
DbSetOrder(1)
If !DbSeek(xFilial("SLG")+cEstacao)
	MsgInfo(OemToAnsi(STR0002),OemToAnsi(STR0000))
	//"Nao existe estacao cadastrada."+CHR(13)+"Cadastre uma estacao!" ### "Atencao!"
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados do caixa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
VerCaixa()

// Painel 1 - Tela inicial do Wizard
DEFINE WIZARD oWizard TITLE OemtoAnsi(STR0003) HEADER OemToAnsi(STR0004) MESSAGE " " ;
TEXT OemToAnsi(STR0005)+CHR(13)+CHR(13)+OemToAnsi(STR0006) PANEL NEXT {|| .T.} FINISH {|| .T.}
//"Assistente de fechamento ou troca de turno de caixa" ### "Processo de fechamento ou troca de turno de caixa do KRMS"
//"Este assistente ira ajuda-lo a executar os processos de fechamento ou troca de turno de caixa do KRMS." ###
//"Clique em avancar para iniciar o assistente"

// Painel 2 - Selecao do caixa
CREATE PANEL oWizard HEADER OemToAnsi(STR0007) MESSAGE OemToAnsi(STR0008);
PANEL BACK {|| .T.} NEXT {|| VerCaixa() .and. (A30Val("7") .And. A30Val("1") .And. MontaBat()) } FINISH {|| A30Sai(lRet)} EXEC {|| .T.}
//"Fechamento de Caixa" ### "Apos a confirmacao do assistente o caixa abaixo sera fechado."
@ 010,050 TO 125,235 OF oWizard:oMPanel[2] PIXEL
@ 020,057 Say OemToAnsi(STR0009) Of oWizard:oMPanel[2] PIXEL	//"Caixa : "
@ 018,080 MsGet _oCaixa VAR _cCaixa When .F. Size 20,8 Of oWizard:oMPanel[2] PIXEL
@ 035,057 Say OemToAnsi(STR0010) Of oWizard:oMPanel[2] PIXEL		//"Nome  : "
@ 033,080 MsGet _oNomCaixa VAR _cNomCaixa When .F. Size 50,8 Of oWizard:oMPanel[2] PIXEL
@ 050,057 Say OemToAnsi("Moeda") of oWizard:oMPanel[2] PIXEL		//"Moeda : "
@ 049,080 MsGet _oMoeda VAR cMoeda F3 "K5" Valid(NaoVazio() .And.  ExistCpo("SX5","K5"+cMoeda)) When ( cPaisLoc<>"BRA" .and. MoedaAti()>1 ) Picture "@!" Size 20,8 Of oWizard:oMPanel[2] PIXEL

// Painel 3 - Batimento de caixa
CREATE PANEL oWizard HEADER OemToAnsi(If(cPaisLoc<>"GUA",STR0011,STR0059)) MESSAGE OemToAnsi(If(cPaisLoc<>"GUA",STR0012,STR0060));
PANEL BACK {|| .T.} NEXT {|| .T.} FINISH {|| A30Sai(lRet)} EXEC {|| .T.}
//"Batimento de Caixa" ### "Informe abaixo os valores para batimento do caixa."
@ 010,050 TO 133,247 OF oWizard:oMPanel[3] PIXEL

// Painel 4 - Critica de fechamento
CREATE PANEL oWizard HEADER OemToAnsi(STR0013) MESSAGE OemToAnsi(STR0014);
PANEL BACK {|| .T.} NEXT {|| .T.} FINISH {|| A30Sai(lRet)} EXEC {|| .T.}
//"Critica de Fechamento" ### "Imprime o relatorio de critica de fechamento ?"
@ 010,050 TO 125,235 OF oWizard:oMPanel[4] PIXEL
@ 020,057 RADIO _oCritFch VAR _nCritFch 3D SIZE 130,10 PROMPT OemToAnsi(STR0015),OemToAnsi(STR0016) ;
OF oWizard:oMPanel[4] PIXEL		//"Sim" ### "Nao"

// Painel 5 - Sangria
CREATE PANEL oWizard HEADER OemToAnsi(STR0017) MESSAGE OemToAnsi(STR0018);
PANEL BACK {|| .T.} NEXT {|| A30Val("8") } FINISH {|| A30Sai(lRet)} EXEC {|| .T.}
//PANEL BACK {|| .T.} NEXT {|| .T.} FINISH {|| A30Sai(lRet)} EXEC {|| .T.}
//"Sangria de Caixa" ### "Para registrar sangrias (retirada de numerario) pressione o botao [INCLUIR]."
@ 003,050 SAY OemToAnsi(STR0019) OF oWizard:oMPanel[5] PIXEL		//"Sangrias efetuadas no caixa:"
@ 010,050 TO 133,247 OF oWizard:oMPanel[5] PIXEL

//Funcao para montar ListBox da Sangria, TEVE QUE SER COLOCADO AQUI PORQUE NO NEXT DA JANELA
//ANTERIOR NAO ESTAVA EXIBINDO O ListBox
MontaSan()

// Painel 6 - Acumulados diarios
CREATE PANEL oWizard HEADER OemToAnsi(STR0020) MESSAGE OemToAnsi(STR0021);
PANEL BACK {|| .T.} NEXT {|| IIF(_lImpFis,.T.,(oWizard:NPanel:=8,.T.))} FINISH {|| A30Sai(lRet)} EXEC {|| .T.}
//"Acumulados Diarios" ### "Executa o processamento dos acumulados diarios ?"
@ 010,050 TO 125,235 OF oWizard:oMPanel[6] PIXEL
@ 020,057 RADIO _oAcuDiario VAR _nAcuDiario 3D SIZE 130,10 PROMPT OemToAnsi(STR0015),OemToAnsi(STR0016) ;
OF oWizard:oMPanel[6] PIXEL		//"Sim" ### "Nao"

// Painel 7 - Leitura X
CREATE PANEL oWizard HEADER OemToAnsi(STR0022) MESSAGE OemToAnsi(STR0023);
PANEL BACK {|| .T.} NEXT {|| A30Val("4") } FINISH {|| A30Sai(lRet)} EXEC {|| .T.}
//"Leitura X" ### "Deseja efetuar a Leitura X da impressora fiscal ?"
@ 010,050 TO 125,235 OF oWizard:oMPanel[7] PIXEL
@ 020,057 RADIO _oLeituraX VAR _nLeituraX 3D SIZE 130,10 PROMPT OemToAnsi(STR0015),OemToAnsi(STR0016);
OF oWizard:oMPanel[7] PIXEL		//"Sim" ### "Nao"

// Painel 8 - Reducao Z
CREATE PANEL oWizard HEADER OemToAnsi(STR0024) MESSAGE OemToAnsi(STR0025);
PANEL BACK {|| .T.} NEXT {|| (A30Val("2") .And. A30Val("5") .And. A30Val("6")) } FINISH {|| A30Sai(lRet)} EXEC {|| .T.}
//"Reducao Z" ### "Deseja efetuar a Reducao Z da impressora fiscal ?"
@ 010,050 TO 125,235 OF oWizard:oMPanel[8] PIXEL
@ 020,057 RADIO _oReducaoZ VAR _nReducaoZ 3D ON CHANGE ReducaoZ(_nReducaoZ) SIZE 130,10 PROMPT OemToAnsi(STR0015),OemToAnsi(STR0016);
OF oWizard:oMPanel[8] PIXEL		//"Sim" ### "Nao"
@ 060,057 SAY _oSay1 PROMPT OemToAnsi(STR0026) Size 170,035 OF oWizard:oMPanel[8] PIXEL
//"Lembre-se que se voce executar a Reducao Z nenhuma venda podera ser registrada nesta impressora ate o dia seguinte." 

//monta o que sera exibido no ON CHANGE
ReducaoZ(_nReducaoZ)

//No avancar confirmar se quer mesmo emitir a Reducao Z

// Painel 9 - Tela de finalizacao do Wizard
CREATE PANEL oWizard HEADER OemToAnsi(STR0027) MESSAGE OemToAnsi(STR0028);
PANEL BACK {|| IIF(_lImpFis,.T.,(oWizard:NPanel:=7,.T.))} NEXT {|| .T. } FINISH {|| lRet:=A30Fim() } EXEC {|| .T.}
//"Finalizar" ### "Para confirmar os processos de fechamento ou troca de turno de caixa clique em Finalizar"
@ 010,050 TO 125,235 OF oWizard:oMPanel[9] PIXEL
@ 020,057 Say OemToAnsi(STR0029) Size 180,30 Of oWizard:oMPanel[9] PIXEL	
//"Parabens! Voce terminou os procedimentos para fechamento ou troca de turno de caixa do KRMS."
@ 050,170 BitMap _oBitMap RESNAME "MP8PHOTO.JPG" Size 60,70 Of oWizard:oMPanel[9] PIXEL	 NOBORDER

ACTIVATE WIZARD oWizard CENTERED VALID {|| A30Sai(lRet)}

If lRet	// Caso tenha confirmado inicia processo de abertura do caixa
	LjMsgRun(OemToAnsi(STR0030),,{|| A30Grava()})
	//"Aguarde efetuando processos de fechamento ou troca de turno do caixa...."
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A30Fim   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 03/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagem para confirmar atualizacao da configuracao.        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A30Fim()

If MsgNoYes(OemToAnsi(STR0031),OemToAnsi(STR0000))
	//"Se voce confirmar os procedimentos de fechamento ou troca de turno de caixa serao efetuados."+CHR(13)+"Confirma ? " ### "Atencao!"
	Return(.T.)	
EndIf	

Return(.F.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A30Val   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os campos que estao em branco.							  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A30Val(_cTp)

Do Case
	//Valida se pode abrir o caixa
	Case _cTp == "1"		
		If _cFechCaixa == "N"
			MsgInfo(OemToAnsi(STR0032),OemToAnsi(STR0000))	//"Usuario sem permissao para fechar o caixa." ### "Atencao!"
			Return(.F.)
		ElseIf _cFechCaixa == "X" .And. !_lLibFch
			_lLibFch   := KSenhaU(STR0033,.T.)		//"E necessario informar a senha do superior do caixa"
	    	Return(_lLibFch)
		EndIf

	//Valida se pode usar impressora fiscal para efetuar a Reducao Z		
	Case _cTp == "2"		
		If _cUsaFiscal	== "N" .And. _nReducaoZ == 1
			MsgInfo(OemToAnsi(STR0034),OemToAnsi(STR0000))	
			//"Usuario sem permissao para utilizar impressora fiscal." ### "Atencao!"
			Return(.F.)			
		ElseIf _cUsaFiscal	== "X" .And. _nReducaoZ == 1 .And. !_lLibFis
			_lLibFis := KSenhaU(STR0033,.T.)  //"E necessario informar a senha do superior do caixa"
	    	Return(_lLibFis)
		EndIf

	//Valida se pode usar impressora fiscal e efetuar leitura X		
	Case _cTp == "4"		
		If _cUsaFiscal	== "N" .And. _nLeituraX == 1
			MsgInfo(OemToAnsi(STR0034),OemToAnsi(STR0000))	
			//"Usuario sem permissao para utilizar impressora fiscal." ### "Atencao!"
			Return(.F.)			
		ElseIf _cUsaFiscal	== "X" .And. _nLeituraX == 1 .And. !_lLibFis
			_lLibFis := KSenhaU(STR0033,.T.) //"E necessario informar a senha do superior do caixa"
	    	Return(_lLibFis)
		EndIf

	//Valida se pode usar impressora fiscal para efetuar a Reducao Z		
	Case _cTp == "5"		
		If _cReducaoZ	== "N" .And. _nReducaoZ == 1
			MsgInfo(OemToAnsi(STR0035),OemToAnsi(STR0000))		
			//"Usuario sem permissao para efetuar Reducao Z." ### "Atencao!"
			Return(.F.)			
		ElseIf _cReducaoZ	== "X" .And. _nReducaoZ == 1 .And. !_lLibReZ
			_lLibReZ := KSenhaU(STR0033,.T.)	//"E necessario informar a senha do superior do caixa"
	    	Return(_lLibReZ)
		EndIf

	//Confirmar se quer mesmo emitir a Reducao Z
	Case _cTp == "6" .And. _nReducaoZ == 1
		If !MsgYesNo(OemToAnsi(STR0036),OemToAnsi(STR0000))		//"Deseja mesmo emitir a Reducao Z ?" ### "Atencao!"
			Return(.F.)
		Else
			Return(.T.)		
		EndIf

	Case _cTp == "7"
		_lFecha := .T.
		If !Empty(_dDataFch) .And. _dDataFch == dDataBase
			If !MsgYesNo(OemToAnsi(STR0037),OemToAnsi(STR0000))
				//"O caixa ja esta fechado nesta data."+CHR(13)+"Confirma novo fechamento ?" ### "Atencao!"
				_lFecha := .F.					
				Return(.F.)
			EndIf
		ElseIf Empty(_dDataAbr) .Or. _dDataAbr # dDataBase
			MsgInfo(OemToAnsi(STR0038),OemToAnsi(STR0000))
			//"O caixa nao esta aberto nesta data."+CHR(13)+"Primeiro efetue a abertura do caixa." ### "Atencao!"
			_lFecha := .F.
			Return(.F.)
		EndIf

					
EndCase

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerCaixa ³ Autor ³Ronaldo Ricardo        ³ Data ³ 03/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Buscar dados do caixa.												  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerCaixa()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicao das permissoes do caixa na variavel cStrAcesso		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//  1 - Analise de credito   Verificacao do caixa se tem analise de credito 
//  2 - Usa TEF              Caixa tem acesso a utilizar o sistema de TEF   
//  3 - Usa Imp. Fiscal      Caixa tem acesso a utilizar Impressora Fiscal  
//  4 - Supervisão Caixa     Acesso para abrir e fechar o caixa             
//  5 - Sangria/Troco        Acesso para fazer sangria e entrada de troco   
//  6 - Redução Z            Acesso para fazer Redução Z                    
//  7 - Cancelamento Item    Acesso para cancelar item                      
//  8 - Cancelamento Cupom   Acesso para cancelar o cupom                   
//  9 - Alterar parcelas     Acesso para alterar parcelas na venda balc„o   
// 10 - Saida do Atendimento Acesso para sair da tela de Atendimento  --- OUTRO MODULO
// 11 - Efetuar Descontos    Acesso para efetuar descontos
// 12 - Funções FrontLoja    Acesso para acessar a tecla de funções (F12)   --- FRONT LOJA
// 13 - Abertura de Gaveta   Acesso para abrir Gaveta
// 14 - Atualizacao Geral Check-Out Acesso para realizar atualizacao geral no Check-Out --- FRONT LOJA

If cMoeda#'01' .and. cPaisLoc<>"BRA"
	cAgCx := Alltrim(GetMV("MV_SIMB"+AllTrim(Str(Val(cMoeda)))))
Else     
	cAgCx := "."
EndIf	

If !Empty(_cCaixa)

	//Posicionar no caixa do SA6
	DbSelectArea("SA6")
	DbSetOrder(1)
	DbSeek(xFilial("SA6")+AllTrim(_cCaixa)+cAgCx)
	_cHoraAbr := SA6->A6_HORAABR
	_dDataAbr := SA6->A6_DATAABR
	_cHoraFch := SA6->A6_HORAFCH
	_dDataFch := SA6->A6_DATAFCH
	cCaixa    := _cCaixa
	cAgCx		 := SA6->A6_AGENCIA
	cNomeCx	 := SA6->A6_NOME
	
	//Busca Nome
	_cNomCaixa  := IIf(Empty(_cCaixa),Space(15),Tabela("23",_cCaixa)+Space(15-Len(Tabela("23",_cCaixa))))

	//Verificar se permite usar impressora fiscal
	_cUsaFiscal := SubStr(cStrAcesso,3,1)

	//Verificar se permite abrir o caixa
	_cFechCaixa := SubStr(cStrAcesso,4,1)
	
	//Verificar se permite informar a sangria
	_cSangria     := SubStr(cStrAcesso,5,1)

	//Verificar se permite efetuar Reducao Z
	_cReducaoZ  := SubStr(cStrAcesso,6,1)
	
	//Verifica se a estacao possui impressora fiscal
	_lImpFis    := IIF(Len(Alltrim(LjGetStation("IMPFISC")))==0,.F.,.T.)

EndIf

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A30Grava ³ Autor ³Ronaldo Ricardo        ³ Data ³ 03/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao efetuar os procedimentos de abertura do caixa.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A30Grava()

Local _nY

//Os paineis sao gravados fora de ordem para que o relatorio e os
//processos de fechamento estejam corretos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 3 - Batimento de caixa			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCols) > 0
	DbSelectArea("PB6")	// Tabela de Batimentos
	DbSetOrder(2)		// Ordem: Codigo+Data de Fechamento+Moeda+Forma
	If DbSeek(xFilial("PB6")+_cCaixa+DTOS(dDataBase))
		Kx200Grava("A")		//Se for alteracao
	Else
		Kx200Grava("I")		//Se for inclusao
   EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 5 - Sangria						   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(_aSangrias) > 0
	DbSelectArea("SA6")
	DbSetOrder(1)
	DbSeek(xFilial("SA6")+AllTrim(_cCaixa)+cAgCx)
	
	For _nY := 1 to Len(_aSangrias)
		If !_aSangrias[_nY,1] == NIL
			Grava261(_aSangrias[_nY,1],_aSangrias[_nY,2],_aSangrias[_nY,9],;
                       _aSangrias[_nY,6],_aSangrias[_nY,8],_aSangrias[_nY,8])		
		EndIf	
	Next _nY
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 6 - Acumulados diarios				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nAcuDiario == 1
	Lj320Processa(dDataBase,.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 4 - Critica de fechamento		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nCritFch == 1
   
	//Ajusta os parametros
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("KEX150" + "01")
	   If RecLock("SX1",.F.)
	      Replace X1_CNT01 with _cCaixa
		   MsUnlock()      
	   Endif
	Endif
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("KEX150" + "02")
	   If RecLock("SX1",.F.)
	      Replace X1_CNT01 with "'" + DTOC(dDataBase) + "'"
		   MsUnlock()      
	   Endif
	Endif

	//Executa chamada para o relatorio
	KEXR150()
			
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 7 - Leitura X						   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lImpFis .And. _nLeituraX == 1 .And. (_lLibFis .Or. _cUsaFiscal	== "S")
	IFLeituraX(nHdlECF)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 8 - Reducao Z							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lImpFis .And. _nReducaoZ == 1 .And. (_lLibFis .Or. _cUsaFiscal	== "S")
	If _lLibReZ .Or. _cReducaoZ == "S"
		Lj160Leitura()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 2 - Efetua Fechamento do caixa  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lFecha .And. (_lLibFch .Or. _cFechCaixa == "S")
	CX_ABRE_FECHA(_cCaixa,"F")
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaBat ³ Autor ³Ronaldo Ricardo        ³ Data ³ 04/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para montar tela do batimento de caixa.			  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaBat()

Local nOpc 		:= 1
Local _nY

Private aRotina     := {{,,0,4}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se ja existir o acols nao monta a tela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aCols) == 0) .or. (cPaisLoc#"BRA" .and. cMoedaAnt#cMoeda)

	If cMoedaAnt # cMoeda
		cMoedaAnt := cMoeda	
	EndIf
	
	DbSelectArea("PB6")	// Tabela de Batimentos
	DbSetOrder(2)		// Ordem: Codigo+Data de Fechamento+Moeda+Forma
	If DbSeek(xFilial("PB6")+_cCaixa+DTOS(dDataBase))
		_cTipBat := "A"
		
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³Verifica a liberacao da alteracao ³
		// ³do batimento,atraves do conteudo  ³
		// ³do parametro MV_KALTBAT, sendo :  ³
		// ³	 "B" - bloqueia alteracao  	  ³
		// ³	 "S" - solicita senha		  ³
		// ³	 "N" - nao solicita senha     ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//		If Len(cMestra) == 0
//			cMestra := aConfig()[1]
//		EndIf
		
		If PswAdmin(,,__cUserId) != 0
			If cKAltBat == "B"
				@ 020,057 Say OemToAnsi(STR0039) Of oWizard:oMPanel[3] PIXEL
				//"A opcao de alteracao so e permitida para o administrador."
				@ 035,057 Say OemToAnsi(STR0040) Of oWizard:oMPanel[3] PIXEL
				//"Solicite ao administrador que efetue a manutencao pela "
				@ 050,057 Say OemToAnsi(STR0041If(cPaisLoc<>"GUA",STR0041,STR0061)) Of oWizard:oMPanel[3] PIXEL
				//"rotina Batimento de caixa do menu."
				Return(.T.)
			ElseIf cKAltBat == "S"
				If !KSenhaU(STR0042,.F.)
					//"Para alterar o batimento e necessario a senha do Superior ou Administrador!"
					Return(.T.)
				EndIf
			EndIf
		EndIf
	Else
		_cTipBat := "I"
	Endif

	_aSangrias  := {{NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL}}
	nValor      := 0
	nVlTotal    := 0
		aCols   := {}
		aHeader := {}
	_aDataDia 	:= {}
	_aDuplicata := {}
	_aCreditoV 	:= {}
	_aDevolucoes:= {}
	_aOutros 	:= {}	
	
	//Verifica movimento do caixa	
	If Kx200aCH(_cTipBat,@_aDataDia,@_aDuplicata,@_aCreditoV,@_aDevolucoes,@_aOutros)	

		//Se for alteracao ja calcula o valor digitado
		If _cTipBat == "A"
			For _nY := 1 To Len(aCols)
				If !aCols[_nY,1] $ "DEV|CRD"
					nVltotal	:= nVlTotal + 	aCols[_nY,3]
				Endif
			Next _nY
		EndIf

		//Monta tela para informar batimento de caixa		
		@ 003,050 SAY OemToAnsi(STR0043) OF oWizard:oMPanel[3] PIXEL	
		//"Informe o valor correspondente a cada uma das formas de pagamento abaixo:"
			
		@ 020,055 SAY OemToAnsi(STR0044) OF oWizard:oMPanel[3] PIXEL		//"CAIXA"
		@ 019,075 GET cCaixa  WHEN .F. SIZE 20,8 OF oWizard:oMPanel[3] PIXEL
		@ 019,100 GET cNomeCx WHEN .F. SIZE 50,8 OF oWizard:oMPanel[3] PIXEL
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
			@ 020,190 SAY OemToAnsi(STR0045) OF oWizard:oMPanel[3] PIXEL		//"Moeda"
			@ 019,210 GET cAgCx WHEN .F. SIZE 08,8 OF oWizard:oMPanel[3] PIXEL
		EndIf
		
		oGet:=MsGetDados():New(032,052,120,245,nOpc,,,"",.F.,{"PB6_VDIGIT"},,,,,,,,oWizard:oMPanel[3])
		oGet:oBrowse:bEditCol  :={ || oGet:oBrowse:GoDown(),oGet:oBrowse:GoLeft(),oGet:LinhaOk()}
		oGet:nMax:=Len(aCols)
		
		@ 124,115 SAY OemToAnsi(STR0046) OF oWizard:oMPanel[3] PIXEL		//"Valor Total Dig."
		@ 124,155 SAY oVltotal VAR nVltotal PICTURE  PesqPict("PB6","PB6_VAPURA",_PICTURE)  SIZE 50,21  OF oWizard:oMPanel[3] PIXEL
		
	Else	//Se nao existir movimento no caixa
		@ 020,057 Say OemToAnsi(STR0047)+Alltrim(DTOC(dDatabase)) Of oWizard:oMPanel[3] PIXEL	
		//"Este caixa nao teve movimentacoes no dia : "
		@ 035,057 Say OemToAnsi(If(cPaisLoc<>"GUA",STR0048,STR0062)) Of oWizard:oMPanel[3] PIXEL
		//"Nao sera necessario informar o batimento de caixa."
	EndIf
	
EndIf

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaSan ³ Autor ³Ronaldo Ricardo        ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para montar tela das sangrias efetuadas.				  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaSan()

DEFINE SBUTTON FROM 117,055 	 	Type 4  Action (IncSan()) Enable PIXEL OF oWizard:oMPanel[5] 
DEFINE SBUTTON FROM 117,055+30 	Type 11 Action (EdiSan()) Enable PIXEL OF oWizard:oMPanel[5] 
DEFINE SBUTTON FROM 117,055+60	Type 3  Action (ExcSan()) Enable PIXEL OF oWizard:oMPanel[5] 

@ 015,055 LISTBOX _oSangrias FIELDS HEADER OemToAnsi(STR0049),OemToAnsi(STR0050),OemToAnsi(STR0051),OemToAnsi(STR0052),;
OemToAnsi(STR0053),OemToAnsi(STR0054),OemToAnsi(STR0055),OemToAnsi(STR0056) SIZE 187,100 PIXEL OF oWizard:oMPanel[5]
//"Caixa" ### "Numerario" ### "Valor" ### "Nome do cx." ### "Desc. Num." ### "Motivo" ### "Desc. Motivo" ### "Data"

_oSangrias:SetArray(_aSangrias)
_oSangrias:bLine :={ || {_aSangrias[_oSangrias:nAt,1],;
_aSangrias[_oSangrias:nAt,2],;
_aSangrias[_oSangrias:nAt,3],;
_aSangrias[_oSangrias:nAt,4],;
_aSangrias[_oSangrias:nAt,5],;
_aSangrias[_oSangrias:nAt,6],;
_aSangrias[_oSangrias:nAt,7],;
_aSangrias[_oSangrias:nAt,8]} }
_oSangrias:Refresh()
_oSangrias:SetFocus()

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IncSan   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para incluir o registro de sangria no ListBox.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IncSan()

Local _nValSan := 0
Local _cForma  := CriaVar("X5_CHAVE")
Local _cNomeFor:= CriaVar("X5_DESCRI")
Local _cCodMot   := CriaVar("X5_CHAVE")
Local _cNomeMot  := CriaVar("X5_DESCRI")
Local _nX
Local lValidaSan := .t.

//Valida o usurio pode informar Sangria
If	_cSangria == "N" //.And. _nValor > 0

	MsgInfo(OemToAnsi(STR0063),OemToAnsi(STR0000))	//"Usuario sem permissao informar sangria." ### "Atencao!"	

	lValidaSan := .f.

Endif

If lValidaSan .and. Kx261Sang(@_nValSan,.T.,_cCaixa,cAgCx,.F.,.F.,@_cForma,@_cNomeFor,@_cCodMot,@_cNomeMot,dDataBase)	//O 2o. parametro define se podera ser alterado o valor

	If _nValSan > 0
		For _nX := 1 to Len(_aSangrias)
			If _aSangrias[_nX,2] == _cForma
				MsgInfo(OemToAnsi(STR0057),OemToAnsi(STR0000))
				//"A sangria para esta forma de pagto ja foi efetuada!" ### "Atencao!"
				Return
			EndIf
		Next _nX
	
		If _aSangrias[1,1] == NIL
			_aSangrias := {{_cCaixa,_cForma,Transform(_nValSan,"@E 999,999.99"),_cNomCaixa,_cNomeFor,_cCodMot,_cNomeMot,dDataBase,_nValSan}}
		Else
			AADD(_aSangrias,{_cCaixa,_cForma,Transform(_nValSan,"@E 999,999.99"),_cNomCaixa,_cNomeFor,_cCodMot,_cNomeMot,dDataBase,_nValSan})	
		EndIf
	
		_oSangrias:SetArray(_aSangrias)
		_oSangrias:bLine :={ || {_aSangrias[_oSangrias:nAt,1],;
		_aSangrias[_oSangrias:nAt,2],;
		_aSangrias[_oSangrias:nAt,3],;
		_aSangrias[_oSangrias:nAt,4],;
		_aSangrias[_oSangrias:nAt,5],;
		_aSangrias[_oSangrias:nAt,6],;
		_aSangrias[_oSangrias:nAt,7],;
		_aSangrias[_oSangrias:nAt,8]} }
		_oSangrias:Refresh()
	EndIf
	
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EdiSan   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para editar o registro de sangria no ListBox.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EdiSan()

Local _nVal := 0

If Len(_aSangrias) > 0 .And. !_aSangrias[1,1] == NIL
	_nVal := _aSangrias[_oSangrias:nAt,9]
	If Kx261Sang(@_nVal,.T.,_aSangrias[_oSangrias:nAt,1],cAgCx,.F.,.F.,;
					@_aSangrias[_oSangrias:nAt,2],@_aSangrias[_oSangrias:nAt,5],;
					@_aSangrias[_oSangrias:nAt,6],@_aSangrias[_oSangrias:nAt,7],dDataBase,.F.)

		IF _nVal > 0
			_aSangrias[_oSangrias:nAt,3] := Transform(_nVal,"@E 999,999.99")
			_aSangrias[_oSangrias:nAt,9] := _nVal
		
			_oSangrias:SetArray(_aSangrias)
			_oSangrias:bLine :={ || {_aSangrias[_oSangrias:nAt,1],;
			_aSangrias[_oSangrias:nAt,2],;
			_aSangrias[_oSangrias:nAt,3],;
			_aSangrias[_oSangrias:nAt,4],;
			_aSangrias[_oSangrias:nAt,5],;
			_aSangrias[_oSangrias:nAt,6],;
			_aSangrias[_oSangrias:nAt,7],;
			_aSangrias[_oSangrias:nAt,8]} }
			_oSangrias:Refresh()		
		EndIf
	EndIf	
EndIf	

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ExcSan   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para excluir o registro de sangria no ListBox.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExcSan()

Local _nVal := 0

If Len(_aSangrias) > 0 .And. !_aSangrias[1,1] == NIL
	_nVal := _aSangrias[_oSangrias:nAt,9]
	If Kx261Vis(.T.,_nVal,_aSangrias[_oSangrias:nAt,1],_aSangrias[_oSangrias:nAt,4],;
				cAgCx,_aSangrias[_oSangrias:nAt,2],_aSangrias[_oSangrias:nAt,5],;
				_aSangrias[_oSangrias:nAt,6],_aSangrias[_oSangrias:nAt,7],_aSangrias[_oSangrias:nAt,8])

		//Deleta item do acols
		Adel( _aSangrias, _oSangrias:nAt )
		Asize( _aSangrias, (Len(_aSangrias) - 1))
		If Len(_aSangrias) == 0
			_aSangrias := {{NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL}}		
		EndIf

		_oSangrias:SetArray(_aSangrias)
		_oSangrias:bLine :={ || {_aSangrias[_oSangrias:nAt,1],;
		_aSangrias[_oSangrias:nAt,2],;
		_aSangrias[_oSangrias:nAt,3],;
		_aSangrias[_oSangrias:nAt,4],;
		_aSangrias[_oSangrias:nAt,5],;
		_aSangrias[_oSangrias:nAt,6],;
		_aSangrias[_oSangrias:nAt,7],;
		_aSangrias[_oSangrias:nAt,8]} }
		_oSangrias:Refresh()			
	EndIf
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A30Sai   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagem para confirmar saida do assistente.        		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A30Sai(_lConfirma)

If _lConfirma		//Se confimou gravacao sai do assistente
	Return(.T.)		
Else
	If MsgNoYes(OemtoAnsi(STR0058),OemToAnsi(STR0000))
		//"Confirma saida do assistente ?" ### "Atencao!"
		Return(.T.)	
	EndIf	
EndIf

Return(.F.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReducaoZ ³ Autor ³Ronaldo Ricardo        ³ Data ³ 24/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o que sera exibido no SIM da Reducao Z.			   	  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReducaoZ(_nIt)

If _nIt == 1
	_oSay1:Show()	
Else
	_oSay1:Hide()
EndIf

Return