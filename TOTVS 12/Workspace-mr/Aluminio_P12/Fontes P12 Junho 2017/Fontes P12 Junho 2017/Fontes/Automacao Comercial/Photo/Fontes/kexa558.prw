#include "protheus.ch"
#include "KDialer.ch"
//#include "fivewin.ch"
#include "fileio.ch"
#include "colors.ch"
#include "ap5mail.ch"
#include "KEXA558.CH"
#define 	_CLF 	Chr(13)+Chr(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA558   บAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAxCadastro de configuracao do dialer                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS														  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA558()

// Declaracao de Variaveis
Private _oDial
Private _nConex := 0
Private _aConex := {}
Private _oConex

While .T.
	
	// Zera variaveis das conexoes
	_nConex := 0
	_aConex := {}
	_nOpc   := 0
	
	// Busca conexoes ja gravadas
	DbSelectArea("PD9")
	DbSetOrder(1)
	PD9->(DbGoTop())
	While !PD9->(Eof())
		AADD(_aConex,PD9->PD9_NOME)
		PD9->(DbSkip())
	End
	
	If Len(_aConex) > 0
		_nConex := 1
	Endif
	
	// Criacao da Interface
	DEFINE MSDIALOG _oDial TITLE OemToAnsi(STR0002) FROM 186,301 To 518,649 OF _oDial PIXEL	//"Configura็ใo das conex๕es dialup"
	@ 005,005 To 060,170 OF _oDial PIXEL
	
	@ 015,010 Say OemToAnsi(STR0003) Size 190,8 OF _oDial PIXEL		//"Cadastre as conex๕es dialup, para que as rotinas de transmis-"
	@ 025,010 Say OemToAnsi(STR0004) Size 190,8 OF _oDial PIXEL		//"sใo de arquivos, efetuem a conexใo automaticamente."
	@ 035,010 Say OemToAnsi(STR0005) Size 190,8 OF _oDial PIXEL		//"Obs.: Serao utilizadas todas as conexoes cadastradas. Caso"
	@ 045,010 Say OemToAnsi(STR0006) Size 190,8 OF _oDial PIXEL		//"uma conexao nao funcione, a proxima sera utilizada."
	
	@ 065,005 To 165,100 LABEL OemToAnsi(STR0007) OF _oDial PIXEL	//"Conex๕es existentes:"
	@ 075,010 ListBox _nConex Items _aConex Size 80,85 OF _oDial PIXEL
	
	DEFINE SBUTTON FROM 070,105 _oBut1 Type  4 ENABLE OF _oDial Action(_nOpc:=1,_oDial:End())		// Incluir
	DEFINE SBUTTON FROM 090,105 _oBut2 Type 11 ENABLE OF _oDial Action(_nOpc:=2,_oDial:End())		// Alterar
	DEFINE SBUTTON FROM 110,105 _oBut3 Type  3 ENABLE OF _oDial Action(_nOpc:=3,_oDial:End())		// Excluir
	DEFINE SBUTTON FROM 070,140 _oBut4 Type 12 ENABLE OF _oDial Action(_nOpc:=4,_oDial:End())		// Testar conexao
	_oBut4:cToolTip:= OemToAnsi(STR0039)	//"Testa conexao..."
	DEFINE SBUTTON FROM 090,140 _oBut5 Type 12 ENABLE OF _oDial Action(_nOpc:=5,_oDial:End())		// Testar conexao
	_oBut5:cToolTip:= OemToAnsi(STR0040)	//"Efetua Conexao..."
	DEFINE SBUTTON FROM 110,140 _oBut6 Type 12 ENABLE OF _oDial Action(_nOpc:=6,_oDial:End())		// Testar conexao
	_oBut6:cToolTip:= OemToAnsi(STR0041)	//"Desconecta..."
	DEFINE SBUTTON FROM 150,140 _oBut7 Type  1 ENABLE OF _oDial Action(_nOpc:=7,_oDial:End())
	_oBut7:cToolTip:= OemToAnsi(STR0042)	//"Sair"
	Activate Dialog _oDial Centered
	
	Do Case
		Case _nOpc == 1
			k558Inc()
		Case _nOpc == 2
			If Len(_aConex) > 0
				k558Alt(_nConex)
			Else
				AVISO(OemToAnsi(STR0008),OemToAnsi(STR0009),{"OK"})
				//"Sem Conexao" # "Cadastre uma conexao antes de utilizar esta opcao"
			Endif
		Case _nOpc == 3
			If Len(_aConex) > 0
				k558Exc(_nConex)
			Else
				AVISO(OemToAnsi(STR0008),OemToAnsi(STR0009),{"OK"})
				//"Sem Conexao" # "Cadastre uma conexao antes de utilizar esta opcao"
			Endif
		Case _nOpc == 4
			If Len(_aConex) > 0
				k558Tst(_nConex)
			Else
				AVISO(OemToAnsi(STR0008),OemtoAnsi(STR0009),{"OK"})
				//"Sem Conexao" # "Cadastre uma conexao antes de utilizar esta opcao"
			Endif
		Case _nOpc == 5
			If Len(_aConex) > 0 
			    _xRet := .F.
				LjMsgRun(OemtoAnsi(STR0043 + _aConex[_nConex]),OemtoAnsi(STR0044),{||_xRet:=kConect(_nConex)})
				//"Conectando a " ### "Aguarde..."
				If _xRet
					AVISO(OemToAnsi(STR0045),OemToAnsi(STR0046),{"OK"})
					//"On line" ### "Voce esta conectado!, lembre-se de desconectar posteriormente."
					Exit
				Else
					AVISO(OemToAnsi(STR0047),OemToAnsi(STR0048),{"OK"})
					//"Erro ao conectar" ### "Nao foi possivel conectar, tente novamente!"
				Endif
			Else
				AVISO(OemToAnsi(STR0008),OemtoAnsi(STR0009),{"OK"})
				//"Sem Conexao" # "Cadastre uma conexao antes de utilizar esta opcao"
			Endif
		Case _nOpc == 6
			If Len(_aConex) > 0
				_xRet := KDisconect()
				If _xRet
					AVISO(OemToAnsi(STR0049),OemToAnsi(STR0050),{"OK"})
					//"Desconectado" ### "A conexao foi desconectada com sucesso!"
				Else
					AVISO(OemToAnsi(STR0051),OemToAnsi(STR0052),{"OK"})
					//"Erro" ### "Nao foi possivel desconectar, tente novamente!"
				Endif
			Else
				AVISO(OemToAnsi(STR0008),OemtoAnsi(STR0009),{"OK"})
				//"Sem Conexao" # "Cadastre uma conexao antes de utilizar esta opcao"
			Endif
		Otherwise
			Exit
	EndCase
	
End

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK558Inc   บAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a inclusao de uma nova conexใo dial-up				  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS														  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k558Inc()

// Declara variaveis
Local _oDialInc
Local _aDevice := {}

Private _cNome := Space(50)
Private _cTele := Space(50)
Private _cDevi := Space(50)
Private _cUser := Space(50)
Private _cPass := Space(50)

// Busca devices para conexao
DialUpDevice(@_aDevice)
If Empty(Len(_aDevice))
	AVISO(OemtoAnsi(STR0010),OemtoAnsi(STR0011) + OemtoAnsi(STR0012),{"OK"})
	//"Perifericos" # "Nใo ้ possivel criar conex๕es dial-up, pois este computador nao possui " #
	//"perifericos para este tipo de conexใo."
	Return
Endif

// Cria interface
DEFINE MSDIALOG _oDialInc TITLE OemToAnsi(STR0013) FROM 186,301 To 498,649 OF _oDialInc PIXEL	//"Incluir nova conexao"
@ 005,005 To 135,170 OF _oDialInc PIXEL

@ 012,010 Say OemToAnsi(STR0014) OF _oDialInc PIXEL	//"Nome da Conexใo:"
@ 022,010 Get _cNome Picture "@!" Valid(!Empty(_cNome) .And. k558Valid(1)) Size 155,8 OF _oDialInc PIXEL
@ 037,010 Say OemToAnsi(STR0015) OF _oDialInc PIXEL	//"Device:"
@ 047,010 ComboBox _cDevi Items _aDevice Size 155,21 OF _oDialInc PIXEL
@ 062,010 Say OemToAnsi(STR0016) OF _oDialInc PIXEL	//"Telefone:"
@ 072,010 Get _cTele Valid(!Empty(_cTele)) Size 155,8 OF _oDialInc PIXEL
@ 087,010 Say OemToAnsi(STR0017) OF _oDialInc PIXEL	//"Usuแrio:"
@ 097,010 Get _cUser Valid(!Empty(_cUser)) Size 155,8 OF _oDialInc PIXEL
@ 112,010 Say OemToAnsi(STR0018) OF _oDialInc PIXEL	//"Senha:"
@ 122,010 Get _cPass Valid(!Empty(_cPass)) PASSWORD Size 155,8 OF _oDialInc PIXEL

DEFINE SBUTTON FROM 142,110 _oButton Type  1 ENABLE OF _oDialInc Action(k558Grv(),_oDialInc:End())		// Salvar
DEFINE SBUTTON FROM 142,140 _oButton Type  2 ENABLE OF _oDialInc Action (_oDialInc:End())					// Cancelar

Activate Dialog _oDialInc Centered

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK558Grv   บAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao faz a gravacao na tabela PD9, e atualiza lista de    บฑฑ
ฑฑบ          ณconexoes para a primeira tela.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS																		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K558Grv(_nRecno)

// Declara variaveis
Local _lLock := IIF(_nRecno<>Nil,.F.,.T.)

// Busca registro, caso for alteracao
DbSelectArea("PD9")
If !_lLock
	PD9->(DbGoTop())
	PD9->(DbGoTo(_nRecno))
Endif

// Faz a gravacao
If RecLock("PD9",_lLock)
	Replace PD9->PD9_NOME   with _cNome ,;
	PD9->PD9_TELEF  with _cTele ,;
	PD9->PD9_DEVICE with _cDevi ,;
	PD9->PD9_USER   with _cUser ,;
	PD9->PD9_PASS   with _cPass
	PD9->(MsUnlock())
	PD9->(DbCommit())
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK558Valid บAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a digitacao dos dados.										  บฑฑ
ฑฑบ          ณparametros :_nTipo 1 -> tipo de validacao.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS																		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k558Valid(_nTipo)

Local _lRet := .T.

// Valida nome da conexao
If _nTipo == 1
	_aArea := PD9->(GetArea())
	DbSelectArea("PD9")
	DbSetOrder(1)
	If DbSeek(xFilial("PD9")+_cNome)
		AVISO(OemToAnsi(STR0019),OemtoAnsi(STR0020) + AllTrim(_cNome) + ". " +	 OemtoAnsi(STR0021),{"OK"})
		//"Conexใo jแ existe" # "Jแ foi cadastrada uma conexใo com este nome: " # "Por favor, verifique e tente novamente!"
		_lRet := .F.
	Endif
	RestArea(_aArea)
Endif

// Valida nome da conexao na alteracao
If _nTipo == 2
	_aArea := PD9->(GetArea())
	DbSelectArea("PD9")
	DbSetOrder(1)
	If DbSeek(xFilial("PD9")+_cNome)
		While !PD9->(Eof()) .And. AllTrim(_cNome) == AllTrim(PD9->PD9_NOME)
			If _nReg <> PD9->(Recno())
				AVISO(OemtoAnsi(STR0019),OemtoAnsi(STR0020) + AllTrim(_cNome) + ". " +	 OemToAnsi(STR0021),{"OK"})
				//"Conexao ja existe" # "Ja foi cadastrada uma conexao com este nome: " # "Por favor, verifique e tente novamente!"
				_lRet := .F.
				Exit
			Endif
			PD9->(DbSkip())
		End
	Endif
	RestArea(_aArea)
Endif

Return(_lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK558Alt   บAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a alteracao de uma nova conexใo dial-up				  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS																		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k558Alt(_nItem)

// Declara variaveis
Local _oDialAlt
Local _aDevice  := {}

Private _cNome  := Space(50)
Private _cTele  := Space(50)
Private _cDevi  := Space(50)
Private _cUser  := Space(50)
Private _cPass  := Space(50)
Private _nReg   := 0

// Busca devices para conexao
DialUpDevice(@_aDevice)
If Empty(Len(_aDevice))
	AVISO(OemToAnsi(STR0010),OemtoAnsi(STR0011) + OemtoAnsi(STR0012),{"OK"})
	//"Perifericos" # "Nao e' possivel alterar conexoes dial-up, pois este computador nao possui " #
	//"perifericos para este tipo de conexao"
	Return
Endif

// Busca os dados da conexao ja existente
_cNome := _aConex[_nItem]
DbSelectArea("PD9")
DbSetOrder(1)
If !DbSeek(xFilial("PD9")+_cNome)
	AVISO(OemtoAnsi(STR0022),OemtoAnsi(STR0023) + OemtoAnsi(STR0024),{"OK"})
	//"Nใo Encontrado" # "A conexใo nใo foi encontrada no cadastro. Caso o problema persista, exclua e " #
	//"cadastre-a novamente!"
	Return
Endif

_nReg  := PD9->(Recno())
_cTele := PD9->PD9_TELEF
_cDevi := PD9->PD9_DEVICE
_cUser := PD9->PD9_USER
_cPass := PD9->PD9_PASS

// Cria interface
DEFINE MSDIALOG _oDialAlt TITLE OemToAnsi(STR0025 + _cNome) FROM 186,301 To 498,649 OF _oDialAlt PIXEL	//"Altera conexao "
@ 005,005 To 135,170 OF _oDialAlt PIXEL

@ 012,010 Say OemToAnsi(STR0014) OF _oDialAlt PIXEL	//"Nome da Conexใo:"
@ 022,010 Get _cNome Picture "@!" Valid(!Empty(_cNome) .And. k558Valid(2)) Size 155,8 OF _oDialAlt PIXEL
@ 037,010 Say OemToAnsi(STR0015) OF _oDialAlt PIXEL	//"Device:"
@ 047,010 ComboBox _cDevi Items _aDevice Size 155,21 OF _oDialAlt PIXEL
@ 062,010 Say OemToAnsi(STR0016) OF _oDialAlt PIXEL	//"Telefone:"
@ 072,010 Get _cTele Valid(!Empty(_cTele)) Size 155,8 OF _oDialAlt PIXEL
@ 087,010 Say OemToAnsi(STR0017) OF _oDialAlt PIXEL	//"Usuแrio:"
@ 097,010 Get _cUser Valid(!Empty(_cUser)) Size 155,8 OF _oDialAlt PIXEL
@ 112,010 Say OemToAnsi(STR0018) OF _oDialAlt PIXEL	//"Senha:"
@ 122,010 Get _cPass Valid(!Empty(_cPass)) PASSWORD Size 155,8 OF _oDialAlt PIXEL

DEFINE SBUTTON FROM 142,110 _oButton Type  1 ENABLE OF _oDialAlt Action(k558Grv(_nReg),_oDialAlt:End())		// Salvar
DEFINE SBUTTON FROM 142,140 _oButton Type  2 ENABLE OF _oDialAlt Action (_oDialAlt:End())					// Cancelar

Activate Dialog _oDialAlt Centered

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK558Exc   บAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a exclusao de uma conexใo dial-up						  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS																		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k558Exc(_nItem)

// Declara variaveis
Local _oDialExc
Local _aDevice  := {}

Private _cNome  := Space(50)
Private _cTele  := Space(50)
Private _cDevi  := Space(50)
Private _cUser  := Space(50)
Private _cPass  := Space(50)
Private _nReg   := 0

// Busca devices para conexao
DialUpDevice(@_aDevice)
If Empty(Len(_aDevice))
	AVISO(OemtoAnsi(STR0010),OemtoAnsi(STR0011) + OemtoAnsi(STR0012),{"OK"})
	//"Perifericos" # "Nao e' possivel alterar conexoes dial-up, pois este computador nao possui " #
	//"perifericos para este tipo de conexao"
	Return
Endif

// Busca os dados da conexao ja existente
_cNome := _aConex[_nItem]
DbSelectArea("PD9")
DbSetOrder(1)
If !DbSeek(xFilial("PD9")+_cNome)
	AVISO(OemtoAnsi(STR0022),OemtoAnsi(STR0023) + OemtoAnsi(STR0024),{"OK"})
	//"Nao Encontrado" # "A conexao nao foi encontrada no cadastro. Caso o problema persista, exclua e " #
	//"cadastre-a novamente!"
	Return
Endif

_nReg  := PD9->(Recno())
_cTele := PD9->PD9_TELEF
_cDevi := PD9->PD9_DEVICE
_cUser := PD9->PD9_USER
_cPass := PD9->PD9_PASS

// Cria interface
DEFINE MSDIALOG _oDialExc TITLE OemToAnsi(STR0026 + _cNome) FROM 186,301 To 498,649 OF _oDialExc PIXEL	//"Exclui conexใo "
@ 005,005 To 135,170 OF _oDialExc PIXEL

@ 012,010 Say OemToAnsi(STR0014) OF _oDialExc PIXEL	//"Nome da Conexใo:"
@ 022,010 Get _cNome Picture "@!" When .F. Size 155,8 OF _oDialExc PIXEL
@ 037,010 Say OemToAnsi(STR0015) OF _oDialExc PIXEL	//"Device:"
@ 047,010 Get _cDevi Picture "@!" When .F. Size 155,8 OF _oDialExc PIXEL
@ 062,010 Say OemToAnsi(STR0016) OF _oDialExc PIXEL	//"Telefone:"
@ 072,010 Get _cTele When .F. Size 155,8 OF _oDialExc PIXEL
@ 087,010 Say OemToAnsi(STR0017) OF _oDialExc PIXEL	//"Usuแrio:"
@ 097,010 Get _cUser When .F. Size 155,8 OF _oDialExc PIXEL
@ 112,010 Say OemToAnsi(STR0018) OF _oDialExc PIXEL	//"Senha:"
@ 122,010 Get _cPass When .F. PASSWORD Size 155,8 OF _oDialExc PIXEL

DEFINE SBUTTON FROM 142,110 _oButton Type  1 ENABLE OF _oDialExc Action(_nExc:=1,_oDialExc:End())	// Salvar
DEFINE SBUTTON FROM 142,140 _oButton Type  2 ENABLE OF _oDialExc Action(_nExc:=2,_oDialExc:End())	// Cancelar

Activate Dialog _oDialExc Centered

If _nExc == 1
	DbSelectArea("PD9")
	If RecLock("PD9",.F.)
		DbDelete()
		PD9->(MsUnlock())
	Endif
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK558Tst   บAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTesta se conexใo esta funcionando.								  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS																		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k558Tst(_nItem)

Private _cNome    := _aConex[_nItem]
Private _cMsg     := OemtoAnsi(STR0027)	//"Confirme para iniciar a conexao..."
Private _oDialTst
Private _lConnect := .F.
Private _cTelefone
Private _cDevice
Private _cUser
Private _cPass

DbSelectArea("PD9")
DbSetOrder(1)
If !DbSeek(xFilial("PD9")+_cNome)
	AVISO(OemtoAnsi(STR0022),OemtoAnsi(STR0023) + OemtoAnsi(STR0024),{"OK"})
	//"Nao Encontrado" # "A conexao nao foi encontrada no cadastro. Caso o problema persista, exclu-a e " #
	//"cadastre-a novamente!"
	Return
Endif

_cNome     := AllTrim(_cNome)
_cTelefone := AllTrim(PD9->PD9_TELEF)
_cDevice   := AllTrim(PD9->PD9_DEVICE)
_cUser     := AllTrim(PD9->PD9_USER)
_cPass     := AllTrim(PD9->PD9_PASS)

DEFINE MSDIALOG _oDialTst TITLE OemToAnsi(STR0028) FROM 186,301 To 498,649 OF _oDialTst PIXEL	//"Testando conexใo dialup"
@ 005,005 To 135,170 OF _oDialTst PIXEL

@ 012,010 Say OemToAnsi(STR0014) OF _oDialTst PIXEL	//"Nome da Conexใo:"
@ 012,070 Say OemToAnsi(_cNome) COLOR CLR_BLUE OF _oDialTst PIXEL
@ 022,010 Say OemToAnsi(STR0017) OF _oDialTst PIXEL	//"Usuario:"
@ 022,070 Say OemToAnsi(_cUser) COLOR CLR_BLUE OF _oDialTst PIXEL
@ 032,010 Say OemToAnsi(STR0016) OF _oDialTst PIXEL	//"Telefone:"
@ 032,070 Say OemToAnsi(_cTelefone) COLOR CLR_BLUE OF _oDialTst PIXEL
@ 045,010 Say OemToAnsi(STR0029) COLOR CLR_HBLUE OF _oDialTst PIXEL	//"Andamento da conexใo:"
@ 052,010 Get _oMsg Var _cMsg MULTILINE READONLY SIZE 153,80 OF _oDialTst PIXEL

@ 005,005 To 135,170 OF _oDialTst PIXEL

DEFINE SBUTTON FROM 142,110 _oButton Type  1 ENABLE OF _oDialTst Action(k558Conect())	// Discar
DEFINE SBUTTON FROM 142,140 _oButton Type  2 ENABLE OF _oDialTst Action(k558Descon())	// Cancelar

Activate Dialog _oDialTst Centered

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK558ConectบAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a conexao.														  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS																		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function k558Conect()

Local _nTent

If _lConnect
	_cMsg += OemtoAnsi(STR0030) +_CLF	//"Desconectando..."
	_oMsg:Refresh()
	DISCONNECT DIALUP RESULT _lOk
Endif

_cMsg := OemtoAnsi(STR0031) +_CLF	//"Iniciando..."
_oMsg:Refresh()

DEFINE DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk

If !_lOk
	_cMsg += OemtoAnsi(STR0032) +_CLF	//"Criando conexao no computado local..."
	CREATE DIALUP NAME _cNome DEVICE _cDevice DIAL _cTelefone USER _cUser RESULT _lOk
	If _lOk
		DEFINE DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk
		If !_lOk
			_cMsg += OemtoAnsi(STR0033) +_CLF	//"Nใo foi possivel acertar os param๊tros da conexใo, tente mais tarde!"
			_oMsg:Refresh()
		Endif
	Else
		_cMsg += OemtoAnsi(STR0033) +_CLF	//"Nao foi possivel acertar os parametros da conexao, tente mais tarde!"
		_oMsg:Refresh()
	Endif
Endif

If _lOk
	For _nTent := 1 To GetNewPar("MV_KMTDIAL",5)
		_cMsg += FormatStr(OemToAnsi(STR0034)+_CLF,_nTent)	//"Discando..., tentativa %99n de conexใo"
		_oMsg:Refresh()
		_oMsg:Refresh()
        _lOk := MsRASDial( _cNome , _cUser , _cPass, _cTelefone )
		If _lOk
			_cMsg += OemtoAnsi(STR0035) +_CLF	//"Conexao efetuada... Voc๊ esta On Line..."
			_oMsg:Refresh()
			_oMsg:Refresh()
			_lConnect := .T.
			Exit
		Endif
	Next _nTent
EndIf

If !_lOk .OR. !DialUpConnected()
	Get DIALUP ERROR _cErr
	_cMsg += OemToAnsi(STR0036)+_cErr+_CLF		//"ERRO => "
	_cMsg += OemtoAnsi(STR0037)+_CLF		//"Nใo foi possivel efetuar a conexใo, tente mais tarde!"
	_oMsg:Refresh()
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK558DesconบAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesconecta.												  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS														  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k558Descon()

If _lConnect
	_cMsg += OemtoAnsi(STR0038) +_CLF	//"Desconectando..."
	_oMsg:Refresh()
	DISCONNECT DIALUP RESULT _lOk
Endif

_oDialTst:End()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKConect   บAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTenta efetuar uma conexao dial-up, quando nao estiver onlineบฑฑ
ฑฑบ          ณBusca as conexoes que estiverem cadastradas no PD9.         บฑฑ
ฑฑบ          ณUtilidade: para utilizar em fontes de importacao/exportacao บฑฑ
ฑฑบ          ณe no gerenciador.											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS														  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function kConect(_xConex)

Local cServer   := GetNewPar("MV_SERVER","")
Local cAccount  := GetNewPar("MV_KMACNT","")
Local cPass     := GetNewPar("MV_KMPSW","")
Local _lRet     := .T. //.F.
Local _lResult  := .F.
Local _lOk      := .F.
Local _xPar     := _xConex
Local _nTent

// Busca se micro ja esta online, no caso de speedy
CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPass TIMEOUT 10000 RESULT lResult

If lResult
    // Efetuar a desconexใo da conta SMTP
    DISCONNECT SMTP SERVER 
	Return(.F.) // .T. - se ja estiver conectado, mesmo que seja dial-up, nao forca a desconexao
Endif

// Caso nao esteja online, tenta conectar
If _xConex <> NIL
	DbSelectArea("PD9")
	DbSetOrder(1)
	If ValType(_xPar) == "N"
	   DbSeek(xFilial("PD9")+_aConex[_xConex])
	Else
	   DbSeek(xFilial("PD9")+_xConex)
	Endif
	_cNome     := AllTrim(PD9->PD9_NOME)
	_cTelefone := AllTrim(PD9->PD9_TELEF)
	_cDevice   := AllTrim(PD9->PD9_DEVICE)
	_cUser     := AllTrim(PD9->PD9_USER)
	_cPass     := AllTrim(PD9->PD9_PASS)
	
	// Define e cria a conexao
	DEFINE DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk
	If !_lOk
		CREATE DIALUP NAME _cNome DEVICE _cDevice DIAL _cTelefone USER _cUser RESULT _lOk
		If _lOk
			DEFINE DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk
			If !_lOk
				_lRet := .F.
			Endif
		Else
			_lRet := .F.
		Endif
	Endif
	
	// Tenta conectar por 5 vezes, caso tenha conseguido criar/encontrar conexao
	If _lOk
		For _nTent := 1 To GetNewPar("MV_KMTDIAL",5)
			//		CONNECT DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk
			_lOk := .T.
			_lOk := MsRASDial( _cNome , _cUser , _cPass, _cTelefone )
			If _lOk
				//Return(.T.)
				Exit
	        Endif
		Next _nTent
	EndIf
		
	If !_lOk .Or. !DialUpConnected()
		Get DIALUP ERROR _cErr
		_lRet := .F.
	Endif
	
	// Caso esteja online, retorna
	//If _lRet
	//	Return(.T.)
	//Endif
Else
	DbSelectArea("PD9")
	PD9->(DbGoTop())
	While !PD9->(Eof())   
	    // Pela rotina de importacao o SET DELETE esta OFF. 
		If PD9->(Deleted())
			PD9->(DbSkip())
		EndIf
	   
		_cNome     := AllTrim(PD9->PD9_NOME)
		_cTelefone := AllTrim(PD9->PD9_TELEF)
		_cDevice   := AllTrim(PD9->PD9_DEVICE)
		_cUser     := AllTrim(PD9->PD9_USER)
		_cPass     := AllTrim(PD9->PD9_PASS)
		
		// Define e cria a conexao
		DEFINE DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk
		If !_lOk
			CREATE DIALUP NAME _cNome DEVICE _cDevice DIAL _cTelefone USER _cUser RESULT _lOk
			If _lOk
				DEFINE DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk
				If !_lOk
					_lRet := .F.
				Endif
			Else
				_lRet := .F.
			Endif
		Endif
		
		// Tenta conectar por 5 vezes, caso tenha conseguido criar/encontrar conexao
		
		If _lOk
			For _nTent := 1 To GetNewPar("MV_KMTDIAL",5)
				KConOut(OemToAnsi(STR0053) + AllTrim(Str(_nTent)) + "  _lOk = " + IIF(_lOk,".T.",".F.")) // "Antes  da Tentativa : "
                _lOk := MsRASDial( _cNome , _cUser , _cPass, _cTelefone )
				KConOut(OemToAnsi(STR0054) + AllTrim(Str(_nTent)) + "  _lOk = " + IIF(_lOk,".T.",".F.")) // "Depois da Tentativa : "
				If _lOk
					//Return(.T.)
					Exit
				Endif
			Next _nTent
		Endif
		If !_lOk .Or. !DialUpConnected()
			Get DIALUP ERROR _cErr
			_lRet := .F.
		Endif
		// Caso esteja online, retorna
		If _lRet
			//Return(.T.)
			Exit
		Endif
		// Caso nao tenha conseguido, tenta proxima conexao
		PD9->(DbSkip())
	End
Endif
Return(_lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKDisconectบAutor  ณ Marcelo Hruschka   บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua desconexao.														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS																		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KDisconect()

Local cServer   := GetNewPar("MV_SERVER","")
Local cAccount  := GetNewPar("MV_KMACNT","")
Local cPass     := GetNewPar("MV_KMPSW","")
Local _lOk

DISCONNECT DIALUP RESULT _lOk

// Busca se micro ja esta online, no caso de speedy
CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPass TIMEOUT 10000 RESULT lResult

//If !lResult
//	Return(.T.)
//Else
//	Return(.F.)
//Endif           
If lResult
   Aviso(OemToAnsi(STR0055),OemToAnsi(STR0056),{"OK"}) // "Efetuar Desconexใo" // "Nใo foi possํvel desconectar. Possivel conexใo ADSL ou LAN"
EndIf

// Fechar a conexao com o SMTP
DISCONNECT SMTP SERVER 

Return lResult


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKJOBCONNECTบAutor ณFabio Fongaro       บ Data ณ  03/23/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para estabelecer a conexao DialUp no processo       บฑฑ
ฑฑบ          ณ de Job para nao perder a conexao                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KJobConnect(_cFunc)

	 Local cServer   := GetNewPar("MV_SERVER","")
	 Local cAccount  := GetNewPar("MV_KMACNT","")
	 Local cPass     := GetNewPar("MV_KMPSW","")
	 Local _lRet     := .T.
	 Local _lResult  := .F.
	 Local _lOk      := .F.
	 Local _lDialUp  := .F. 
	 Local _bBlock   := {||}                   
	 Local lKDir554 := EMPTY(GETMV("MV_KDIR554")) // Exporta
	 Local lKDir556 := EMPTY(GETMV("MV_KDIR556")) // Importa
	 Local _nTent
	 
	 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	 //ณSe foi passada a funcao, cria o code blockณ
	 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	 _bBlock := If(_cFunc<>nil,{|| &_cFunc },_bBlock)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe os parametros MV_KDIR554 ou MV_KDIR556 estiverem   ณ
	//ณpreenchidos, ้ porque devera apenas mover os arquivos ณ
	//ณpara as pastas especificadas                          ณ
	//ณ01/12/2005 - Fabio Fongaro                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !lKDir554 .OR. !lKDir556
		//Parametros MV_KDIR554 e MV_KDIR556 preenchidos - transf. arquivos
		ConOut(STR0057)

		 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		 //ณExecuta o Bloco de Comando para nao perder a conexaoณ
		 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	 	EVAL( _bBlock )
	Else
		 // Busca se micro ja esta online, no caso de speedy
		 CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPass TIMEOUT 10000 RESULT lResult
	 
		 If lResult
		 	// Efetuar a desconexใo da conta SMTP
		 	DISCONNECT SMTP SERVER
		 	_lRet := .T.
		 	
		 Else
			 DbSelectArea("PD9")
			 PD9->(DbGoTop())
			 While !PD9->(Eof())   
			 		// Pela rotina de importacao o SET DELETE esta OFF.
			 		If PD9->(Deleted())
			 			PD9->(DbSkip())
			 		EndIf
			 		
			 		_cNome     := AllTrim(PD9->PD9_NOME)
			 		_cTelefone := AllTrim(PD9->PD9_TELEF)
			 		_cDevice   := AllTrim(PD9->PD9_DEVICE)
			 		_cUser     := AllTrim(PD9->PD9_USER)
			 		_cPass     := AllTrim(PD9->PD9_PASS)
			 		
			 		// Define e cria a conexao
			 		DEFINE DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk
			 		
			 		If !_lOk
			 			CREATE DIALUP NAME _cNome DEVICE _cDevice DIAL _cTelefone USER _cUser RESULT _lOk
			 			
			 			If _lOk
			 				DEFINE DIALUP NAME _cNome DIAL _cTelefone USER _cUser PASSWORD _cPass RESULT _lOk
			 				
			 				If !_lOk
			 					_lRet := .F.
			 				Endif
			 			Else
			 				_lRet := .F.
			 			Endif
			 		Endif
			 		
			 		// Tenta conectar por 5 vezes, caso tenha conseguido criar/encontrar conexao
			 		If _lOk
			 			For _nTent := 1 To GetNewPar("MV_KMTDIAL",5)
			 				KConOut(OemToAnsi(STR0053) + AllTrim(Str(_nTent)) + "  _lOk = " + IIF(_lOk,".T.",".F.")) // "Antes  da Tentativa : "
			 				_lOk := MsRASDial( _cNome , _cUser , _cPass, _cTelefone )
			 				KConOut(OemToAnsi(STR0054) + AllTrim(Str(_nTent)) + "  _lOk = " + IIF(_lOk,".T.",".F.")) // "Depois da Tentativa : "
			 				
			 				If _lOk
			 					//Return(.T.)
			 					Exit
			 				Endif
			 			Next _nTent
			 		Endif
			 		
			 		If !_lOk .Or. !DialUpConnected()
			 			Get DIALUP ERROR _cErr
			 			_lRet := .F.
			 		Endif
			 		
			 		// Caso esteja online, retorna
			 		If _lRet
			 			//Return(.T.)
			 			Exit
			 		Endif
			 		
			 		// Caso nao tenha conseguido, tenta proxima conexao
			 		PD9->(DbSkip())
			 EndDo  
			 
			 _lDialUp := _lRet
		 EndIf
		 
		 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		 //ณExecuta o Bloco de Comando para nao perder a conexaoณ
		 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		 If _lRet
		 	EVAL( _bBlock )
		 EndIf
	 
		 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		 //ณEfetua a desconexao em caso de Dial-UPณ
		 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		 If _lDialUp
		 	DISCONNECT DIALUP RESULT _lOk
		 EndIF
	EndIf
Return nil 
