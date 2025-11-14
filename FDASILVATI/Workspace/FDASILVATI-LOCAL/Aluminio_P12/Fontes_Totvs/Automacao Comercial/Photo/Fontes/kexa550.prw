#include "fivewin.ch"
#include "fileio.ch"
#include "colors.ch"
#include "protheus.ch"
#include "KEXA550.CH"

#define KX_NUMID     1
#define KX_FROM      2
#define KX_TO        3
#define KX_CC        4
#define KX_BCC       5
#define KX_SUBJECT   6
#define KX_BODY      7
#define KX_FILES     8
#define KX_NUMFILES  9
#define KX_MSGID    10

#define MSG_ARQ     1
#define MSG_TYPE    2
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA550   บ Autor ณ Marcelo Hruschka   บ Data ณ  02/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Gerenciador para recebimento de emails, e processamento de บฑฑ
ฑฑบ          ณ rotina para importacao de dados                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK - FOTOPTICA IGUATEMI                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA550()

// Variveis para controle da markbrow
Local aCampos := {}
Local aCpos   := {}

Private aRotina := {	{ OemToAnsi(STR0001)	,'k550Visua()'	,0	,2 },;	//"Visualizar"
{ OemToAnsi(STR0002)	,'k550Proce()'	,0	,0 },;	//"Processar"
{ OemToAnsi(STR0004)	,'k550Sincr()'	,0	,3 },;	//"Sincronizar"
{ OemToAnsi(STR0005)	,'ExecBlock("k550Marca",.f.,.f.)'	,0	,0 },;	//"Marcar Todas"
{ OemToAnsi(STR0006)	,'ExecBlock("k550Desma",.f.,.f.)'	,0	,0 }}	//"Desmarca Todas"

Private cCadastro := OemToAnsi(STR0007) 	//"Gerenciador de E-mails"
Private cMarca

// Variavies de e-mail
Private _cSrvPOP   := GetNewPar("MV_KMPOP3","")
Private _cUsuario  := GetNewPar("MV_KMACNT","")
Private _cSenha    := GetNewPar("MV_KMPSW" ,"")
Private _cEmailLoc := ""
Private _lConect   := .T.

// Variavel com as rotinas a serem executadas
// De preferencia que seja JOB, e que o mesmo abra e fecha novas threds...
Private _aRotina   := {}

Private _cMsgMail   := ""
Public  _lGerenc   := .T.  // Variavel que e' controlada nas rotinas de importacao

If Empty(_cUsuario)
	_cUsuario := Space(50)
Endif

If Empty(_cSenha)
	_cSenha := Space(50)
Endif

AADD(_aRotina,{"KDK-001","  KEXA556()" ,OemToAnsi(STR0008)})	//"Importacao movimento da loja"
AADD(_aRotina,{"KDK-002","  KEXA552B()",OemToAnsi(STR0009)})	//"Importacao de envelopes     "
AADD(_aRotina,{"KDK-003","  KEXA553A()",OemtoAnsi(IIF(cPaisLoc=="SAL",STR0076,STR0010))})	//"Importacao de notas fiscais "

cMarca := GetMark()

// Valida servidores POP
If Empty(_cSrvPOP)
	AVISO(OemtoAnsi(STR0011),OemtoAnsi(STR0012),{"OK"})
	//"Servidor" ### "Nao foi configurados o servidor de email, verifique o parametro MV_KMPOP3"
	Return
Endif
     
// Cria arquivo temporario com os email's
AADD(aCampos,{"T_OK"     	, "C"	,   2 , 0 })
AADD(aCampos,{"T_ID"   		, "N"	,   6 , 0 })
AADD(aCampos,{"T_FROM"		, "C"	,  60 , 0 })
AADD(aCampos,{"T_FROM2"		, "C"	,  60 , 0 })
AADD(aCampos,{"T_SUBJECT"	, "C"	,  60 , 0 })
AADD(aCampos,{"T_SUBJEC2"	, "C"	,  60 , 0 })
AADD(aCampos,{"T_ATTACH"	, "N"	,   3 , 0 })
AADD(aCampos,{"T_DATA"		, "C"	,  16 , 0 })
AADD(aCampos,{"T_BODY"		, "C"	,  50 , 0 })
AADD(aCampos,{"T_PROC"		, "C"	,   1 , 0 })
AADD(aCampos,{"T_ROTINA"	, "C"	,  40 , 0 })
AADD(aCampos,{"T_ROTEXEC"	, "C"	,  15 , 0 })
AADD(aCampos,{"T_MSGID"		, "C"   , 250 , 0 })
cArqTrab  := CriaTrab(aCampos,.T.)
dbUseArea(.T.,__LocalDriver,cArqTrab,"EMLCAB",.F.,.F.)

aCampos := {}
AADD(aCampos,{"T_ID"		, "N" ,   6	, 0 })
AADD(aCampos,{"T_TIPO"     	, "C" ,  20	, 0 })
AADD(aCampos,{"T_CONTEUD"  	, "C" , 255	, 0 })
AADD(aCampos,{"T_MSGID"		, "C" , 250 , 0 })      
cArqItem := CriaTrab(aCampos,.T.)
dbUseArea(.T.,__LocalDriver,cArqItem,"EMLITE",.F.,.F.)

// Conecta a internet, caso esteja configurado no cadastro de discadores
// Caso nao exista conexao, subtende-se que a conexao sera via speedy
_lConect := .F.
If KExDialUp()
	LjMsgRun(OemtoAnsi(STR0013),OemtoAnsi(STR0014),{||k550Conect()})
	//"Tentando conectar-se a internet..." ### "Aguarde..."
Endif

/*
Fabio 17/03/2005 - retirado pois eu posso jแ estar conectado no dial-up e nao quero me desconectar
If !_lConect
	AVISO(OemtoAnsi(STR0015),OemtoAnsi(STR0016),{"OK"})
	//"Conexao Dial Up" ### "Nao foi possivel se conectar a internet, sera verifica se possui conexacao direta."
Endif
*/

// Processa recebimento de emails
Processa({||k550Mail()},OemtoAnsi(STR0017))		//"Verificando e-mails"

If EMLCAB->(RecCount()) <= 0
	// Fecha os arquivos temporarios e exclui
	DbSelectArea("EMLCAB")
	DbCloseArea()
	Ferase(cArqTrab+OrdBagExt())
	
	DbSelectArea("EMLITE")
	DbCloseArea()
	Ferase(cArqItem+OrdBagExt())

	// Caso tenha sido conectado, desconecta
	If KExDialUp()
	   If _lConect
		  kDisconect()
	   EndIf
	Endif

	_cMsgMail := ""		//Limpa a variavel porque esta sendo usada em outro programa
	
	Return
Endif

// Exibe o MarkBrow
AADD(aCpos,{"T_OK"    	, ""	,	"" 				})
AADD(aCpos,{"T_FROM"	, ""	, 	OemtoAnsi(STR0018) }) 	//"De"
AADD(aCpos,{"T_SUBJECT"	, ""	,	OemtoAnsi(STR0019) })	//"Assunto"
AADD(aCpos,{"T_ATTACH"	, ""	,	OemtoAnsi(STR0020) })	//"Anexos"
AADD(aCpos,{"T_ROTINA"	, ""	,	OemtoAnsi(STR0021) })	//"Rotina"
MarkBrow("EMLCAB","T_OK","T_PROC='S'",aCpos,,cMarca,,,,,)

// Fecha os arquivos temporarios e exclui
DbSelectArea("EMLCAB")
DbCloseArea()
Ferase(cArqTrab+OrdBagExt())

DbSelectArea("EMLITE")
DbCloseArea()
Ferase(cArqItem+OrdBagExt())

// Caso tenha sido conectado, desconecta
If KExDialUp()
   If _lConect
	  kDisconect()
   EndIf
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณReabre os Arquivos do Modulo       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbCloseAll()
OpenFile(SubStr(cNumEmp,1,2))	

_cMsgMail := ""		//Limpa a variavel porque esta sendo usada em outro programa
	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Mail  บ Autor ณ Marcelo Hruschka   บ Data ณ  04/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณGera arquivo EMLCAB, com os e-mails da caixa de entrada.    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k550Mail()

Local _nTotMsg := _nI := 0
Local _xOpcServer 
Local _nJ      
Local _nZ
Local _nI

ProcRegua(3)

IncProc(OemtoAnsi(STR0022))	//"Verificando usuario e senha..."

If !KAccount(@_cUsuario,@_cSenha,_cSrvPOP)
	AVISO(OemToAnsi(STR0023),OemtoAnsi(STR0024),{"OK"})
	//"Usuario/Senha" ### "E necessario definir usuario e senha"
	Return(.F.)
Endif

IncProc(OemtoAnsi(STR0025))	//"Buscando total de mensagens..."

_nTotMsg := KCountMail(_cUsuario,_cSenha,_cSrvPOP)

If _nTotMsg <= 0
	If _nTotMsg = 0
		AVISO(OemtoAnsi(STR0026),OemtoAnsi(STR0027),{"OK"})
		//"Sem Mensagens" ### "Nao foram encontrados e-mails. Tente mais tarde!"
	Endif
	
	Return(.F.)
Endif

ProcRegua(_nTotMsg)

For _nI := 1 to _nTotMsg
	IncProc(OemtoAnsi(STR0028) + AllTrim(Str(_nI)) + oemtoAnsi(STR0029) + AllTrim(Str(_nTotMsg)))
	//"Efetuando leitura da mensagem " ### " de "
	// _nOPCServer, indica se:
	// 1 Conecta no servidor POP3
	// 2 Somente le e baixa mensagens
	// 3 Se desconecta apos a leitura
	// Caso nao for informado nada, conecta, le e desconecta
	If (_nI == 1) 
		If (_nI==_nTotMsg)
		   _xOpcServer := Nil
		Else   
		   _xOpcServer := 1
		EndIf   
	ElseIf _nI == _nTotMsg
	   _xOpcServer := 3
	Else
	   _xOpcServer := 2
	Endif
	_aInfo   := KReadMail(_cUsuario,_cSenha,_cSrvPOP,_nI,.F.,.F.,"","KDK",_xOpcServer)
	If Len(_aInfo) > 0 // Recebeu o e-amil
		// Checa os arquivos anexados
		_nAttach := 0
		For _nJ := 1 to Len(_aInfo[1,KX_FILES])
			If AT("ATT",Upper(_aInfo[1,KX_FILES,_nJ,MSG_ARQ])) <= 0
				_cArqAttach  := _aInfo[1,KX_FILES,_nJ,MSG_ARQ]
				_cTypeAttach := _aInfo[1,KX_FILES,_nJ,MSG_TYPE]
				// Grava arquivo temporario com os anexos
				DbSelectArea("EMLITE")
				If RecLock("EMLITE",.T.)
					Replace T_ID      with _nI																		,;
							T_TIPO    with "Attach"																	,;
							T_CONTEUD with Substr(_cArqAttach,2,Len(_cArqAttach)-1) + " ( " + _cTypeAttach + " ) " ,;
							T_MSGID   with _aInfo[1,KX_MSGID]
					EMLITE->(MsUnlock())
					_nAttach++
				Endif
			Endif
		Next
		
		// Define qual rotina sera executada
		_cRotina := Substr(k550Forma(Substr(_aInfo[1,KX_SUBJECT],01,60)),1,7)
		_nPos := ASCAN(_aRotina,{|x| x[1] == _cRotina})
		If _nPos <= 0
			_cRotDesc := OemToAnsi(STR0030)	//"Nao foi definida nenhuma rotina"
			_cRotExec := ""
		Else
			_cRotDesc := _aRotina[_nPos,2] + " - " + _aRotina[_nPos,3]
			_cRotExec := _aRotina[_nPos,2]
		Endif
		
		// Grava arquivo de cabecalho de e-mails
		DbSelectArea("EMLCAB")
		If RecLock("EMLCAB",.T.)
			Replace T_OK		with cMarca											,;
					T_ID		with _nI											,;
					T_FROM		with k550Forma(Substr(_aInfo[1,KX_FROM],01,60))	,;
					T_FROM2		with k550Forma(Substr(_aInfo[1,KX_FROM],61,99))	,;
					T_SUBJECT	with k550Forma(Substr(_aInfo[1,KX_SUBJECT],01,60))	,;
					T_SUBJEC2	with k550Forma(Substr(_aInfo[1,KX_SUBJECT],61,99))	,;
					T_BODY		with _aInfo[1,KX_BODY]								,;
					T_ATTACH	with _nAttach										,;
					T_ROTINA	with _cRotDesc										,;
					T_ROTEXEC	with _cRotExec                                      ,;
					T_MSGID		with _aInfo[1,KX_MSGID]								
			EMLCAB->(MsUnlock())
		Endif
		
		// Grava Item de email, pois podem existir mais de um destinatario
		DbSelectArea("EMLITE")
		
		// Processa conteudo de cTo --> Para:
		_cAux    := ""
		_lArroba := .F.
		For _nZ := 1 To Len(_aInfo[1,KX_TO])
			If Substr(_aInfo[1,KX_TO],_nZ,1) $ "@"
				_lArroba := .T.
			Endif
			If Substr(_aInfo[1,KX_TO],_nZ,1) $ ";," .And. _lArroba
				If RecLock("EMLITE",.T.)
					Replace T_ID		with _nI  ,;
							T_TIPO		with "To" ,;
							T_CONTEUD	with k550Forma(_cAux)
					EMLITE->(MsUnlock())
				Endif
				_cAux    := ""
				_lArroba := .F.
			Else
				If !(Substr(_aInfo[1,KX_TO],_nZ,1) $ '",;')
					_cAux += Substr(_aInfo[1,KX_TO],_nZ,1)
				Endif
			Endif
		Next
		
		If Len(_cAux) > 0
			If RecLock("EMLITE",.T.)
				Replace T_ID		with _nI              ,;
						T_TIPO	 	with "To"             ,;
						T_CONTEUD 	with k550Forma(_cAux) ,;
						T_MSGID		with _aInfo[1,KX_MSGID]
				EMLITE->(MsUnlock())
			Endif
		Endif
		
		// Processa conteudo de cCc --> Com Copia:
		_cAux    := ""
		_lArroba := .F.
		For _nZ := 1 To Len(_aInfo[1,KX_CC])
			If Substr(_aInfo[1,KX_CC],_nZ,1) $ "@"
				_lArroba := .T.
			Endif
			If Substr(_aInfo[1,KX_CC],_nZ,1) $ ";," .And. _lArroba
				If RecLock("EMLITE",.T.)
					Replace T_ID		with _nI  				,;
							T_TIPO		with "Cc" 				,;
							T_CONTEUD	with k550Forma(_cAux) 	,;
							T_MSGID		with _aInfo[1,KX_MSGID]
					EMLITE->(MsUnlock())
				Endif
				_cAux := ""
				_lArroba := .F.
			Else
				If !(Substr(_aInfo[1,KX_CC],_nZ,1) $ '",;')
					_cAux += Substr(_aInfo[1,KX_CC],_nZ,1)
				Endif
			Endif
		Next
		
		If Len(_cAux) > 0
			If RecLock("EMLITE",.T.)
				Replace T_ID		with _nI  				,;
						T_TIPO		with "Cc" 				,;
						T_CONTEUD	with k550Forma(_cAux) 	,;
						T_MSGID		with _aInfo[1,KX_MSGID]
				EMLITE->(MsUnlock())
			Endif
		Endif
		
		// Processa conteudo de cBcc --> Com Copia Oculta:
		_cAux    := ""
		_lArroba := .F.
		For _nZ := 1 To Len(_aInfo[1,KX_BCC])
			If Substr(_aInfo[1,KX_BCC],_nZ,1) $ "@"
				_lArroba := .T.
			Endif
			If Substr(_aInfo[1,KX_BCC],_nZ,1) $ ";," .And. _lArroba
				If RecLock("EMLITE",.T.)
					Replace T_ID		with _nI				,;
							T_TIPO		with "Bcc" 				,;
							T_CONTEUD	with k550Forma(_cAux)	,;
							T_MSGID		with _aInfo[1,KX_MSGID]
					EMLITE->(MsUnlock())
				Endif
				
				_cAux := ""
				_lArroba := .F.
			Else
				If !(Substr(_aInfo[1,KX_BCC],_nZ,1) $ '",;')
					_cAux += Substr(_aInfo[1,KX_BCC],_nZ,1)
				Endif
			Endif
		Next
		If Len(_cAux) > 0
			If RecLock("EMLITE",.T.)
				Replace T_ID		with _nI				,;
						T_TIPO		with "Bcc"				,;
						T_CONTEUD 	with k550Forma(_cAux)	,;
						T_MSGID		with _aInfo[1,KX_MSGID]
				EMLITE->(MsUnlock())
			Endif
		Endif
	Else
/*
        AVISO(OemToAnsi(STR0074),OemToAnsi(STR0075)	,{"OK"})
        DbSelectArea("EMLCAB")
        Zap
        DbSelectArea("EMLITE")
        Zap
        Exit
*/        
	Endif
Next

// Forca a gravacao, e retorna para exibir o browse
If EMLCAB->(RecCount()) <= 0
	AVISO(OemtoAnsi(STR0026),OemtoAnsi(STR0027),{"OK"})
Endif

EMLCAB->(DbCommit())
EMLCAB->(DbGoTop())
EMLITE->(DbCommit())
EMLITE->(DbGoTop())

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Forma บ Autor ณ Marcelo Hruschka   บ Data ณ  04/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณRetira caracteres indevidos dos campos                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k550Forma(_cVar)

Local _cRet
Local _cAux   := _cVar
Local _aTroca := {}
Local _nI

AADD(_aTroca,{"=?ISO-8859-1?Q?","" })
AADD(_aTroca,{"=E3"            ,"a"})
AADD(_aTroca,{'"'              ," "})
AADD(_aTroca,{'='              ," "})
AADD(_aTroca,{" E1"            ,"a"})
AADD(_aTroca,{"'"              ," "})
AADD(_aTroca,{"_"              ," "})
AADD(_aTroca,{" E1"            ,"c"})

// Substitui string
_cRet := ""
For _nI := 1 To Len(_aTroca)
	While .T.
		_nPos := AT(_aTroca[_nI,1],Upper(_cAux))
		
		If _nPos > 0
			_cRet += Substr(_cAux,1,_nPos-1)
			_cRet += _aTroca[_nI,2]
			_cRet += Substr(_cAux,_nPos+Len(_aTroca[_nI,1]),Len(_cAux))
			_cAux := _cRet
			_cRet := ""
		Else
			Exit
		Endif
		
	End
Next

If Empty(_cRet)
	_cRet := _cAux
Endif

_cRet := AllTrim(_cRet)

If Left(_cRet,1) = '"' .And. Right(_cRet,1) == '"'
	_cRet := &(_cRet)
Endif

_cRet := Trim(_cRet)

Return(_cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Visua บ Autor ณ Marcelo Hruschka   บ Data ณ  04/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณVisualiza o email                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function k550Visua()

Local _oVisu, _oCmbTo, _oCmbCc
Local _cRotina := EMLCAB->T_ROTINA
Local _nList   := 0
Local _aList   := {}
Local _cBody   := "C:\AP7" + AllTrim(EMLCAB->T_BODY)
Local _cCmbTo  := _cCmbCc := _cCmbBcc := ""
Local _aCmbTo  := {}
Local _aCmbCc  := {}

// Inclui anexos, e destinatarios em array
DbSelectArea("EMLITE")
EMLITE->(DbGoTop())
While !EMLITE->(Eof())
	If EMLITE->T_ID == EMLCAB->T_ID .And. EMLITE->T_TIPO = "Attach"
		AADD(_aList,AllTrim(EMLITE->T_CONTEUD))
	Endif
	
	If EMLITE->T_ID == EMLCAB->T_ID .And. EMLITE->T_TIPO = "To"
		AADD(_aCmbTo,AllTrim(EMLITE->T_CONTEUD))
	Endif
	
	If EMLITE->T_ID == EMLCAB->T_ID .And. EMLITE->T_TIPO = "Cc"
		AADD(_aCmbCc,AllTrim(EMLITE->T_CONTEUD))
	Endif
	
	EMLITE->(DbSkip())
End

If Len(_aCmbTo) > 0
	_cCmbTo := _aCmbTo[1]
Endif

If Len(_aCmbCc) > 0
	_cCmbCc := _aCmbCc[1]
Endif

// Exibe cabecalho...
DEFINE MSDIALOG _oVisu TITLE OemToAnsi(OemtoAnsi(STR0031) + AllTrim(Str(EMLCAB->T_ID))) FROM 065,029 To 555,760 OF oMainWnd PIXEL
//"Mensagem: "

@ 002,002 To 085,333 LABEL oemtoAnsi(STR0031) OF _oVisu PIXEL	//"Cabecalho"

@ 010,007 Say OemToAnsi(STR0032) OF _oVisu PIXEL	//"De:"
@ 010,060 Say OemToAnsi(EMLCAB->T_FROM+EMLCAB->T_FROM2) Color CLR_BLUE OF _oVisu PIXEL
@ 025,007 Say OemToAnsi(STR0033) OF _oVisu PIXEL	//"Para:"
@ 025,060 COMBOBOX _oCmbTo VAR _cCmbTo ITEMS _aCmbTo SIZE 200,21 OF _oVisu PIXEL

@ 040,007 Say OemToAnsi(STR0034) OF _oVisu PIXEL	//"Cc:"
@ 040,060 COMBOBOX _oCmbCc VAR _cCmbCc ITEMS _aCmbCc SIZE 200,21 OF _oVisu PIXEL

@ 055,007 Say OemToAnsi(STR0035) OF _oVisu PIXEL	//"Assunto:"
@ 055,060 Say OemToAnsi(Substr(EMLCAB->T_SUBJECT+EMLCAB->T_SUBJEC2,1,90)) Color CLR_BLUE OF _oVisu PIXEL
@ 070,007 Say OemToAnsi(STR0036) OF _oVisu PIXEL	//"Rotina:"
@ 070,060 Say OemToAnsi(_cRotina) Color CLR_RED OF _oVisu PIXEL
@ 070,200 Say OemToAnsi(STR0037) OF _oVisu PIXEL	//"Enviado em:"
@ 070,255 Say OemToAnsi(EMLCAB->T_DATA) Color CLR_BLUE OF _oVisu PIXEL

@ 002,002 To 085,333 LABEL OemtoAnsi(STR0031) OF _oVisu PIXEL	//"Cabecalho"

// Exibe os anexos
@ 092,002 To 120,333 LABEL OemtoAnsi(STR0020) OF _oVisu PIXEL	//"Anexos"
@ 099,005 ListBox _nList Items _aList Size 325,17 OF _oVisu PIXEL

// Exibe corpo da mensagem
@ 127,002 To 240,333 LABEL OemtoAnsi(STR0039) OF _oVisu PIXEL	//"Mensagem"

//_oBody := tIBrowser():New(145,11,200,323,"",_oVisu)
_oBody:=TIBrowser():New(134,05,300,220,"www.microsiga.com.br",_oVisu)
_oBody:Navigate("www.microsiga.com.br")

// Botoes de controle
DEFINE SBUTTON FROM 005,336 _oButton TYPE  1 ENABLE OF _oVisu ACTION(_oVisu:End())  // OK, sai da mensagem
//DEFINE SBUTTON FROM 025,336 _oButton TYPE  3 ENABLE OF _oVisu ACTION(_oVisu:End())  // EXCLUI, exclui a mensagem do banco e do temporario

If EMLCAB->T_ATTACH > 0
	DEFINE SBUTTON FROM 045,336 _oButton TYPE 13 ENABLE OF _oVisu ACTION(k550Salva())  // SALVAR, salva os anexos no local especificado
Endif

// Ativa a tela
Activate Dialog _oVisu Centered

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Proce บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณProcessa email's selecionados e chama rotina de processamentบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function k550Proce()

Local _nSelec := 0
Local _nRecno := EMLCAB->(Recno())

DbSelectArea("EMLCAB")
EMLCAB->(DbGoTop())
While !EMLCAB->(Eof())
	If Marked("T_OK")
		_nSelec++
	Endif
	EMLCAB->(DbSkip())
End

If _nSelec > 0
	If MsgYesNo(OemtoAnsi(STR0040) + AllTrim(Str(_nSelec)) + IIF(_nSelec > 1,OemtoAnsi(STR0041),OemtoAnsi(STR0042)) + " ?")
		//"Confirma o processamento de " ### " e-mail's" ### " e-mail"
		LjMsgRun(OemtoAnsi(STR0043),OemtoAnsi(STR0014),{||k550Rotin(_nSelec)})
		//"Processando e-mail's selecionados..." ### "Aguarde..."
	Else
		DbSelectArea("EMLCAB")
		EMLCAB->(DbGoTo(_nRecno))
	Endif
Else
	AVISO(OemtoAnsi(STR0044),oemtoAnsi(STR0045),{"OK"})
	//"Selecione" ### "Nao foi selecionado nenhum e-mail. Verifique!"
	DbSelectArea("EMLCAB")
	EMLCAB->(DbGoTo(_nRecno))
Endif

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Rotin บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณVerifica a rotina													     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k550Rotin(_nMsg)

Local _aInfo   := {}
Local _aEmlExc := {}
Local _nCont   := 0   
Local _bRotina := {||}

DbSelectArea("EMLCAB")
EMLCAB->(DbGoTop())
While !EMLCAB->(Eof())
	If Marked("T_OK")
		_nCont++
		
		// Verifica se teve rotina definida
		If Empty(EMLCAB->T_ROTEXEC)
			AVISO(OemtoAnsi(STR0046),OemtoAnsi(STR0047)+AllTrim(Str(EMLCAB->T_ID))+OemtoAnsi(STR0048)+OemtoAnsi(STR0049),{"OK"})
			//"Sem Rotina" ### "A mensagem " ### " nao teve rotina definida! "
			//"Verifique se o assunto do email esta relacionado com algum processo pre-definido."
			
			EMLCAB->(DbSkip())
			Loop
		Endif
		
		// Verifica se possui anexos
		If EMLCAB->T_ATTACH <= 0
			AVISO(OemtoAnsi(STR0050),OemtoAnsi(STR0047)+AllTrim(Str(EMLCAB->T_ID))+OemToAnsi(STR0051)+OemtoAnsi(STR0052),{"OK"})
			//"Sem Anexos" ### "A mensagem " ### " nao possui anexos, "
			//"portanto nao podera ser processada. Verifique!"
			
			EMLCAB->(DbSkip())
			Loop
		Endif
		
		// Salva os anexos na pasta do parametro MV_KMSLVA, caso nao existe, salvara em \RECEBER
		_cDirect := GetNewPar("MV_KMSLVA","\RECEBER\")
		//
		// cria o diretorio, caso nao exista
		//
		MontaDir(_cDirect)
		//
		//_aInfo   := KReadMail(_cUsuario,_cSenha,_cSrvPOP,EMLCAB->T_ID,.T.,.F.,_cDirect)
		If !Empty(ALLTRIM(EMLCAB->T_MSGID))
		   _aInfo := KReadMail(_cUsuario,_cSenha,_cSrvPOP,EMLCAB->T_MSGID,.T.,.F.,_cDirect)
		Else
		   _aInfo := KReadMail(_cUsuario,_cSenha,_cSrvPOP,EMLCAB->T_ID,.T.,.F.,_cDirect)
		EndIf
		
		If Len(_aInfo) <= 0
			AVISO(OemtoAnsi(STR0020),OemtoAnsi(STR0053),{"OK"})
			//"Anexos" ### "Os arquivos nao foram salvos corretamente, verifique, e processe novamente"
		Else
			// Executa JOB de rotina ja definida...
			_cMsgMail := "E-mail " + AllTrim(Str(_nCont)) + " de " + AllTrim(Str(_nMsg))
			
			_cRotina := AllTrim(EMLCAB->T_ROTEXEC)
			_bRotina := {|| &_cRotina }
			
			EVAL(_bRotina)
			
			// Apaga o e-mail do servidor...
			//AADD(_aEmlExc,EMLCAB->T_ID)
			IF !EMPTY(ALLTRIM(EMLCAB->T_MSGID))
			   AADD(_aEmlExc,EMLCAB->T_MSGID)
			ELSE 
			   AADD(_aEmlExc,EMLCAB->T_ID)
			ENDIF
		Endif
	Endif
	
	DbSelectArea("EMLCAB")
	EMLCAB->(DbSkip())
End

If Len(_aEmlExc) > 0
	If Len(_aEmlExc) <= 1
		_cMsg  := OemtoAnsi(STR0054)	//"Deseja apagar o e-mail processado ?"
		_cMsg2 := OemtoAnsi(STR0055)	//"Excluindo o e-mail ja processado..."
	Else
		_cMsg  := OemtoAnsi(STR0056)	//"Deseja apagar os e-mail's processados ?"
		_cMsg2 := OemtoAnsi(STR0057)	//"Excluindo os e-mail's ja processados..."
	Endif
	
	If MsgYesNo(_cMsg)
		k550Exclu(_aEmlExc)
	Endif
Endif

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Exclu บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณExclui os e-mail's														  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k550Exclu(_aMsg)

// Caso o array esteja nulo, busca as mensagens selecionadas no browse
If _aMsg == Nil
	DbSelectArea("EMLCAB")
	EMLCAB->(DbGoTop())
	
	While !EMLCAB->(Eof())
		If Marked("T_OK") 
			IF !EMPTY(ALLTRIM(EMLCAB->T_MSGID))
			   AADD(_aEmlExc,EMLCAB->T_MSGID)
			ELSE 
			   AADD(_aEmlExc,EMLCAB->T_ID)
			ENDIF

			AADD(_aMsg,EMLCAB->T_MSGID)
		Endif
		
		EMLCAB->(DbSkip())
	End
	
	If !MsgYesNo(OemtoAnsi(STR0058)+Len(_aMsg) + IIF(Len(_aMsg)==1,oemtoansi(STR0059),OemToAnsi(STR0060)))
		//"Confirma a exclusao de " ### " mensagem ?" ### " mensagens ?"
		Return
	Endif
Endif

LjMsgRun(OemtoAnsi(STR0061),OemtoAnsi(STR0014),{||k550Exc2(_aMsg)})
//"Excluindo os e-mail selecionados/baixados..." ### "Aguarde..."

EMLCAB->(DbGoTop())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Exc2  บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณExclui a mensagem do servidor								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k550Exc2(_aMsg)

// Exclui a mensagem do servidor
KReadMail(_cUsuario,_cSenha,_cSrvPOP,_aMsg,.F.,.T.,"","KDK")

// Exclui mensagem do TRB
EMLCAB->(DbGoTop())
While !EMLCAB->(Eof())
	If ASCAN(_aMsg,EMLCAB->T_MSGID) > 0
		If RecLock("EMLCAB",.F.)
			Delete
			EMLCAB->(MsUnlock())
		Endif
	Endif
	
	EMLCAB->(DbSkip())
End

EMLCAB->(DbGoTop())

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Sincr บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณSincroniza conta de e-mail, buscando novas mensagens        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function k550Sincr()

DbSelectArea("EMLCAB")
Zap

DbSelectArea("EMLITE")
Zap

// Processa recebimento de emails
Processa({||k550Mail()},OemtoAnsi(STR0017))		//"Verificando e-mails"

If EMLCAB->(RecCount()) <= 0
	AVISO(OemtoAnsi(STR0026),OemtoAnsi(STR0027),{"OK"})
	//"Sem Mensagens" ### "Nao foram encontrados e-mails. Tente mais tarde!"
Endif

EMLITE->(DbGoTop())
DbSelectArea("EMLCAB")

EMLCAB->(DbGoTop())

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Marc  บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณMarca/Desmarca os registros                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function k550Marc()

Local _nSelec := 0
Local _nRecno := EMLCAB->(Recno())

Processa({||k550TOk(1)},OemtoAnsi(STR0062))		//"Aguarde... Alterando marca nos registros..."

DbSelectArea("EMLCAB")
EMLCAB->(DbGoTo(_nRecno))

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Desm  บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณMarca/Desmarca os registros                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function k550Desm()

Local _nSelec := 0
Local _nRecno := EMLCAB->(Recno())

Processa({||k550TOk(2)},oemtoAnsi(STR0062))		//"Aguarde... Alterando marca nos registros..."

DbSelectArea("EMLCAB")
EMLCAB->(DbGoTo(_nRecno))

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550TOk   บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณMarca/Desmarca os registros                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k550Tok(_nOpc)

DbSelectArea("EMLCAB")
EMLCAB->(DbGoTop())

While !EMLCAB->(Eof())
	If RecLock("EMLCAB",.F.)
		If _nOpc == 1
			Replace T_OK with cMarca
		Else
			Replace T_OK with "  "
		Endif
		EMLCAB->(MsUnlock())
	Endif
	
	EMLCAB->(DbSkip())
End

EMLCAB->(DbSkip())

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Salva บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณSalva arquivos em anexo, quando escolhida opcao no visualizaบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function k550Salva()

Local _cDirect := Space(50)
Local oDlgSalva, oDirect
Local _lRet := .F.
Local nOpcao
Local _nI

DEFINE MSDIALOG oDlgSalva FROM  154,321 TO 280,643 TITLE OemToAnsi(STR0063) PIXEL	//"Salva anexo em:"

@  7,5 SAY OemToAnsi(STR0064) Size 125,8 OF oDlgSalva PIXEL COLOR CLR_BLUE		//"Informe onde os anexos deverao ser salvos:"
@ 22,5 MSGET oDirect VAR _cDirect Picture "@x" SIZE 140,10 OF oDlgSalva PIXEL

DEFINE SBUTTON FROM 43, 95 TYPE 1 PIXEL ACTION (nOpcao:=1, oDlgSalva:End()) ENABLE OF oDlgSalva
DEFINE SBUTTON FROM 43,127 TYPE 2 PIXEL ACTION (nOpcao:=2, oDlgSalva:End()) ENABLE OF oDlgSalva

ACTIVATE MSDIALOG oDlgSalva CENTER

If (nOpcao==1)
	
	// Valida diretorio
	_cDirect := AllTrim(UPPER(_cDirect))
	
	If Right(_cDirect,1) == "\" ; _cDirect := Substr(_cDirect,1,Len(_cDirect)-1); Endif
	
	If Left(_cDirect,1)  == "\" ; _cDirect := Substr(_cDirect,2,Len(_cDirect)-1); Endif
	
	_aDir := Directory(".\*.*","D")
	
	For _nI := 1 to Len(_aDir)
		If UPPER(_aDir[_nI,1]) == _cDirect
			_lRet := .T.
		Endif
	Next
	
	_cDirect := "\" + _cDirect
	
	If !_lRet
		If MsgYesNo(OemtOansi(STR0065) + Chr(13) + OemtoAnsi(STR0066))
			//"O diretorio [" + _cDirect + "] nao foi encontrado." ### "Deseja cria-lo ?"
			
			MontaDir(_cDirect)
			
			_lRet := .T.
		Else
			If EMLCAB->T_ATTACH > 1
				AVISO(OemtoAnsi(STR0067),OemtoAnsi(STR0068),{"OK"})
				//"Diretorio nao existe" ### "Os anexos nao foram salvos"
			Else
				AVISO(OemtoAnsi(STR0067),OemtoAnsi(STR0069),{"OK"})
				//"Diretorio nao existe" ### "O anexo nao foi salvo"
			Endif
			
		Endif
	Endif
	
	// Chama rotina para salvar o anexo
	If _lRet
		LjMsgRun(OemtoAnsi(STR0070) + _cDirect + " ...",OemtoAnsi(STR0071),{||k550Anexo(_cDirect)})
		//"Aguarde... Salvando anexos na pasta " ### "Salvando anexos"
	Endif
	
Endif

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Anexo บ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณSalva arquivos em anexo, quando escolhida opcao no visualizaบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K550Anexo(_cDirect)

Local _aInfo := {}

_aInfo := KReadMail(_cUsuario,_cSenha,_cSrvPOP,EMLCAB->T_MSGID,.T.,.F.,_cDirect)

If Len(_aInfo) > 0
	If _aInfo[1,KX_BODY] > 1
		AVISO(OemtoAnsi(STR0020),OemToansi(STR0072),{"OK"})
		//"Anexos" ### "Os anexos foram salvos com sucesso"
	Else
		AVISO(OemtoAnsi(STR0020),OemtoAnsi(STR0073),{"OK"})
		//"Anexos" ### "O anexo foi salvo com sucesso"
	Endif
Endif

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณk550Conectบ Autor ณ Marcelo Hruschka   บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณEfetua conexao						s					  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function K550Conect()

DbSelectArea("PD9")
PD9->(DbGoTop())
While !PD9->(Eof())
	_lConect := kConect(PD9->PD9_NOME)
	
	If _lConect
		Exit
	Endif
	
	PD9->(DbSkip())
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKExDialUp บAutor  ณSergio Morilo       บ Data ณ  22/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe conexao dialup cadastrada. Se sim, tenta บฑฑ
ฑฑบ          ณfazer a conexao.                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KExDialUp()
   Local _lRet  := .F.
   Local _aArea := GetArea()
   
   dbSelectArea("PD9")
   dbGoTop()    
   _lRet := !EOF()
   
   RestArea(_aArea)
Return(_lRet)