#include "apwizard.ch"
#include "fivewin.ch"
#include "KEXAA20.CH"
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KEXAA20  ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de abertura de caixa.							  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXAA20()                               				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³16.05.05³082007³No Assistente de Abertura do Caixa Campo  ³±±
±±³            ³        ³      ³E5_TIPODOC devera estar Nulo e nao TR como³±±
±±³            ³        ³      ³no padrao.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Function KEXAA20()

Local lRet:=.F.
Local _lAllAcesso := .F.
Local _oAllAcesso
Local _oCaixa, _oNomCaixa, _oLeituraX, _oGaveta, _oMoeda, _oValor

Private oWizard
Private _cCaixa 	 := xNumCaixa()
Private _cNomCaixa := Space(15), _cAbreCaixa := Space(1)
Private _nLeituraX := 2
Private _nGaveta   := 2
Private _cAbreGaveta:= Space(1)
Private _cMoeda    := IIF(cPaisLoc=="BRA","M1","01")
Private _nValor    := 0
Private _cTroco 	 := Space(1)
Private _cUsaFiscal:= Space(1)
Private _lImpFis   := .F.
Private _lGaveta   := .F.
Private _lLibAbr   := .F., _lLibTro := .F., _lLibGav := .F., _lLibFis := .F.
Private _cHoraAbr, _dDataAbr, _cHoraFch, _dDataFch
Private _lAbre := .T.
Private _cAgencia := "."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Veriricar se o usuario e um caixa		  ³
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados do caixa						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
VerCaixa()

// Painel 1 - Tela inicial do Wizard
DEFINE WIZARD oWizard TITLE OemToAnsi(STR0003) HEADER OemToAnsi(STR0004) MESSAGE " " ;
TEXT OemToAnsi(STR0005)+CHR(13)+CHR(13)+OemToAnsi(STR0006) PANEL NEXT {|| .T.} FINISH {|| .T.}
//"Assistente de abertura de caixa" ### "Processo de abertura de caixa do KRMS" ###
//"Este assistente ira ajuda-lo a executar os processos de abertura de caixa do KRMS para inicio das operacoes de venda."
//"Clique em avancar para iniciar o assistente"

// Painel 2 - Selecao do caixa
CREATE PANEL oWizard HEADER OemToAnsi(STR0007) MESSAGE OemToAnsi(STR0008);
PANEL BACK {|| .T.} NEXT {|| (A20Val("6") .And. A20Val("1") .And. A20Val("5") .And. IIF(_lImpFis,.T.,(oWizard:NPanel:=3,.T.))) } ;
FINISH {|| A20Sai(lRet)} EXEC {|| .T.}
//"Abertura do caixa" ### "Sera efetuada a abertura do caixa :"
@ 010,050 TO 125,235 OF oWizard:oMPanel[2] PIXEL
@ 020,057 Say OemToAnsi(STR0009) Of oWizard:oMPanel[2] PIXEL		//"Caixa : "
@ 018,080 MsGet _oCaixa VAR _cCaixa When .F. Size 20,8 Of oWizard:oMPanel[2] PIXEL
@ 035,057 Say OemToAnsi(STR0010) Of oWizard:oMPanel[2] PIXEL		//"Nome  : "
@ 033,080 MsGet _oNomCaixa VAR _cNomCaixa When .F. Size 50,8 Of oWizard:oMPanel[2] PIXEL

// Painel 3 - Leitura X
CREATE PANEL oWizard HEADER OemToAnsi(STR0011) MESSAGE OemToAnsi(STR0012);
PANEL BACK {|| .T.} NEXT {|| A20Val("4") } FINISH {|| A20Sai(lRet)} EXEC {|| .T.}
//"Leitura X" ### "Deseja efetuar a Leitura X da impressora fiscal ?"
@ 010,050 TO 125,235 OF oWizard:oMPanel[3] PIXEL
@ 020,057 RADIO _oLeituraX VAR _nLeituraX 3D SIZE 130,10 PROMPT OemToAnsi(STR0013),OemToAnsi(STR0014) ;
OF oWizard:oMPanel[3] PIXEL	//"Sim" ### "Nao"

// Painel 4 - Entrada de troco
CREATE PANEL oWizard HEADER OemToAnsi(STR0015) MESSAGE OemToAnsi(STR0016);
PANEL BACK {|| IIF(_lImpFis,.T.,(oWizard:NPanel:=3,.T.))} NEXT {|| A20Val("2") } FINISH {|| A20Sai(lRet)} EXEC {|| .T.}
@ 010,050 TO 125,235 OF oWizard:oMPanel[4] PIXEL
@ 020,057 Say OemToAnsi(STR0009) + _cCaixa Of oWizard:oMPanel[4] PIXEL	//"Caixa : "
@ 035,057 Say OemToAnsi(STR0017) + DTOC(dDataBase) Of oWizard:oMPanel[4] PIXEL		//"Data  : "
@ 050,057 Say OemToAnsi(STR0018) of oWizard:oMPanel[4] PIXEL		//"Moeda : "
@ 049,080 MsGet _oMoeda VAR _cMoeda F3 "K5" Valid(NaoVazio() .And.  ExistCpo("SX5","K5"+_cMoeda)) When ( cPaisLoc<>"BRA" .and. MoedaAti()>1 ) Picture "@!" Size 20,8 Of oWizard:oMPanel[4] PIXEL
@ 065,057 Say OemToAnsi(STR0019) Of oWizard:oMPanel[4] PIXEL		//"Valor : "

If cPaisLoc == "BRA"
   @ 064,080 MsGet _oValor VAR _nValor Valid Positivo() Picture "@E 999,999.99" Size 30,8 Of oWizard:oMPanel[4] PIXEL
Else 
   @ 064,080 MsGet _oValor VAR _nValor Valid Positivo() Picture PesqPict("SE5","E5_VALOR",14,Val(_cMoeda)) Size 60,8 Of oWizard:oMPanel[4] PIXEL
EndIf   

// Painel 5 - Tela de finalizacao do Wizard
CREATE PANEL oWizard HEADER OemToAnsi(STR0020) MESSAGE OemToAnsi(STR0021);
PANEL BACK {|| .T.} NEXT {|| .T. } FINISH {|| lRet:=A20Fim() } EXEC {|| .T.}
@ 010,050 TO 125,235 OF oWizard:oMPanel[5] PIXEL
@ 020,057 Say OemToAnsi(STR0022) Size 180,30 Of oWizard:oMPanel[5] PIXEL		//"Parabens! Voce terminou os procedimentos para abertura de caixa do KRMS."
@ 050,170 BitMap _oBitMap RESNAME "MP8PHOTO.JPG" Size 60,70 Of oWizard:oMPanel[5] PIXEL	 NOBORDER

ACTIVATE WIZARD oWizard CENTERED VALID {|| A20Sai(lRet)}

If lRet	// Caso tenha confirmado inicia processo de abertura do caixa
	LjMsgRun(OemToAnsi(STR0031),,{|| A20Grava()})		
	//"Aguarde efetuando processos de abertura do caixa...."
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A20Fim   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagem para confirmar atualizacao da configuracao.        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A20Fim()

If MsgNoYes(OemToAnsi(STR0023),OemToAnsi(STR0000))	
	//"Se voce confirmar os procedimentos de abertura de caixa serao efetuados."+CHR(13)+	"Confirma ? " ### "Atencao!"
	Return(.T.)	
EndIf	

Return(.F.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A20Val   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os campos que estao em branco.						  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³13.06.05³082880³Criada Permissao 16 - Reabertura de Caixa ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A20Val(_cTp)                    

Local lRet:= .T. //variavel de retorno da funcao           

Do Case
	//Valida se pode abrir o caixa
	Case _cTp == "1"		
		If _cAbreCaixa == "N"
			MsgInfo(OemToAnsi(STR0024),OemToAnsi(STR0000))	//"Usuario sem permissao para abrir o caixa." ### "Atencao!"
			lRet:= .F.
		ElseIf _cAbreCaixa == "X" .And. !_lLibAbr
			_lLibAbr   := KSenhaU(STR0025,.T.)	//"E necessario informar a senha do superior do caixa"
	    	lRet       := _lLibAbr
		Endif
		
	//Valida se pode informar o troco		
	Case _cTp == "2"		
		If	_cTroco == "N" .And. _nValor > 0
			MsgInfo(OemToAnsi(STR0026),OemToAnsi(STR0000))	//"Usuario sem permissao informar troco." ### "Atencao!"	
			lRet:= .F.
		ElseIf _cTroco == "X" .And. _nValor > 0 .And. !_lLibTro
			_lLibTro := KSenhaU(STR0025,.T.)	//"E necessario informar a senha do superior do caixa"
	    	lRet     :=_lLibTro
		Endif
		
	//Valida se pode usar impressora fiscal 		
	Case _cTp == "4"		
		If _cUsaFiscal	== "N" .And. _nLeituraX == 1
			MsgInfo(OemToAnsi(STR0027),OemToAnsi(STR0000)) 
			//"Usuario sem permissao para utilizar impressora fiscal." ### "Atencao!"
			lRet:= .F.
		ElseIf _cUsaFiscal	== "X" .And. _nLeituraX == 1 .And. !_lLibFis
			_lLibFis := KSenhaU(STR0025,.T.)	//"E necessario informar a senha do superior do caixa"
	    	lRet     := _lLibFis
		Endif

	//Valida horario de abertura do caixa
	Case _cTp == "5"		
		If _dDataAbr > dDataBase .And. _cHoraAbr > SubStr(Time(),1,5)
			Help(" ",1,"LJHORAABR")
			lRet:= .F.		
		Endif
	
	Case _cTp == "6"
		_lAbre := .T.
		If !Empty(_dDataAbr) .And. _dDataAbr == dDataBase
			If !MsgYesNo(OemToAnsi(STR0028),OemToAnsi(STR0000))
				//"O caixa ja esta aberto nesta data."+CHR(13)+"Confirma reabertura ?" ### "Atencao!"
				_lAbre := .F.			
				lRet   := .F.
			ElseIf !KA20VerPermis()       
	    		MsgInfo(OemToAnsi(STR0024),OemToAnsi(STR0000))	//"Usuario sem permissao para abrir/reabrir o caixa." ### "Atencao!"
	    		_lAbre := .F.			
				lRet   := .F.
			Endif          
		ElseIf !Empty(_dDataFch) .And. (_dDataFch == dDataBase) .and. !Empty(SA6->A6_USERLGA)
			If !MsgYesNo(OemToAnsi(STR0029),OemToAnsi(STR0000))
				//"O caixa ja foi fechado nesta data."+CHR(13)+"Confirma reabertura ?" ### "Atencao!"
				_lAbre := .F.
				lRet   := .F.
			ElseIf !KA20VerPermis()
   			    MsgInfo(OemToAnsi(STR0024),OemToAnsi(STR0000))	//"Usuario sem permissao para abrir/reabrir o caixa." ### "Atencao!"
				_lAbre := .F.			
				lRet   := .F.			
			Endif
			
		Endif
		
Endcase

Return(lRet)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerCaixa ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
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

If !Empty(_cCaixa)

	//Posicionar no caixa do SA6
	DbSelectArea("SA6")
	DbSetOrder(1)
	DbSeek(xFilial("SA6")+AllTrim(_cCaixa))
	_cHoraAbr := SA6->A6_HORAABR
	_dDataAbr := SA6->A6_DATAABR
	_cHoraFch := SA6->A6_HORAFCH
	_dDataFch := SA6->A6_DATAFCH
	
	//Busca Nome
	_cNomCaixa  := IIf(Empty(_cCaixa),Space(15),Tabela("23",_cCaixa)+Space(15-Len(Tabela("23",_cCaixa))))

	//Verificar se permite usar impressora fiscal
	_cUsaFiscal := SubStr(cStrAcesso,3,1)

	//Verificar se permite abrir o caixa
	_cAbreCaixa := SubStr(cStrAcesso,4,1)
	
	//Verificar se permite informar o troco
	_cTroco     := SubStr(cStrAcesso,5,1)

	//Verificar se permite abrir gaveta
	_cAbreGaveta:= SubStr(cStrAcesso,13,1)

	//Verifica se a estacao possui impressora fiscal
	_lImpFis    := IIF(Len(Alltrim(LjGetStation("IMPFISC")))==0,.F.,.T.)

	//Verifica se a estacao possui gaveta
	_lGaveta    := IIF(Len(Alltrim(LjGetStation("LG_GAVETA")))==0,.F.,.T.)

EndIf

Return(.T.)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A20Grava ³ Autor ³Ronaldo Ricardo        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao efetuar os procedimentos de abertura do caixa.		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A20Grava()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 2 - Efetua abertura do caixa    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lAbre .And. (_lLibAbr .Or. _cAbreCaixa == "S")
	CX_ABRE_FECHA(_cCaixa,"A")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 3 - Leitura X						   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lImpFis .And. _nLeituraX == 1 .And. (_lLibFis .Or. _cUsaFiscal	== "S")
	IFLeituraX(nHdlECF)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do painel 4 - Entrada de troco			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nValor > 0 .And. (_lLibTro .Or. _cTroco == "S")

	If _cMoeda#'01' .and. cPaisLoc<>"BRA"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria o caixa referente a moeda escolhida caso este ainda nao exista ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		VerifCaixa(Val(_cMoeda),xNumCaixa())

		_cAgencia := Alltrim(GetMV("MV_SIMB"+AllTrim(Str(Val(_cMoeda)))))
	EndIf
	
	DbSelectArea("SA6")	// Arquivo de bancos
	DbSetOrder(1)		// Ordem: Codigo+Agencia+Conta
	DbSeek(xFilial("SA6")+_cCaixa+_cAgencia)
	
	DbSelectArea("SE5")
	RecLock("SE5",.T.)
	SE5->E5_FILIAL		:= xFilial("SE5")
	SE5->E5_DATA		:= dDataBase
	SE5->E5_MOEDA		:= _cMoeda
	SE5->E5_VALOR		:= _nValor
	If cPaisLoc == "BRA"
		SE5->E5_NATUREZ	:= "TROCO"
	Else
		SE5->E5_NATUREZ	:= "VUELTO"
	EndIf
//	SE5->E5_TIPODOC     := "TR"
	SE5->E5_BANCO		:= SA6->A6_COD
	SE5->E5_AGENCIA	:= SA6->A6_AGENCIA
	SE5->E5_CONTA		:= SA6->A6_NUMCON
	SE5->E5_VENCTO		:= dDatabase
	SE5->E5_RECPAG		:= "R"   
	
	If cPaisLoc <> "BRA"
		SE5->E5_VLMOED2	:= xMoeda(SE5->E5_VALOR,Max(SA6->A6_MOEDA,1),1,SE5->E5_DATA)
	EndIf
	
	SE5->E5_DTDIGIT	:= dDataBase
	SE5->E5_RATEIO	:= "N"
	SE5->E5_DTDISPO	:= dDataBase
	SE5->E5_FILORIG	:= cFilAnt

	If cPaisLoc == "BRA"
		SE5->E5_MODSPB	:= "1"
	EndIf
		
	SE5->E5_NUMERO := GetSX8Num("SE5","E5_NUMERO")	
	
	MsUnlock()

	ConfirmSX8()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Saldo Bancario	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF SE5->E5_VENCTO <= SE5->E5_DATA
		AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,"+")
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime suprimento na impressora fiscal							  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If _nValor > 0 .And. _lImpFis .And. (_lLibFis .Or. _cUsaFiscal	== "S")
	
			KEXF120(_cCaixa, SA6->A6_AGENCIA, SA6->A6_NUMCON,,,,;
				   "SG",,_nValor,,,"TROCO",,,.F.)
	EndIf
	
EndIf

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A20Sai   ³ Autor ³Ronaldo Ricardo        ³ Data ³ 24/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mensagem para confirmar saida do assistente.        		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KRMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A20Sai(_lConfirma)
    
If _lConfirma		//Se confimou gravacao sai do assistente
	Return(.T.)		
Else
	If MsgNoYes(OemToAnsi(STR0030),OemToAnsi(STR0000))	
		//"Confirma saida do assistente ?" ### "Atencao!"   
		Return(.T.)	
	EndIf	
EndIf

Return(.F.)






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ MoedaAti	³ Autor ³ Marco Aurelio     	³ Data ³ 17.09.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica quantidade de moedas ativas  			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ MoedaAti()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MoedaAti()
Local nInd := 1 // Indexador de laco For/Next

For nInd :=	1	To MoedFin()
	If((Empty(GetMv("MV_MOEDA"+Ltrim(STR(nInd))))))
		Exit
	Endif
Next nX

Return (nInd-1)
                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KA20VerPermisºAutor  ³Magh Moura          º Data ³  20/06/05º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se foi criada Permissao 16 (reabertura de Caixa)  º±±
±±º          ³ no LOJA120.prw                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/



Static Function KA20VerPermis

Local aPermissao
Local lRet := .T.

                  
aPermissao:= Lj120Permi()
If aScan(aPermissao, {|x| x[1]== 16}) > 0
    If !LJProFile(16)//Permissao de Reabertura de Caixa
    	lRet   := .F.
    Endif	
Endif

Return (lRet)


