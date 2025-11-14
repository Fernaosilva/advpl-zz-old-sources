#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "KDIALER.CH"
#INCLUDE "KEXA559.CH"
#DEFINE  _CLF   CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KDialUp   ºAutor  ³ Fabio Fongaro      º Data ³  02/27/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gerencia Conexao Dial Up pelo Protheus                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracoes³Marcelo L. Hruschka - 07/07/2003                            º±±
±±º          ³Adaptacao para uso via job                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KDIALUP(_lJob)

Local _oDlg   , _oObj  , _oCbx  , _oMsg
Local _o1Fnt  , _o2Fnt , _o3Fnt , _o4Fnt
Local _aEntry := {}

Private _cEntry  := ""
Private _cDevice := ""
Private _cUser   := ""
Private _cDial   := ""
Private _cPass   := ""
Private _cMsg    := ""

// Busca Conexoes Ativas
GetDialUp(@_aEntry)
If Empty(Len(_aEntry))
	AADD(_aEntry,SPACE(50))
Endif

// Monta a janela
DEFINE FONT _o1Fnt NAME "Verdana" SIZE 0,-30 BOLD ITALIC
DEFINE FONT _o2Fnt NAME "Arial"   SIZE 0,-12 BOLD
DEFINE FONT _o3Fnt NAME "Verdana" SIZE 0,-12
DEFINE FONT _o4Fnt NAME "Verdana" SIZE 0,-10

DEFINE MSDIALOG _oDlg   TITLE OemToAnsi(STR0001) FROM 0,0 TO 300,500 PIXEL //"Conexao Dial Up - Protheus"

@ 000 , 000 BITMAP _oObj RESNAME "LOGIN"    SIZE 100 , 150 OF _oDlg PIXEL NOBORDER

@ 005 , 055 SAY _oObj VAR OemToAnsi(STR0002) SIZE 100 , 030 OF _oDlg PIXEL FONT _o1Fnt COLOR RGB(000,000,255) //"DIAL UP"
@ 005 , 130 SAY _oObj VAR OemtoAnsi(STR0003) SIZE 100 , 030 OF _oDlg PIXEL FONT _o1Fnt COLOR RGB(173,031,000) //"KRMS"

@ 025 , 055 GROUP _oObj TO 140,200 PROMPT oemtoAnsi(STR0004) OF _oDlg PIXEL		//" Conexão "
_oObj:SetFont(_o2Fnt)

@ 035 , 060 COMBOBOX _oCbx VAR _cEntry ITEMS _aEntry       SIZE 135 , 007 OF _oDlg PIXEL FONT _o3Fnt
@ 050 , 060 GET      _oMsg VAR _cMsg   MULTILINE READONLY  SIZE 135 , 085 OF _oDlg PIXEL FONT _o4Fnt

DEFINE SBUTTON TYPE  1 ENABLE FROM 040 , 210 OF _oDlg ACTION KConnect(@_oDlg,@_oMsg,@_cMsg)
DEFINE SBUTTON TYPE  2 ENABLE FROM 055 , 210 OF _oDlg ACTION (IF(DialUpConnected(),KDisconnect(@_oDlg,@_oMsg,@_cMsg),_oDlg:End()))
DEFINE SBUTTON TYPE  4 ENABLE FROM 070 , 210 OF _oDlg ACTION (KConfDialUp(.T.,@_aEntry),_oCbx:AItems := _aEntry,_oCbx:Refresh())
DEFINE SBUTTON TYPE  5 ENABLE FROM 085 , 210 OF _oDlg ACTION (KConfDialUp())
DEFINE SBUTTON TYPE 14        FROM 100 , 210 OF _oDlg ACTION _oDlg:End()
DEFINE SBUTTON TYPE 16        FROM 115 , 210 OF _oDlg ACTION _oDlg:End()

Activate MsDialog _oDlg Centered

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KIniDialUpºAutor  ³ Fabio Fongaro      º Data ³  27/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Guarda os parametros das conexoes dial-up no arquivo        º±±
±±º          ³DIALUP.INI - Pode Ler ou Gravar o arquivo .INI              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KIniDialUp(_lGrv)

Local _aIni    := {}
Local _cFile   := GetClientDir()+"DIALUP.INI"
Local _cTxt    := ""
Local _cChave  := UPPER(ALLTRIM(_cEntry))

// Verifica se grava ou le
_lGrv := IF(_lGrv==NIL,.F.,_lGrv)

// Verifica se existe o arquivo de INI
If !File(_cFile)
	_cTxt := ";******************************" + _CLF
	_cTxt += "; INI File of Dial Up Protheus"  + _CLF
	_cTxt += ";******************************" + _CLF
	MEMOWRITE(_cFile,_cTxt)
Endif 

// Monta as chaves do Ini
_aIni := {"DPDevice" , "DPUserName" , "DPPassWord" , "DPDial" }

If _lGrv
   // Grava os valores
	_cDevice := ALLTRIM(_cDevice)
	_cUser   := ALLTRIM(_cUser)
	_cDial   := ALLTRIM(_cDial)
	_cPass   := ALLTRIM(_cPass)
	WritePProString(_cChave,_aIni[1],_cDevice          ,_cFile)
	WritePProString(_cChave,_aIni[2],_cUser            ,_cFile)
	WritePProString(_cChave,_aIni[3],CRIPTO(_cPass),_cFile)
	WritePProString(_cChave,_aIni[4],_cDial            ,_cFile)
Else
	// Le os valores
	_cEntry  := ALLTRIM(_cEntry)
	_cDevice := GetPvProfString(_cChave,_aIni[1],SPACE(200),_cFile)
	_cUser   := GetPvProfString(_cChave,_aIni[2],SPACE(200),_cFile)
	_cPass   := GetPvProfString(_cChave,_aIni[3],SPACE(200),_cFile)
	_cDial   := GetPvProfString(_cChave,_aIni[4],SPACE(200),_cFile)
	_cDevice := LEFT(_cDevice+SPACE(200),200)
	_cUser   := LEFT(_cUser+SPACE(200),200)
	_cPass   := LEFT(CRIPTO(_cPass)+SPACE(200),200)
	_cDial   := LEFT(_cDial+SPACE(200),200)
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KConfDialUpºAutor ³ Fabio Fongaro      º Data ³  27/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Configura (Cria ou Ajusta) a conexao dial up                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KConfDialUp(_lNew,_aEntry)

Local _oDlg  , _oObj  , _oCbx  , _oPanel
Local _o1Fnt , _o2Fnt , _o3Fnt , _o4Fnt
Local _aDevice := {}
Local _cTitle  := ""
Local _nOpc    := 0
Local _lResult := .T.

_lNew := IF(_lNew==NIL,.F.,_lNew)

If _lNew
	_cEntry  := SPACE(200)
	_cDevice := SPACE(200)
	_cUser   := SPACE(200)
	_cDial   := SPACE(200)
	_cPass   := SPACE(200)
	_cTitle  := OemtoAnsi(STR0005)		//"Cria Nova Conexao Dial-Up"
Else
	KIniDialUp()
	_cTitle  := OemtOansi(STR0006)		//"Configura Conexao Dial-Up"
Endif

// Busca Devices Ativos
DialUpDevice(@_aDevice)
If Empty(LEN(_aDevice))
	MsgAlert(OemtoAnsi(STR0007+STR0008)) 
	//"Nao e possivel criar Conexoes Dial-Up." ### "Este computador nao possui perifericos para este tipo de Conexao"
	Return .F.
Endif

DEFINE FONT _o1Fnt NAME "Verdana" SIZE 0,-30 BOLD ITALIC
DEFINE FONT _o2Fnt NAME "Arial"   SIZE 0,-12 BOLD
DEFINE FONT _o3Fnt NAME "Verdana" SIZE 0,-12
DEFINE FONT _o4Fnt NAME "Verdana" SIZE 0,-10

DEFINE MSDIALOG _oDlg TITLE _cTitle FROM 0,0 TO 300,400 PIXEL

@ 005 , 005 GROUP _oObj TO 145 , 160 PROMPT OemtoAnsi(STR0009) OF _oDlg PIXEL  //" Dados da Conexão "

_oObj:SetFont(_o2Fnt)

@ 015 , 010 SAY _oObj VAR OemtoAnsi(STR0010) SIZE 145 , 007 OF _oPanel PIXEL FONT _o3Fnt	//"Nome da Conexao:  "
@ 025 , 010 GET _oObj VAR _cEntry              SIZE 145 , 007 OF _oPanel PIXEL WHEN _lNew VALID (!EMPTY(_cEntry) .AND. ASCAN(_aEntry,{|x| LOWER(x)==LOWER(ALLTRIM(_cEntry))})==0) FONT _o3Fnt

@ 040 , 010 SAY _oObj VAR OemtoAnsi(STR0011) SIZE 145 , 007 OF _oDlg PIXEL FONT _o3Fnt	//"Device Utilizada: "
@ 050 , 010 COMBOBOX _oCbx VAR _cDevice ITEMS _aDevice SIZE 145 , 007 OF _oDlg PIXEL FONT _o3Fnt

@ 065 , 010 SAY _oObj VAR OemtoAnsi(STR0012) SIZE 145 , 007 OF _oDlg PIXEL FONT _o3Fnt	//"Numero Telefone:  "
@ 075 , 010 GET _oObj VAR _cDial               SIZE 145 , 007 OF _oDlg PIXEL VALID !EMPTY(_cDial)FONT _o3Fnt

@ 090 , 010 SAY _oObj VAR OemtoAnsi(STR0013) SIZE 145 , 007 OF _oDlg PIXEL FONT _o3Fnt	//"Nome do Usuario:  "
@ 100 , 010 GET _oObj VAR _cUser               SIZE 145 , 007 OF _oDlg PIXEL VALID !EMPTY(_cUser)FONT _o3Fnt

@ 115 , 010 SAY _oObj VAR OemtoAnsi(STR0014) SIZE 145 , 007 OF _oDlg PIXEL FONT _o3Fnt	//"Password:         "
@ 125 , 010 GET _oObj VAR _cPass               SIZE 145 , 007 OF _oDlg PIXEL PASSWORD FONT _o3Fnt

DEFINE SBUTTON TYPE 1 ENABLE FROM 015,165 OF _oDlg ACTION (_nOpc:=1,_oDlg:End())
DEFINE SBUTTON TYPE 2 ENABLE FROM 035,165 OF _oDlg ACTION (_nOpc:=0,_oDlg:End())

ACTIVATE MSDIALOG _oDlg CENTERED

If _nOpc == 1 .AND. !Empty(_cDevice)
	_cEntry  := ALLTRIM(_cEntry)
	_cDevice := ALLTRIM(_cDevice)
	_cUser   := ALLTRIM(_cUser)
	_cDial   := ALLTRIM(_cDial)
	_cPass   := ALLTRIM(_cPass)
	
	If _lNew
		CREATE DIALUP NAME _cEntry DEVICE _cDevice DIAL _cDial USER _cUser RESULT _lResult
	Endif
	
	If _lResult
		DEFINE DIALUP NAME _cEntry DIAL _cDial USER _cUser PASSWORD _cPass RESULT _lResult
		KIniDialUp(.T.)
	Endif
	
	If !_lResult
		MsgAlert(OemtoAnsi(STR0015)+_cEntry)	//"Nao foi possivel efetuar a configuracao da conexao "
	Else
		GetDialUp(@_aEntry)
	Endif
Endif

Return(_lResult)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KConnect  ºAutor  ³ Fabio Fongaro      º Data ³  27/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Conecta o dial-up selecionado                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KConnect(_oDlg,_oMsg,_cMsg)

Local _lOk   := .T.
Local _cErr  := ""
Local _nTent := 0

_cMsg := _CLF
_cMsg += oemtoAnsi(STR0016)+_cEntry+_CLF	//"... Iniciando processamento da conexao "
_oMsg:Refresh()

KIniDialUp()

_cDevice := ALLTRIM(_cDevice)
_cUser   := ALLTRIM(_cUser)
_cPass   := ALLTRIM(_cPass)
_cDial   := ALLTRIM(_cDial)

DEFINE DIALUP NAME _cEntry DIAL _cDial USER _cUser PASSWORD _cPass RESULT _lOk

If !_lOk
	_cMsg += OemtoAnsi(STR0017)+_CLF  //"... Nao foi possivel acertar os parametros da conexao, tente mais tarde!"
	_oMsg:Refresh()
Endif

For _nTent := 1 To 5
	_cMsg += FormatStr(OemtoAnsi(STR0018)+_CLF,_nTent)	//"... Tentativa %99n de conexao"
	_oMsg:Refresh()
	
	CONNECT DIALUP NAME _cEntry DIAL _cDial USER _cUser PASSWORD _cPass RESULT _lOk
	
	If _lOk
		_cMsg += OemtoAnsi(STR0019)+_CLF	//"... Conexao efetuada ... Estamos On Line"
		_oMsg:Refresh()
		Exit
	Endif
Next _nTent

IF !_lOk .OR. !DialUpConnected()
	Get DIALUP ERROR _cErr
	_cMsg += OemtoAnsi(STR0020)+_cErr+_CLF	//"... ERRO => "
	_cMsg += OemtoAnsi(STR0021)+_CLF	//"... Nao foi possivel efetuar a conexao ... Tente mais tarde"
	_oMsg:Refresh()
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KDisConnectºAutor ³ Fabio Fongaro      º Data ³  27/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Disconecta a conexao ativa                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KDisConnect(_oDlg,_oMsg,_cMsg)

Local _lOk   := .F.
Local _cErr  := ""
Local _nTent := 0

While !_lOk
	_cMsg += _CLF
	_cMsg += OemtoAnsi(STR0022)+_cEntry+_CLF	//"... Desconectando "
	_oMsg:Refresh()
	DISCONNECT DIALUP RESULT _lOk
Enddo

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Cripto    ºAutor  ³ Fabio Fongaro      º Data ³  27/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criptografa texto                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cripto(_cTxt)

Local _cResult := ""
Local _nAsc    := 0
Local _nAux    := 0

For _nAux := 1 To Len(_cTxt)
	_nAsc := ASC(Substr(_cTxt,_nAux,1))
	_nAsc += IF(_nAsc>=128,-128,128)
	_cResult += CHR(_nAsc)
Next _nAux

Return(_cResult)