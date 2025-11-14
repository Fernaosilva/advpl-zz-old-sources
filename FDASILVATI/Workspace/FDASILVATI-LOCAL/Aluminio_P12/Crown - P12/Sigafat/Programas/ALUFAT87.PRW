#include "rwmake.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "ap5mail.ch"
#Define ENTER CHR(13)+CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  ALUEST87³AUTOR: ³ Luis Alberto          ³DATA: ³ 02/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Programa para ser processado via schedule e enviar email   ³±±
±±³          ³ com as etiquetas do PIA faturadas em contingencia ou       ³±±
±±³          ³ emergencia que estao aguardando o recebimento do xml da    ³±±
±±³          ³ nf de entrada.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alterado por³ Data   ³ Chamado|Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³03/06/13³264820  ³Atualizacao do assunto do email         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³02/10/13³280605  ³Correcao no criterio para considerar a  ³±±
±±³			   ³        ³        ³etiqueta em contingencia.               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFAT87(aParams)

Private _nProb

if Select("SX2") == 0
	conout("ALUFAT87: Inicio JOB")
	u_PRFAT87(aParams[01],aParams[02])
	if _nProb > 0
		conout("ALUFAT87: Processamento concluido.")
	endif
	conout("ALUFAT87: Fim JOB")
else
	MSAGUARDE({|| u_PRFAT87() }	, "Aguarde, Processando Arquivos XML...")
	Alert("Processamento Concluído!!!" )
	
endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  PRFAT87 ³AUTOR: ³ Luis Alberto          ³DATA: ³ 02/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Processamento para identificar etiquetas em contingencia   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄrÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alterado por³ Data   ³ Chamado|Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³        ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PRFAT87(_cEmp, _cFil)

Local _lGerou := .f.
Local _lRet
Local _cCrLf 	:= Chr(13) + Chr(10)

Private _mErro

If _cEmp =NIL
	_cEmp:=SM0->M0_CODIGO
Endif
If _cFil =NIL
	_cFil:=SM0->M0_CODFIL
Endif
_cArquivo     := '\DATA\ALUFAT87'+_cFil+_cEmp+'.CSV'
_nHandle := MsfCreate(_cArquivo,0)

if Select("SX2") == 0
	prepare environment empresa _cEmp filial _cFil funname "SigaFAT"
endif

_cTO := GetNewPar("CE_EMAILPP"	,"luis.vieira@mrconsultoria.com.br") //Email projeto PIA  
_cCC := ""
if _cCC == ";"
	_cCC := ""
Endif
_aRet		:= {}
_mErro		:= ""

ConOut("ALUFAT87: Iniciando")

_cQuery := " SELECT * "+ENTER
_cQuery += " FROM " +RETSQLNAME("PAH")+ " PAH "+ENTER
_cQuery += " WHERE PAH_FILIAL ='"+ xFilial("PAH")+"'" + ENTER
_cQuery += " AND PAH.D_E_L_E_T_ <> '*' " + ENTER
//_cQuery += "AND ((PAH_A_ST IN('C','G') AND PAH_A_NFRT =' ') OR PAH_A_ST ='M') " + ENTER
_cQuery += "AND ((PAH_A_ST IN('C','G') ) OR PAH_A_ST ='M') " + ENTER //Alberto - 02/10/13- Correcao no criterio de selecao das etiquetas em contingencia
_cQuery += " ORDER BY PAH_A_OPER,PAH_A_PROD,PAH_A_ETIQ" +ENTER

//MEMOWRITE("C:\TEMP\ALUFAT87.SQL",_cQuery)
//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...
If Select('QUERY') > 0
	QUERY->(DbCloseArea())  	
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)

TCSetField("QUERY", "PAH_A_DTFT", "D")
TCSetField("QUERY", "PAH_A_DNFO", "D")
TCSetField("QUERY", "PAH_A_DTRT", "D")      
TCSetField("QUERY", "PAH_A_DTNS", "D")
TCSetField("QUERY", "PAH_A_QTD", "N", 12, 4)

DBSELECTAREA("QUERY")
_cCabec     := "Operador;Almoxarifado;Etiqueta;Produto;Descricao;Qtde;Nf Origem;Data;Nf Retorno;Data;Nf Faturamento;Data;Status;"
fWrite(_nHandle,_cCabec)
fWrite(_nHandle, _cCrLf ) // Pula linha

While QUERY->(!Eof())


    _cDesc := ALLTRIM(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+QUERY->PAH_A_PROD,1,""))
    _cNome := ALLTRIM(GetAdvFVal("PAG","PAG_A_DESC",XFILIAL("PAG")+QUERY->PAH_A_OPER,1,""))
    _cStatus:=" "
    If QUERY->PAH_A_ST ='C'
   	   _cStatus:= 'Contingencia'
    Elseif QUERY->PAH_A_ST ='M'
   	   _cStatus:= 'Emergencia'
    Elseif QUERY->PAH_A_ST ='G'
   	   _cStatus:= 'Faturada Contingencia'
    Endif

	_lGerou := .t.
	fWrite(_nHandle, Transform(_cNome,"@!") + ";" )                           
	fWrite(_nHandle, Transform("'"+QUERY->PAH_A_ARM,"@!") + ";" )
	fWrite(_nHandle, Transform("'"+QUERY->PAH_A_ETIQ,"@!") + ";" )
	fWrite(_nHandle, Transform("'"+QUERY->PAH_A_PROD,"@!") + ";" )
	fWrite(_nHandle, Transform(_cDesc,"@!") + ";" )                           
	fWrite(_nHandle, Transform(QUERY->PAH_A_QTD,"@E 999,999,999,999.99") + ";" )                           
	fWrite(_nHandle, Transform("'"+QUERY->PAH_A_NFOR,"@!") + ";" )
	fWrite(_nHandle, Transform(QUERY->PAH_A_DNFO,"@D") + ";" )
	fWrite(_nHandle, Transform("'"+QUERY->PAH_A_NFRT,"@!") + ";" )
	fWrite(_nHandle, Transform(QUERY->PAH_A_DTRT,"@D") + ";" )
	fWrite(_nHandle, Transform("'"+QUERY->PAH_A_NFFT,"@!") + ";" )
	fWrite(_nHandle, Transform(QUERY->PAH_A_DTFT,"@D") + ";" )
	fWrite(_nHandle, Transform(_cStatus,"@!") + ";" )

	fWrite(_nHandle, _cCrLf ) // Pula linha

   dbSkip() // Avanca o ponteiro do registro no arquivo
EndDo
DbSelectArea("QUERY")
DbCloseArea()

fClose(_nHandle)

If _lGerou
	_merro 	+= "  Segue planilha com etiquetas que foram faturadas em modo de contingencia ou emergencia e estão aguardando a geração da nota fiscal de retorno na filial "+ALLTRIM(SM0->M0_NOME) +ENTER 
//	alert("Erro no XML " + _cArqXml + chr(13) +;
//	" As seguintes etiquetas mencionadas na mesma tag nao pertecem a mesma nota fiscal de referencia: "+ENTER +_cEtiqNF	)
//	ConOut("ALUFA87: Erro no XML-> " + _cArqXml)
//	_nProb++

    //Alberto - 03/06/13-Atualizacao do assunto do email
	_cAssunto:="Etiquetas faturadas em contingencia ou emergencia aguardando a DANFE de retorno da KMC. "
	E_mail(_cArquivo,_merro,_cTO,_cCC,_cAssunto )

Endif


ConOut("ALUFA87: Concluido")


Return()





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
Static function E_mail(_cArquivo,_cMotivo,_cTO,_cCC,_cAssunto,_cCodProdu,_nQtdProdu,_cProcesso)
Local _cServer   := PadR(Trim( GetMV( 'MV_RELSERV',, '' ) ), 50 ) // mail.crowncork.com.br:587                                                                                                                                                                                                                                 
Local _cEmail    := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) // informatica@crowncork.com.br                                                                                                                                                                                                                              
Local _cPass     := PadR(Trim( GetMV( 'MV_RELPSW',, '' ) ),  50 ) // crw587                                                                                                                                                                                                                                                    
Local _lAuth     :=            GetMV( 'MV_RELAUTH',, .T. )        // Tem Autenticacao ?
Local _cContAuth := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) // Conta Autenticacao //informatica@crowncork.com.br                                                                                                                                                                                                                              
Local _cPswAuth  := PadR(Trim( GetMV( 'MV_RELAPSW',, '' ) ), 50 ) // Senha Autenticacao //crw587
Local _lResulConn := .T.
Local _lResulSEND := .T.
Local _lRet       := .T.
Local _cError     := ''
//Local nPag      := 0
//Local eScolha   := 0
//Local Opcoes :=  {"Continua" , "Aborta"}
Local _cBody  	:= '<p> Sr. Usuario <br />'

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
	//
	// Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
	//
	If ! ( _lRet := MailAuth( _cContAuth, _cPswAuth )	 )
		//
		// Se nao conseguiu fazer a Autenticacao usando o E-mail completo,
		// tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
		//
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

_cAttach  := _cArquivo
If !empty(_cMotivo)
	_cBody1  := '<p> <br />'
	_cBody2  := '<p>  ' + _cMotivo + '  <br />'
	_cBody3  := '<p>  '  +'  <br />'
	_cBody4  := '<p>  '  +'  <br />'
Else
	//Alberto - 06/04/11- Incluido o processo, o produto e a qtde no email
	_cBody1  := '<p> Segue anexo arquivo importado referente ao projeto PIA <br />'
	_cBody2  := '<p> Processo Fat.PIA: ' + ALLTRIM(_cProcesso)  + '  <br />'
	_cBody3  := '<p> Produto: ' + ALLTRIM(_cCodProdu) + '  <br />'
	_cBody4  := '<p> Qtde: ' + ALLTRIM(str(_nQtdProdu)) + '  <br />'
Endif


if Empty(_cCC)
	SEND MAIL FROM _cEmail ;
	TO _cTO ;
	SUBJECT _cAssunto ;
	BODY _cBody+_cBody1+_cBody2+_cBody3+_cBody4 ;
	ATTACHMENT _cAttach;
	RESULT _lResulSEND
Else
	SEND MAIL FROM _cEmail ;
	TO _cTO ;
	CC _cCC ;
	SUBJECT _cAssunto ;
	BODY _cBody+_cBody1+_cBody2 ;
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
Endif

DISCONNECT SMTP SERVER

Return _lRet

