#include "rwmake.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "ap5mail.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GFEA1183  | Autor ³ Luis Alberto          ³ Data ³ 27/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada na recepcao do Ct-e via SIGAGFE,para      ³±±
±±³          ³ validar conteudo do xml antes da importacao.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGFE - CHAMADO 279401             					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³27/01/15³279402 ³ Valida se o CTe eh do tipo normal	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³28/01/15³279402 ³ Ajuste na variavel de nome do arquivo³±±
±±³               ³        ³       ³e melhoria no conout e move o arquivo ³±±
±±³               ³        ³       ³para pasta de erro					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function GFEA1183()

Local _oCte := Paramixb[1]
Local _lRet := .t.
Local _oXml
Local _nX
Local _cTO := GetNewPar("CE_EMAILGF","informatica@crowncork.com.br") //Email projeto GFE 
Local _cCC := ""
Local _cArqXml:=Substr(_oCte:_INFCTE:_ID:TEXT,4,44) + ".XML" //Felipe - 28/01/15 - Nome do XML
Local _cTpCte := Alltrim(_oCte:_INFCTE:_IDE:_TPCTE:TEXT) //Felipe - 27/01/15 - Tipo do CTe

Private _mErro 

//Felipe - 27/01/15 - Valida se o CTe eh do tipo normal
If _cTpCte <> "0"
	Return _lRet
Else
	_oXml := _oCTe:_INFCTE:_INFCTENORM:_INFCARGA:_INFQ
EndIf

_cDoc       := alltrim(_oCte:_INFCTE:_IDE:_CCT:TEXT)
_cSerie		:= alltrim(_oCte:_INFCTE:_IDE:_serie:TEXT )
_cEmit		:= alltrim(_oCte:_INFCTE:_EMIT:_XNOME:TEXT)

If ValType(_oXml) == "A"
	For _nX := 1 To Len(_oXml)
		If _oXml[_nX]:_CUNID:TEXT == '03' // Unidades
			_nTamVar:=LEN(ALLTRIM(STR(Val(_oXml[_nX]:_QCARGA:TEXT))))
			_nTamCamp := GetAdvFVal("SX3","X3_TAMANHO","GXG_QTVOL",2,"")
			If  _nTamVar > _nTamCamp
				_lRet :=.f.
				alert("Erro no XML " + _cArqXml)
				ConOut("GFEA1183: Erro no XML-> " + _cArqXml) //Felipe - 28/01/15 - Ajuste do conout
				_cAssunto:="Erro no recebimento do xml  ao cte "+_cDoc+ " Serie "+_cSerie+" Emitente "+_cEmit
                _mErro:="Tamanho campo GXG_VTVOL menor do que o a tag Volume contida no xml"
				E_mail(_cArqXml,_merro,_cTO,_cCC,_cAssunto )
			Endif
		Endif
	Next _nX
ElseIf ValType(_oXml) == "O"
	If _oXml:_CUNID:TEXT == '03' // Unidades
		_nTamVar:=LEN(ALLTRIM(STR(Val(_oXml:_QCARGA:TEXT))))
		_nTamCamp := GetAdvFVal("SX3","X3_TAMANHO","GXG_QTVOL",2,"")//GetAdvFVal("SX3","GXG_QTVOL",XFILIAL("SX3")+"GXG_QTVOL",2,"")
		If  _nTamVar > _nTamCamp
				_lRet :=.f.
				alert("Erro no XML " + _cArqXml)
				ConOut("GFEA1183: Erro no XML-> " + _cArqXml) //Felipe - 28/01/15 - Ajuste do conout
				_cAssunto:="Erro no recebimento do xml  ao cte "+_cDoc+ " Serie "+_cSerie+" Emitente "+_cEmit
                _mErro:="Tamanho campo GXG_VTVOL menor do que o a tag Volume contida no xml"
				E_mail(_cArqXml,_merro,_cTO,_cCC,_cAssunto )
		Endif
	EndIf
EndIf

Return _lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ E_MAIL   ºAutor  ³ Alberto            º Data ³  24/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static function E_mail(_cArquivo,_cMotivo,_cTO,_cCC,_cAssunto,_cCodProdu,_nQtdProdu,_cProcesso,_lConting,_cChave,_cHoraIni,_cHoraFim,_lContFim)

Local _cServer   := PadR(Trim( GetMV( 'MV_RELSERV',, '' ) ), 50 ) // smtp.ig.com.br ou 200.181.100.51
Local _cEmail    := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) // fulano@ig.com.br
Local _cPass     := PadR(Trim( GetMV( 'MV_RELPSW',, '' ) ),  50 ) // 123abc
Local _lAuth     :=            GetMV( 'MV_RELAUTH',, .F. )        // Tem Autenticacao ?
Local _cContAuth := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) // Conta Autenticacao
Local _cPswAuth  := PadR(Trim( GetMV( 'MV_RELAPSW',, '' ) ), 50 ) // Senha Autenticacao
Local _lResulConn := .T.
Local _lResulSEND := .T.
Local _lRet       := .T.
Local _cError     := ''
Local _cBody  	:= '<p> Sr. Usuario <br />'

_cArquivo  :=IIF(_cArquivo==NIL," ",_cArquivo )  
_cServer   := AllTrim( _cServer )
_cEmail    := AllTrim( _cEmail )
_cPass     := AllTrim( _cPass )
_cContAuth := AllTrim( _cContAuth )
_cPswAuth  := AllTrim( _cPswAuth )

CONNECT SMTP SERVER _cServer ACCOUNT _cEmail PASSWORD _cPass RESULT _lResulConn

If !_lResulConn
	Get MAIL ERROR _cError
	ApMsgStop( 'Falha na conexão com server de e-mail ( ' + AllTrim( _cError ) + ' ) ')
	Return  .F.
EndIf

If _lAuth
	// Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
	If ! ( _lRet := MailAuth( _cContAuth, _cPswAuth )	 )
		// Se nao conseguiu fazer a Autenticacao usando o E-mail completo,
		// tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
		If !_lRet
			nA 	      := At( '@', _cContAuth )
			_cContAuth := If( nA > 0, SubStr( _cContAuth, 1, nA - 1 ), _cContAuth )
			
			If !( _lRet  := MailAuth( _cContAuth, _cPswAuth ) )
				ApMsgAlert( 'Não conseguiu autenticar conta ( ' + _cContAuth + ' ) ')
				DISCONNECT SMTP SERVER
				Return  .F.
			EndIf
			
		EndIf
	EndIf
EndIf

_cAttach  := "\XMLNFE\NEW\" + _cArquivo
If !empty(_cMotivo)
	_cBody1  := '<p> Segue anexo arquivo  que nao foi importado pelo seguinte motivo: <br />'
	_cBody2  := '<p>  ' + _cMotivo + '  <br />'
	_cBody3  := '<p>  '  +'  <br />'
	_cBody4  := '<p>  '  +'  <br />'
	_cBody5  := '<p>  '  +'  <br />'
Endif

if Empty(_cCC)
	SEND MAIL FROM _cEmail ;
	TO _cTO ;
	SUBJECT _cAssunto ;
	BODY _cBody+_cBody1+_cBody2+_cBody3+_cBody4+_cBody5 ;
	ATTACHMENT _cAttach;
	RESULT _lResulSEND
Else
	SEND MAIL FROM _cEmail ;
	TO _cTO ;
	CC _cCC ;
	SUBJECT _cAssunto ;
	BODY _cBody+_cBody1+_cBody2+_cBody3+_cBody4+_cBody5 ;
	ATTACHMENT _cAttach;
	RESULT _lResulSEND
Endif
If !_lResulSEND
	Get MAIL ERROR _cError
	ApMsgStop( 'Falha no Envio do e-mail ( ' + AllTrim( _cError ) + ' ) ')
	Return  .F.
Endif

If _lResulSEND
	ApMsgInfo( 'E-mail enviado com sucesso' )
	__CopyFile(_cAttach,"\XMLNFE\ERR\" + _cArquivo) //Felipe - 28/01/15 - Copia o arquivo para pasta erro
	fErase(_cAttach) //Felipe - 28/01/15 - Apaga o arquivo da pasta new
Endif

DISCONNECT SMTP SERVER

Return _lRet
