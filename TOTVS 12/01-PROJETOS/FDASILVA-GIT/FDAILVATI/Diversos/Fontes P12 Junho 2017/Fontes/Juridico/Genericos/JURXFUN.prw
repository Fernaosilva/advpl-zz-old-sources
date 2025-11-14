#INCLUDE 'JURXFUN.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'DBSTRUCT.CH'
#INCLUDE 'SHELL.CH'

Static aEmprSM0   := {}      // Dados das Empresas Filiais do Sigamat.Emp
Static aLegenda   := {}      // Vetor com as legendas de rotinas do sistema
Static aGrupos    := {}      // Vetor com as grupos de campos  de rotinas do sistema
Static aObrigat   := {}      // Vetor com os campos obrigatorios de rotinas do sistema
Static xVarPassag := NIL     // Variavel Static  para passagem de valores entre funcoes
Static __x3Cache  := {}      // Informacoes diversas dos SX3

//Static aAddRules  := {} // Vetor com as regras de aAddRules do sistema

//-------------------------------------------------------------------
/*/{Protheus.doc} IsJurTab
Verifica se uma tabela do sistema faz parte do modulo SIGAJURI.
Uso Geral.

@param 	cTabela  	Tabela a ser verificada
@param 	lShowMsg 	.T./.F. Exibe ou nao mensagem de erro

@Return lRet	 	.T./.F. A tabela pertence ou nao ao modulo SIGAJURI

@sample
If !IsJurTab( 'NQ1', .F. )
	ApMsgStop( 'Tabela nao pertence ao Modulo Juridico' )
EndIf

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function IsJurTab( cTabela, lShowMsg )
Local   lRet := .F.

ParamType 0 Var cTabela    As Character
ParamType 1 Var lShowMsg   As Logical   Optional Default .T.

cTabela := AllTrim( cTabela )
lRet    := ( ( cTabela >= 'NQ0' .AND. cTabela <= 'NZZ' ) .OR. ( cTabela >= 'OO0' .AND. cTabela <= 'OYZ' ) ) ;
.AND. !cTabela $ 'NQ0/NQD/NQF/NQP/NQT'

If !lRet .AND. lShowMsg
	JurMsgErro( STR0001 + cTabela + STR0002, ProcName() ) // "A tabela "###" n�o faz parte do módulo SIGAJURI."
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCabLog
Cria cabe�alho com informacoes de ambiemte para uso com AutoGrLog.
Uso Geral.

@param 	cTitulo  	Titulo a ser gravado no LOGS

@sample
JurCabLog( 'ROTINA DE IMPORTA��O' ))

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCabLog( cTitulo )

ParamType 0 Var cTitulo    As Character Optional Default STR0034 + FunName() // "ARQUIVO DE LOG "

AutoGrLog( Replicate( '-', 78 ) )
AutoGrLog( cTitulo )
AutoGrLog( Replicate( '-', 78 ) )
AutoGrLog( STR0035 + cEmpAnt + '/' + cFilAnt             ) // "Empresa/Filial .....: "
AutoGrLog( STR0036 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) ) // "Nome Empresa .......: "
AutoGrLog( STR0037 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) ) // "Nome Filial ........: "
AutoGrLog( STR0038 + DToC( dDataBase )                   ) // "DataBase ...........: "
AutoGrLog( STR0039 + DToC( Date() ) + ' / ' + Time()     ) // "Data/Hora ..........: "
AutoGrLog( STR0040 + GetEnvServer()                      ) // "Environment ........: "
AutoGrLog( STR0041 + GetSrvProfString( 'RootPath' , '' ) ) // "RootPath ...........: "
AutoGrLog( STR0042 + GetSrvProfString( 'StartPath', '' ) ) // "StartPath ..........: "
AutoGrLog( STR0043 + GetVersao( .T. )                    ) // "Versao .............: "
AutoGrLog( STR0044 + GetModuleFileName()                 ) // "Modulo .............: "
AutoGrLog( STR0045 + __cUserID + ' ' +  cUserName        ) // "Usuario Microsiga ..: "
AutoGrLog( STR0046 + GetComputerName()                   ) // "Computer Name ......: "
AutoGrLog( STR0047 + ProcName( 1 ) + ' / ' + FunName()   ) // "ProcName(1)/FunName : "
AutoGrLog( STR0044 + AllTrim( Str( nModulo ) ) + ' ' + cModulo ) // "Modulo .............: "
AutoGrLog( Replicate( '-', 78 ) )
AutoGrLog( ' ' )
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JurMkDir
Rotina para criacao de diretorios/subdiretorios.
Uso Geral.

@param 	cDir  		Diretorio a ser Criado

@sample
JurMkDir( '\integracao\logs\tabelas' )

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMkDir( cDir, lShowMsg )
Local cAux      := ''
Local cDirCriar := ''
Local cDirTrb   := ''
Local lRet      := .T.
Local nPosBarra := 0

ParamType 0 Var cDir       As Character
ParamType 1 Var lShowMsg   As Logical  Optional Default .T.

cAux      := AllTrim( cDir )
cDirTrb   := cAux + IIf( SubStr( cAux, Len( cAux ), 1 ) <> '\', '\', '' )
cDirCriar := IIf( '\\' $ cDirTrb, '\\', '\' )

While Len( cDirTrb ) > 0
	nPosBarra := At( '\', cDirTrb )

	If nPosBarra > 2
		cDirCriar += SubStr( cDirTrb, 1, nPosBarra )
		If MakeDir( cDirCriar ) <> 0 .AND. MakeDir( cDirCriar ) <> 5
			lRet := .F.
			If lShowMsg
				JurMsgErro( STR0111 + cDirCriar ) //'Erro ao criar pasta '
			EndIf
			Exit
		EndIf
	EndIf

	cDirTrb   := SubStr( cDirTrb, nPosBarra + 1 )
EndDo

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurRmvDir
Rotina para remover de diretorios e subdiretorios.
Uso Geral.

@param 	cDir	    Diretorio/subdiretorio a ser criado
@param 	lCompleto   Se remove ou n�o todos os niveis do Diretorio/subdiretorio informado
@param 	lElimArq	Se remove ou n�o as pastas dos Diretorio/subdiretorio

@sample

If !JurRmvDir( '\temp\log' )
	JurMsgErro( 'Diretorio nao pode ser removido' )
EndIf

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurRmvDir( cDir, lCompleto, lElimArq )
Local aLimpar   := {}
Local cDirElim  := '\'
Local cDirTrb   := cDir + IIf( SubStr( cDir, Len( cDir ), 1 ) <> '\', '\', '' )
Local lRet      := .T.
Local nI        := 0
Local nPosBarra := 0

ParamType 0 Var cDir       As Character
ParamType 1 Var lCompleto  As Logical Optional Default .F.
ParamType 2 Var lElimArq   As Logical Optional Default .F.

cDir      := JurBarFim( cDir )

If lCompleto

	//
	// Elimina toda a arvore do diretorio
	//
	//While Len( cDirTrb ) > 0
	nPosBarra := RAt( '\', cDirTrb )

	If nPosBarra > 2
		cDirElim := SubStr( cDirTrb, 1, nPosBarra )

		If lIsDir( cDirElim )
			//
			// Elimina arquivos do diretorio
			//
			If lElimArq
				aLimpar := Directory( cDirElim + '*.*', 'D' )
				aSort( aLimpar,,, { | z, w | w[NPOSDIRATRIB]+w[NPOSDIRNOME] < z[NPOSDIRATRIB]+z[NPOSDIRNOME] } )

				For nI := 1 To Len( aLimpar )
					If SubStr(aLimpar[nI][NPOSDIRNOME], 1, 1 ) <> '.'

						If aLimpar[nI][NPOSDIRATRIB] == 'D'
							JurRmvDir( AllTrim( cDirElim + aLimpar[nI][NPOSDIRNOME] ), lCompleto, lElimArq )
						EndIf

						FErase( cDirElim + aLimpar[nI][NPOSDIRNOME] )

					EndIf
				Next


			EndIf

			If !( lRet := DirRemove( cDirElim ) )
				//Exit
			EndIf

		EndIf

	EndIf

	//	cDirTrb := SubStr( cDirTrb, 1, nPosBarra - 1 )
	//EndDo

Else

	//
	// Elimina so o nivel mais baixo do diretorio
	//
	If lIsDir( cDir )

		//
		// Elimina arquivos do diretorio
		//
		If lElimArq
			aLimpar := Directory( cDir + '*.*' )
			aEval( aLimpar, { |y, x| FErase( cDir + aLimpar[x][NPOSDIRNOME] ) } )
		EndIf

		lRet := DirRemove( cDir )
	EndIf

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurTrocaExt
Devolve o nome de um arquivo com a extensao trocada
Uso Geral.

@param 	cNomeArq    Nome do arquivo
@param 	cNovaExt    Nova extensao, sem o ponto

@sample

cNomeArq  := "\system\teste.log"
cNomeArq  := JurTrocaExt( cNomeArq, "TXT" )
// Retorna "\system\teste.txt"

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTrocaExt( cNomeArq, cNovaExt )
Local nPos := 0

ParamType 0 Var cNomeArq       As Character
ParamType 1 Var cNovaExt       As Character


If cNomeArq <> NIL .AND. cNovaExt <> NIL
	cNomeArq := AllTrim( cNomeArq )

	If ( nPos := RAt( '.', cNomeArq ) ) > 0
		cNomeArq := Left( cNomeArq, nPos - 1 ) + cNovaExt
	Else
		cNomeArq += ( '.' + cNovaExt )
	EndIf
EndIf

Return cNomeArq


//-------------------------------------------------------------------
/*/{Protheus.doc} JurDUteis
Calcula Quantidade de Dias Uteis entre duas datas
Uso Geral.

@param 	dData1    Primeira Data
@param 	dData2    Segunda Data

@sample

nQtdDias := JurDUteis( CToD( '01/10/09' ), CToD( '10/10/09') )
// Retorna 7


@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDUteis( dData1, dData2 )
Local nRet := 0
Local nI   := 0
Local dAux := CToD( '  /  /  ' )

ParamType 0 Var dData1       As Date Optional Default Date()
ParamType 1 Var dData2       As Date Optional Default Date()

If dData2 < dData1
	dAux   := dData1
	dData1 := dData2
	dData2 := dAux
EndIf

For nI := 1 To ( dData2 - dData1 ) + 1
	nRet += IIf( dData1 == DataValida( dData1 ), 1, 0 )
	dData1++
Next

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsDUtil
Verifica de o data � um dia util
Uso Geral.

@param 	dData     Data de referencia

@sample

If JurIsDUtil( CToD( '01/10/09' ) )
	...
EndIf

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsDUtil( dData )
ParamType 0 Var dData       As Date Optional Default Date()
Return ( dData == DataValida( dData ) )


//-------------------------------------------------------------------
/*/{Protheus.doc} JurUsers
Retorna um Array como os usarios do sistema.
Uso Geral.

@param 	Nenhum

@Return aRet     	( A ) Array com as informacoes na estrutura
[1] Codigo do Usuario
[2] Nome do Usuario
[3] E-mail
[4] Departamento

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurUsers()
Local aAux := AllUsers()
Local aRet := {}
Local nI   := 0

For nI := 1 To Len( aAux )
	If nI == 1
		aAdd( aRet, { aAux[nI][1], aAux[nI][2], aAux[nI][4], aAux[nI][2] , ''           } )
	Else
		aAdd( aRet, { aAux[nI][1], aAux[nI][2], aAux[nI][4], aAux[nI][14], aAux[nI][12] } )
	EndIf
Next

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurMoeda
Verifica se a moeda existe no SX3.
Uso Geral.

@param 	nMoeda		Numeroda Moeda

@Return lRet	 	.T./.F. A moeda esta valida ou nao

@sample
JurMoeda( M->NQ1_MOEDA ) // Conteudo 1 .. 99

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMoeda( nMoeda )
Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )
Local cMoeda   := ''
Local lRet     := .T.

ParamType 0 Var nMoeda     As Numeric

cMoeda := AllTrim( Str( nMoeda ) )

SX3->( dbSetOrder( 2 ) )
If !SX3->( dbSeek( PadR( 'M2_MOEDA' + cMoeda, 10 ) ) )
	Help ( ' ', 1, 'SEMMOEDA' )
	lRet := .F.
EndIf

RestArea( aAreaSX3 )
RestArea( aArea    )
Return lRet

Function JurMoed( nMoeda )
Return JurMoeda( nMoeda )

Function JurSM0Ex( cEmp, lShowmsg )

Local lOpen      := .F.
Local nLoop      := 0

Default lShowmsg := .T.

If Select( 'SM0' ) >  0
	SM0->( dbCloseArea() )
EndIf

For nLoop := 1 To 20
	dbUseArea( .T.,, 'SIGAMAT.EMP', 'SM0', .F., .F. )

	If !Empty( Select( 'SM0' ) )
		lOpen := .T.
		dbSetIndex( 'SIGAMAT.IND' )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If cEmp <> NIL
	SM0->( dbSeek( cEmpresa ) )
EndIf

If !lOpen .AND. lShowmsg
	JurMsgErro( STR0003, ProcName() ) // "N�o foi poss�vel a abertura da tabela de empresas de forma exclusiva."
EndIf

Return lOpen


//-------------------------------------------------------------------
/*/{Protheus.doc} JurMsgErro
Exibe Mensagem de erro.
Uso Geral.

@param 	cMsg		Mensagem de erro
@param 	cRotina		Nome da rotina a ser exibida na janela
@param  cSolucao   Mensagem de solu��o

@Return lRet	 	 .F. Sempre retorna .F. indicando um erro para poder
usar em gatilhos e valida�ões onde exibira a mensagem
e retornara .F.

@sample
lRetorno := IIf(nTotal > 0 , .T.,  JurMsgErro( 'Total esta zerado', 'MinhaRotina' )

@see JurMsgOK

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMsgErro( cMsg, cRotina, cSolucao, lDetail )
Local oModel := FWModelActive()
Local aErro   := {}
Local cAux    := ""
Local cCampo  := ""
Local lMsgErr := .F.
Local lCpoErr := .F.

ParamType 0 Var cMsg       As Character Optional Default STR0004 // "Erro ..."
ParamType 1 Var cRotina    As Character Optional Default ProcName( 1 )
ParamType 2 Var cSolucao  As Character Optional Default ""
ParamType 4 Var lDetail   As Logical   Optional Default .T.

If oModel <> NIL .And. lDetail
	aErro := oModel:GetErrorMessage()
	lMsgErr := JChkArray(aErro, 6)
	lCpoErr := JChkArray(aErro, 4)

	If lMsgErr .Or. lCpoErr
		cAux := CRLF+"--------------------"+CRLF + STR0105 + CRLF //"Detalhes t�cnicos:"
		If lMsgErr
			cAux += aErro[6] + CRLF //[6] = mensagem do erro
		EndIf
		If lCpoErr
			cAux += I18N(STR0149, {aErro[4]} )+ CRLF // "Campo: #1"
		EndIf
	EndIf

	If Empty(cSolucao) .And. JChkArray(aErro, 7)
		cSolucao := aErro[7] //[7] = Solu��o
	EndIf
	cMsg += cAux
EndIF

Help("",1,"HELP",cRotina,cMsg,1,,,,,,,{cSolucao}) // Alterado pois algumas vezes estava aparecendo a mensagem em branco.

//Caso n�o tenha interface apresenta mensagem no log
If IsBlind()
	JurConOut(I18n("#1 - " + cMsg, {cRotina}))
EndIF

Return .F.


//-------------------------------------------------------------------
/*/{Protheus.doc} JurMsgOk
Exibe Mensagem de Ok.
Uso Geral.

@param 	cMsg		Mensagem de erro
@param 	cRotina		Nome da rotina a ser exibida na janela

@Return lRet	 	 .T. Sempre retorna .T. para poder
usar em gatilhos e valida�ões, onde exibira a mensagem e retornara .T.

@sample
lRetorno := IIf(nTotal > 0 , JurMsgOk( 'Total calculado', 'MinhaRotina' ), .F. )

@see JurMsgErro

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMsgOk( cMsg, cRotina )

ParamType 0 Var cMsg       As Character Optional Default STR0005 // "Ok ..."
ParamType 0 Var cRotina    As Character Optional Default ProcName( 1 )

Help( ,, 'HELP', cRotina, cMsg, 1, 0)

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} JurEnvMail
Rotina Generica de Envio de E-mail.
Uso Geral.

@param 	cDe	   		Remetente
@param 	cPara		Destinatario, quando mais de um separar por ";"
@param 	cCc			Destinatario de Copia, quando mais de um separar por ";"
@param 	cAssunto	Assunto
@param 	cAnexo		Anexo a ser enviado, devem estar abaixo do RootPath, com caminho completo
e quando mais de um separados por ";"
@param 	cMsg		Mensagem do e-mail no formato texto ou html

@sample
JurEnvMail( "MeuNome", "destinatario@totvs.com.br",, "Teste de Envio",, "<b>TESTE DE ENVIO<b>" )

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurEnvMail( cDe, cPara, cCc, cCCO, cAssunto, cAnexo, cMsg, cServer, cEmail, cPass, lAuth, cContAuth, cPswAuth, lSSL, lTLS)
Local lResulConn := .T.
Local lResulsend := .T.
Local cError     := ''
Local lRet       := .T.
Local nA         := 0
Local cFrom      := ''

ParamType 0  Var cDe       As Character Optional Default NIL
ParamType 1  Var cPara     As Character
ParamType 2  Var cCc       As Character Optional Default NIL
ParamType 3  Var cCCO      As Character Optional Default ""
ParamType 4  Var cAssunto  As Character
ParamType 5  Var cAnexo    As Character Optional Default NIL
ParamType 6  Var cMsg      As Character Optional Default ""
ParamType 7  Var cServer   As Character Optional Default Trim( SuperGetMV( 'MV_RELSERV',, '' ) )  // smtp.dominio.com.br ou 200.181.100.51
ParamType 8  Var cEmail    As Character Optional Default Trim( SuperGetMV( 'MV_RELACNT',, '' ) )  // fulano@dominio.com.br
ParamType 9  Var cPass     As Character Optional Default Trim( SuperGetMV( 'MV_RELPSW' ,, '' ) )  // senha
ParamType 9  Var lAuth     As Logical   Optional Default       SuperGetMV( 'MV_RELAUTH',, .F.  )  // Tem Autenticacao ?
ParamType 10 Var cContAuth As Character Optional Default Trim( SuperGetMV( 'MV_RELACNT',, '' ) )  // Conta Autenticacao
ParamType 11 Var cPswAuth  As Character Optional Default Trim( SuperGetMV( 'MV_RELAPSW',, '' ) )  // Senha Autenticacao
ParamType 12 Var lSSL      As Logical   Optional Default       SuperGetMV( 'MV_RELSSL',, .F.   )  // Utiliza protocolo SSL
ParamType 13 Var lTLS      As Logical   Optional Default       SuperGetMV( 'MV_RELTLS',, .F.   )  // Utiliza protocolo TLS



If Empty( cServer ) .AND. Empty( cEmail ) .AND. Empty( cPass )
	lRet := .F.
	cMsg := STR0006 // "Não foram definidos um ou mais parâmetros de configuração para envio de e-mail pelo Protheus."

	ConOut( JurTimeStamp( 2 ) + ' ' + cMsg )

	If !IsBlind()
		JurMsgErro( cMsg, cAssunto )
	EndIf

	Return lRet
EndIf

cDe      := IIf( cDe == NIL, SuperGetMV( 'MV_RELFROM',, STR0007 + GetVersao() ), AllTrim( cDe ) ) // "Microsiga Protheus "
cDe      := IIf( Empty( cDe ), cEmail, cDe )
cPara    := AllTrim( cPara )
cCC      := AllTrim( cCC )
cAssunto := IIf( Empty( cAssunto), STR0008, AllTrim( cAssunto ) ) // "<sem assunto>"
cAnexo   := AllTrim( cAnexo )
cAnexo   := IIf(  Left( cAnexo, 1 ) == ';', SubStr( cAnexo, 2 )                  , cAnexo )
cAnexo   := IIf( Right( cAnexo, 1 ) == ';', SubStr( cAnexo, 1, Len( cAnexo) - 1 ), cAnexo )

If lAuth
	If Empty( cContAuth ) .OR. Empty( cPswAuth )
		lRet := .F.
		cMsg := STR0009 // "Não foram definidos conta ou senha de autenticação para envio de e-mail pelo Protheus."

		ConOut( JurTimeStamp( 2 ) + ' ' + cMsg )

		If !IsBlind()
			JurMsgErro( cMsg, cAssunto )
		EndIf

		Return lRet
	EndIf
EndIf

		If lSSL .And. lTLS
				CONNECT SMTP SERVER cServer ACCOUNT cEmail PASSWORD cPass RESULT lResulConn TLS SSL
			ElseIf lSSL .and. !lTLS
				CONNECT SMTP SERVER cServer ACCOUNT cEmail PASSWORD cPass RESULT lResulConn SSL
			ElseIf lTLS .and. !lSSL
				CONNECT SMTP SERVER cServer ACCOUNT cEmail PASSWORD cPass RESULT lResulConn TLS
			Else
				CONNECT SMTP SERVER cServer ACCOUNT cEmail PASSWORD cPass RESULT lResulConn
			EndIf

If !lResulConn
	lRet := .F.

	GET MAIL ERROR cError
	cMsg := STR0010 + ' (' + cError + ' )' // "Falha na conexão para envio de e-mail"
	ConOut( JurTimeStamp( 2 ) + ' ' +  cMsg )

	If !IsBlind()
		JurMsgErro( cMsg, cAssunto )
	EndIf

	Return lRet
EndIf

If lAuth
	//
	// Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
	//
	If !( lRet := MailAuth( cContAuth, cPswAuth )   )
		//
		// Se nao conseguiu fazer a Autenticacao usando o E-mail completo,
		// tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
		//
		If !lRet
			nA        := At( '@', cContAuth )
			cContAuth := IIf( nA > 0, SubStr( cContAuth, 1, nA - 1 ), cContAuth )

			If !( lRet  := MailAuth( cContAuth, cPswAuth ) )
				lRet := .F.
				cMsg := STR0011 + ' ( ' + cContAuth + ' )' // "Não conseguiu autenticar conta de e-mail"

				ConOut( JurTimeStamp( 2 ) + ' ' + cMsg )

				If !IsBlind()
					ApMsgAlert( cMsg )
				EndIf

			//	DISCONNECT SMTP SERVER

				Return lRet
			EndIf

		EndIf
	EndIf
EndIf

cFrom := cDe
If AllTrim( Lower( cDe ) ) <> AllTrim( Lower( cEmail ) )
	cFrom := AllTrim( cDe ) + ' <' + AllTrim( cEmail ) + '>'
EndIf

If      Empty( cCc ) .AND.  Empty( cAnexo ) .And. Empty( cCCO )
	SEND MAIL FROM cFrom TO cPara SUBJECT cAssunto BODY cMsg RESULT lResulSend

ElseIf  Empty( cCc ) .AND. !Empty( cAnexo ) .And. Empty( cCCO )
	SEND MAIL FROM cFrom TO cPara SUBJECT cAssunto BODY cMsg ATTACHMENT cAnexo RESULT lResulSend

ElseIf  Empty( cCc ) .AND. !Empty( cAnexo ) .And. !Empty( cCCO )
	SEND MAIL FROM cFrom TO cPara BCC cCCO SUBJECT cAssunto BODY cMsg ATTACHMENT cAnexo RESULT lResulSend

ElseIf !Empty( cCc ) .AND.  Empty( cAnexo ) .And. Empty( cCCO )
	SEND MAIL FROM cFrom TO cPara CC cCc SUBJECT cAssunto BODY cMsg RESULT lResulSend

ElseIf !Empty( cCc ) .AND.  Empty( cAnexo ) .And. !Empty( cCCO )
	SEND MAIL FROM cFrom TO cPara CC cCc BCC cCCO SUBJECT cAssunto BODY cMsg RESULT lResulSend

Else
	SEND MAIL FROM cFrom TO cPara CC cCc BCC cCCO SUBJECT cAssunto BODY cMsg ATTACHMENT cAnexo RESULT lResulSend

EndIf

If !lResulSend
	GET MAIL ERROR cError
	lRet := .F.
	cMsg := STR0012 + ' ( ' + cError + ' )' // "Falha no envio do e-mail "

	ConOut( JurTimeStamp( 2 ) + ' ' + cMsg )

	If !IsBlind()
		JurMsgErro( cMsg, cAssunto )
	EndIf

Else
	ConOut( STR0013 + '[' + cPara    + ']' ) // "Enviado e-mail Para: "
	ConOut( STR0014 + '[' + cAssunto + ']' ) // "            Assunto: "

EndIf

DISCONNECT SMTP SERVER

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JurDtExten
Rotina que retorna uma data por extenso.
Uso Geral.

@param 	dData		Data de referencia
@param 	lMunicip	Inclui o nome do Municipio ou nao.
@param 	cIdioma		Idioma da Data

@return	cRet		Data por extenso

@sample
//
// Ex. 13/07/05  -> 13 de maio de 2009  ou
//                  Sao Paulo, 13 de maio de 2009
//
JurDtExten( Date(), .T. ) // Sao Paulo, 13 de maio de 2009
JurDtExten( Date(), .F. ) // 13 de maio de 2009
JurDtExten( Date(), .F., 'ENGLISH' ) // May 13th of 2009  ==> cIdioma 'PORTUGUESE', 'ENGLISH', 'SPANISH'

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDtExten( dData, lMunicip, cIdioma )
Local cRet
Local cAux := ''
Local nDia := 0

ParamType 0 Var dData      As Date      Optional Default dDataBase
ParamType 1 Var lMunicip   As Logical   Optional Default .F.
ParamType 2 Var cIdioma    As Character Optional Default __Language

cIdioma := Upper( cIdioma )

If     cIdioma == 'PORTUGUESE'
	cRet := IIf( lMunicip, Capital( AllTrim( SM0->M0_CIDENT ) ) + ', ' , '' ) + ;
	AllTrim( Str( Day( dData ) ,2) + ' de ' + ;
	Capital( AllTrim( MesExtenso( Month( dData ) ) ) ) +' de '+ ;
	Str( Year( dData) , 4 ) )

ElseIf cIdioma == 'ENGLISH'
	nDia := Day( dData )
	If nDia >= 4 .AND. nDia <= 20
		cAux := "th"
	Else
		cAux := IIf( Right( Str( nDia), 1 ) =="1", "st",;
		IIf( Right( Str( nDia ), 1 ) == "2", "nd",;
		IIf( Right( Str( nDia ), 1 ) == "3", "rd",;
		"th" ) ) )
	EndIf

	cRet := AllTrim( Capital ( MesExtenso( Month( dData ) ) ) ) +', '+ ;
	AllTrim( Str( nDia, 2 ) + cAux + ' of ' + ;
	Str( Year( dData ), 4 ) ) + ;
	IIf( lMunicip, ' ' + Capital( AllTrim( SM0->M0_CIDENT ) ), '' )

ElseIf cIdioma == 'SPANISH'
	cRet := IIf( lMunicip, Capital( AllTrim( SM0->M0_CIDENT ) ) + ', ' , '' ) + ;
	AllTrim( Str( Day( dData ), 2 ) + ' de ' + ;
	Capital( AllTrim( MesExtenso( Month( dData ) ) ) ) +' de '+ ;
	Str( Year( dData ), 4 ) )

EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurTimeStamp
Funcao para retornar o time stamp.
Uso Geral.

@param 	nTipo		Tipo do time stamp, Onde
1 =	aaaammddhhmmss
2 = [FUNNAME/ROTINA dd/mm hh:mm]
3 = [dd/mm hh:mm]

@return	cRet		String com o time stamp

@sample
//
// Ex. dia  01/06/2009
//     hora 12:10:05
//
Alert( JurTimeStamp( 1 ) // Retorna 20090601121005
Alert( JurTimeStamp( 2 ) // Retorna [FUNNAME/ROTINA 01/06 12:05] ]
Alert( JurTimeStamp( 3 ) // Retorna [01/06 12:05]

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTimeStamp( nTipo )
Local cRet    := ''
Local cRotina := ''

ParamType 0 Var nTipo      As Numeric Optional Default 1

If     nTipo == 1
	cRet    := DToS( Date() )+ StrTran( Time(), ':', '' )

ElseIf nTipo == 2
	cRotina := ProcName( 1 )
	cRotina := IIf( SubStr( cRotina, 1, 2 ) $ 'u_/U_', SubStr( cRotina, 3 ), cRotina )
	cRet    := '[' + FunName() +'/'+ cRotina + ' ' + SubStr( DtoC( Date() ), 1, 5 ) + ' ' + SubStr( Time(), 1, 5 ) + ']'

ElseIf nTipo == 3
	cRet    := '[' + SubStr( DtoC( Date() ), 1, 5 ) + ' ' + SubStr( Time(), 1, 5 ) + ']'

EndIf

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÿÿÿÿÿÿÿÿÿÿÑÿÿÿÿÿÿÿÿÿÿËÿÿÿÿÿÿÿÑÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿËÿÿÿÿÿÿÑÿÿÿÿÿÿÿÿÿÿÿÿÿ»±±
±±ºRotina    ³LimpaCpo  ºAutor  ³Ernani Forastieri   º Data ³  10/10/03   º±±
±±ÌÿÿÿÿÿÿÿÿÿÿØÿÿÿÿÿÿÿÿÿÿÊÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÊÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ¹±±
±±ºDescricao ³ Funcao auxiliar para "limpar" o campo                      º±±
±±º          ³                                                            º±±
±±ÌÿÿÿÿÿÿÿÿÿÿØÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ¹±±
±±ºUso       ³ AP7                                                        º±±
±±Èÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function JurLmpCpo( cCpoLmp )
Local cAcentos  := "�ǀ�������������������������������������������Վ�Ņ����Ȉ��̡�֓����٣���%$��ݰ���	"
Local cAcSubst  := "cCcaeiouAEIOUaeiouAEIOUaeiouAEIOUaeiouAEIOUaoAOAAAA aaaaaEEeeeIiiOOooooooUuuuNooac "
Local cCaraPont := "/\.,;:!@#$%&*()-+='[]{}~<>|?�`"
Local nI        := 0
Local nPos      := 0

cCpoLmp := AllTrim( cCpoLmp )
//cCpoLmp := NoAcento( OemToAnsi( cCpoLmp ) )

// Troca Acentos
For nI := 1 To Len( cCpoLmp )
	If ( nPos := At( SubStr( cCpoLmp, nI, 1 ), cAcentos ) ) > 0
		cCpoLmp := SubStr( cCpoLmp, 1, nI - 1 ) + SubStr( cAcSubst, nPos, 1 ) +  SubStr( cCpoLmp, nI + 1 )
	EndIf
Next

// Tira Caracteres de pontuacao
For nI := 1 To Len( cCpoLmp )
	If ( nPos := At( SubStr( cCpoLmp, nI, 1 ), cCaraPont ) ) > 0
		cCpoLmp := SubStr( cCpoLmp, 1, nI - 1 ) + '#' + SubStr( cCpoLmp, nI + 1 )
	EndIf
Next

Return cCpoLmp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÿÿÿÿÿÿÿÿÿÿÑÿÿÿÿÿÿÿÿÿÿËÿÿÿÿÿÿÿÑÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿËÿÿÿÿÿÿÑÿÿÿÿÿÿÿÿÿÿÿÿÿ»±±
±±ºPrograma  ³JurBarFim ºAutor  ³Ernani Forastieri   º Data ³  26/05/06   º±±
±±ÌÿÿÿÿÿÿÿÿÿÿØÿÿÿÿÿÿÿÿÿÿÊÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÊÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ¹±±
±±ºDescricao ³ Funcao para colocar a barra final numa string de diretorio º±±
±±º          ³ local ou FTP                                               º±±
±±ÌÿÿÿÿÿÿÿÿÿÿØÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ¹±±
±±ºUso       ³ Generico                                                   º±±
±±Èÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function JurBarFim( cDir, lNormal )
Local cRet := ''
Local cBarraFinal := ''

lNormal     := IIf( lNormal  == NIL, .F., lNormal )
cBarraFinal := IIf( lNormal, '/', '\' )

cRet := Alltrim( cDir )
cRet += IIf( SubStr( cRet, Len( cRet ), 1 ) <> cBarraFinal, cBarraFinal, '' )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurTxt2Arr
Gera Array conforme mensagem quebrando por linha.
Uso Geral.

@param 	cString		String a ser transformada em array
@param 	nTamanho	Tamanho desejado da linha
@param 	lQuebra		Se respeita ou nao as quebras de linha chr(13)+chr(10)

@return	aRet		Array com as linhas do texto

@sample
Local cTexto: 'Minha terra tem palmeiras onde canta o sabia'

VarInfo( 'Texto ', JurTxt2Arr( cTexto, 15 ) )

// Retorna
//Texto  -> ARRAY (    4) [...]
//     Texto [1] -> C (   12) [Minha terra ]
//     Texto [2] -> C (   14) [tem palmeiras ]
//     Texto [3] -> C (   13) [onde canta o ]
//     Texto [4] -> C (    5) [sabia]

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTxt2Arr( cString, nTamanho, lQuebra )
Local lContinua := .T.
Local aTexto    := {}
Local aAuxTXT   := {}
Local cTexto    := ''
Local nBranco   := ' '
Local cLinha    := ''
Local xQuebra   := CRLF
Local nQuebra   := 0
Local nI        := 0

ParamType 0 Var cString    As Character
ParamType 1 Var nTamanho   As Numeric    Optional Default 40
ParamType 2 Var lQuebra    As Logical    Optional Default .T.

cTexto := AllTrim( cString )

If lQuebra .AND. At( xQuebra, cTexto ) > 0
	nQuebra := At( xQuebra, cTexto )

	While nQuebra > 0
		cLinha  := SubStr( cTexto, 1, nQuebra-1 )
		aAdd( aAuxTXT, cLinha )
		cTexto  := SubStr( cTexto, nQuebra + 2 )
		nQuebra := At( xQuebra, cTexto )
	EndDo

	If Len( cTexto ) > 0
		aAdd( aAuxTXT, cTexto )
		cTexto := Stuff( cTexto, 1, nTamanho, '' )
	EndIf

	cLinha := ''

Else
	aAdd( aAuxTXT, cTexto )

EndIf

For nI := 1 To Len( aAuxTXT )

	cTexto    := aAuxTXT[nI]
	lContinua := .T.
	cLinha    := ''

	While lContinua
		nBranco := At( " ", cTexto )
		If nBranco <= nTamanho
			If ( Len( cLinha ) + nBranco ) <= nTamanho
				If nBranco > 0
					cLinha += SubStr( cTexto, 1, nBranco )
					cTexto := Stuff( cTexto, 1, nBranco, '' )
				Else
					If Len( cLinha ) > 0
						If Len( cLinha + cTexto ) >= nTamanho
							aAdd( aTexto, cLinha )
							cLinha := ''
						EndIf
					EndIf
					cLinha += SubStr( cTexto, 1, nTamanho )
					cTexto := Stuff( cTexto, 1, nTamanho, '' )
					aAdd( aTexto, cLinha )
					cLinha := ''
				EndIf
			Else
				aAdd( aTexto, cLinha )
				cLinha := ''
			EndIf

		Else

			If nBranco > nTamanho .OR. ( Len( cLinha ) + nbranco ) > nTamanho
				aAdd( aTexto, cLinha )
				cLinha := ''
				cLinha += SubStr( cTexto, 1, nTamanho )
				aAdd( aTexto, cLinha )
				cLinha := ''
				cTexto := Stuff( cTexto, 1, nTamanho, '' )

			Else
				cLinha += SubStr( cTexto, 1, nTamanho )

			EndIf

			If Len( cLinha ) > 0
				aAdd( aTexto, cLinha )
				cLinha := ''
				cTexto := Stuff( cTexto, 1, nTamanho, '' )
			EndIf

		EndIf

		If Len( cTexto ) == 0
			lContinua := .F.
		EndIf

	EndDo

	If Len( cLinha ) > 0
		aAdd( aTexto, cLinha )
		cLinha := ''
		cTexto := Stuff( cTexto, 1, nTamanho, '' )
	EndIf

Next

If Len( aTexto ) == 0
	aTexto := { ' ' }
EndIf

Return aClone( aTexto )


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetRules
Cria os AddRules do Model conforme defini��o.
Uso Geral.

@param 	oModel    	Modelo de Dados
@param 	cIdSource 	Identificador do modelo de origem
@param 	cIdTarget 	Identificador do campo do modelo destino
@param 	cTabSource  Tabela de origem
@param 	cTabTarget	Tabela de destino
@param 	cFunction 	Nome da Funcao referente as regras. Se nao for especificado pega as defini�oes cadastradas com o
nome da funcao em branco para a tabela.

@sample
oModel:= MPFormModel():New( "ROTINA" )
oModel:AddFields( "MASTER", NIL, oStruct  )
oModel:SetDescription( "Modelo de Dados"  )
JurSetRules( oModel, "MASTER", , "SA1",, "ROTINA" )

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetRules( oModel, cIdSource, cIdTarget, cTabSource, cTabTarget, cFunction )
Local aRules := {}
Local nI     := 0

ParamType 0 Var oModel     As Object     Optional Default GetModel()
ParamType 1 Var cIdSource  As Character
ParamType 2 Var cIdTarget  As Character  Optional Default cIdSource
ParamType 3 Var cTabSource As Character  Optional Default Alias()
ParamType 4 Var cTabTarget As Character  Optional Default cTabSource
ParamType 5 Var cFunction  As Character  Optional Default ''

JurLoadRul( cTabSource, cFunction )

aRules := JurGetRules( cTabSource, cTabTarget, cFunction, .T. )
aEval( aRules, { |aX| oModel:AddRules( AllTrim( cIdSource ) , AllTrim( aX[2] ) , AllTrim( cIdTarget ) , AllTrim( aX[1] ) , Val( aX[3] ) ) } )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetRules
Cria Arrays com os campos envolvidos nos AddRules do Model de tabelas conforme defini��o.
Uso Geral.

@param 	cTabOrigem  Tabela de origem
@param 	cTabDestino	Tabela de destino
@param 	cFunction 	Nome da Funcao referente as regras. Se nao for especificado pega as defini�oes cadastradas com o
nome da funcao em branco para a tabela.

@return	aRet		Array com os campos e tipos para uso no AddRules

@sample
JurGetRules( oModel, "MASTER", , "SA1",, "ROTINA" ))

// Retorna Array com
//     [1] -> C (   10) Campo de Origem
//     [2] -> C (   10) Campo de Destino
//     [3] -> C (    3) Tipo de Regra


@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetRules( cTabOrigem, cTabDestino, cFunction, lSoAtivas )
Local aArea    := GetArea()
Local aAreaNTZ := NTZ->( GetArea() )
Local aRet     := {}
Local cFilNTZ  := ''
Local cQuery   := ''
Local cTrab    := ''
Local lTem     := .F.

ParamType 0 Var cTabOrigem  As Character  Optional Default Alias()
ParamType 1 Var cTabDestino As Character  Optional Default cTabOrigem
ParamType 2 Var cFunction   As Character  Optional Default ''
ParamType 3 Var lSoAtivas   As Logical    Optional Default .T.

dbSelectArea( 'NTZ' )

cFunction   := PadR( cFunction  , 10 )
cTabOrigem  := PadR( cTabOrigem ,  3 )
cTabDestino := PadR( cTabDestino,  3 )

cFilNTZ     := xFilial( 'NTZ' )

cQuery := "SELECT NTZ_ORIGEM, NTZ_DESTIN, NTZ_TIPO, NTZ_CONDIC "
cQuery += "  FROM " + RetSqlName( "NTZ" )
cQuery += " WHERE NTZ_FILIAL = '" + xFilial( "NTZ" ) + "' "
cQuery += "   AND NTZ_FUNCAO = '" + cFunction   + "' "
cQuery += "   AND NTZ_TABORI = '" + cTabOrigem  + "' "
cQuery += "   AND NTZ_TABDES = '" + cTabDestino + "' "
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY NTZ_ORIGEM, NTZ_DESTIN, NTZ_TIPO"

cTrab  := GetNextAlias()

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTrab, .T., .F. )

While !(cTrab)->( EOF() )

	If lSoAtivas .AND. !Empty( (cTrab)->NTZ_CONDIC )
		If !( &( (cTrab)->NTZ_CONDIC ) )
			(cTrab)->( dbSkip() )
			Loop
		EndIf
	EndIf

	aAdd( aRet, { (cTrab)->NTZ_ORIGEM, (cTrab)->NTZ_DESTIN, (cTrab)->NTZ_TIPO } )

	(cTrab)->( dbSkip() )
EndDo

(cTrab)->( dbCloseArea() )


//NTZ->( dbSetOrder( 1 ) )
//If !NTZ->( dbSeek( cFilNTZ + cFunction ) )
//	cFunction := Space( 10 )
//EndIf
//
//NTZ->( dbSeek( cFilNTZ + cFunction + cPrefixo, .T. ) )
//
//While !NTZ->( EOF() ) .AND. NTZ->( NTZ_FILIAL + NTZ_FUNCAO + SubStr( NTZ_ORIGEM, 1, 4 ) )  == cFilNTZ + cFunction + cPrefixo
//	aAdd( aRet, { NTZ->NTZ_ORIGEM, NTZ->NTZ_DESTIN, NTZ->NTZ_TIPO } )
//	NTZ->( dbSkip() )
//EndDo

RestArea( aAreaNTZ )
RestArea( aArea )

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetLeg
Cria os legendas do Browse conforme defini��o.
Uso Geral.

@param 	oBrowse    	Objeto Browse
@param 	cTable	  	Tabela de origem
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao for especificado pega as defini�oes cadastradas com o
nome da funcao em branco para a tabela.

@sample
oBrowse := FWMBrowse():New()
oBrowse:SetAlias( "NUZ" )
JurSetLeg( oBrowse, "NUZ"  )
oBrowse:Activate()

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetLeg( oBrowse, cTable, cFunction )
Local aTable := {}
Local nI     := 0

ParamType 0 Var oBrowse    As Object
ParamType 1 Var cTable     As Character  Optional Default oBrowse:cAlias
ParamType 2 Var cFunction  As Character  Optional Default ''

JurLoadLeg( cTable, cFunction )

aTable := JurGetLeg( cTable, cFunction )
aEval( aTable, { |aX| oBrowse:AddLegend( AllTrim( aX[1] ), AllTrim( aX[2] ) , AllTrim( aX[3] )  ) } )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetLeg
Cria Arrays com as legendas conforme defini��o.
Uso Geral.

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao for especificado pega as defini�oes cadastradas com o
nome da funcao em branco para a tabela.

@return	aRet		Array com as legendas

@sample
JurGetLeg( "SA1", "ROTINA" ))

// Retorna Array com
//     [1] -> (C)  Regra
//     [2] -> (C)  Cor
//     [3] -> (C)  Legenda


@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetLeg( cTabela, cFunction )
Local aArea    := GetArea()
Local aAreaNTY := NTY->( GetArea() )
Local aRet     := NIL
Local cFilNTY  := ''
Local cChave   := ''
Local nAt      := 0

ParamType 0 Var cTabela    As Character  Optional Default Alias()
ParamType 1 Var cFunction  As Character  Optional Default ''

dbSelectArea( 'NTY' )

cFunction  := PadR( cFunction, 10 )
cTabela    := PadR( cTabela  ,  3 )
cFilNTY    := xFilial( 'NTY' )
cChave     := cFilNTY + cTabela + cFunction

If ( nAt := aScan( aLegenda, { |aX| aX[1] + aX[2] + aX[3] == cChave } ) ) == 0

	aAdd( aLegenda, { cFilNTY, cTabela, cFunction,{} } )
	nAt  := Len( aLegenda )

	NTY->( dbSeek( cChave, .T. ) )

	While !NTY->( EOF() ) .AND. NTY->( NTY_FILIAL + NTY_TABELA + NTY_FUNCAO ) == cChave
		If	    __Language == 'PORTUGUESE'
			aAdd( aLegenda[nAt][4], { NTY->NTY_REGRA, NTY->NTY_COR, NTY->NTY_LEGEND } )
		ElseIf	__Language == 'ENGLISH'
			aAdd( aLegenda[nAt][4], { NTY->NTY_REGRA, NTY->NTY_COR, NTY->NTY_LEGENG } )
		ElseIf	__Language == 'SPANISH'
			aAdd( aLegenda[nAt][4], { NTY->NTY_REGRA, NTY->NTY_COR, NTY->NTY_LEGSPA } )
		EndIf
		NTY->( dbSkip() )
	EndDo

EndIf

aRet := aClone( aLegenda[nAt][4] )

RestArea( aAreaNTY )
RestArea( aArea )

Return aClone( aRet )


//-------------------------------------------------------------------
/*/ { Protheus.doc } JurSetAgrp
Cria os agrupamentos de campos de em tela nas rotinas conforme defini��o.
Uso Geral.

@param 	cTable	  	Tabela de origem
@param 	cFunction 	Nome da Funcao referente aos agrupamentos. Se nao For especificado pega as defini�oes cadastradas com o
nome da funcao em branco para a tabela.
@param 	oStruct    	Objeto de estrutura do view

@sample
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA100" )
Local oStructNT4 := FWFormStruct( 2, "NT4" )
JurSetAgrp( 'NT4',, oStruct )

@author Ernani Forastieri
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetAgrp( cTable, cFunction, oStruct, cTipoAs )
Local aArea      := GetArea()
Local aAreaSXA   := SXA->( GetArea() )
Local aAux       := {}
Local aGrp       := {}
Local aNoAgrp    := {}
Local cAux       := ''
Local cGrupo     := ''
Local lFirst     := .F.
Local lOutInic   := .T.
Local nAgrp      := 0
Local nAtFolder  := 0
Local nAtNoGr    := 0
Local nCampos    := 0
Local nFolder    := 0
Local nX         := 0

ParamType 0 Var cTable     As Character Optional Default Alias()
ParamType 1 Var cFunction  As Character Optional Default ''
ParamType 2 Var oStruct    As Object
ParamType 3 var cTipoAs    As Character Optional Default ''

JurLoadAgp( cTable, cFunction )

aGrp := JurGetAgrp( cTable, cFunction, cTipoAs )

/*
AddGroup
cID       Id do Group
cTitulo   Texto do Group
cIDFolder Id da Folder onde o grupo sera criado
nType     Tipo do agrupamento ( 1=Janela; 2=Separador )
*/

If Len( aGrp[3] )  > 0

	lOutInic := ( aGrp[2] == '1' )
	cGrupo   := '00'

	For nFolder := 1 To Len( aGrp[4] )                     // Folders

		If lOutInic   // Coloca os campos sem agrupamento no inicio

			// Passa o grupo com nome em branco para nao criar a tarja de separacao
			//
			//oStruct:AddGroup( IIf( Empty( aGrp[1] ) , GetAdvFVal( 'SXA', 'XA_DESCRIC', cTable + aGrp[3][nFolder][1], 1, '' ) , aGrp[1] ) , aGrp[3][nFolder][1] )
			cGrupo := Soma1( cGrupo )
			oStruct:AddGroup( cGrupo, ' ', aGrp[4][nFolder][1],  Val( aGrp[3] ) )
			aEVal( oStruct:aFields, { | x, y | IIf( oStruct:aFields[y][11] == aGrp[4][nFolder][1], oStruct:SeTGroupField( oStruct:aFields[y][1], cGrupo ) , ) } )
		EndIf

		For nAgrp := 1 To Len( aGrp[4][nFolder][2] )          // Grupos

			cGrupo := Soma1( cGrupo )
			oStruct:AddGroup( cGrupo, aGrp[4][nFolder][2][nAgrp][2], aGrp[4][nFolder][1], Val( aGrp[4][nFolder][2][nAgrp][3] ) )

			For nCampos := 1 To Len( aGrp[4][nFolder][2][nAgrp][4] )  // Campos

				oStruct:SetGroupField( aGrp[4][nFolder][2][nAgrp][4][nCampos], cGrupo )

			Next

			if (nAgrp < Len( aGrp[4][nFolder][2] ))
				cGrupo := Soma1( cGrupo )
				oStruct:AddGroup( cGrupo, ' ', aGrp[4][nFolder][1],  Val( aGrp[3] ) )
			Endif

		Next


		//
		// Coloca os outros campos que nao tem agrupamento definido em um agrupamentos "outros"
		//
		If !lOutInic  // Se os campos sem agrupamento nao estao no inicio faz agora o agrupamento

			lFirst := .T.

			For nX := 1 To Len( oStruct:aFields )

				If oStruct:aFields[nX][12] == aGrp[4][nFolder][1]

					If  lFirst
						cAux := aGrp[1]

						If Empty( cAux )
							SXA->( dbSetOrder( 1 ) )
							If SXA->( dbSeek( cTable + aGrp[4][nFolder][1] ) )
								If	    __Language == 'PORTUGUESE'
									cAux := SXA->XA_DESCRIC
								ElseIf  __Language == 'ENGLISH'
									cAux := SXA->XA_DESCENG
								ElseIf  __Language == 'SPANISH'
									cAux := SXA->XA_DESCSPA
								EndIf
							Else
								cAux := 'Outros'
							EndIf
						EndIf

						cGrupo := Soma1( cGrupo )
						oStruct:AddGroup( cGrupo, cAux, aGrp[4][nFolder][1], Val( aGrp[3] ) )

						lFirst := .F.

					EndIf

					oStruct:SeTGroupField( oStruct:aFields[nX][1], cGrupo )

				EndIf

			Next

		EndIf

	Next


	//
	// Cria um agrupamento para os campos em folders em que nao tem nenhum agrupamento, se nao os campos nao aparecem na tela
	//
	aNoAgrp := {}

	For nX := 1 To Len( oStruct:aFields )

		If ( nAtFolder := aScan( aGrp[4], { | aX | aX[1] == oStruct:aFields[nX][11] } ) ) == 0 .AND. !Empty( oStruct:aFields[nX][11] ) // Nao tem grupo para a folder

			If ( nAtNoGr := aScan( aNoAgrp, { | aX | aX[1] == oStruct:aFields[nX][11] } ) ) == 0

				//oStruct:AddGroup( aGrp[1], oStruct:aFields[nX][11] )
				//oStruct:AddGroup( GetAdvFVal( 'SXA', 'XA_DESCRIC', cTable + oStruct:aFields[nX][11], 1, ' ' ) , oStruct:aFields[nX][11] )

				// Passa o grupo com nome em branco para nao criar a tarja de separacao
				cGrupo := Soma1( cGrupo )
				oStruct:AddGroup( cGrupo, ' ', oStruct:aFields[nX][11], 1 )

				aAdd( aNoAgrp, { oStruct:aFields[nX][11], cGrupo } )
				nAtNoGr := Len( aNoAgrp )

			EndIf

			oStruct:SeTGroupField( oStruct:aFields[nX][1], aNoAgrp[nAtNoGr][2] )

		EndIf

	Next

EndIf

RestArea( aAreaSXA )
RestArea( aArea )
Return NIL


//-------------------------------------------------------------------
/*/ { Protheus.doc } JurGetAgrp
Cria Arrays com os agrupamentos de campos conforme defini��o.
Uso Geral.

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente aos agrupamentos. Se nao For especificado pega as defini�oes cadastradas com o
nome da funcao em branco para a tabela.

@Return	aRet		Array com os agrupamentos

@sample
aGrp := JurGetAgrp( "NT0", "ROTINA" )

// Retorna Array com
//   [1] ->( C )  Descricao do agrupamento para campos que nao possuam agrupamento definido. Default "Dados Gerais"
//   [2] ->( C )  Agrupamento dos campos sem definicao no Inicio ou final, 1=Inicio 2=Final
//   [3] ->( C )  Tipo de Agrupamento 1=Agrupamento 2=Separador
//   [4] ->( C )  Folders
//   [4][1] ->( C )  Cod. da Folder
//   [4][2] ->( C )  Agrupamentos
//   [4][2][1] ->( C )  Cod. do Grupo
//   [4][2][2] ->( C )  Descricao do Grupo
//   [4][2][3] ->( C )  Tipo do Grupo
//   [4][2][4] ->( C )  Campos do Grupo
//   [4][2][4][1] ->( C )  Nome dos Campos

@author Ernani Forastieri
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetAgrp( cTabela, cFunction, cTipoAs )
Local aArea     := GetArea()
Local aAreaNVX  := NVX->( GetArea() )
Local aAreaNUX  := NUX->( GetArea() )
Local aAreaNUY  := NUY->( GetArea() )
Local aAreaSX3  := SX3->( GetArea() )
Local aRet      := { '', '', {} }
Local cChave    := ''
Local cChaveNUX := ''
Local cChaveNVX := ''
Local cFilNVX   := ''
Local nAtFolder := 0
Local nAt       := 0
Local nAtAgrp   := 0
Local nI		  := 0
Local aCodgru	  := {'001', '003', '008', '009', '021'}	//Pedido, Totais Pedido, Conting�ncia, Totais Conting�ncia, Dados Processo
Local lFlgaba   := .F.

ParamType 0 Var cTabela    As Character  Optional Default Alias()
ParamType 1 Var cFunction  As Character  Optional Default ''
ParamType 3 var cTipoAs    As Character  Optional Default ''

If !EMPTY( cTipoAs )
	lFlgaba := (JGetParTpa(cTipoAS, "MV_JVLRCO", "1") == "2") .And. (cTabela == "NSY")
Endif

dbSelectArea( 'NVX' )
dbSelectArea( 'NUX' )
dbSelectArea( 'NUY' )

cFunction  := PadR( cFunction, 10 )
cTabela    := PadR( cTabela  ,  3 )
cFilNVX    := xFilial( 'NVX' )
cChave     := cFilNVX + cTabela + cFunction

SX3->( dbSetOrder( 2 ) )

If ( nAt := aScan( aGrupos , { | aX | aX[1] + aX[2] + aX[3] == cChave } ) ) == 0

	If NVX->( dbSeek( cChave, .T. ) )

		aAdd( aGrupos, { cFilNVX, cTabela, cFunction, { '', '', '', {} } } )

		nAt  := Len( aGrupos )

		cChaveNVX := NVX->( NVX_FILIAL + NVX_TABELA + NVX_FUNCAO )

		aGrupos[nAt][4][1] := NVX->NVX_OUTROS
		aGrupos[nAt][4][2] := NVX->NVX_INIFIM
		aGrupos[nAt][4][3] := NVX->NVX_TIPOUT

		//
		// Seleciona os grupos
		//
		NUX->( dbSetOrder( 2 ) )
		NUX->( dbSeek( cChaveNVX ) )
		nI := 1

		While !NUX->( EOF() ) .AND. NUX->( NUX_FILIAL + NUX_TABELA + NUX_FUNCAO ) == cChaveNVX

			cChaveNUX := NUX->( NUX_FILIAL + NUX_TABELA + NUX_FUNCAO + NUX->NUX_CODGRP )

			If lFlgaba
				If aScan(aCodgru,NUX->NUX_CODGRP) == 0
					NUX->( dbSkip() )
					Loop
				Endif
			Endif
			//
			// Seleciona os campos
			//
			NUY->( dbSeek( cChaveNUX ) )

			While !NUY->( EOF() ) .AND. NUY->( NUY_FILIAL + NUY_TABELA + NUY_FUNCAO + NUY->NUY_CODGRP ) == cChaveNUX

				SX3->( dbSeek( NUY->NUY_CAMPO ) )

				If ( nATFolder := aScan( aGrupos[nAt][4][4], { | aX | aX[1] == SX3->X3_FOLDER } ) ) == 0
					aAdd( aGrupos[nAt][4][4], { SX3->X3_FOLDER, {} } )
					nATFolder := Len( aGrupos[nAt][4][4] )
				EndIf

				If ( nAtAgrp  := aScan( aGrupos[nAt][4][4][nATFolder][2], { | aX | aX[1] == NUY->NUY_CODGRP } ) ) == 0
					If	    __Language == 'PORTUGUESE'
						aAdd( aGrupos[nAt][4][4][nATFolder][2], { NUX->NUX_CODGRP, NUX->NUX_GRUPO , NUX->NUX_TIPO, {} } )
					ElseIf  __Language == 'ENGLISH'
						aAdd( aGrupos[nAt][4][4][nATFolder][2], { NUX->NUX_CODGRP, NUX->NUX_GRUENG, NUX->NUX_TIPO, {} } )
					ElseIf  __Language == 'SPANISH'
						aAdd( aGrupos[nAt][4][4][nATFolder][2], { NUX->NUX_CODGRP, NUX->NUX_GRUSPA, NUX->NUX_TIPO, {} } )
					EndIf

					nAtAgrp := Len( aGrupos[nAt][4][4][nATFolder][2] )
				EndIf

				aAdd( aGrupos[nAt][4][4][nATFolder][2][nAtAgrp][4], AllTrim( NUY->NUY_CAMPO )  )

				NUY->( dbSkip() )
			EndDo

//			aSort( aGrupos[nAt][4][4],,, { | aX, aY | aX[1] < aY[1] } )
//			aSort( aGrupos[nAt][4][4],,, { | aX, aY | aX[2][1] < aY[2][1] } ) substitui a linha anterior

			NUX->( dbSkip() )

		EndDo

	EndIf

EndIf

If nAt > 0
	aRet := aClone( aGrupos[nAt][4] )
EndIf

RestArea( aAreaNUX )
RestArea( aArea )

Return aClone( aRet )


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetBSize
Determinia o percentual a ser utilizado para a grid em um FWMBROWSE connforme resolu��o de tela.
Uso Geral.

@param 	oBrowse	  	Objeto Browse
@param 	cPercs 		String contendo o pecertuais para as resolucoes 800,1024 e 1280 dpi. Ex. "50,60,70"


@sample
oBrowse := FWMBrowse():New()
oBrowse:SetAlias( "NRB" )
JurSetBSize( oBrowse )  // ou JurSetBSize( oBrowse, '50,60,70' )
oBrowse:Activate()

@author Ernani Forastieri
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetBSize( oBrowse, cPercs )
Local aSize  := GetScreenRes()
Local aAux   := {}
Local nBSize := 20

ParamType 0 Var oBrowse    As Object
ParamType 1 Var cPercs     As Character Optional Default SuperGetMV( 'MV_JBSIZE',, '60,70,80' )

aAux  := StrToArray( cPercs, ',' )

If     aSize[1] >= 1280
	nBSize := Val( aAux[3] )

ElseIf aSize[1] >= 1024
	nBSize := Val( aAux[2] )

ElseIf aSize[1] >=  800
	nBSize := Val( aAux[1] )

EndIf

oBrowse:SetSizeBrowse( nBSize )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JurExistSX3
Verifica se um campo existe no dicionario de campos SX3.
Uso Geral.

@param 	cCampo      Nome do Campo para verificar a existencia
@param 	lVerUso     Verifica ou nao se o campo � usado

@return	lRet		.T./.F. Se o campo existir ou nao no Dicionario SX3

@sample
If !JurExistSX3( 'A1_COD' )
	JurMsgErro( 'Campo nao Existe.' )
EndIf

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurExistSX3( cCampo, lVerUso  )
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )

ParamType 0 Var cCampo     As Character  Optional Default ReadVar()
ParamType 1 Var lVerUso    As Logical    Optional Default .F.

SX3->( dbSetOrder( 2 ) )
If !SX3->( dbSeek( PadR( cCampo, 10 ) ) )
	lRet := .F.
	Help( ' ', 1, 'EXISTCPO' )
Else
	If lVerUso .and. !X3USADO( cCampo )
		lRet := .F.
		JurMsgErro( STR0015 ) // "Campo n�o está configurado como usado."
	EndIf
EndIf

RestArea( aAreaSX3 )
RestArea( aArea    )

Return lRet


Function JURSX3SEL()
JurMsgErro( 'Ainda n�o dispon�vel.' )
Return .F.

/*
Local oDlg := NIL
Local oLbx := NIL

Local aArea     := GetArea()
Local aAreaSX3  := SX3->( GetArea() )
Local cTitulo   := "Campos do Sistema"

SX3->( dbSetOrder( 1 ) )

While !SX3->(Eof()) .And. X3_ARQUIVO == M->ADI_ALIAS

If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT == "R" .AND. !AllTrim(SX3->X3_CAMPO) $ cNoCpos
aAdd( aCpos, { SX3->X3_CAMPO, SX3->&cDescr } )
EndIf

SX3->(DbSkip())

Enddo

If Len( aCpos ) > 0

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL

@ 10,10 LISTBOX oLbx FIELDS HEADER '', ''  SIZE 230,95 OF oDlg PIXEL

oLbx:SetArray( aCpos )
oLbx:bLine     := {|| {aCpos[oLbx:nAt,1], aCpos[oLbx:nAt,2]}}
oLbx:bLDblClick := {|| {oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]}}}

DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]})  ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER

M->ADI_CAMPO  := iIF(Len(aRet) > 0, aRet[1],"")
M->ADI_CPODES := iIF(Len(aRet) > 0, aRet[2],"")

oEnch:Refresh()

EndIf

Return aRet
Return .T.
*/


//-------------------------------------------------------------------
/*/{Protheus.doc} JurM1
Retorna mascara para CNPJ ou CPF para uso no dicionario.
Uso Geral.

@param 	cTipPes     Tipo da Mascara 1 ou F pessoa fisica, 2 ou J Pessoa Juridica

@return	cRet		Mascara

@sample
cTipo := '1'
cMasc := JurM1( cTipo )

//Retorna '@R 999.999.999-99'

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurM1( cTipPes )
Local cPict := ''

ParamType 0 Var cTipPes     As Character

If      cTipPes $  '1/F'
	cPict := '@R 999.999.999-99'
ElseIf  cTipPes $  '2/J'
	cPict := '@R 99.999.999/9999-99'
EndIf

cPict := cPict + '%C'

Return cPict


//-------------------------------------------------------------------
/*/{Protheus.doc} JurPrefTab
Retorna o alias de uma tabela a partir de um nome de campo.
Uso Geral.

@param 	cCampo     	Nome do Campo

@return	cRet		Alias da tabela

@sample

Alert( JurPrefTab( 'A1_COD' ) // Retorna SA1

Alert( JurPrefTab( 'NQ1_COD' ) // Retorna NQ1

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurPrefTab( cCampo )
Local cRet := ''

ParamType 0 Var cCampo     As Character  Optional Default ReadVar()

cCampo := AllTrim( cCampo )

cRet := IIf( At( '_', cCampo ) == 3, 'S' + SubStr( cCampo, 1, 2 ), SubStr( cCampo, 1, 3 ) )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SM0Load
Rotina auxiliar para carregar o vetor aEmprSM0 com dados do sigamat.emp
Uso Geral.

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SM0Load()
Local aArea    := {}
Local aAreaSM0 := {}

If Len( aEmprSM0 ) > 0
	Return NIL
EndIf

aArea    := GetArea()
aAreaSM0 := SM0->( GetArea() )

SM0->( dbSetOrder( 1 ) )
SM0->( dbGoTop() )
SM0->( dbEVal( { || aAdd( aEmprSM0, {;
SM0->M0_CODIGO  ,; //  1
SM0->M0_CODFIL  ,; //  2
SM0->M0_FILIAL  ,; //  3
SM0->M0_NOME    ,; //  4
SM0->M0_NOMECOM ,; //  5
SM0->M0_ENDCOB  ,; //  6
SM0->M0_CIDCOB  ,; //  7
SM0->M0_ESTCOB  ,; //  8
SM0->M0_BAIRCOB ,; //  9
SM0->M0_CEPCOB  ,; // 10
SM0->M0_ENDENT  ,; // 11
SM0->M0_CIDENT  ,; // 12
SM0->M0_ESTENT  ,; // 13
SM0->M0_BAIRENT ,; // 14
SM0->M0_CEPENT  ,; // 15
SM0->M0_CGC     ,; // 16
SM0->M0_INSC    ,; // 17
SM0->M0_TEL     ,; // 18
SM0->M0_FAX      ; // 19
} ) },, { || !EOF() } ) )

RestArea( aAreaSM0 )
RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSM0Info
Retorna o alias de uma tabela a partir de um nome de campo.
Uso Geral.

@param 	nTipo 		Tipo da Informacao 1=Tudo, 2=Filiais da Empresa, 3=Empresas ( 1a. Filial )
@param 	cEmp		Empresa de Referencia

@return	aRet		Vetor com as informa�ões do sigamat.emp, onde:
[ 1] M0_CODIGO
[ 2] M0_CODFIL
[ 3] M0_FILIAL
[ 4] M0_NOME
[ 5] M0_NOMECOM
[ 6] M0_ENDCOB
[ 7] M0_CIDCOB
[ 8] M0_ESTCOB
[ 9] M0_BAIRCOB
[10] M0_CEPCOB
[11] M0_ENDENT
[12] M0_CIDENT
[13] M0_ESTENT
[14] M0_BAIRENT
[15] M0_CEPENT
[16] M0_CGC
[17] M0_INSC
[18] M0_TEL
[19] M0_FAX

@sample

Local aVet := {}

aVet := JurSM0Info() // Retorna todas as empresas/filiais

aVet := JurSM0Info( 1 ) // Retorna todas as empresas/filiais

aVet := JurSM0Info( 2 ) // Retorna todas as filiais da empresa corrente

aVet := JurSM0Info( 3 ) // Retorna todas as empresas ( 1a. filiais )

aVet := JurSM0Info( 2, '02' ) // Retorna todas as filiais da empresa 02

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSM0Info( nTipo, cEmp )
Local aRet := {}
Local uAux := NIL

ParamType 0 Var nTipo      As Numeric   Optional Default 1
ParamType 1 Var cEmp       As Character Optional Default cEmpAnt

SM0Load()

If     nTipo == 1 // Tudo
	aRet := aClone( aEmprSM0 )

ElseIf nTipo == 2 // So Filiais da Empresa
	aEVal( aEmprSM0, { | aX | IIf( aX[1] == cEmp, aAdd( aRet, aX ), ) } )

ElseIf nTipo == 3 // So Empresas ( 1a. Filial )
	aEVal( aEmprSM0, { | aX | uAux := aX, IIf( aScan( aRet, { | aY | aY[1] == uAux[1] } ) == 0, aAdd( aRet, aX ), ) } )

EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSM0Cod
Retorna a empresa/filial do sigamat.emp para o CNPJ Informado
Uso Geral.

@param 	cCNPJ 		CNPJ para verificacao

@return	cRet		Informa��o de Empresa+Filial, para o CNPJ. Se o mesmo nao for encontrado retorna vazio. Retorna sempre a primeira ocorrencia encontrada se houver CNPJ repetidos.

@sample

Local cEmpFil

cInfo := JurPropCli( '53113791000122' )

If Empty( cInfo  )
	JurMsgErro( 'CNPJ nao consta do SIGAMAT.' )
Else
	JurMsgOk( 'Empresa/Filial do CNPJ � ' + cInfo )
EndIf

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSM0Cod( cCNPJ )
Local cRet := ''
Local nAt  := 0

ParamType 0 Var cCNPJ      As Character

SM0Load()

cCNPJ := PadR( AllTrim( cCNPJ ), 14 )

If ( nAt := aScan( aEmprSM0, { | aX | aX[16] == cCNPJ } ) ) > 0
	cRet := aEmprSM0[nAt][1] + aEmprSM0[nAt][2]
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurF3Qry
Fun��o gen�rica para montagem de tela de consulta padrao baseado em query especifica
Uso Geral.

@param 	cQuery          Query a ser executada
@param 	cCodCon 	    Codigo da consulta
@param 	cCpoRecno 		Campo com o Recno()
@param 	nRetorno 		Campo onde sera retornado o recno() do registro selecionado
@param 	aCoord          Coordenadas da tela, se nao espeficicado será usado o tamanho padr�o
@param 	aSearch         Array de campos que serao os indices utilizados para pesquisa
@sample

Funcion SA1CON()
Local nRetorno := 0

cQuery += "SELECT A1_COD, A1_LOJA, A1_NOME, SA1.R_E_C_N_O_ SA1RECNO "
cQuery += "  FROM " + RetSqlName( "SA1" ) + " SA1 "
cQuery += " WHERE A1_FILIAL = '" + xFilial( "SA1" ) + "'"
cQuery += "   AND A1_TIPO = 'J'"
cQuery += "   AND SA1.D_E_L_E_T_ = ' '"

If JurF3Qry( cQuery, 'SA1QRY', 'SA1RECNO', @nRetorno )
	SA1->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

// Deve ser criada uma consulta especifica no configurador para esta funcao,
// no exemplo, SA1CON()

Return lRet

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurF3Qry( cQuery, cCodCon, cCpoRecno, uRetorno, aCoord, aSearch, cTela, lInclui, lAltera, lVisualiza, cTabela )
Local aArea       := GetArea()
Local aSeek	  	  := {}
Local aIndex      := {}
Local cIdBrowse   := ''
Local cIdRodape   := ''
Local cTrab       := GetNextAlias()
Local nI          := 0
Local cRestr			:= ''
Local oBrowse, oDlg, oBtnOk, oBtnCan, oTela, oPnlBrw, oPnlRoda, oBtnInc, oBtnAlt, oBtnVis
Local nButLeft    := 0

Private lRetF3      := .F.

ParamType 0 Var cQuery     As Character
ParamType 1 Var cCodCon    As Character
ParamType 2 Var cCpoRecno  As Character
ParamType 3 Var uRetorno   As Character, Date, Numeric
ParamType 4 Var aCoord     As Array Optional Default {178, 0, 543, 800} //padr�o de coordenadas da consulta espec�fica
ParamType 5 Var aSearch    As Array Optional Default {}
ParamType 6 Var cTela	   As Character Optional Default ""
ParamType 7 Var lInclui    As Logical Optional Default .F.
ParamType 8 Var lAltera    As Logical Optional Default .F.
ParamType 9 Var lVisualiza As Logical Optional Default .F.
ParamType 10 Var cTabela   As Character Optional Default ""

	If !EMPTY(cTabela)
		cRestr := JurQryRest(cTabela)
	EndIf
	If !EMPTY(cRestr)
 		cQuery += cRestr
	EndIf

	//-------------------------------------------------------------------
	// Indica as chaves de Pesquisa
	//-------------------------------------------------------------------
	//[1] - Nome do Campo
	//[2] - Titulo do Campo
	//[3] - Tipo do Campo
	//[4] - Tamanho do Campo
	//[5] - Casas decimais
	//-------------------------------------------------------------------
	If !Empty (aSearch)
		For nI:= 1 to Len(aSearch)
			aAdd( aIndex, aSearch[nI] )
			aAdd( aSeek, { AvSX3(aSearch[nI],5), {{"",AvSX3(aSearch[nI],2),AvSX3(aSearch[nI],3),AvSX3(aSearch[nI],4),AvSX3(aSearch[nI],5),,}} } )

			If nI == 1
				cQuery += " ORDER BY "+aSearch[nI]
			EndIf

		Next
	EndIf

	Define MsDialog oDlg FROM aCoord[1], aCoord[2] To aCoord[3], aCoord[4] Title STR0112 Pixel Of oMainWnd //'Consulta Padr�o'

	oTela     := FWFormContainer():New( oDlg )
	cIdBrowse := oTela:CreateHorizontalBox( 85 )
	cIdRodape := oTela:CreateHorizontalBox( 15 )
	oTela:Activate( oDlg, .F. )

	oPnlBrw   := oTela:GeTPanel( cIdBrowse )
	oPnlRoda  := oTela:GeTPanel( cIdRodape )

	oBrowse := CriaF3Browse(oDlg, oPnlBrw, cQuery, @cTrab, @uRetorno, aSeek, aIndex, cCodCon, cCpoRecno)

	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 003 Button oBtnOk  Prompt STR0113 Size 25, 11 Of oPnlRoda Pixel Action ( lRetF3 := .T., uRetorno := ( cTrab )->( FieldGet( FieldPos( cCpoRecno ) ) ) , oDlg:End() ) //'Confirma'
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 033 Button oBtnCan Prompt STR0114 Size 25, 11 Of oPnlRoda Pixel Action ( lRetF3 := .F., oDlg:End() ) //'Cancela'

	nButLeft := 033

	If lInclui
		nButLeft += 30
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nButLeft Button oBtnInc Prompt STR0115 Size 25, 12 Of oPnlRoda Pixel Action ( JurAcao(cTela, 3, oBrowse), ;
						 oBrowse:DeActivate(.T.), oBrowse := CriaF3Browse(oDlg, oPnlBrw, cQuery, @cTrab, @uRetorno, aSeek, aIndex, cCodCon, cCpoRecno) ) //'Incluir'
	EndIf

	If lAltera
		nButLeft += 30
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nButLeft Button oBtnAlt Prompt STR0116 Size 25, 12 Of oPnlRoda Pixel Action ( JurAcao(cTela, 4, oBrowse, (cTrab)->( FieldGet( FieldPos( cCpoRecno ) ) ), cTabela) ) //'Alterar'
	EndIf

	If lVisualiza
		nButLeft += 30
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nButLeft Button oBtnVis Prompt STR0117 Size 25, 12 Of oPnlRoda Pixel Action ( JurAcao(cTela, 1, oBrowse, (cTrab)->( FieldGet( FieldPos( cCpoRecno ) ) ), cTabela) ) //'Visualizar'
	EndIf

	//-------------------------------------------------------------------
	// Ativa��o do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered

	RestArea( aArea )

Return lRetF3

Static Function CriaF3Browse(oDlg, oPnlBrw, cQuery, cTrab, uRetorno, aSeek, aIndex, cCodCon, cCpoRecno)
Local oBrowse, oColumn
Local nI, nAt
Local aCampos     := {}
Local aStru       := {}
Local aJurF3      := {}
Local cTitCpo     :=  ''
Local cPicCpo     :=  ''

  IF SELECT(cTrab) > 0
		(cTrab)->(DbCloseArea())
		cTrab := GetNextAlias()
	ElseIf File(cTrab+GetDbExtension())
		cTrab := GetNextAlias()
	EndIf

	nAt := aScan( aJurF3, { | aX | aX[1] == PadR( cCodCon, 10 ) } )
	If !Empty( cCodCon )

		If nAt == 0
			aAdd( aJurF3, { PadR( cCodCon, 10 ) , cQuery, {} } )
		Else
			cQuery  := aJurF3[nAt][2]
		EndIf

	EndIf

	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrowse SHOWLIMIT DATA QUERY ALIAS cTrab QUERY cQuery ;
           DOUBLECLICK { || lRetF3 := .T., uRetorno := (cTrab)->( FieldGet( FieldPos( cCpoRecno ) ) ), oDlg:End() } ;
           NO LOCATE FILTER SEEK ORDER aSeek INDEXQUERY aIndex Of oPnlBrw

	TcSetField( cTrab, cCpoRecno  , 'N', 12,0)
	//TcSetField( cTrab, 'NT2_DATA' , 'D', TamSX3('NT2_DATA' )[1], 0 )
	//-------------------------------------------------------------------
	// Monta Estrutura de campos
	//-------------------------------------------------------------------
	If !Empty( cCodCon )

		If nAt == 0

			aStru := ( cTrab )->( dbStruct() )

			For nI := 1 To Len( aStru )

				//-------------------------------------------------------------------
				// Campos
				//-------------------------------------------------------------------
				// Estrutura do aFields
				//				[n][1] Campo
				//				[n][2] T�tulo
				//				[n][3] Tipo
				//				[n][4] Tamanho
				//				[n][5] Decimal
				//				[n][6] Picture
				//-------------------------------------------------------------------

				cTitCpo := aStru[nI][1]
				cPicCpo := ''

				If AvSX3( aStru[nI][1],, cTrab, .T. )
					cTitCpo := RetTitle( aStru[nI][1] )
					cPicCpo := AvSX3( aStru[nI][1], 6, cTrab )

					If cPicCpo $ '@!'
						cPicCpo := ''
					EndIf
				EndIf

				If !PadR( cCpoRecno, 15 ) == PadR( aStru[nI][1], 15 )
					aAdd( aCampos, { aStru[nI][1], cTitCpo,  aStru[nI][2], aStru[nI][3], aStru[nI][4], cPicCpo } )
				EndIf

			Next

			If !Empty( cCodCon )
				aJurF3[Len( aJurF3 )][3] := aCampos
			EndIf

		Else
			aCampos := aClone( aJurF3[nAt][3] )
		EndIf

	EndIf

	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------

	For nI := 1 To Len( aCampos )

		if "NT2_DATA" $ alltrim( aCampos[nI][1] )
			ADD COLUMN oColumn  DATA &( '{ || DTOC(STOD( &("' + aCampos[nI][1] + '") ) ) }' ) Title aCampos[nI][2] PICTURE aCampos[nI][6] Of oBrowse
		else
			ADD COLUMN oColumn  DATA &( '{ ||' + aCampos[nI][1] + ' }' ) Title aCampos[nI][2]  PICTURE aCampos[nI][6] Of oBrowse
		endif

	Next

	//-------------------------------------------------------------------
	// Adiciona as colunas do Filtro
	//-------------------------------------------------------------------
	oBrowse:SetFieldFilter( aCampos )
	oBrowse:SetUseFilter()

	//-------------------------------------------------------------------
	// Ativa��o do Browse
	//-------------------------------------------------------------------
	Activate FWBrowse oBrowse

Return oBrowse

//-------------------------------------------------------------------
/*/{Protheus.doc} JurAcao
Fun��o para facilitar a utiliza��o do FWExecView.

@author Felipe Bonvicini Conti
@since 13/08/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurAcao(cTela, nAcao, oBrowse, nRecno, cTabela, IsMVC)
Local lOk     := .T.
Local cTitulo := ""

Default nRecno := 0
Default cTabela:= ''
Default IsMVC   := .T.

	If nAcao == 1 .Or. nAcao == 4
		If !Empty(cTabela)
			(cTabela)->( dbGoto( nRecno ) )
		Else
			Return lOk
		EndIf
	EndIf

	Do Case
	Case nAcao == 1
		cTitulo := STR0117 // "Visualizar"
	Case nAcao == 3
		cTitulo := STR0115 // "Incluir"
	Case nAcao == 4
		cTitulo := STR0116 // "Alterar"
	EndCase

If IsMVC
	FWExecView( cTitulo, cTela, nAcao,, { || lOk := .T., lOk } )

	If nAcao <> 3
		oBrowse:Refresh(nAcao == 3)
	EndIf
Else
	EVal(&("{||" +cTela+"}"))
EndIf

Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} FWFldGet
Retorna o valor de um campo do Modelo
Uso Geral.

@param 	cCampo 		Nome do campo que se deseja pegar o conteudo
@param 	nLinha 		Numero da linhas do campo que se deseja pegar o conteudo quando ele esta numa FORMGRID
@param 	lShowMsg 	.T./.F. Exibe ou n�o mensagem de erro quando o campo n�o � encontrado no Model

@return xRet		Conteudo do campo

@author Ernani Forastieri
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurFldGet( cCampo, nLinha, oModel, lShowMsg )
Local xRet   := NIL
//Local oModel := FWModelActive( , .T. )
Local cId    := ''

ParamType 0 Var cCampo     As Character
ParamType 1 Var nLinha     As Numeric Optional Default 0
ParamType 2 Var lShowMsg   As Logical Optional Default .T.
ParamType 4 Var oModel     As Object  Optional Default FWModelActive()

cCampo := AllTrim( Upper( cCampo ) )

//
// Verifica o ID do campo no Model
//
cId := FwFindId( cCampo, oModel:aModelStruct[1] )

If Empty( cId ) .and. lShowMsg
	Help( ,, 'HELP', ProcName( 1 ), STR0048 + cCampo + STR0049, 1, 0) // "Campo "###" n�o pertence ao Model."
	Return xRet
EndIf


//
// Se a propria variavel editada no momento volto a variavel de memoria
//
If 'M->' + cCampo == ReadVar() .AND. IsMemVar(  'M->' + cCampo )
	xRet :=  &( 'M->' + cCampo )

Else
	If oModel:GetModel( cId ):ClassName() == 'FWFORMGRID'
		oModel := oModel:GetModel( cId )
		xRet := oModel:GetValue( cCampo, IIf( nLinha > 0, nLinha, NIL ) )
	Else
		xRet := oModel:GetValue( cId, cCampo )
	EndIf

EndIf

Return xRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FwFindId
Retorna o ID de um campo do modelo
Uso Geral.

@param 	cCampo 	     	Nome do campo que se deseja encontrar o Id no Model
@param 	aModelStruct 	Array com a estrutura do Model

@return cRet	 		Id do campo

@author Ernani Forastieri
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurFindId( cCampo, aModelStruct )
Local cRet   := ''
Local nAt    := 0
Local oModel := NIL
Local nI     := 0

ParamType 0 Var cCampo       As Character
ParamType 1 Var aModelStruct As Array Optional

If ValType( aModelStruct ) == 'U'
	oModel := FWModelActive()
	aModelStruct := oModel:aModelStruct[1]
EndIf

cCampo := AllTrim( Upper( cCampo ) )

If      aModelStruct[1] == 'FIELD'
	//
	// Tenta achar no FormFields
	//
	If ( nAt := aScan( aModelStruct[3]:aDataModel, { | x | AllTrim( x[1] ) == cCampo } ) ) == 0
		For nI := 1 To Len( aModelStruct[4] ) // Pode Haver mais de uma FORMGRID no Model
			If !Empty( cRet := FwFindId( cCampo, aModelStruct[4][nI] ) )
				Exit
			EndIF
		Next
	Else
		cRet := aModelStruct[2]
	EndIf

ElseIf	aModelStruct[1] == 'GRID'
	//
	// Tenta achar no FormGrid
	//
	If ( nAt := aScan( aModelStruct[3]:aHeader, { | x | AllTrim( x[2] ) == cCampo } ) ) == 0
		For nI := 1 To Len( aModelStruct[4] ) // Pode Haver mais de uma FORMGRID no Model
			If !Empty( cRet := FwFindId( cCampo, aModelStruct[4][nI] ) )
				Exit
			EndIF
		Next
	Else
		cRet := aModelStruct[2]
	EndIf

EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurDow
Retorna o dia da semana por extenso
Uso Geral.

@param 	xData 	     	Data de referencia
@param 	lAbrev		 	.T. Retorna abreviado

@return cRet	 		Dia por extenso

@author Ernani Forastieri
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDow( xData, lAbrev )
Local cRet       := ''
Local nDow       := 0
Local aDiaSemana := { STR0050, STR0051, STR0052, STR0053, STR0054, STR0055, STR0056 } // "Domingo"###"Segunda"###"Ter�a"###"Quarta"###"Quinta"###"Sexta"###"Sábado"
Local aDiaSemAbr := { STR0057, STR0058, STR0059, STR0060, STR0061, STR0062, STR0063 } // "Dom."###"Seg."###"Ter."###"Qua."###"Qui."###"Sex."###"Sáb."

ParamType 0 Var xData      As Character, Date Optional Default Date()
ParamType 1 Var lAbrev     As Array           Optional Default .F.

If     ValType( xData ) == 'C'
	xData := CToD( xData )

ElseIf ValType( xData ) <> 'D'
	Return cRet

EndIf

nDow := Dow( xData )

If nDow > 0 .and. nDow <= 7 .and. !Empty( xData )
	cRet := IIf( lAbrev, aDiaSemAbr[nDow], aDiaSemana[nDow] )
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurGatilho
Fun��o gen�rica para verificar um campo de código e obrigar a execu��o
do gatilho para trazer sua descri��o
Uso Geral. Para quando algum campo da tela vir com o valor do código
preenchido e for necessário trazer a descri��o do mesmo

@param 	cCod 	     	Campo de código a ser verificado
@param 	cEntidade 	    Nome da Entidade (range da tabela)
@param 	cDesc		 	Campo de descri��o a ser verificado
@param 	cMaster	 		Nome do master a ser verificado

@return cResultPad	 	Descri��o do código

IIF(!INCLUI,Posicione('NQM',1,xFilial('NQM')+NTA->NTA_CPREPO,'NQM_DESC'), JurGatilho('NTA_CPREPO','NQM','NQM_DESC' ))

@author Juliana Iwayama Velho
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGatilho(cCod, cEntidade, cDesc, cMaster)
Local aArea     := GetArea()
Local cResultPad:= ''
Local oModel    := FWModelActive()
Local oM        := oModel:GetModel( cMaster )

If INCLUI

	cResultPad:= oM:GetValue(cCod)

	If !Empty(cResultPad)

		cResultPad := Posicione(cEntidade, 1 , xFilial(cEntidade) + cResultPad, cDesc)

	EndIf

EndIf

RestArea( aArea )

Return If(cResultPad==Nil,"",cResultPad)

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCpoObrig
Retorna os campos obrigatorios de uma tabela.
Uso Geral.

@param 	cTabela		Tabela de referencia
@param 	aVet		Vetor opcional com campo, se este vetor for informado, ele sera completado com os campos obrigatorios faltantes

@return	aRet		Array com os campos Obrigatorios

@sample
aVet := JurCpoObrig()        // Retorna os campo Obrigatorios da area corrente
aVet := JurCpoObrig( 'SA1' ) // Retorna os campo Obrigatorios da tabela SA1

aVet := { 'A1_COD', 'A1_MUN' }
JurCpoObrig( 'SA1', aVet )   // O aVet sera completado com os campos obrigatorios faltantes da tabela SA1

@author Ernani Forastieri
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCpoObrig( cTabela, aVet )
Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )
Local aRet     := {}
Local nAt      := 0
Local cAux     := ''

ParamType 0 Var cTabela    As Character Optional Default Alias()
ParamType 1 Var aVet       As Array     Optional Default {}

If ( nAt := aScan( aObrigat, { |aX| aX[1] == cTabela } ) ) == 0

	SX3->( dbSetOrder( 1 ) )
	SX3->( dbSeek( cTabela ) )

	aAdd( aObrigat,  { cTabela, {} } )
	nAt := Len( aObrigat )

	While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == cTabela

		If X3Obrigat( SX3->X3_CAMPO  )
			aAdd( aObrigat[nAt][2], SX3->X3_CAMPO )
		EndIf

		SX3->( dbSkip() )
	EndDo

EndIf

aEval( aObrigat[nAt][2], { |cX| cAux := cX, IIf( aScan( aVet, { |cX| PadR( cX, 10 ) == PadR( cAux, 10 ) } ) == 0, aAdd( aVet, cAux ), ) } )
aRet := aClone( aVet )

RestArea( aAreaSX3 )
RestArea( aArea )
Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurShowErro
Formata vetor de erro do model para exibir ou retornar em forma de texto.
Uso Geral.

@param 	aErro		Vetor de erro
@param 	aMaster		Vetor com os dados do master
@param 	aDetail		Vetor com os dados do detail ( se houver )
@param 	lShowTela 	Exibe ou nao na tela
@param lGravLog	Se .T. armazena o erro em arquivo grava arquivo de log.

@sample
aErro := oModel:GetErrorMessage()
JurShowErro( aErro )

@author Ernani Forastieri
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurShowErro( aErro, aMaster, aDetail, lShowTela, lGravLog )
/*
[1] Id do formul�rio de origem
[2] Id do campo de origem
[3] Id do formul�rio de erro
[4] Id do campo de erro
[5] Id do erro
[6] mensagem do erro
[7] mensagem da solu��o
[8] Valor anterior
[9] Valor atribuido
*/
Local aArea   := GetArea()
Local nTamVet := Len( aErro )
Local cRet    := ''
Local cAux    := ''
Local aAux    := {}

ParamType 0 Var lShowTela  As Logical   Optional Default .T.
ParamType 1 Var lGravLog   As Logical   Optional Default .T.
ParamType 2 Var aMaster    As Array     Optional Default {}
ParamType 3 Var aDetail    As Array     Optional Default {}

dbSelectArea( 'SX3' )

//--------------------------------------------------------------------
If JChkArray(aErro, 6)
	aAux := JurTxt2Arr( aErro[6] )
	cAux := STR0075 // "Mensagem do erro: "
	aEval( aAux, { |x| cRet += cAux + AllToChar( x ) + CRLF, cAux := Space( Len( cAux ) - 20 ) + ' ' } )
EndIf

If JChkArray(aErro, 7)
	aAux := JurTxt2Arr( aErro[7] )
	cAux := STR0076 // "Mensagem da solu��o: "
	aEval( aAux, { |x| cRet += cAux + AllToChar( x ) + ' ' + CRLF, cAux := Space( Len( cAux ) - 1 ) + ' ' } )
EndIf
//--------------------------------------------------------------------

cRet += CRLF + Replicate( '-', 78 ) + CRLF + STR0132 + CRLF + CRLF // Detalhes t�cnicos:

Iif(JChkArray(aErro, 1), cRet += STR0070 + ' [' + AllToChar( aErro[1] ) + ']' + CRLF , ) // "Id do formul�rio de origem:"
Iif(JChkArray(aErro, 2), cRet += STR0071 + ' [' + AllToChar( aErro[2] ) + ']' + CRLF , ) // "Id do campo de origem:     "
Iif(JChkArray(aErro, 3), cRet += STR0072 + ' [' + AllToChar( aErro[3] ) + ']' + CRLF , ) // "Id do formul�rio de erro:  "
Iif(JChkArray(aErro, 4), cRet += STR0073 + ' [' + AllToChar( aErro[4] ) + ']' + CRLF , ) // "Id do campo de erro:       "
Iif(JChkArray(aErro, 5), cRet += STR0074 + ' [' + AllToChar( aErro[5] ) + ']' + CRLF , ) // "Id do erro:                "

If nTamVet >= 8
	cRet += STR0078 + ' [' + AllToChar( aErro[8]  ) + ']' + CRLF // "Valor anterior:            "
EndIf

If nTamVet >= 9
	cRet += STR0077 + ' [' + AllToChar( aErro[9]  ) + ']' + CRLF // "Valor informado:           "
EndIf

If lGravLog
AutoGrLog( cRet )
EndIf

If !Empty(aMaster)
	aAux := {}
	cAux := ''
	aEval( aMaster, { |x| aAdd( aAux, { x[1], RetTitle( x[1] ), x[2], GetCbSource( AvSx3( x[1], 7 ) ) } ) } )

	cAux += STR0079 + CRLF //"Dados Informados: "
	cAux += "----------------- " + CRLF
	cAux += VarInfo( STR0080, aAux, 0, .F., .F. )  + CRLF //"Dados"

	If lGravLog
		AutoGrLog( cAux)
	EndIf
	cRet += cAux
EndIf

If !Empty(aDetail)

	aAux  := {}
	aAux2 := {}
	cAux := ''
	aEval( aDetail, { |x| aAux2 := {}, aEval( x, { |z| aAdd( aAux2, { z[1], RetTitle( z[1] ), z[2], GetCbSource( AvSx3( z[1], 7 ) ) }  ) } ), aAdd( aAux, aAux2 )  } )

	cAux += STR0081 + CRLF //"Dados Informados Itens: "
	cAux += "----------------------- " + CRLF
	cAux += VarInfo( STR0082, aAux, 0, .F., .F. )  + CRLF //"Itens "

	If lGravLog
		AutoGrLog( cAux)
	EndIf
	cRet += cAux
EndIf

cAux := Replicate( '-', 78 )
If lGravLog
	AutoGrLog(cAux)
EndIf
cRet += cAux + CRLF+ CRLF

If lGravLog .and. lShowTela
	MostraErro()
EndIf

RestArea( aArea )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JChkArray
Valida a informa��o do array de erro do modelo para a rotina
JurShowErro() e JurModErro().
@param aErro  Array de erro do modelo
@param nPos   Posi��o a ser validada

@return lRet  .T. Se a informa��o for valida

@author Luciano Pereira dos Santos
@since 30/06/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JChkArray(aErro, nPos)
Local nTam := Len(aErro)
Local lRet := .T.

If (nTam >= nPos)
	lRet := !(Empty(aErro[nPos]) .Or. aErro[nPos] == CRLF)
EndIf
//Desabilita a informa��o se a origem e erro forem as mesmas
If (nPos == 1) .Or. (nPos == 2)
	If nTam >= nPos + 2
		lRet := (aErro[nPos] != aErro[nPos + 2])
	EndIf
EndIF

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurModErro
Baseada na JurShowErro, trata o array de erro do modelo devolvendo uma
string tratada para ser usada com a JurMsgErro
Uso Geral.

@param 	oModelo     Modelo de dados
@param 	lShowTela   Exibe ou nao na tela

@Return cRet       String tratada com o erro do modelo

@author Luciano Pereira dos Santos
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurModErro(oModel, lShowTela)
Local aArea     := GetArea()
Local aErro     := oModel:GetErrorMessage()
Local cRet      := ''
Local cDescr    := ''
Local cModelId  := ''
Local cCampo    := ''
Local cDesCpo   := ''
Local cSolucao  := ''

Default lShowTela := .F.

If JChkArray(aErro, 6)
	cRet += aErro[6] + CRLF //[6] mensagem do erro
EndIf

If JChkArray(aErro, 7)
	If !lShowTela
		cRet += STR0147 + aErro[7] + CRLF // "Solu��o: "
	Else
		cSolucao := aErro[7]
	EndIf
EndIf

If JChkArray(aErro, 3)
	cModelId := AllTrim(AllToChar(aErro[3]))
	cDescr   := AllTrim(oModel:GetModel(cModelId):GetDescription())
	cRet     += I18N(STR0148, {"'"+cDescr+"'"}) + CRLF // "Formul�rio: #1"
EndIf

If JChkArray(aErro, 4)
	cCampo   := AllTrim(AllToChar(aErro[4]))
	cDesCpo  := AllTrim(RetTitle(cCampo))
	cRet     += I18N(STR0149, {"'"+cDesCpo+"'"} )+ CRLF // "Campo: #1"
EndIf

If JChkArray(aErro, 5)
	cRet += I18N(STR0150, {"'"+AllToChar( aErro[5]+"'" )})+ CRLF // "Origem : #1"
EndIf

If JChkArray(aErro, 8)
	cRet += STR0078 +"'"+ AllToChar(aErro[8]) +"'"+ CRLF // "Valor anterior:            "
EndIf

If JChkArray(aErro, 9)
	cRet += STR0077 +"'"+ AllToChar(aErro[9]) +"'"+ CRLF // "Valor informado:           "
EndIf

RestArea( aArea )

If lShowTela
	JurMsgErro(cRet, ,cSolucao, .F.)
EndIf

Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JurSpell
Executa o corretor ortografico para um campo texto.
Uso Geral.

@param 	oCampo		Objeto de tela refenrente ao campo
@param 	cTexto		Texto para ser verificada a core��o ortográfica.
@param 	cDll		DLL a ser utilizada. Default 'SIGAADDICT.DLL'
@param 	lShowMsg	Exibe ou n�o as mensagens de erro

@return	lRet		Encontrou oou n�o erros na execu��o

@sample
Define MsDialog oDlg Title 'Teste do Corretor Ortográfico' From 178, 181 To 548, 717 Pixel

@ 002, 002 Get oMemo Var cMemo Memo Size 220, 180 Pixel Of oDlg
@ 002, 226 Button 'Corrigir' Size 037, 012 Pixel Of oDlg  Action JurSpell( oMemo, @cMemo )

Activate MsDialog oDlg Centered

Return NIL

@author Ernani Forastieri
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSpell( oCampo, cTexto, cDll, lShowMsg )
Local   nHandle    := -1
Local   lRet       := .T.
Local   cPassagem  := ''
Local   nRet       := 0

ParamType 0 Var oCampo     As Object	 	Optional
ParamType 1 Var cTexto     As Character		Optional Default ''
ParamType 2 Var cDll       As Character 	Optional Default 'SIGAADDICT.DLL'
ParamType 3 Var lShowMsg   As Logical   	Optional Default .T.

If ValType( cTexto ) == 'C' .AND. !Empty( cTexto ) .AND. !( GetRemoteType() == 2) // Nao e remote em LINUX

	If ( lRet := SuperGetMV( 'MV_JURSPEL',, .T. ) )

		nHandle := ExecInDLLOpen( cDll )

		If ( lRet := !( nHandle < 0 ) )

			cPassagem := Padr( cTexto, 4095 )
			nRet := ExeDLLRun2( nHandle, 1, @cPassagem )

			If ( lRet := !( nRet < 0 ) )
				cTexto := AllTrim( cPassagem )

				ExecInDllClose( nHandle )

				If oCampo <> NIL
					oCampo:Refresh()
				EndIf

			Else
				If lShowMsg
					JurMsgErro( STR0030 ) // "Erro de CheckSpell com a DLL de Corretor Ortográfico."
				EndIf

			EndIf

		Else
			If lShowMsg
				JurMsgErro( STR0031 + CRLF + STR0032 + cDLL ) // "Erro de conex�o com a DLL de Corretor Ortográfico."###"Verifique se a existe a DLL "
			EndIf

		EndIf

	Else
		If lShowMsg
			JurMsgErro( STR0033 ) // "Correc�o ortográfica está desabilitada. Verifique o parâmetro MV_JURSPEL"
		EndIf

	EndIf

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurVet2Aut
Executa a ordenacao de um vetor conforme os campos do SX3
Uso Geral.

@param 	aVetor		Vetor a ser ordenado
@param 	cTabela		Tabela a que se refere os campos do vetor
@param 	lItens		O Vetor � ou n�o de itens de uma rotina automatica
@param 	nColCampo	Posicao do vetor que contem os nomes de campos

@Return	aRet		Vetor ordenado

@sample
aVetor := {}

aAdd( aVetor, { 'A1_LOJA'  , '01'            , NIL } )
aAdd( aVetor, { 'A1_COD'   , '000001'        , NIL } )
aAdd( aVetor, { 'A1_FILIAL', xFilial( 'SA1' ) , NIL } )

aVetor := JurVet2Aut( aVetor, 'SA1' ) )

// Retorna o aVetor na ordem A1_FILIAL, A1_COD, A1_LOJA

Return NIL

@author Ernani Forastieri
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVet2Aut( aVetor, cTabela, lItens, nColCampo )
Local aArea     := GetArea()
Local aAreaSX3  := SX3->( GetArea() )
Local aStrSX3   := {}
Local aStrSX3SF := {}
Local aRet      := {}
Local aAux      := {}
Local nI        := 0
Local nJ        := 0

ParamType 0 Var aVetor     As Array
ParamType 1 Var cTabela    As Character Optional Default Alias()
ParamType 2 Var lItens     As Logical   Optional Default .F.
ParamType 3 Var nColCampo  As Numeric   Optional Default 1

SX3->( dbSetOrder( 4 ) )

If cTabela == NIL
	cTabela := SubStr( aVetor[1][nColCampo], 1, At( '_', aVetor[1][nColCampo] ) - 1 )
	cTabela := IIf( Len( cTabela ) == 2, 'S' + cTabela, cTabela )
EndIf

SX3->( dbSeek( cTabela ) )

While !SX3->( Eof () ) .AND. SX3->X3_ARQUIVO == cTabela

	If Empty( SX3->X3_FOLDER )
		aAdd( aStrSX3SF,  SX3->X3_CAMPO )
	Else
		aAdd( aStrSX3  ,  SX3->X3_CAMPO )
	EndIf

	SX3->( dbSkip() )
EndDo

aEVal( aStrSX3SF, { | x | aAdd( aStrSX3 , x ) } )

If lItens
	//
	// Faz a classificacao de um vetor de "itens"
	//
	For nI := 1 To Len( aVetor )

		aAux := {}

		For nJ := 1 To Len( aStrSX3 )

			If ( nPos := aScan( aVetor[nI], { | x | RTrim( aStrSX3[nJ] ) == RTrim( x[nColCampo] ) } ) ) <> 0
				aAdd( aAux, aVetor[nI][nPos] )
			EndIf

		Next

		aEval( aVetor, { |x,y| IIf( Left( x[nColCampo], 3 ) == 'AUT', aAdd( aAux, x ), )})

		aAdd( aRet, aAux )

	Next

Else
	//
	// Faz a classificacao de um vetor simples ou de "cabecalho"
	//
	aAux := {}

	For nJ := 1 To Len( aStrSX3 )

		If ( nPos := aScan( aVetor, { | x | RTrim( aStrSX3[nJ] ) == RTrim( x[nColCampo] ) } ) ) <> 0
			aAdd( aAux, aVetor[nPos] )
		EndIf

	Next

	aEval( aVetor, { |x| IIf( Left( x[nColCampo], 3 ) == 'AUT', aAdd( aAux, x ), )})

	aRet := aClone( aAux )

EndIf

RestArea( aAreaSX3 )
RestArea( aArea )
Return aRet


//
//-------------------------------------------------------------------
/*/{Protheus.doc} JurCalcRef
Executa somas e subtracoes de quantidade de meses em dados de formato ano/mes
Uso Geral.

@param 	cAnoMes		Referencia ano/mes no formato AAAAMM
@param 	nQtdMeses	Quantidade de meses a ser somado ou subtraido
@param 	nSomaSub	Operacao: 1=Soma, 2=Subtrai

@Return	cRet		Nova referencia ano/mes

@sample
cAnoMes    := '200908'

cNewAnoMes := JurCalcRef( cAnomes, 3 )
// Retorna '200911'

Alert( cNewAnoMes )

Return NIL

@author Ernani Forastieri
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCalcRef( cAnoMes, nQtdMeses, nSomaSub )
Local cRet := ''
Local nI   := 0
Local nAno := 0
Local nMes := 0

ParamType 0 Var cAnoMes    As Character Optional Default SubStr( DToS( dDataBase ), 1, 6 )
ParamType 1 Var nQtdMeses  As Numeric   Optional Default 1
ParamType 2 Var nSomaSub   As Numeric   Optional Default 1

nAno := Val(  Left( cAnoMes, 4 ) )
nMes := Val( Right( cAnoMes, 2 ) )

If     nSomaSub == 1  // Soma Meses

	For nI := 1 To nQtdMeses
		nMes++

		If nMes == 13
			nMes := 1
			nAno++
		EndIf
	Next

ElseIf nSomaSub == 2  // Subtrai Meses

	For nI := nQtdMeses To 1 Step -1
		nMes--

		If nMes == 0
			nMes := 12
			nAno--
		EndIf

	Next

EndIf

cRet := StrZero( nAno, 4 ) + StrZero( nMes, 2 )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurPrxData
Executa somas e subtracoes em datas com unidades de dias, meses ou anos
Uso Geral.

@param 	dData		Data de Referencia
@param 	nQuant		Quantidade a ser somado ou subtraido
@param 	nUnidade	Unidade: A=Anos, M=Meses, D=Dias
@param 	nSomaSub	Operacao: 1=Soma, 2=Subtrai

@Return	dRet		Nova Data

@sample

dVar := JurPrxData()
// Retorna o dDataDase somado de um mes

dVar := JurPrxData( CToD( '31/07/09' ) )
// Retorna 31/08/09

dVar := JurPrxData( CToD( '31/08/09' ) )
// Retorna 30/09/09

dVar := JurPrxData( CToD( '31/08/09' ) ,  1, 'A'    )
// Retorna 31/08/10

dVar := JurPrxData( CToD( '30/06/09' ) ,  2         )
// Retorna 30/08/09

dVar := JurPrxData( CToD( '29/02/04' ) ,  2, 'A'    )
// Retorna 28/02/06

dVar := JurPrxData( CToD( '28/02/06' ) ,  2, 'A', 2 )
// Retorna 28/02/04

@author Ernani Forastieri
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurPrxData( dData, nQuant, cUnidade, nSomaSub )
Local dRet       := ''
Local cNewAnoMes := ''
Local cAnoNovo   := ''
Local cMesNovo   := ''
Local dUltDiaMes := CToD( '  /  /  '  )

ParamType 0 Var dData      As Date      Optional Default dDataBase
ParamType 1 Var nQuant     As Numeric   Optional Default 1
ParamType 2 Var cUnidade   As Character Optional Default 'M'
ParamType 3 Var nSomaSub   As Numeric   Optional Default 1

dRet     := dData
cUnidade := Upper( cUnidade )

If     cUnidade == 'M' .OR. cUnidade == 'A'

	cNewAnoMes  := JurCalcRef( SubStr( DToS( dData ) , 1, 6 ), IIf( cUnidade == 'M', nQuant, nQuant * 12 ), nSomaSub )
	cAnoNovo    := Left(  cNewAnoMes, 4 )
	cMesNovo    := Right( cNewAnoMes, 2 )
	dUltDiaMes  := LastDay( CToD( '01/' + cMesNovo + '/' + cAnoNovo ) )

	If Day( dData ) > Day( dUltDiaMes )
		dRet := dUltDiaMes
	Else
		dRet := SToD( cAnoNovo + cMesNovo + StrZero( Day( dData ), 2 ) )
	EndIf

ElseIf cUnidade == 'D'
	dRet := dData + IIf( nSomaSub == 1, nQuant, nQuant * -1 )

EndIf

Return dRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3SX3
Fun��o gen�rica para montagem de tela de consulta padrao para campos do sistema
Uso Geral.

@param 	cFiltro 	    Filtro para a consulta
@sample JURF3SX3( "X3_ARQUIVO =='SA1'" )
@author Ernani Forastieri
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3SX3( cFiltro )
Local aArea      := GetArea()
Local lRet       := .F.
Local oDlg       := Nil
Local oMain      := Nil
Local oMainPanel := Nil
Local oPanelBrw  := Nil
Local oBrowse    := Nil
Local oColumn1   := Nil
Local oColumn2   := Nil
Local oColumn3   := Nil
Local oColumn4   := Nil
Local cFilterDef := ""
Local bFiltro    := {||}


ParamType 0 Var cFiltro  As Character Optional Default ''

If Select( 'JURSX3' ) == 0
	OpenSxs(,,,,cEmpAnt, "JURSX3", "SX3",,.F.,.T.,.T.,.T.)
EndIf

If Select('JURSX3') > 0

	cFilterDef := JURSX3->(DBFilter())

	If (cFiltro != cFilterDef)
		JURSX3->( dbClearFilter() )
		bFiltro := &('{|| ' + AllTrim(cFiltro) + '}')
		JURSX3->(dbSetFilter(bFiltro, cFiltro))
	EndIf

	oModal := FWDialogModal():New()
	oModal:SetFreeArea(420,180)
	oModal:SetEscClose(.T.)
	oModal:SetTitle(STR0089 ) //"Consulta Padr�o - Campos do Sistema"

	oModal:createDialog()
	oModal:addOkButton({|| ( lRet := .T., oModal:oOwner:End() ) })
	oModal:addCloseButton({|| ( lRet := .F., oModal:oOwner:End() ) })

	oMain := oModal:GetPanelMain()
	oMainPanel := TPanel():Create(oMain,02,,,,,,,/*CLR_RED*/,,20)
	oMainPanel:Align := CONTROL_ALIGN_TOP

	oPanelBrw := TPanel():Create(oMain,02,,,,,,,/*CLR_BLUE*/)
	oPanelBrw:Align := CONTROL_ALIGN_ALLCLIENT

	Define FWBrowse oBrowse DATA TABLE ALIAS 'JURSX3'  NO LOCATE  NO CONFIG  NO REPORT ;
		DOUBLECLICK { || lRet := .T.,  oModal:oOwner:End() } Of oPanelBrw
	ADD COLUMN oColumn1  DATA { || JURSX3->X3_CAMPO   }  Title STR0090  Size Len( JURSX3->X3_CAMPO   ) Of oBrowse // "Campo"
	ADD COLUMN oColumn2  DATA { || JURSX3->X3_DESCRIC }  Title STR0091  Size Len( JURSX3->X3_DESCRIC ) Of oBrowse // "Descri��o"
	ADD COLUMN oColumn3  DATA { || JURSX3->X3_ARQUIVO }  Title STR0092  Size Len( JURSX3->X3_ARQUIVO ) Of oBrowse // "Tabela"
	ADD COLUMN oColumn4  DATA { || IIf(JURSX3->X3_CONTEXT == 'V', STR0093, STR0094 ) }  Title STR0095  Size 10 Of oBrowse // "Virtual"###"Real"###"Contexto"
	oBrowse:Activate()

	oModal:activate()

	RestArea( aArea )

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurQtdReg
Fun��o gen�rica para contagem de registros de uma tabela do sistema. Apenas para TOP
Uso Geral.

@param 	cTabela 	    Tabela de Referencia
@param 	cFiltro 	    Filtro para contagem em sintaxe SQL
@param 	lDeletados 	    Conta tambem os deletados da tabela
@param 	lSoFilial 	    Conta apenas a filial
@param 	cEmpr    	    Empresa da tabela de referencia
@param 	cFil    	    Filial  da tabela de referencia

@sample JurQtdReg( 'NQ1', "NQ1_TIPO = '3'" )

@author Ernani Forastieri
@since 01/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurQtdReg( cTabela, cFiltro, lDeletados, lSoFilial, cEmpr, cFil )
Local nRet   := 0
Local cQuery := ''
Local cTmp   := ''
Local aArea  := GetArea()

ParamType 0 Var cTabela    As Character Optional Default Alias()
ParamType 1 Var cFiltro    As Character Optional Default ''
ParamType 2 Var lDeletados As Logical   Optional Default .F.
ParamType 3 Var lSoFilial  As Character Optional Default .T.
ParamType 4 Var cEmpr      As Character Optional Default ''
ParamType 5 Var cFil       As Character Optional Default xFilial( cTabela )

cTabela := Upper( cTabela )

cQuery := "SELECT COUNT(*) QTDREG FROM " + IIf( Empty( cEmpr ), RetSQLName( cTabela ), cTabela + cEmpr + '0' )
cQuery += " WHERE 1 = 1 "

If lSoFilial
	cQuery += "   AND " + PrefixoCpo( cTabela ) + "_FILIAL = '" + cFil + "' "
EndIf

If !Empty( cFiltro )
	cQuery += "   AND " + cFiltro
EndIf

If !lDeletados
	cQuery += "   AND D_E_L_E_T_ = ' ' "
EndIf

cTmp  := GetNextAlias()

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTmp, .T., .F. )

nRet := (cTmp)->QTDREG

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSETXVAR
Guarda os valores de um array para utiliza��o posterior
Uso Geral.

@Param xConteudo	 	Array de valores

@author Juliana Iwayama Velho
@since 06/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSETXVAR( xConteudo )
xVarPassag := xConteudo
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JURGETXVAR
Retorna o valor guardado na variável
Uso Geral.

@Return xVarPassag	 	Conteúdo de valores

@author Juliana Iwayama Velho
@since 06/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURGETXVAR()
Return xVarPassag


//-------------------------------------------------------------------
/*/{Protheus.doc} JURCLEXVAR
Limpa o conteúdo da variavel
Uso Geral.

@author Juliana Iwayama Velho
@since 06/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURCLEXVAR()
xVarPassag := NIL
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JurAtAll
Retorna vetor com todas os posicoes de ocorrencia de uma string dentro da outra
Uso Geral.

@param 	cCarac 	    	Caracter ou cadeia de caracteres a ser(em) pesquisado(s)
@param 	cString 	    String onde se deseja pesquisar

@sample
aPosicoes := JurAtAll( 'A', 'AMANHA DE MANHA' )
// Retorna { 1, 3, 6, 12, 15 }

@author Ernani Forastieri
@since 01/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurAtAll( cCarac, cString )
Local aRet    := {}
Local nPos    := 0
Local nPosIni := 1

ParamType 0 Var cCarac     As Character Optional Default ''
ParamType 1 Var cString    As Character Optional Default ''

While ( nPos := At( cCarac, cString, nPosIni ) ) > 0
	aAdd( aRet, nPos )
	nPosIni := nPos + 1
EndDo

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURRELASX9
Retorna Array com as tabelas relacionadas.
Uso Geral.

@param 	cTabela			Tabela de Referencia
@param 	lDescricao 		Indica se as tabelas ter�o a descri��o junto entre parentesês

@Return aRet	 		Tabelas relacionadas a tabela de referencia

@author Felipe Bonvicini Conti
@since 10/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURRELASX9(cTabela, lDescricao, cTipoRel)
Local aRet := {}

ParamType 2 Var cTipoRel As Numeric Optional Default 1

Default lDescricao := .T.

If lDescricao
	aAdd(aRet, cTabela+' ('+AllTrim(InfoSX2(cTabela, 'X2_NOME'))+')')
Else
	aAdd(aRet, cTabela)
EndIF

SX9->(dbsetorder(cTipoRel))

IF SX9->(DBSeek(cTabela))

	If cTipoRel == 1

		While !(SX9->(Eof())) .And. (SX9->X9_DOM == cTabela)
			If lDescricao
				aAdd(aRet, SX9->X9_CDOM+' ('+AllTrim(InfoSX2(SX9->X9_CDOM, 'X2_NOME'))+')')
			Else
				aAdd(aRet, SX9->X9_CDOM)
			EndIF
			SX9->(dbSkip())
		EndDo

	ElseIf cTipoRel == 2

		While !(SX9->(Eof())) .And. (SX9->X9_CDOM == cTabela)
			If lDescricao
				aAdd(aRet, SX9->X9_DOM+' ('+AllTrim(InfoSX2(SX9->X9_DOM, 'X2_NOME'))+')')
			Else
				aAdd(aRet, SX9->X9_DOM)
			EndIF
			SX9->(dbSkip())
		EndDo

	EndIf

EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURUSUARIO
Retorna o codigo do participante relacionado ao codigo do usuário logado
Uso Geral.

@param 	cUserID		Codigo do usuário logado
@Return cUser			Codigo do Participante relacionado

@author Felipe Bonvicini Conti
@since 14/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurUsuario(cUserID)
Local cUser
Local aArea    := GetArea()
Local cAliasQry := nil
Local cQuery := ""

cQuery := "	SELECT RD0_CODIGO " + CRLF
cQuery += "	FROM " + RetSqlName("RD0") + " RD0 " + CRLF
cQuery += "	WHERE RD0.RD0_FILIAL =  '" + xFilial("RD0") +"' " + CRLF
cQuery += "	AND RD0.RD0_USER   = '"+cUserID+"'  " + CRLF
cQuery += "	AND RD0.D_E_L_E_T_ = ' ' " + CRLF

cQuery := ChangeQuery(cQuery, .F.)

cAliasQry := GetNextAlias()
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasQry, .T., .F. )

cUser := (cAliasQry)->RD0_CODIGO

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return cUser

//-------------------------------------------------------------------
/*/{Protheus.doc} JurChkPK
Verifica se existe a ja existe a chave unica na tabela com os dados do Model
Uso Geral.

@param 	cTabela			Tabela de Referencia
@param 	oModel	 		Objeto do Modelo de dados

@sample
Local oModel := FWModelActive()

If !JurChkPK( 'NTZ', oModel )
	HELP( " ",1,"JAGRAVADO" )
EndIf


@author Ernani Forastieri
@since 01/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurChkPK( cTabela, oModel, nRecno )
Local lRet       := .T.
Local aArea      := GetArea()
Local aAreaSX2   := SX2->( GetArea() )
Local aPK        := {}
Local cQuery     := ''
Local nI         := 0
Local cTmp       := ''
Local nOperation := 0

ParamType 0 Var cTabela    As Character Optional Default Alias()
ParamType 1 Var oModel     As Object    Optional Default FWModelActive()
ParamType 2 Var nRecno     As Numeric   Optional Default Recno()

nOperation := oModel:GetOperation()

SX2->( dbSetOrder( 1 ) )
SX2->( dbSeek( cTabela ) )

If !Empty( SX2->X2_UNICO )
	aPK := StrToArray( SX2->X2_UNICO, '+' )

	cQuery :="SELECT 'X' FROM " + RetSqlName( cTabela )
	cQuery +=" WHERE "
	For nI := 1 To Len( aPK )
		cQuery += IIf( nI == 1, "", " AND ") + aPK[nI]  + " = " + ;
		JurCpo2Qry( IIf( '_FILIAL' $ aPK[nI], xFilial( cTabela ), FwFldGet( aPK[nI] ) ) )
	Next
	If nOperation <> MODEL_OPERATION_INSERT
		cQuery +=" AND R_E_C_N_O_ <> " + Str( nRecno) + " "
	EndIf
	cQuery +=" AND D_E_L_E_T_ = ' '"

	cTmp  := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTmp, .F., .T. )
	lRet := (cTmp)->( EOF() )
	(cTmp)->( dbCloseArea() )
EndIf

RestArea( aAreaSX2 )
RestArea( aArea )
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurCpo2Qry
Monta o conteudo passado para ser usado em clausulas SQL
Uso Geral.

@param 	uVar			Conteudo a ser Tratado

@author Ernani Forastieri
@since 01/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCpo2Qry( uVar )
Local cRet  := ''
Local cTipo := ValType( uVar )
Local uAux  := NIL

If     cTipo == 'C'
	cRet := "'" + uVar + "'"

	If SubStr( cRet, 2, 1 ) == '#'
		cRet := SubStr( cRet, 3, Len( cRet ) - 3 )
	EndIf

ElseIf cTipo == 'N'
	cRet := AllTrim( Str( uVar ) )

ElseIf cTipo == 'D'
	cRet := "'" + DToS( uVar ) + "'"

ElseIf cTipo == 'L'
	cRet := IIf( uVar, '.T.', '.F.' )

ElseIf cTipo == 'A'
	cRet := "''"

ElseIf cTipo == 'M'
	cRet := "''"

ElseIf cTipo == 'B'
	uAux := EVal( uVar )
	cRet := JurCpo2Qry( uAux )

EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurVinMoe(dDtMoeda, cMoeda)
Verifica se a data da moeda selecionada esta dentro de sua vigência
Uso Geral.
@param 	dDtInicio - Data selecionada pelo usuário
@param 	cMoeda    - Cód. Moeda selecionada pelo usuário
@author Clóvis Eduardo Teixeira
@since 14/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVinMoe(dDtMoeda, cMoeda)
Local lRet      	:= .T.
Local dDtaInicio
Local dDtaFim
local cTmpMoed

Default dDtMoeda	:= '00/00/0000'
Default cMoeda		:= ''

If ( ValType(dDtMoeda) <> 'D').OR.(ValType(cMoeda) <> 'C')
	lRet := .F.
	JurMsgErro(STR0124) //"Aten��o: Favor verificar os parametros de entrada da fun��o 'JurVinMoe'"
ElseIf !EMPTY(cMoeda)

	cTmpMoed	:= JurGetDados("CTO",1,xFILIAL("CTO")+cMoeda, "CTO_MOEDA")
	dDtaInicio	:= JurGetDados("CTO",1,xFILIAL("CTO")+cMoeda, "CTO_DTINIC")
	dDtaFim	:= JurGetDados("CTO",1,xFILIAL("CTO")+cMoeda, "CTO_DTFINA")

	Do Case
		Case lRet.And.Empty(cTmpMoed ).And.Empty(dDtaInicio) .AND. Empty(dDtaFim)
			lRet := .F.
			JurMsgErro(STR0122)//"Moeda n㯠encontrada."

		Case lRet.AND.!Empty(cTmpMoed).AND. Empty(dDtaInicio) .AND. !Empty(dDtaFim)
			//"A moeda escolhida n㯠possui data de inicio de vigꮣia cadastrada, por魠a data final esta preenchida. Por Favor, verifique."
			JurMsgErro(STR0123)
			lRet := .F.

		Case lRet.AND.!Empty(cTmpMoed).AND.!Empty(dDtaInicio).AND.(dDtMoeda < dDtaInicio)
			JurMsgErro(STR0097 + DToC(dDtaInicio)) //Para essa moeda, a data deve ser maior que
			lRet := .F.

		Case lRet.AND.!Empty(cTmpMoed).AND.!Empty(dDtaFim).AND.(dDtMoeda > dDtaFim)
			JurMsgErro(STR0098 + DToC(dDtaFim)) //Para essa moeda, a data deve ser menor que
			lRet := .F.

	End Case
EndIF


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsOpera
Retorna True se a Operacao passada for a mesma do model.
Uso Geral.

@param 	nOperation		Operacao a ser verificada.

@author Felipe Bonvicini Conti
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsOpera(nOperation)
Local oModel := FWModelActive()
Local lRet   := .F.

If oModel <> NIL
	lRet := ( oModel:GetOperation() == nOperation )
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsInc
Retorna True se o model esstiver como Inclus�o.
Uso Geral.

@param 	nOperation		Operacao a ser verificada.

@author Felipe Bonvicini Conti
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsInc()
Return  JurIsOpera( MODEL_OPERATION_INSERT )

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsAlt
Retorna True se o model esstiver como Altera��o.
Uso Geral.

@param 	nOperation		Operacao a ser verificada.

@author Felipe Bonvicini Conti
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsAlt()
Return JurIsOpera( MODEL_OPERATION_UPDATE )

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsExc
Retorna True se o model esstiver como Exclus�o.
Uso Geral.

@param 	nOperation		Operacao a ser verificada.

@author Felipe Bonvicini Conti
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsExc()
Return JurIsOpera( MODEL_OPERATION_DELETE )


//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsAdmin
Verifica se o usuario � administrador ou pertence ao grupo
Uso Geral.

@param 	cUser			Codigo de usuario, se nao for informado usara o corrente

@sample
If JurIsAdmin()
	JurMsgOk( 'Usuario � administrador.' )
EndIF


@author Ernani Forastieri
@since 01/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsAdmin( cUser )
Local lRet    := .F.
Local aGrupos := {}

ParamType 0 Var cUser      As Character Optional Default __cUserID

//
// Se a senha for do ADMINISTRADOR ou o usuario pertencer
// ao grupo de administradores
//
If cUser == '000000'
	lRet := .T.

Else
	//
	// Para verificar se faz parte do grupo de administradores
	//
	PswOrder( 1 )

	If PswSeek( cUser )

		aGrupos := Pswret( 1 )

		If aScan( aGrupos[1][10], '000000' ) <> 0
			lRet := .T.
		EndIf

	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURVALCT
Fun��o gen�rica para verificar se o campo digitado pertence a tabela
Uso Geral.

@param 	cCampo 	    Nome do campo
@param 	cTabela 	Nome do campo de tabela

@Return lRet	 	.T./.F. As informa�ões s�o válidas ou n�o

@author Juliana Iwayama Velho
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURVALCT( cCampo , cCampoTab )
Local aArea	:= GetArea()
Local aAreaSX3:= SX3->( GetArea() )
Local lRet		:= .T.
Local cTabela	:= FwFldGet( cCampoTab )

cCampo := Alltrim( cCampo )

SX3->( dbSetOrder( 2 ) )
SX3->( dbSeek( cCampo ) )

If !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO <> cTabela
	lRet := .F.
	JurMsgErro( STR0099 )
EndIf

RestArea( aAreaSX3 )
RestArea( aArea    )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AtoC
Transforma um array de uma dimens�o em uma string.
Uso Geral.

@param 		aArray		Array.
@param 		cSepara		Caracter de separa��o.
@Return		cRet		  String com os dados do array.

@author Felipe Bonvicini Conti
@since 19/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function AtoC(aArray, cSepara)
Local nQtd := Len(aArray), cRet := ""
Local cTipo := "", cValor := ""
Local nI

Default cSepara := ", "

For nI := 1 to nQtd

	cTipo := ValType(aArray[nI])
	Do case
		Case cTipo == 'D'
			cValor := DToC(aArray[nI])
		Case cTipo == 'N'
			cValor := STR(aArray[nI])
		Case cTipo == 'C' .Or. cTipo == 'M'
			cValor := aArray[nI]
		Otherwise
			cValor := ""
	EndCase

	If nI == 1
		cRet += cValor
	else
		cRet += cSepara + cValor
	EndIf

Next

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURVLDSX2
Valida se a tabela B está relacionada com a A
Uso Geral.

@param 	cTabelaA 	Nome da tabela A
@param 	cTabelaB 	Nome da tabela B

@sample
JURVLDSX2(FwFldGet('NQ0_TABELA'), FwFldGet('NQ2_TABELA'))

@Return lRet	 	.T./.F. As informa�ões s�o válidas ou n�o

@author Juliana Iwayama Velho
@since 22/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURVLDSX2(cTabelaA, cTabelaB)
Local aArea   := GetArea()
Local aTabelas:= JURRELASX9(cTabelaA, .F.)
Local lRet    := .F.
Local nI, nJ

For nJ:= 1 to 2

	For nI := 1 to LEN(aTabelas)

		If aTabelas[nI] == cTabelaB
			lRet := .T.
			Exit
		EndIf

	Next

	If !lRet
		aTabelas:= JURRELASX9(cTabelaA, .F.,2)
	EndIf

Next

If !lRet
	JurMsgErro(STR0101+" "+AllTrim( INFOSX2( cTabelaA, 'X2_NOME' )) )
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSX9
Verifica os relacionamento entre a Tabela 1 e 2
Uso Geral.

@param 	cTabela 	Nome da tabela 1
@param 	cTabela2 	Nome da tabela 2

@Return aRet	 	Array de campos do relacionamento

@author Juliana Iwayama Velho
@since 26/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSX9(cTabela, cTabela2)
Local aRet    := {}
Local aArea   := GetArea()
Local aAreaSX9:= SX9->(GetArea())

SX9->(dbsetorder(1))

IF SX9->(DBSeek(cTabela))

	While !(SX9->(Eof())) .And. (SX9->X9_DOM == cTabela)

		If SX9->X9_CDOM == cTabela2
			aAdd(aRet, { SX9->X9_EXPDOM, SX9->X9_EXPCDOM, 1 })
		EndIf
		SX9->(dbSkip())
	EndDo

EndIf

If Empty (aRet)
	SX9->(dbsetorder(2))

	IF SX9->(DBSeek(cTabela))
		While !(SX9->(Eof())) .And. (SX9->X9_CDOM == cTabela)

			If SX9->X9_DOM == cTabela2
				aAdd(aRet, { SX9->X9_EXPDOM, SX9->X9_EXPCDOM, 2 })
			EndIf
			SX9->(dbSkip())
		EndDo
	EndIf

EndIf

RestArea( aAreaSX9 )
RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JFindMdl
Fun��o utilizada para buscar no model e trazer o valor de um campo
Uso Geral.

@param 	oModel 			Model
@param 	cCpoBusca 	Nome do campo que será buscado
@param 	cBusca			Valor a ser encontrado
@param 	cCampo			Nome do campo de retorno

@Return cValor	 	Valor do campo

@author Felipe Bonvicini Conti
@since 28/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFindMdl(oModel, cCpoBusca, cBusca, aCampos)
Local aValor  := {}
Local nI, nY
Local nQtd := oModel:length()

For nI := 1 to nQtd
	If !oModel:IsDeleted(nI) .And. oModel:GetValue(cCpoBusca, nI) == cBusca
		For nY := 1 to Len(aCampos)
			If aCampos[nY] == "POSICAO"
				aAdd(aValor, nI)
			Else
				aAdd(aValor, oModel:GetValue(aCampos[nY], nI))
			Endif
		Next
	EndIf
Next

Return aValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JFindMdlM
Fun��o utilizada para buscar no model e trazer o valor de um campo
utilizando macro substitui��o.
Uso Geral.

@param 	oModel 			Model
@param 	cCondicao		Condi��o para a macrosubstitui��o.
@param 	cCampo			Nome do campo de retorno

@Return cValor	 	Valor do campo

@author Felipe Bonvicini Conti
@since 28/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFindMdlM(oModel, cCondicao, aCampos)
Local aValor   := {}
Local nI, nY, nQtd := oModel:length()
Local nLinOld  := oModel:nLine

For nI := 1 to nQtd
	oModel:GoLine(nI)

	If !oModel:IsDeleted(nI) .And. &(cCondicao)
		For nY := 1 to Len(aCampos)
			If aCampos[nY] == "POSICAO"
				aAdd(aValor, nI)
			Else
				aAdd(aValor, oModel:GetValue(aCampos[nY], nI))
			EndIF
		Next
		//			Exit
	EndIf
Next

oModel:GoLine(nLinOld)

Return aValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JModelGoLn
Fun��o utilizada para setar a linha no model

@author Felipe Bonvicini Conti
@since 11/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JModelGoLn(oModel, nLine)
oModel:GoLine(nLine)
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSQL
Fun��o utilizada para rodar uma query e trazer o result em um array.

@author Felipe Bonvicini Conti
@since 05/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSQL(cSQL, xCamposRet, lCommit)
Local aValor := {}
Local aArea  := GetArea()
Local cQry	 := "", cTmp := "", cAux
Local nI     := 1
Local nY     := 1
Local aFldPos, aStru
Local cType  := ""

Default cSQL       := ""
Default xCamposRet := {}
Default lCommit    := .T.

	If !Empty(cSQL) .And. !Empty(xCamposRet)

		If lCommit
			DbCommitAll() //Para efetivar a altera��o no banco de dados (n�o impacta no rollback da transa��o)
		EndIf

		cQry  := ChangeQuery(cSQL)

		cTmp  := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQry ), cTmp, .T., .F. )

		cType := ValType(xCamposRet)

		If cType == "A" .And. LEN(xCamposRet) == 1 .And. xCamposRet[1] == "*" // Tratamento para aceitar tanto "*" como {"*"}
			xCamposRet := "*"
			cType      := "C"
		EndIf

		If cType == "C"
			If xCamposRet == "*"
				xCamposRet := {}
				aStru := (cTmp)->(dbStruct())
				For nI := 1 to Len(aStru)
					aAdd(xCamposRet, aStru[nI][DBS_NAME])
				Next
			else
				cAux := xCamposRet
				xCamposRet := {}
				aAdd(xCamposRet, cAux)
			EndIf
		EndIF
		aFldPos := Array(Len(xCamposRet))

		While !(cTmp)->(EOF())

			aAdd(aValor, {})
			For nI := 1 to Len(xCamposRet)
				If aFldPos[nI] == Nil
					aFldPos[nI] := (cTmp)->(FieldPos(xCamposRet[nI]))
				EndIf
				aAdd(aValor[nY], (cTmp)->(FieldGet(aFldPos[nI])))
			Next
			nY += 1
			(cTmp)->(dbSkip())

		EndDo

		(cTmp)->( dbCloseArea() )

	EndIf

	RestArea( aArea )

Return aValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsEMail
Rotina para validar de formato de um e-mail
Uso Geral.

@param 	cEmail   	Email a ser validado

@sample

If !JurIsEMail( 'fulano@dominio.com.br' )
	JurMsgErro( 'O e-mail parece n�o estar escrito num formato de e-mail válido.' )
EndIf

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsEMail( cEmail )
Local aMails := {}
Local cLit   := ' {}()<>[]|\/&*$ %?!^~`:=#'
Local lRet   := .T.
Local nResto := 0
Local nI     := 0
Local nJ     := 0
//Local nChar  := 0

ParamType 0 Var cEmail    As Character

cEmail := AllTrim( cEmail )
cEmail := StrTran( cEmail , ",", ";")

aMails := Str2Arr( cEmail , ";")

For nJ := 1 To Len( aMails )
	For nI := 1 To Len( aMails[nJ] )
		If At( SubStr( aMails[nJ], nI, 1 ), cLit ) >  0
			lRet   := .F.
			Exit
		EndIf
	Next nI

	If lRet
		If ( nResto := At( '@', aMails[nJ] ) ) > 0 .AND. At( '@', Right( aMails[nJ], Len( aMails[nJ] ) - nResto ) ) == 0
			If ( nResto := At( '.', Right( aMails[nJ], nResto ) ) ) == 0
				lRet := .F.
			Else
				//			nChar := Asc( SubStr( aMails[nJ], RAt(  '.', aMails[nJ] ) + 1, 1 ) )
				//			If  !( ( nChar > 64 .AND. nChar < 91 ) .OR. ( nChar > 97 .AND. nChar < 122 ) )
				If !IsAlPha( SubStr( aMails[nJ], RAt(  '.', aMails[nJ] ) + 1, 1 ) )
					lRet := .F.
				EndIf
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf

	If !lRet
		Exit
	EndIf

Next nJ

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurVEMail
Rotina para validar de formato de um e-mail
Uso Geral.

@param 	cEmails   	Lista de Emails a serem validados separados por ";" ponto-e-virgula

@sample

JurValEMail( 'fulano@dominio.com.br;cicrano@dominio.com.br' )

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVEMail( cEmails, lShowMsg )
Local lRet    := .T.
Local aEmails := StrToArray( cEmails, ';' )
Local nI      := 0

ParamType 0 Var cEmails    As Character
ParamType 1 Var lShowMsg   As Logical   Optional Default .T.


For nI := 1 To Len( aEmails )
	If !JurIsEMail( aEmails[nI] )
		lRet := .F.
		If lShowMsg
			JurMsgErro( STR0102 + '"' + aEmails[nI] + '"' + STR0103 ) //"O e-mail "###" parece n�o estar escrito num formato de e-mail válido."
		EndIf
		Exit
	EndIf
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIN
Function utilizada para verificar se tal valor esta contido numa lista de valores.
Uso Geral.

@param 	Valor   	Valor a verificar se esta contido na lista.
@param 	aItens		Lista de valores.

@sample

JurIN( "A", {"A","B","C","D"} )

@author Felipe Bonvicini Conti
@since 18/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIN(Valor, aItens)
Local lRet 			:= .F.
Local nQtdItens := Len(aItens)
Local cTpValor  := ValType(Valor)
Local cTpItens  := IIF(nQtdItens > 0, ValType(aItens[1]), "")
Local nI

If cTpValor == cTpItens
	For nI := 1 to nQtdItens
		If Valor == aItens[nI]
			lRet := .T.
			Exit
		EndIf
	Next
Else
	JurMsgErro(STR0104) //"Tipos incompativeis!"
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurUsrName
Fun��o gen�rica para retornar o nome do usuário

@param 	cCodUser 	Código do usuário

@return cName	 	Nome

@author Juliana Iwayama Velho
@since 23/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurUsrName(cCodUser)
Local cName
PswOrder(1)
If	!Empty(cCodUser) .And. PswSeek(cCodUser)
	cName := PswRet(1)[1][2]
Else
	cName := SPACE(15)
EndIf
If cCodUser == "******"
	cName := "Todos"
EndIf

Return cName


//-------------------------------------------------------------------
/*/{Protheus.doc} JURX3INFO
Fun��o gen�rica para retornar informacoes do SX3

@param 	cCampo	 	Nome do campo
@param 	cInfo	 	Informacao a retornar

@author Wagner Manfre
@since 30/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURX3INFO( cCampo, cInfo )
Local xRet 		:= ""
Local aAreaSAV  := GetArea()
Local aAreaSX3  := SX3->( GetArea() )
Local nPos		:= 0

ParamType 0 Var cCampo    As Character Optional Default SX3->X3_CAMPO
ParamType 1 Var cInfo     As Character Optional Default 'X3->X3_TITULO'

dbSelectArea( "SX3" )
dbSetOrder( 2 )

If FieldPos( cInfo ) == 0
	cInfo := "X3_TITULO"
EndIf

nPos := aScan( __x3Cache, { |x| AllTrim( Upper( x[1] ) ) == AllTrim( Upper( cCampo ) ) .AND. ;
AllTrim( Upper( x[2] ) ) == AllTrim( Upper( cInfo ) ) } )

If nPos == 0

	If dbSeek( AllTrim( Upper( cCampo ) ) )
		cVar := cInfo
		xRet := SX3->&( cVar )
	EndIf

	aAdd( __x3Cache, { cCampo, cInfo, xRet } )
	nPos := Len( __x3Cache )

EndIf

xRet := __x3Cache[nPos][3]

RestArea( aAreaSX3 )
RestArea( aAreaSAV )

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDtAdd
Fun��o utilizada para adicionar ou subtrair dias, meses ou anos a uma data no formato System

@param 	cDate		Campo de data no formato YYYYMMDD.
@param 	cTipo		Tipo que será adicionado, "D", "M", "Y" ou "A"..
@param 	nQtd		Quantidade a ser adicionada ou subtra�da.

@author Felipe Bonvicini Conti
@since 09/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDtAdd( cDate, cTipo, nQtd )
Local cRet := ''
Local nI   := 0
Local nDia
Local nMes
Local nAno

Default cDate := DtoS(Date())
Default cTipo := 'D'
Default nQtd  := 0

If ValType(cDate) == "D"
	cDate := DToS(cDate)
EndIF
nDia := Day(SToD(cDate))
nMes := Month(STOD(cDate))
nAno := Year(STOD(cDate))

Do Case
	Case Upper(cTipo) == "D"
		nDia := Day(SToD(cDate) + nQtd)
		nMes := Month(STOD(cDate) + nQtd)
		nAno := Year(STOD(cDate) + nQtd)

	Case Upper(cTipo) == "M"
		For nI := 1 To ABS(nQtd)
			IF nQtd > 0
				nMes++
			Else
				nMes--
			EndIf

			If nMes == 13
				nMes := 1
				nAno++
			EndIf
			If nMes == 0
				nMes := 12
				nAno--
			EndIf
		Next

	Case Upper(cTipo) == "Y" .Or. Upper(cTipo) == "A"
		nAno := nAno + nQtd

EndCase

cRet := StrZero(nAno, 4) + StrZero(nMes, 2) + StrZero(nDia, 2)

While Empty(StoD(cRet))
	nDia--
	cRet := StrZero(nAno, 4) + StrZero(nMes, 2) + StrZero(nDia, 2)
EndDo

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JSToFormat
Fun��o utilizada para converter uma data no formato System para qualquer formato de data.
Ex: "YYYY-MM" ou "YYYY-MM-DD"

@author Felipe Bonvicini Conti
@since 09/04/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JSToFormat(cData, cFormat)
Local cRet       := ""
Local cLetra     := ""
Local aFormatos  := {}
Local cSeparador := ""
Local nI, nAt

Default cData   := DToS(Date())
Default cFormat := "YYYY-MM"

If ValType(cData) == "D"
	cData := DToS(cData)
EndIF
cFormat := Upper(cFormat)

IIF (At( "-", cFormat ) > 0, cSeparador := "-", )
IIF (At( "/", cFormat ) > 0, cSeparador := "/", )

For nI := 1 to Len(cFormat)
	cLetra := SubStr(cFormat,nI,1)
	If !cLetra == cSeparador
		IF (nAt := aScan(aFormatos, {|x| x[1] == cLetra})) == 0
			aAdd(aFormatos, {cLetra, 1, cSeparador})
		Else
			aFormatos[nAt][2] += 1
		EndIF
	EndIf
Next

For nI := 1 to Len(aFormatos)
	Do Case
		Case Upper(aFormatos[nI][1]) == 'D'
			cRet += StrZero(Day(SToD(cData)), aFormatos[nI][2]) + aFormatos[nI][3]
		Case Upper(aFormatos[nI][1]) == 'M'
			cRet += StrZero( Month(STOD(cData)), aFormatos[nI][2]) + aFormatos[nI][3]
		Case Upper(aFormatos[nI][1]) == 'Y'
			cRet += StrZero( Year(STOD(cData)), aFormatos[nI][2]) + aFormatos[nI][3]
	EndCase
Next

If SubStr(cRet,Len(cRet),1) == cSeparador
	cRet := SubStr(cRet,1, Len(cRet)-1)
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JbF3LookUp
Fun��o utilizada para consulta padr�o que tenha fonte feito a m�o no MVC.

@author Felipe Bonvicini Conti
@since 23/06/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JbF3LookUp(cTable, oObj, cVar)
Local oLkUp := __FWLookUp(cTable)

oLkUp:SetRetFunc( { |x,y| LKRetSimp(x, y, @cVar) } )

If oLkUp:Activate(cVar)
	oLkUp:ExecuteReturn(oObj)
	oObj:lModified := .T.
EndIf

Return oLkUp:DeActivate()

//-------------------------------------------------------------------
/*/{Protheus.doc} LKRetSimp
Fun��o utilizada para consulta padr�o que tenha fonte feito a m�o no MVC.

@author Felipe Bonvicini Conti
@since 23/06/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function LKRetSimp(oLookUp, oObj, cVar)
Local oSXB     := oLookUp:GetCargo()
Local aReturns := oSXB:GetReturnFields()
Local cKey     := oLookUp:GetKey()
Local xValue   := ''
Local nI       := 0

	aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x + '}' ) ) } )

	cVar := AllTrim( xValue )

	oObj:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} LKRetSimp
Fun��o utilizada para consulta padr�o que tenha fonte feito a m�o no MVC para retorno múltiplo.

@author Felipe Bonvicini Conti
@since 23/06/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LKRetMult( oLookUp, oObj, cVar )
Local oSXB     := oLookUp:GetCargo()
Local aReturns := oSXB:GetReturnFields()
Local cKey     := oLookUp:GetKey()
Local xValue   := ''
Local nI       := 0

	//aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x + '}' ) ) } )

	If !Empty(aReturns) .And. Len(aReturns) > 0
		xValue := Eval( & ( '{||' + aReturns[1] + '}' ) )
	EndIf

	cVar := AllTrim( cVar ) + AllTrim( xValue ) + ';'

	oObj:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JbF3LUpMul
Fun��o utilizada para consulta padr�o que tenha fonte feito a m�o no MVC para retorno multiplo

@author Felipe Bonvicini Conti
@since 23/06/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JbF3LUpMul(cTable, oObj, cVar)
Local oLkUp := __FWLookUp(cTable)

oLkUp:SetRetFunc( { |x,y| LKRetMult(x, y, @cVar) } )

If oLkUp:Activate(cVar)
	oLkUp:ExecuteReturn(oObj)
	oObj:lModified := .T.
EndIf

Return oLkUp:DeActivate()

//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3CONT
Consulta Padrao de Contatos

@author Ernani Forastieri
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURGetPag( )
Local cChave := ""
If IsInCallStack("JURA033") .Or. IsInCallStack("JURA202")
	cChave    := FwFldGet( 'NXG_CLIPG' ) + FwFldGet( 'NXG_LOJAPG' )
Else
	cChave    := FwFldGet( 'NXP_CLIPG' ) + FwFldGet( 'NXP_LOJAPG' )
EndIf


Return cChave
//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3CONT
Consulta Padrao de Contatos

@author Ernani Forastieri
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3CONT( cEntidade, cChave, cFilter )
Local lRet   := .F.
Local aArea  := GetArea()
Local cQuery := ""

Default cEntidade := "SA1"
Default cChave    := FwFldGet( 'NXP_CLIPG' ) + FwFldGet( 'NXP_LOJAPG' )
Default cFilter   := "SU5.U5_ATIVO='1'"

cQuery += "SELECT U5_CODCONT, U5_CONTAT,  SU5.R_E_C_N_O_ SU5RECNO FROM " + RetSqlName( 'SU5') + " SU5 "
cQuery += " INNER JOIN " + RetSqlName( 'AC8') + " AC8 "
cQuery += "    ON AC8_FILIAL = '" + xFilial( 'AC8' ) + "' "
cQuery += "   AND AC8_ENTIDA = '" + cEntidade + "' "
cQuery += "   AND AC8_CODENT = '" + cChave + "' "
cQuery += "   AND AC8_CODCON = U5_CODCONT "
cQuery += "   AND AC8.D_E_L_E_T_ = ' ' "
cQuery += " WHERE U5_FILIAL = '" + xFilial( 'SU5' ) + "' "
If !Empty( cFilter )
	cQuery += "   AND " + AllTrim( cFilter ) +  " "
EndIf
cQuery += "   AND SU5.D_E_L_E_T_ = ' ' "

uRetorno := ''

If JurF3Qry( cQuery, 'SU5NT0', 'SU5RECNO', @uRetorno,, { "U5_CODCONT", "U5_CONTAT" } )
	SU5->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURCONTOK
Rotina para validacao de Contatos

@author Ernani Forastieri
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURCONTOK( cEntidade, cChaveSU5, cChaveAC8, cFilter )
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaSU5 := SU5->( GetArea() )
Local aAreaAC8 := AC8->( GetArea() )
Local cCliLoj  := ""
Local cMsgEnt  := ""

Default cEntidade := "SA1"
Default cChaveSU5 := ""
Default cChaveAC8 := ""
Default cFilter   := ""

SU5->( dbSetOrder( 1 ) )
If SU5->( dbSeek( xFilial( 'SU5' ) + cChaveSU5 ) )
	If Empty( cFilter ) .OR. Eval( &( '{|| ' + cFilter + ' }' ) )
		AC8->( dbSetOrder( 1 ) )
		If AC8->( dbSeek( xFilial( 'AC8' ) + cChaveSU5 + cEntidade + cChaveAC8 ) )
			lRet := .T.
		Else
			If cEntidade == "SA1"
				cMsgEnt := STR0109  //"N�o existe relacionamento entre o cliente #1 e o contato #2."
			ElseIf cEntidade == "SA2"
				cMsgEnt := STR0110 //"N�o existe relacionamento entre o fornecedor #1 e o contato #2."
			Else
			    cMsgEnt := STR0125 //"N�o existe relacionamento entre o registro #1 e o contato #2."
			EndIf

			cCliLoj :=	Right(cChaveAC8,TamSX3('A1_COD')[1]+TamSX3('A1_LOJA')[1])
			cCliLoj := Substr(cCliLoj,1,TamSX3('A1_COD')[1])+"/"+Substr(cCliLoj,TamSX3('A1_COD')[1]+1)

		    JurMsgErro(I18N(cMsgEnt, {cCliLoj,cChaveSU5}), ProcName())
		EndIf
	Else
		JurMsgErro( STR0107, ProcName() ) // "Contato invalido."
	EndIf
Else
	JurMsgErro( STR0108, ProcName() ) // "Contato n�o existe."
EndIf

RestArea( aAreaSU5 )
RestArea( aAreaAC8 )
RestArea( aArea )

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JURNUTNCLI
Rotina para retornar nome do cliente na pela NUT

@author Ernani Forastieri
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNUTNCLI()
Local cRet := ''

If IsInCallStack('JURA096')
	cRet := JA096RELA("NUT_DCLIEN")
Else
	cRet := Posicione( 'SA1', 1, xFilial( 'SA1') + NUT->( NUT_CCLIEN+NUT_CLOJA ), 'A1_NOME' )
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHabMul
Rotina que verifica se deve habilitar o campo de multa
@author Cl�vis Eduardo Teixeira
@since 13/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURHabMul(cCampo, cCodigo)
Local oModel    := FWModelActive()
Local oView     := FWViewActive()
Local nOper     := oModel:GetOperation()
Local cTabela   := SubStr(cCampo,1,3)
Local oMdActive := nil
Local cFormaCor := ''
Local cCajuri   := ''
Local cFormula  := ''
Local lRet      := .F.

  if cTabela == 'NSZ'
    cFormaCor := FwFldGet('NSZ_CFCORR')
    oMdActive := oModel:GetModel("NSZMASTER")

  Elseif cTabela == 'NT2'
    cFormaCor := FwFldGet('NT2_CCOMON')
    oMdActive := oModel:GetModel("NT2MASTER")

    if Empty(cFormaCor)
      cCajuri   := Posicione('NT2', 2 , xFilial('NT2') + cCodigo, 'NT2_CAJURI')
      cFormaCor := Posicione('NSZ', 1 , xFilial('NSZ') + cCajuri, 'NSZ_CFCORR')
    Endif

  Elseif cTabela == 'NSY'
	  oMdActive := oModel:GetModel("NSYMASTER")

    Do Case
	    Case cCampo == 'NSY_PERMUL'
	      cFormaCor := FwFldGet('NSY_CCOMON')

	    Case cCampo == 'NSY_PERMU1'
	      cFormaCor := FwFldGet('NSY_CFCOR1')

	    Case cCampo == 'NSY_PERMUC'
	      cFormaCor := FwFldGet('NSY_CFCORC')

	    Case cCampo == 'NSY_PERMU2'
				cFormaCor := FwFldGet('NSY_CFCOR2')

	    Case cCampo == 'NT2_PERMUT'
	      cFormaCor := FwFldGet('NSY_CFCORT')
	  End Case

    if Empty(cFormaCor)
      cCajuri   := Posicione('NSY', 2 , xFilial('NSY') + cCodigo, 'NSY_CAJURI')
      cFormaCor := Posicione('NSZ', 1 , xFilial('NSZ') + cCajuri, 'NSZ_CFCORR')
    Endif

  Endif

  if !Empty(cFormaCor)
  	cFormula := Posicione('NW7', 1 , xFilial('NW7') + cFormaCor, 'NW7_FORMUL')
    lRet := '#VLRMULTA' $ cFormula

    if !lRet .And. (nOper == 3 .Or. nOper == 4) .And. !Empty(FwFldGet(cCampo))
    	oMdActive:LoadValue(cCampo,'')
    	oView:Refresh()
    Endif
  Else
    lRet := .F.
  Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LtoC
Fun��o para converter logico em caracter
Uso Geral.

@param 	lParam			Vari�vel logica

@Return cRet	 		Campo logico como caracter

@author Felipe Bonvicini Conti
@since 07/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function LtoC(lParam)
Local cRet := ""

ParamType 0 Var lParam	As Logical   Optional Default .T.

	If lParam
		cRet := ".T."
	Else
		cRet := ".F."
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaF3Tab
Cria a tela para consulta espec�fica com filtro.
Utilizada em consultas que retornem mais de 4.000 registros e que utilizem
filtro de mais de uma tabela (substitui��o de consulta com query)

@param 	oDlg		Objeto onde ser� inserido o browse
@param 	oPnlBrw 	Panel do browse
@param 	aSearch		Array dos campos da pesquisa
@param 	aCampos 	Array de campos de colunas da pesquisa
@param 	cTabela 	Nome da tabela do browse
@param 	aFiltro 	Array de filtros da pesquisa

@Return oBrowse	 	Objeto browse

@author Juliana Iwayama Velho
@since 27/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function CriaF3Tab(oDlg, oPnlBrw, aSearch, aCampos, cTabela, aFiltro )
Local oBrowse, oColumn
Local nI
Local aColunas:= {}
Local aIndex  := {}
Local aSeek   := {}

If !Empty (aSearch)
	For nI:= 1 to Len(aSearch)
		aAdd( aIndex, aSearch[nI][1] )
		aAdd( aSeek, { AvSX3(aSearch[nI][1],5), {{"",AvSX3(aSearch[nI][1],2),AvSX3(aSearch[nI][1],3),AvSX3(aSearch[nI][1],4),;
		 			   AvSX3(aSearch[nI][1],5),,}},aSearch[nI][2], .T. } )
	Next
EndIf

/* Estrutura de colunas
[1] Nome do campo
[2] T�tulo do campo
[3] M�scara
*/
If !Empty (aCampos)
	For nI:= 1 to Len(aCampos)
		aAdd( aColunas, { aCampos[nI], AvSX3(aCampos[nI],5), AvSX3(aCampos[nI],6) } )
	Next
EndIf

Define FWBrowse oBrowse DATA TABLE ALIAS cTabela FILTER SEEK ACTION { || JurAdFil(oBrowse,cTabela) } SEEK ORDER aSeek INDEXQUERY aIndex;
	NO LOCATE NO CONFIG  NO REPORT DOUBLECLICK { || lRetTab := .T., oDlg:End() } Of oPnlBrw

For nI := 1 To Len( aColunas )
	ADD COLUMN oColumn  DATA &( '{ ||' + aColunas[nI][1] + ' }' ) Title aColunas[nI][2]  PICTURE aColunas[nI][3] Size Len(aColunas[nI][1]) Of oBrowse
Next

For nI := 1 To Len( aFiltro )
	If (aFiltro[nI][1])
		If (aFiltro[nI][2]) == 'A'
			oBrowse:AddFilter(aFiltro[nI][3],aFiltro[nI][4],.T.,.T.,)
		ElseIf (aFiltro[nI][2]) == 'S'
			oBrowse:AddFilter(aFiltro[nI][3],aFiltro[nI][4],.T.,.T.,aFiltro[nI][5])
		EndIf
	EndIf
Next

oBrowse:Activate()

Return oBrowse

//-------------------------------------------------------------------
/*/{Protheus.doc} JurAdFil
Adiciona internamente a filial da tabela para realizar a pesquisa

@author Juliana Iwayama Velho
@since 26/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurAdFil(oBrowse, cTabela)
Local cSeek    := xFilial(cTabela)
Local oFWSeek  := oBrowse:GetSeek()
Local cSeekOld := oFWSeek:GetSeek()
Local nRet
cSeek := cSeek + oFWSeek:GetSeek()
oFWSeek:cSeek := RTrim(cSeek)
nRet := oBrowse:oData:Seek(oFWSeek, oBrowse)
oFWSeek:cSeek:= cSeekOld

Return nRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurF3Tab
Cria a tela para consulta espec�fica com filtro.
Utilizada em consultas que retornem mais de 4.000 registros e que utilizem
filtro de mais de uma tabela (substitui��o de consulta com query)

@param 	aSearch		Array dos campos da pesquisa
@param 	cTabela 	Nome da tabela do browse
@param 	aFiltro 	Array de filtros da pesquisa
@param 	aCampos 	Array de campos de colunas da pesquisa
@param 	cTela	 	Nome do fonte da tela
@param	cTitulo		Titulo da janela de pesquisa

@Return lRetTab	 	.T./.F. As informa��es�v�lidas ou n�o

@author Juliana Iwayama Velho
@since 27/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurF3Tab( aSearch, cTabela, aFiltro, aCampos, cTela, cTitulo, lVisual, IsMVC )
Local cIdBrowse := ''
Local cIdRodape := ''
Local nI        := 0
Local oBrowse, oDlg, oBtnOk, oBtnCan, oTela, oPnlBrw, oPnlRoda, oBtnInc, oBtnVis
Private lRetTab   := .F.

Default cTitulo  := STR0118 //"Consulta Espec�fica"
Default lVisual	 := .T.
Default IsMVC   := .T.

Define MsDialog oDlg From 178, 0 To 543, 800 Title cTitulo Pixel Of oMainWnd

oTela     := FWFormContainer():New( oDlg )
cIdBrowse := oTela:CreateHorizontalBox( 85 )
cIdRodape := oTela:CreateHorizontalBox( 15 )
oTela:Activate( oDlg, .F. )

oPnlBrw   := oTela:GeTPanel( cIdBrowse )
oPnlRoda  := oTela:GeTPanel( cIdRodape )

oBrowse:= CriaF3Tab(oDlg, oPnlBrw, aSearch, aCampos, cTabela, aFiltro )

@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 003 Button oBtnOk  Prompt STR0119 Size 25, 11 Of oPnlRoda Pixel Action ( lRetTab := .T., oDlg:End() ) //'Ok'
@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 033 Button oBtnCan Prompt STR0114 Size 25, 11 Of oPnlRoda Pixel Action ( lRetTab := .F., oDlg:End() ) //'Cancela'

//<--Ponto de Entrada para tratamento do bot�o incluir das Consultas Espec�ficas-->

If VerSenha(24) // Verifica se usu�rio tem permiss�o na restri��o de acesso
	If Existblock( 'JUF3BTNINC' )

		If (Execblock('JUF3BTNINC', .F., .F.))
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 063 Button oBtnInc Prompt STR0115 Size 25, 11 Of oPnlRoda Pixel Action ( JurAcao(cTela, 3, oBrowse, , ,IsMVC), ;//'Incluir'
		 		oBrowse:DeActivate(.T.), oBrowse := CriaF3Tab(oDlg, oPnlBrw, aSearch, aCampos, cTabela, aFiltro ) )
		EndIf
	Else

		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 063 Button oBtnInc Prompt STR0115 Size 25, 11 Of oPnlRoda Pixel Action ( JurAcao(cTela, 3, oBrowse, , ,IsMVC), ;//'Incluir'
		 		oBrowse:DeActivate(.T.), oBrowse := CriaF3Tab(oDlg, oPnlBrw, aSearch, aCampos, cTabela, aFiltro ) )
	EndIf
EndIF

If lVisual
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 093 Button oBtnVis Prompt STR0117 Size 25, 11 Of oPnlRoda Pixel Action ( JurAcao(cTela, 1, oBrowse, &(cTabela)->(Recno()), cTabela, IsMVC) ) //'Visualizar'
EndIf

Activate MsDialog oDlg Centered

Return lRetTab

//-------------------------------------------------------------------
/*/{Protheus.doc} JFldNoUpd
Fun��o utilizada para setar como no update apenas os campos padr�es do sistema. (SX3_PROPRI <> "U")

@author Felipe Bonvicini Conti
@since 13/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFldNoUpd(cCampo, oStruct, lNoUpd, nPropri)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )
Local cTabela  := oStruct:GetTable()[1]
Local lExist   := .F.

Default nPropri := MODEL_FIELD_NOUPD

	If cCampo = "*"
		dbSelectArea('SX3')
		SX3->(dbSetOrder(1))
		SX3->(dbSeek(cTabela))

		//Rodar todos os campos que sejam do sistema (SX3_PROPRI = "" ou "S")
		While !SX3->(EOF()) .AND. SX3->X3_ARQUIVO == cTabela

			lExist := oStruct:HasField(AllTrim(SX3->X3_CAMPO)) // verifica se o campo existe na estrutura

			If lExist .and. X3USO(SX3->X3_USADO) .And. (Empty(SX3->X3_PROPRI) .Or. SX3->X3_PROPRI == "S")
				oStruct:SetProperty( AllTrim(SX3->X3_CAMPO), nPropri, lNoUpd )
			EndIf

		SX3->(DBSkip())

		EndDo

	Else
		oStruct:SetProperty( cCampo, nPropri, lNoUpd )
	EndIf


	RestArea(aAreaSX3)
	RestArea(aArea)

Return lRet
/*******************************************************
Armazena os campos espec�ficos do usu�rio para n�o perder
os valores ao refazer o registro.
(obs - utilizado na rotina de faturamento - JURA201H)
*******************************************************/
Function JGetFldUsu(cTabela, cCampo, nRecno )
Local aRet     := {}
Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )

	If cCampo = "*"
		dbSelectArea(cTabela)
		&(cTabela)->(dbGoTo(nRecno))

		dbSelectArea('SX3')
		SX3->(dbSetOrder(1))
		SX3->(dbSeek(cTabela))

		//Rodar todos os campos que sejam do sistema (SX3_PROPRI = "" ou "S")
		While !SX3->(EOF()) .AND. SX3->X3_ARQUIVO == cTabela

			If X3USO(SX3->X3_USADO) .And. !Empty(SX3->X3_PROPRI) .AND. SX3->X3_PROPRI <> "S" .AND. SX3->X3_CONTEXT == "R"
				aAdd( aRet, { AllTrim(SX3->X3_CAMPO), (cTabela)->&(SX3->X3_CAMPO) })
			EndIf

	    SX3->(DBSkip())

		End

	else
		aAdd( aRet, { AllTrim(cCampo), (cTabela)->&(cCampo) })
	EndIf


	RestArea(aAreaSX3)
	RestArea(aArea)

Return aRet
/*******************************************************
Restaura os valores dos campos espec�ficos do usu�rio
para n�o perder os valores ao refazer o registro.
(obs - utilizado na rotina de faturamento - JURA201H)
*******************************************************/
Function JSetFldUsu(cTabela, aCampos, nRecno )
Local lRet := .T.
Local nI	:= 0

	dbSelectArea(cTabela)
	&(cTabela)->(dbGoTo(nRecno))


	RecLock(cTabela,.F.)
	For ni:= 1 to len(aCampos)
		(cTabela)->&(aCampos[nI][1]) := aCampos[nI][2]
	Next nI

	&(cTabela)->(MsUnlock())
	&(cTabela)->(DbCommit())

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurOperacao
Fun��o utilizada para efetuar inclus�o, altera��o e exclus�o de registros utilizando reclock.

@param 	nOpc			Opera��o (3=Inclus�o, 4=Altera��o, 5=Exclus�o)
@param 	cTabela		Nome da tabela aonde ser� feito a altera��o de valor do campo
@param 	nIndex 		Index para o dbSeek
@param 	cChave 		Chave para encontrar o registro a ser alterado
@param 	cCampo 		Campo que sofrer� a altera��o
@param 	xValor	 	Novo valor do campo

@Return lRetTab	 	.T./.F. As informa��es s�o v�lidas ou n�o

@author Felipe Bonvicini Conti
@since 06/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurOperacao(nOpc, cTabela, nIndex, cChave, xCampo, xValor)
Local lRet				:= .T.
Local aArea				:= GetArea()
Local aAreaTable	:= (cTabela)->(GetArea())
Local cFiltro			:= ""
Local lInclusao		:= .F.
Local bFiltro			:= {}
Local aCampos			:= {}
Local aValores		:= {}
Local nI

Default nOpc		:= 4
Default nIndex	:= 1
Default cChave	:= ""

	If !Empty(cTabela) .And. (nOpc == 3 .Or. !Empty(cChave)) .And. ( nOpc == 5 .Or. (!Empty(xCampo)))

		lInclusao := nOpc == 3

		Do Case
			Case ValType(xCampo) == "A"
				aCampos := aClone(xCampo)
			OtherWise
				aAdd(aCampos, xCampo)
		End Case

		Do Case
			Case ValType(xValor) == "A"
				aValores := aClone(xValor)
			OtherWise
				aAdd(aValores, xValor)
		End Case

		nQtdCampos  := Len(aCampos)
		nQtdValores := Len(aValores)

		If nQtdCampos == nQtdValores

			dbSelectArea(cTabela)

			If !lInclusao
				cFiltro := (cTabela)->(dbFilter())
				bFiltro := IIf(!Empty(cFiltro), &('{|| '+AllTrim(cFiltro)+'}'), '')
				(cTabela)->(dbClearFilter())
				(cTabela)->(dbSetOrder(nIndex))
				(cTabela)->(dbSkip())
				(cTabela)->(dbGoTop())
				lRet := (cTabela)->(dbSeek(cChave))
	    EndIf

			If lRet
				RecLock(cTabela, lInclusao)
				Do Case
					Case nOpc == 3 .Or. nOpc == 4 // Inclus�o ou Altera��o
						For nI := 1 to nQtdCampos
							//&(cTabela+"->"+aCampos[nI]) := aValores[nI]
							(cTabela)->( FieldPut( FieldPos(aCampos[nI]), aValores[nI]))
						Next
					Case nOpc == 5 // Exclus�o
						(cTabela)->(DbDelete())
				End Case
				(cTabela)->(MsUnlock())

				While __lSX8
					ConfirmSX8()
				EndDo

			EndIf

			If !lInclusao
				If !Empty(cFiltro)
					(cTabela)->(dbSetFilter(bFiltro, cFiltro))
				EndIf
			EndIf

		EndIf

	EndIf

	RestArea(aAreaTable)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JBrwMarkAll
Chamada da rotina que avalia a acao de marcar todos

@author Felipe Bonvicini Conti
@since 24/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JBrwMarkAll(oBrowse)

	MsgRun( STR0120, STR0121, {|| JBrwMrkAll(oBrowse) } ) //"Aguarde... Marcando Registros"###"Marcar Todos"

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JBrwMrkAll
Funcao para marcar efetivamente os registros ao utilizar o recurso
de marcar todos (duplo clique na header da marcacao)

@author Felipe Bonvicini Conti
@since 24/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JBrwMrkAll(oBrowse)
Local nCurrRec := oBrowse:At()
Local nLoopRec := 0

	oBrowse:GoTop(.T.)
	While .T.
		nLoopRec := oBrowse:At()
		If SimpleLock()
			oBrowse:MarkRec()
			MsRUnlock(nLoopRec)
		EndIf
		oBrowse:GoDown()
		If nLoopRec == oBrowse:At()
			Exit
		EndIf

	EndDo

	oBrowse:GoTo( nCurrRec, .T. )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetDados
Fun��o semelhante a POSICIONE, porem n�o desposiciona a tabela e busca
sempre valores atualisados da tabela buscada

@param 	cTabela		Nome da tabela aonde ser� feito a altera��o de valor do campo
@param 	nIndex 		Index para o dbSeek
@param 	cChave 		Chave para encontrar o registro a ser alterado
@param 	xCampo 		Campo(s) a serem localizados para buscar os seus valores

@Return xRet		 	Valor dos xampos

@author Felipe Bonvicini Conti
@since 04/05/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetDados(cTabela, nIndex, cChave, xCampo, lQuery)
Local xRet
Local aCampos := {}

Default nIndex	:= 1
Default cChave	:= ""
Default xCampo  := ""
Default lQuery  := .F.

	If !Empty(cTabela) .And. !Empty(cChave) .And. !Empty(xCampo)
		Do Case
			Case ValType(xCampo) == "A"
				aCampos := aClone(xCampo)
			OtherWise
				aAdd(aCampos, xCampo)
		End Case

		If lQuery
			xRet := JurGetDdQy(cTabela, nIndex, cChave, aCampos)
		Else
			xRet := JurGetDdTB(cTabela, nIndex, cChave, aCampos)
		EndIf

	EndIf

	If xRet == NIL .And. ValType(xCampo) <> "A" .and. xCampo <> ""
		xRet := CriaVar(xCampo, .F.)
	EndIf

Return xRet

Function JurGetDdQy(cTabela, nIndex, cChave, aCampos)
Local xRet
Local cQuery   := ""
Local aSQL     := {}
Local cCposChv := JurGetChave(cTabela, nIndex)
Local nQtdCpos := LEN(aCampos)
Local nI

	cQuery += " SELECT "+AtoC(aCampos, ", ")
	cQuery += "   FROM " + RetSqlName( cTabela )
	cQuery += "  WHERE "+cTabela+"_FILIAL = '" + xFilial( cTabela ) + "' "
	cQuery += "    AND " + cCposChv + " = '" + cChave + "'"
	cQuery += "    AND D_E_L_E_T_ = ' ' "

	aSQL := JurSQL(cQuery, aCampos)

	If !Empty(aSQL)

		If nQtdCpos == 1
			xRet := aSQL[1][1]
		Else
			For nI := 1 to nQtdCpos
			  aAdd(xRet, aSQL[1][nI])
			Next
		EndIf

	EndIf

Return xRet

Function JurGetDdTB(cTabela, nIndex, cChave, aCampos)
//Local cOldAlias   := Alias()
Local aArea       := GetArea()
Local aAreaTable	:= (cTabela)->(GetArea())
Local xRet
Local cFiltro			:= ""
Local bFiltro			:= {}
Local lSeek       := .T.
Local nI

DEFAULT nIndex	:= 1
DEFAULT cChave	:= ""

	nQtdCampos := Len(aCampos)
	If nQtdCampos > 0
		cFiltro := (cTabela)->(dbFilter())
		If !Empty(cFiltro)
			bFiltro := IIf(!Empty(cFiltro), &('{|| '+AllTrim(cFiltro)+'}'), '')
			(cTabela)->(dbClearFilter())
		EndIf
		(cTabela)->(dbSetOrder(nIndex))
		lSeek := (cTabela)->(dbSeek(cChave))
		If lSeek
			If nQtdCampos > 1
				xRet := {}
				For nI := 1 to nQtdCampos
					aAdd(xRet, (cTabela)->(FieldGet(FieldPos(aCampos[nI]))))
				Next
			Else
				xRet := (cTabela)->(FieldGet(FieldPos(aCampos[1])))
			EndIf
		EndIf
		If !Empty(cFiltro)
			(cTabela)->(dbSetFilter(bFiltro, cFiltro))
		EndIf
	EndIf
	RestArea(aAreaTable)
	RestArea(aArea)
	//dbSelectArea(cOldAlias)

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetChave
Fun��o utilizada para retornar a chave da tabela e ordem indicada.

@author Felipe Bonvicini Conti
@since 13/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurGetChave(cTabela, xOrder)
Local cRet     := ""
Local aArea    := GetArea()
Local aAreaSIX := SIX->(GetArea())
Local cOrder   := ""

Default cTabela := ""
Default xOrder  := 1

	Do Case
		Case ValType(xOrder) == "N"
			cOrder := AllTrim(Str(xOrder))
		Case ValType(xOrder) == "C"
			cOrder := AllTrim(xOrder)
	End Case

	SIX->( dbSetOrder(1) )
	If SIX->( dbSeek( cTabela + cOrder ) )
		cRet := AllTrim(SIX->CHAVE)
	EndIf

	RestArea(aAreaSIX)
	RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JATabFilt()
Cria a tabela temporaria para selecionar os itens filtrados no markbrowse.
- Utilizada na JURA202 e JURA203
- Passou a ser utilizada tamb魠na JURA070, function JA070NOCONT.

aCustom -> Contem os campos customizados a serem criados na tabela temporᲩa al魠dos campos jᠥxistentes do Alias.

@author David Fernandes

@since 22/05/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JATabFilt(cAliasTB, cQry, aCustom, aIndEsp)
Local cQryRes   := GetNextAlias()
Local aArea     := GetArea()
Local aAreaLAN  := &(cAliasTB)->( GetArea() )
Local aStruDest := {}
Local TLAN      := ''
Local aFields   := {}
Local aFldsFilt := {}
Local nI        := 0
Local aStruVirt := {}
Local xValor
Local nPos      := 0
Local aOrder    := {}
Local aOpcoes   := {}
Local aTemp     := {}
Local lJURA202  := IsInCallStack("JURA202")

Default aCustom := {}
Default aIndEsp := {}

aTemp	:= JACriaTMP(cAliasTB, !lJURA202, aCustom, aIndEsp)

TLAN       := aTemp[1]
aFields    := aTemp[2]
aOrder     := aTemp[3]
aFldsFilt  := aTemp[4]
aStruDest  := aTemp[5]
aStruVirt  := aTemp[6]

IF !Empty(cQry)
	(TLAN)->(DbSetOrder(1))

	cQry := ChangeQuery(cQry, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), cQryRes, .T., .F. )

	While !(cQryRes)->( EOF() )

		&(cAliasTB)->( dbGoTo( ( cQryRes )->RECNOLAN ) )

		RecLock( TLAN, .T. )

		For nI := 1 To len( aStruDest )
			nPos := aScan( aStruVirt, { |aX| aX[2] == aStruDest[ni][1] } )

			If nPos > 0
				If !Empty(aStruVirt[npos][8])  //Lista de op��es
					aOpcoes := StrToArray(aStruVirt[npos][8],";")
					If !Empty (&(cAliasTB)->( FieldGet( FieldPos( aStruDest[ni][1] ) ) ) )
						If lJURA202
							xValor := AllTrim(&(cAliasTB)->( FieldGet( FieldPos( aStruDest[ni][1] ) ) ))
						Else
							nSize	:= len(&(cAliasTB)->( FieldGet( FieldPos( aStruDest[ni][1] ) ) ))
							nitem	:= aScan( aOpcoes, { |aX| SUBSTRING(aX,1,nSize) == &(cAliasTB)->( FieldGet( FieldPos( aStruDest[ni][1] ) ) )  } )
							xValor	:= aOpcoes[ nitem ]
							xValor	:= alltrim(SubStr( xValor, at( "=" , xvalor  )+1, len(xValor) ))
						Endif
					Else
						xValor	:= CriaVar( aStruDest[ni][1] )
					EndIF
				Else
					cTipo	:= JURX3INFO( aStruDest[ni][1], "X3_TIPO" )
					If cTipo <> "M"
						cIniBrw	:= JURX3INFO( aStruDest[ni][1], "X3_INIBRW" )
						If !Empty(cIniBrw)
							xValor := &( cIniBrw )
						Else
							xValor := CriaVar( aStruDest[ni][1] )
						Endif
					EndIf
				EndIf

			Else
				If Alltrim(aStruDest[ni][1]) == cAliasTB+"_OK" .And. !lJURA202 // grava vazio p/ n�o alterar o comportamento do "marcar todos" do Header
					xValor := Space(TamSX3(cAliasTB+"_OK")[1])
				ElseIf aScan( aCustom, { | aX | aX[1] == aStruDest[ni][1] } ) <> 0
					xValor := &(cQryRes)->( FieldGet( FieldPos( aStruDest[ni][1] ) ) )
				Else
					xValor := &(cAliasTB)->( FieldGet( FieldPos( aStruDest[ni][1] ) ) )
				EndIf
			EndIf

			(TLAN)->( FieldPut( FieldPos( aStruDest[ni][1] ),  xValor  )  )

		Next nI

		(TLAN)->(MsUnLock())


		( cQryRes )->( dbSkip() )

	End
	(cQryRes)->( dbcloseArea() )

EndIF

RestArea( aAreaLAN )
RestArea( aArea )

Return {TLAN , aFields, aOrder, aFldsFilt}


//-------------------------------------------------------------------
/*/{Protheus.doc} JACriaTMP()
Cria uma tabela tempor�ria com a estrutura do alias
- Utilizada na JURA202 e JURA203
- Passou a ser utilizada tamb魠na JURA070, function JA070NOCONT.

aCustom -> Contem os campos customizados a serem criados na tabela temporᲩa al魠dos campos jᠥxistentes do Alias.

@author David Fernandes

@since 22/05/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JACriaTMP(cAliasTB, lCmbDetail, aCustom, aIndEsp)
Local aArea     := GetArea()
Local aAreaSX3  := SX3->(GetArea())
Local aAreaSIX  := SIX->(GetArea())
Local aAreaLAN  := &(cAliasTB)->( GetArea() )
Local TTMP      := ""
Local cNomInd   := ""
Local nTamanho  := 0
Local aOpcoes   := {}
Local aStruDest := {}
Local aStruVirt := {}
Local aFields   := {}
Local aFldsFilt := {}
Local aOrder    := {}
Local nI        := 0
Local nY        := 0
Local cIndice   := ""
Local cIndExpr  := ""
Default lCmbDetail := .T.
Default aCustom    := {}
Default aIndEsp    := {}

	&(cAliasTB)->( dbSetOrder( 1 ) )

	nI := 1
	SIX->( dbSetOrder( 1 ) )
	cNomInd := ""
	While !Empty( cIndExpr := &(cAliasTB)->(IndexKey(nI)) )
		cNomInd += cIndExpr + "|"
		nI++
	EndDo

	For nI := 1 To Len(aIndEsp)
		cNomInd += Alltrim(aIndEsp[nI][1]) + "|"
	Next

	// Cria a estrutura da tabela tempor�ria com a mesma estrutura da tabela do lan�amento
	SX3->( dbSetOrder(1) )
	If SX3->( dbSeek( cAliasTB ) )
		While SX3->( SX3->X3_ARQUIVO == cAliasTB )

			nTamanho := 1
			If !Empty(SX3->X3_CBOX) .And. lCmbDetail
				aOpcoes := StrToArray( alltrim(SX3->X3_CBOX) ,";")
				For nI := 1 To Len( aOpcoes )
					If Len( alltrim(aOpcoes[nI]) ) > nTamanho
						nTamanho := Len( alltrim(aOpcoes[nI]) )
					EndIf
				Next nI
			Else
				nTamanho := SX3->X3_TAMANHO
			EndIf

			aAdd( aStruDest, { SX3->X3_CAMPO , SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL } )

			If SX3->X3_CONTEXT == 'V' .OR. !Empty(SX3->X3_CBOX)
				aAdd( aStruVirt, { SX3->X3_TITULO , SX3->X3_CAMPO , SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL , SX3->X3_PICTURE, SX3->X3_INIBRW, SX3->X3_CBOX }   )
			EndIf

			If !(SX3->X3_CAMPO $ cAliasTB+'_FILIAL /' +cAliasTB+'_OK    ') .AND. cNivel >= SX3->X3_NIVEL .AND.;
				(SX3->X3_BROWSE == 'S' .OR. SX3->X3_CAMPO $ cNomInd ) .AND. X3USO( SX3->X3_USADO)
				aAdd( aFields	, { SX3->X3_TITULO, SX3->X3_CAMPO , SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL , SX3->X3_PICTURE }  )
				aAdd( aFldsFilt , { SX3->X3_CAMPO , SX3->X3_TITULO, SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL , SX3->X3_PICTURE }  )
			EndIf

			//[n][01] Descri��o do campo
			//[n][02] Nome do campo
			//[n][03] Tipo
			//[n][04] Tamanho
			//[n][05] Decimal
			//[n][06] Picture

			SX3->( DbSkip( ) )
		EndDo

	EndIf

	If !Empty(aCustom)
		For nI := 1 To Len(aCustom)
			If aScan( aStruDest, { | aX | aX[1] == aCustom[nI][1] } ) == 0
				aAdd( aStruDest,  { aCustom[nI][1], aCustom[nI][2], aCustom[nI][3], aCustom[nI][4] } )
				aAdd(aFields, {aCustom[nI][1],aCustom[nI][1],aCustom[nI][2],aCustom[nI][3],aCustom[nI][4],aCustom[nI][5]})
				aAdd(aFldsFilt, {aCustom[nI][1],aCustom[nI][1],aCustom[nI][2],aCustom[nI][3],aCustom[nI][4],aCustom[nI][5]})
			EndIf
		Next nI

	EndIf

	//
	// Cria a fisicamente a tabela de trabalho
	//
	TTMP := JurCriaTB(cAliasTB, aStruDest )
	dbUseArea( .T.,, TTMP, TTMP, .T., .F. )
	DbSelectArea(TTMP)
	nI := 1
	SIX->( dbSetOrder( 1 ) )
	cNomInd  := ""
	cIndExpr := ""

	While !Empty( cIndExpr := &(cAliasTB)->(IndexKey(nI)) ) .And. nI <= 9 //O Fw s� est� permitindo a cria��o de 9 �ndices tempor�rios

		MsOpenIdx(TTMP+AllTrim(Str(nI)), cIndExpr ,.T., , ,TTMP)
		(TTMP)->(DbSetOrder(nI))

		cIndice := cAliasTB + alltrim( str(nI) )

		If SIX->( dbSeek(  cIndice ) )
			cNomInd := allTrim(SIX->DESCRICAO)
		Else
			cNomInd := &(cAliasTB)->( IndexKey( nI ) )
		EndIF
		Aadd(aOrder, {cNomInd,{{"","C",JurIndxTam(cIndExpr),0,cIndExpr,}},nI,.T.})

		nI++

	EndDo
	nY := nI
	For nI := 1 To Len(aIndEsp)
		Aadd( aOrder, {Alltrim(aIndEsp[nI][2]),{{"","C",JurIndxTam(Alltrim(aIndEsp[nI][1])),0,Alltrim(aIndEsp[nI][1]),}},nY,.T.} )
		MsOpenIdx(TTMP+AllTrim(Str(Len(aOrder))), Alltrim(aIndEsp[nI][1]) ,.T., , ,TTMP)
		nY++
	Next

	(TTMP)->(DbSetOrder(1))

	RestArea( aAreaSX3 )
	RestArea( aAreaSIX )
	RestArea( aAreaLAN )
	RestArea( aArea )

Return { TTMP , aFields, aOrder, aFldsFilt, aStruDest, aStruVirt }

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIndxTam(cIndExpr)
Fun��o utilizada para calcular a soma do tamanho(Len) dos campos de um �ndice.

@Param cIndExpr     Express�o do �ndice

@author Ricardo Ferreira Neves
@since 31/03/16
/*/
//-------------------------------------------------------------------
Function JurIndxTam(cIndExpr)
Local aIndex := STRTOKARR(cIndExpr , '+' )
Local nRet   := 0
Local nI     := 0

For nI :=1 to Len(aIndex)
	If AT('(',aIndex[nI]) > 0
		aIndex[nI] := SUBSTR(aIndex[nI], AT('(',aIndex[nI]) + 1)
		aIndex[nI] := SUBSTR(aIndex[nI], 1, AT(')',aIndex[nI]) - 1)
	EndIf
	nRet := nRet + TamSX3(aIndex[nI])[1]
Next nI

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCriaTB(cTbName, aTbStruct, cRDD )
Fun��o utilizada para substituir a rotina CriaTrab() fixando o nome alias por usuario
para preservar o filtro do browser.

@Param cTbName     Nome da tabela da area temporaria. Ex.: NX0, NVV, NT1
@Param aTbStruct   Estrutura da tabela
@Param cRDD         Driver da tabela temporaria Ex.: "CTREECDX", "DBFCDX"

@author Luciano Pereira dos Santos
@since 26/01/16
/*/
//-------------------------------------------------------------------
Function JurCriaTB(cTbName, aTbStruct, cRDD )
Local cTbAlias := cTbName + __CUSERID

Default cRDD := Iif(( "CTREE" $ RealRDD()), "CTREECDX", "DBFCDX")

If JurDelTB(cTbAlias)
	DBCreate( cTbAlias , aTbStruct, cRDD )
Else
	ApMsgStop( I18N(STR0145, {cTbAlias} ) ) //"Erro ao criar a tabela tempor�ria '#1'."
EndIf

Return cTbAlias



//-------------------------------------------------------------------
/*/{Protheus.doc} JurDelTB()
Fun��o utilizada apagar fisicamente os aquivos tempor�ios da rotina JurCriaTB().

@Param  cTbAlias Nome do alias das tabela temporaria

@Return  lRet

@author Luciano Pereira dos Santos
@since 26/01/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDelTB(cTbAlias)
Local lRet := .T.
Local nI   := 0

If Select(cTbAlias) > 0
	(cTbAlias)->(DBClearIndex())
	(cTbAlias)->(DbCloseArea() )
EndIf

If File(cTbAlias + '.fpt') //Arquivo de memos
	lRet := lRet .And. (FErase( cTbAlias + '.fpt' ) == 0)
EndIf

If File(cTbAlias + GetDBExtension()) //arquivo de dados
	lRet := lRet .And. (FErase(cTbAlias + GetDBExtension()) == 0)
EndIf

If File(cTbAlias + IndexExt()) //arquivo de �ndices
	lRet := lRet .And. (FErase(cTbAlias + IndexExt()) == 0)
Else //O arquivo de indice demora para liberar
	While nI <= 10
		If File(cTbAlias + IndexExt())
			If (lRet := lRet .And. (FErase(cTbAlias + IndexExt()) == 0))
				nI := 10
			EndIf
		EndIf
		nI := nI + 1
		Sleep(100)
	EndDo
EndIf

Return lRet

/*-------------------------------------------------------------------
{Protheus.doc} JurGetNum()
Fun��o utilizada para substituir o GetSxEnum() validando se o registro retornado � valido.

@author Felipe Bonvicini Conti
@since 10/08/2012
-------------------------------------------------------------------*/
Function JurGetNum(cTabela, cCampo, cAliasSX8, nOrdem)
Local cRet := ""
Local nQtd := 0

Default cTabela := ""
Default cCampo  := ""

	If !Empty(cTabela) .And. !Empty(cCampo)
		cRet := GetSxEnum(cTabela, cCampo, cAliasSX8, nOrdem)
		If !Empty(cRet)
			While !JValidNum(cTabela, cCampo, cRet)
				ConOut("JurGetNum: 'GetSxEnum' retornou uma chave repetida "+AllTrim(Str(nQtd))+" vez(es)!(cTabela: "+cTabela +", cCampo: "+cCampo+", Valor: "+cRet+")")
				cRet := GetSxEnum(cTabela, cCampo, cAliasSX8, nOrdem)
				nQtd++
				If nQtd > 1000 .Or. Empty(cRet)
					cRet := ""
					Exit
				EndIf
			End
		EndIF
	EndIF

Return cRet

/*-------------------------------------------------------------------
{Protheus.doc} JValidNum()
Fun��o utilizada para verificar se o registro novo existe

@author Felipe Bonvicini Conti
@since 10/08/2012
-------------------------------------------------------------------*/
Static Function JValidNum(cTabela, cCampo, cValor)
Local cQry := ""

	cQry += " SELECT Count('1') QTD"
	cQry += "   FROM " + RetSqlName(cTabela)
	cQry += "  WHERE " + cTabela+ "_FILIAL = '" + xFilial(cTabela) + "' "
	cQry += "    AND " + cCampo + " = '" + cValor + "'"
	cQry += "    AND D_E_L_E_T_ = ' ' "

Return JurSQL(cQry, "QTD", .F.)[1][1] == 0

/*-------------------------------------------------------------------
{Protheus.doc} JGetSx3()
Fun��o utilizada para retornar campos espec�ficos da SX3 perante filtro.

@author Felipe Bonvicini Conti
@since 13/03/2013
-------------------------------------------------------------------*/
Function JGetSx3(cFiltro, aCols, nOrder)
Local aRet     := {}
Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )
Local cFilOld  := ""
Local aStru    := {}
Local aAux     := {}
Local nI, nQtd

Default cFiltro := ""
Default aCols   := {"*"}
Default nOrder  := 1

	If !Empty(cFiltro) .And. !Empty(aCols)
		cFilOld := SX3->(dbFilter())

		SX3->(dbClearFilter())
		SX3->(dbSetFilter(&('{|| '+AllTrim(cFiltro)+'}'), cFiltro))
		SX3->(dbSetOrder(nOrder))
		SX3->(dbGoTop())
		nQtd := Len(aCols)
		If (nQtd == 1) .And. aCols[1] == "*"
			aCols := {}
			aStru := SX3->(DBSTRUCT())
			For nI := 1 to Len(aStru)
				aAdd(aCols, aStru[nI][1])
			Next
		EndIf

		While !SX3->(Eof())
			For nI := 1 to nQtd
				aAdd( aAux, SX3->(FieldGet(FieldPos(aCols[nI]))) )
			Next
			aAdd(aRet, aAux)
			aAux := {}
			SX3->(dbSkip())
		End
		SX3->(dbClearFilter())
		If !Empty(cFilOld)
			SX3->(dbSetFilter(&('{|| '+AllTrim(cFilOld)+'}'), cFilOld))
		EndIf
	EndIf

	RestArea(aAreaSX3)
	RestArea(aArea)

Return aRet

/*-------------------------------------------------------------------
{Protheus.doc} JurThreadIsLive(oClass, lConout)
Fun��o utilizada para verificar se uma determinada thread esta ativa

@author Felipe Bonvicini Conti
@since 30/09/2013
-------------------------------------------------------------------*/
Function JurThreadIsLive(nThreadID, aInfo)
Default nThreadID := 0
Default aInfo     := GetUserInfoArray()
Return aScan( aInfo, { |aX| aX[3] == nThreadID } ) > 0

/*-------------------------------------------------------------------
{Protheus.doc} JurGetMethods(oClass, lConout)
Fun��o utilizada retornar todos os methodos da classe informada

@author Felipe Bonvicini Conti
@since 30/09/2013
-------------------------------------------------------------------*/
function JurGetMethods(oClass, lConout)
Local aMethods    := {}
Local cClassName  := ""

Default oClass  := Nil
Default lConout := .F.

	//aProperties := ClassDataArr(oConn)
	//aMethods    := ClassMethArr(oConn)
	//aClass      := __ClsArr()
	//aFuns       := __FunArr()
	//GetUserInfoArray()

	If oClass <> Nil
		aMethods   := ClassMethArr(oClass)
		cClassName := GetClassName(oClass)

		If lConout
			aEval(aMethods, {|aMethod| JurConOut("Method of #1: #2", {cClassName, aMethod[1]}) })
		EndIf
	EndIf

Return aMethods

/*-------------------------------------------------------------------
{Protheus.doc} JurConOut()
Fun��o utilizada para efetuar conout utilizando I18N

@author Felipe Bonvicini Conti
@since 30/09/2013
-------------------------------------------------------------------*/
Function JurConOut(cText, aValues)
Return Conout(I18N(cText, aValues))

Function JurSyncJob(cTable, nRecno, nOpera)
Local nTempo := Seconds()
Local oThreads
	//StartJob( "JurSyncJob", GetEnvServer(), .F., cTable, nRecno, nOpera)

	oThreads := JurManagerJob():New()
	oThreads:SetEmp(cEmpAnt)
	oThreads:SetFil(cFilAnt)
	oThreads:SetFunction("JurSync")
	oThreads:SetLog(.T.)
	oThreads:Activate()
	oThreads:Go({cTable, nRecno, nOpera})
	oThreads:Destroy()

	JurConOut("Time to call job: #1", {seconds()-nTempo})
Return Nil

//-------------------------------------------------------------------
/*/
{Protheus.doc} JurSync()
fun��o utilizada para a Sincroniza��o com LegalDesk

@author Felipe Bonvicini Conti
@since 30/09/2013
/*/
//-------------------------------------------------------------------
Function JurSync(cTable, nRecno, nOpera)
Local lRet      := .F.
Local aArea     := GetArea()
Local cFiltro   := ""
Local bFiltro   := {|| }
Local cX2_UNIQ  := ""

Default cTable := ""
Default nRecno := 0
Default nOpera := 1

	If !Empty(cTable) .And. nRecno > 0

		ChkFile(cTable)
		cFiltro := (cTable)->(dbFilter())
		If !Empty(cFiltro)
			bFiltro := IIf(!Empty(cFiltro), &('{|| '+AllTrim(cFiltro)+'}'), '')
			(cTable)->(dbClearFilter())
		EndIf

		(cTable)->(dbGoto(nRecno))
		If (lRet := !EOF())

			RecLock(cTable, .F.)
			If nOpera == OP_INCLUIR
				(cTable)->(FieldPut(FieldPos(cTable+"_DTINC"), JurTimeStamp(1) ))
			EndIf
			(cTable)->(FieldPut(FieldPos(cTable+"_REV"), (cTable)->(FieldGet(FieldPos(cTable+"_REV")))+1))
			(cTable)->(FieldPut(FieldPos(cTable+"_DTALT"), JurTimeStamp(1)))
			MsUnLock()

			cX2_UNIQ := InfoSX2(cTable, 'X2_UNICO')

			RecLock("NS1", .T.)
			NS1->NS1_TABELA := RetSqlName(cTable)
			NS1->NS1_ID_REG := (cTable)->&cX2_UNIQ
			NS1->NS1_REVISA := (cTable)->(FieldGet(FieldPos(cTable+"_REV")))
			NS1->NS1_DTINC  := (cTable)->(FieldGet(FieldPos(cTable+"_DTINC")))
			NS1->NS1_DTALT  := (cTable)->(FieldGet(FieldPos(cTable+"_DTALT")))
			NS1->NS1_DTSINC := JurTimeStamp(1)
			NS1->NS1_OPERA  := GetOpera(nOpera)
			MsUnLock()

		Else
			JurConOut("JurSync(#1): Cannot find recno #2", {cTable, nRecno})
		EndIf

		If !Empty(cFiltro)
			(cTable)->(dbSetFilter(bFiltro, cFiltro))
		EndIf

	Else
		JurConOut("JurSync(#1): Table does not exist! (Recno: #2)", {cTable, nRecno})
	EndIf

	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetOpera()
fun��o utilizada para retornar em caracteres o tipo de opera��o

@author Felipe Bonvicini Conti
@since 30/09/2013
/*/
//-------------------------------------------------------------------
Static Function GetOpera(nOpera)
Local cRet := ""
Default := ""

Do Case
	Case nOpera == OP_INCLUIR
		cRet := "I"
	Case nOpera == OP_ALTERAR
		cRet := "U"
	Case nOpera == OP_EXCLUIR
		cRet := "D"
	End Case

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3SX9
Fun��o gen鲩ca para montagem de tela de consulta padrao para campos do sistema
Uso Geral.

@param 	cFiltro		- Filtro para a consulta
@param	lShowCmp	- Mostra campo de contra dominio na consulta
@sample JURF3SX9( "X9_DOM =='NSZ'", .T. )
@author Andr頓pirigoni Pinto
@since 25/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3SX9( cFiltro, lShowCmp )
Local aArea    := GetArea()
Local lRet     := .F.
Local oDlg, oBrowse, oMainPanel, oPanelBtn, oBtnOK, oBtnCan
Local oColumn1, oColumn2

ParamType 0 Var cFiltro    As Character Optional Default ''
ParamType 1 Var lShowCmp   As Logical   Optional Default .F.

If Select( 'JURSX9' ) == 0
	dbUseArea( .T.,, 'SX9' + cEmpAnt + '0', 'JURSX9', .T., .F. )
	dbSetIndex( 'SX9' + cEmpAnt + '0' + IndexExt() )
EndIf

Define MsDialog oDlg From 178, 0 To 543, 800 Title STR0089 Pixel Of oMainWnd // "Consulta Padr�o - Campos do Sistema"

@00, 00 MsPanel oMainPanel Size 250, 80
oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT

@00, 00 MsPanel oPanelBtn Size 250, 15
oPanelBtn:Align := CONTROL_ALIGN_BOTTOM

Define FWBrowse oBrowse DATA TABLE ALIAS 'JURSX9'  NO LOCATE  NO CONFIG  NO REPORT ;
DOUBLECLICK { || lRet := .T.,  oDlg:End() } Of oMainPanel
ADD COLUMN oColumn1  DATA { || JURSX9->X9_CDOM   }  Title STR0092  Size Len( JURSX9->X9_CDOM   ) Of oBrowse // "Tabela"
ADD COLUMN oColumn2  DATA { || InfoSX2(JURSX9->X9_CDOM, 'X2_NOME') }  Title STR0091  Size 30 Of oBrowse // "Descri��o"

If lShowCmp
	ADD COLUMN oColumn1  DATA { || JURSX9->X9_EXPCDOM   }  				Title STR0048  				Size 20 Of oBrowse 	// "Campo "
	ADD COLUMN oColumn3  DATA { || JA160X3Des( JURSX9->X9_EXPCDOM ) }	Title STR0091 +" "+ STR0048	Size 30 Of oBrowse	// "Descri��o"  //"Campo "
EndIf

If !Empty( cFiltro )
	oBrowse:SetFilterDefault( cFiltro )
EndIf
oBrowse:Activate()

Define SButton oBtnOK  From 02, 02 Type 1 Enable Of oPanelBtn ONSTOP STR0087 ; // "Ok <Ctrl-O>"
Action ( lRet := .T., oDlg:End() )

Define SButton oBtnCan From 02, 32 Type 2 Enable Of oPanelBtn ONSTOP STR0088; // "Cancelar <Ctrl-X>"
Action ( lRet := .F., oDlg:End() )

Activate MsDialog oDlg Centered

JURSX9->( dbClearFilter() )

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurTime
Retorna a Hora atual com milisegundos

@param lData Par�metro que controla se a data tamb魠deve ser retornada ou apenas a hora
@param lFormato Par�metro que controla se o resultado vai ser formatado ou n�o

@return cRet Hora no formato HH:MM:SS:mmm

@sample JurTime(.T.,.T.) -> "14/03/2014 10:02:13:429" , JurTime() -> "10:02:34:212", JurTime(.T.,.F.) -> "20140314100248899"

@author Ernani Forastieri
@since  17/01/2014
@version P12
/*/
//-------------------------------------------------------------------
Function JurTime(lData, lFormato)
Local nSeconds := Seconds()
Local nSecs    := Int( nSeconds )
Local nHSec    := Int( nSecs / 3600  )
Local nMSec    := Int( ( nSecs - ( nHSec * 3600 ) ) / 60 )
Local nSSec    := nSecs - ( nHSec * 3600 ) - ( nMSec * 60 )
Local nMLSec   := ( nSeconds - nSecs ) * 1000
Local cData    := ''
Local cSepara  := ' '
Local cRet     := ''

Default lData    := .F.
Default lFormato := .T.

If lFormato
	cRet := StrZero( nHSec, 2 ) + ':' + StrZero( nMSec, 2 ) + ':' + StrZero( nSSec, 2 ) + ':' + StrZero( nMLSec, 3 )
	cSepara := ' '
Else
	cRet := StrZero( nHSec, 2 ) + StrZero( nMSec, 2 ) + StrZero( nSSec, 2 ) + StrZero( nMLSec, 3 )
	cSepara := ''
Endif

If lData
	If lFormato
		cData := DTOC(Date())
	Else
		cData := DTOS(Date())
	Endif
Endif

cRet := cData + cSepara + cRet

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCodRst
Fun��o para selecionar o codigo da configura��o da restri��o
por grupo de Clientes com o usuario logado no sistema

@Return aRet	   array com os codigos da restricao

@author Rafael Rezende Costa
@since 14/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCodRst()
Local cUser	:= __CUSERID
Local aCods	:= {}
Local cSqlUser:= ''

cSqlUser := "	SELECT NVK.NVK_COD " + CRLF
cSqlUser += " FROM " + RetSqlName("NVK") + " NVK " + CRLF
cSqlUser += "	WHERE NVK.NVK_FILIAL = '"+xFilial("NVK")+"'"+ CRLF
cSqlUser += " AND NVK.D_E_L_E_T_ = ' ' "+ CRLF
cSqlUser += " AND NVK.NVK_CUSER = '"+cUser+"' "

aCods:= JurSQL(cSqlUser, "NVK_COD")

Return aCods

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCdCliRst()
Fun��o para selecionar os codigos de cliente e loja de acordo com
o codigo da restri��o passada como parametro

@Return aRet	   array com os codigos

@author Rafael Rezende Costa
@since 14/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCdCliRst(cCodigo)
Local aCods	:= {}
Local cSqlUser:= ''

If !Empty(cCodigo)
	cSqlUser := "	SELECT NWO.NWO_CCLIEN, NWO.NWO_CLOJA " + CRLF
	cSqlUser += " FROM " + RetSqlName("NWO") + " NWO " + CRLF
	cSqlUser += "	WHERE NWO.NWO_FILIAL = '"+xFilial("NWO")+"'"+ CRLF
	cSqlUser += " AND NWO.D_E_L_E_T_ = ' ' "+ CRLF
	cSqlUser += " AND NWO.NWO_CCONF = '"+cCodigo+"' "

	aCods:= JurSQL(cSqlUser, {"NWO_CCLIEN", "NWO_CLOJA"})
EndIF

Return aCods

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSocieta
Fun��o para selecionar os codigos de cliente e loja de acordo com
o codigo da restri��o passada como parametro

@Return aRet	   array com os codigos

@author Rafael Rezende Costa
@since 14/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSocieta(cCod)
Local lRet := .F.

	If cCod == '008'
		lRet := .T.
	ElseIf JurGetDados('NYB', 1, xFilial('NYB') + cCod, 'NYB_CORIG') == '008'
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JRVLDCP
Fun��o para validar os campos Cliente, Loja e Caso.

@author Rafael Telles de Macedo
@since 27/01/2015

@version 1.0
/*/
//-------------------------------------------------------------------
Function JRVLDCP(cTab, cStruct, cCGrupo, cCClien, cCLoja, cCCaso, cDGrupo, cDClien, cDCaso )
Local oModel  := FWModelActive()
Local aArea   := GetArea()
Local aAreaAli:= ( cTab )->( GetArea() )
Local lRet    := .T.
Local cClien  := ''
Local cLoja   := ''
Local cCaso   := ''
Local cNomeCli := ''

cClien  := oModel:GetValue(cStruct, cCClien)
cLoja   := oModel:GetValue(cStruct, cCLoja)
cCaso   := oModel:GetValue(cStruct, cCCaso)

If lRet .And. __ReadVar $ 'M->' + cCLoja
	If !Empty( cLoja )
		If lRet := ExistCpo('SA1', cClien + cLoja ,1)
			If JurGetDados('NUH',1,xFilial('NUH') + cClien + cLoja ,'NUH_PERFIL') == '2'
				lRet := .F.
				JurMsgErro(STR0130) // Esse cliente � somente pagador.
			Else
				lRet := JAEXECPLAN(cStruct, cCGrupo, cCClien, cCLoja, cCCaso, cCLoja, cCLoja)

				oModel:SetValue(cStruct,cCClien, cClien)
				oModel:SetValue(cStruct,cCLoja, cLoja)
				oModel:SetValue(cStruct,cDClien, Left( SA1->A1_NOME, TamSX3(cDClien)[1]))
			EndIf
		Else
			JurMsgErro(STR0128) // Cliente/Loja n�o cadastrado.
		EndIf
	EndIf
EndIf

If lRet .And. __ReadVar $ 'M->' + cCGrupo + '/' + 'M->' + cCClien + '/' + 'M->' + cCLoja
	oModel:SetValue(cStruct,cDGrupo, Left(JurGetDados('ACY', 1, xFilial('ACY') + oModel:GetValue(cStruct, cCGrupo), 'ACY_DESCRI'), TamSX3(cDGrupo)[1]))
EndIf

If lRet .And. __ReadVar == 'M->' + cCCaso
	If !Empty( cCaso )
		Do Case

		Case SuperGetMV('MV_JCASO1') == '2' // Independente de Cliente

			lRet := JAEXECPLAN(cStruct, cCGrupo, cCClien, cCLoja, cCCaso, cCCaso)

			If lRet
				cNomeCli := JurGetDados('SA1',1,xFilial('SA1')+ cClien + cLoja , 'A1_NOME')
				cNomeCli := Left(cNomeCli, TamSX3(cDClien)[1])
				oModel:LoadValue(cStruct,cDClien, cNomeCli)
				oModel:LoadValue(cStruct, cDGrupo, JurGetDados('ACY',1,xFilial('ACY')+ cCGrupo ,'ACY_DESCRI') )
			EndIf

			NVE->(dbSetOrder(3))
			If !NVE->(dbSeek(xFilial('NVE') + cCaso))
				JurMsgErro(STR0129) //'Caso n�o localizado.'
				lRet := .F.
			EndIf

		Case SuperGetMV('MV_JCASO1') == '1' // Por Cliente
			NVE->(dbSetOrder(1))
			If !NVE->(dbSeek(xFilial('NVE') + cClien + cLoja + cCaso))
				JurMsgErro(STR0129) //'Caso n�o localizado.'
				lRet := .F.
			EndIf
		EndCase
	EndIf
EndIf

RestArea(aAreaAli)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JRVLCLC
Fun��o para bloquear o campo.
@Param  cCampo   Campo a ser validado
@Return cRet			.T. ou .F.
@author Rafael Telles de Macedo
@since 02/02/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JRVLCLC(cTab, cCampo)
Local lRet := .F.
Do Case
	Case cCampo == cTab + '_CCASO'
		If INCLUI .Or. (Empty(FwFldGet(cTab + '_TITULO')))
			If SuperGetMV('MV_JCASO1') == '1'
				If !Empty(FWFldGet(cTab + '_CCLIEN')) .And. !Empty(FWFldGet(cTab + '_CLOJA'))
					lRet := .T.
				EndIf
			Else
				lRet := .T.
			EndIf
		EndIf
EndCase

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JCallCrys
Trata as chamadas de relat�rios do Crystal Reports.
Verifica se o ambiente que est� em uso � Smartclient HTML ou desktop.

@param	cReportName	Nome do relat�rio.
@param cParams Par�metros do relat�rio.
@param cOptions Configura��o de impress�o.
	Onde:

	x 	 = Impress�o em V�deo(1), Impressora(2), Impressora(3), Excel(4), Excel Tabular(5), PDF(6), Texto (7) e Word (8).
	y 	 = Atualiza Dados(0) ou n�o(1)
	z 	 = N�mero de C�pias, para exporta��o este valor sempre ser� 1.
	w 	 = T�tulo do Report, para exporta��o este ser� o nome do arquivo sem extens�o.

@param lWaitRun Define se interrompe o processamento.
@param lShowGauge Define se exibe o gauge de processamento.
@param	lExportFromServer Indica que o relat�rio gerado no servidor ser� exportado.
@param	aTables Array: Define que as tabelas nele inclusas n�o receber�o tratamento de filial e de dele��o.
      Formato:  {'tabela1', 'tabela2', 'tabela3' ...} Exemplo: {'SA1', 'SB1'}

@Return

@author Wellington Coelho
@since 17/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCallCrys(cReportName, cParams, cOptions, lWaitRun, lShowGauge, lExportFromServer, aTables)
Local lHtml	:= (GetRemoteType() == 5) //Valida se o ambiente � SmartClientHtml
Local lServ	:= SuperGetMV('MV_JCRYSER',,.F.) //Pega a configura��o do par�metro

If lHtml
	cOptions := '6' + SUBSTR(cOptions,2) //Muda as configura��es enviadas ao CallCrys para que seja gerado um PDF.
	lServ    := .T. //for�a o par�metro como .T. quando o ambiente for SmartClientHTML
	lShowGauge := .F. // Essa fun��o na funciona no HTML.
EndIf

//Chamada a fun��o de frame CallCrys
CallCrys(cReportName, cParams, cOptions, lWaitRun, lShowGauge, lServ, lExportFromServer, aTables)

Return


//---------------------------------------------------------------------------
/*/{Protheus.doc} JurCrLog(cMsgLog, cPathLog, cLogfile)
Rotina para gravar o log da opera�oes de relat�rio em segundo plano

@param   cMsgLog    Mensagem para ser gravada no log
@param   cPathLog   Caminho para gravar o arquivo de log. Por Pard�o 'C:\'
@param   cLogfile   Nome do arquivo de log . Por Pard�o 'crpfs.log'

@Return  lRet       .T. se gravou ou abriu o arquivo


@author  Luciano Pereira dos Santos
@since   09/12/2015
/*/
//---------------------------------------------------------------------------
Function JurCrLog(cMsgLog, cPathLog, cLogfile)
Local nHandle  := 0
Local cLogInf  := ''

Default cLogfile := 'crpfs.log'
Default cPathLog := JurFixPath( GetClientDir(), 0, 1 )

If !Empty(cMsgLog)
	cLogInf := Replicate( '-', 100 ) + CRLF
	cLogInf += STR0039 + DToC( Date() ) + ' / ' + Time() + CRLF
	cLogInf += STR0045 + __cUserID + ' ' + CRLF
	cLogInf += cMsgLog + CRLF

	If !(File(cPathLog + cLogfile ))
		nHandle := FCreate( cPathLog + cLogfile )
	Else
		nHandle := FOpen( cPathLog + cLogfile, 2 )
	EndIf

	FSeek(nHandle, 0, 2)
	FWrite(nHandle, cLogInf  + CRLF)
	Fclose(nHandle)

EndIf

Return (nHandle > 0)


//---------------------------------------------------------------------------
/*/{Protheus.doc} JurCopyS2T()
Fun��o que verifica se o arquivo esta no servidor e copia o arquivo para
a pasta tempor�ria do usu�rio retornando o novo caminho e nome do arquivo.

@param  cFile       Nome do arquivo gerado pelo Crystal Ex: Relatorio.pdf
@param  cFilePath  Caminho do arquivo no servidor Ex: 'D:\Protheus_Data\Relatorio', '\Relatorio'
@param  lAltName   Se .T. copia o arquivo com o nome acrescido de "_copia" Ex: Relatorio_copia.pdf
@Param  cMsgLog    Mensagem de log da rotina, vari�vel passada por refer�ncia

@Return aRet      aRet[1]= caminho do arquivo, aRet[2]= Nome do arquivo

@author  Luciano Pereira dos Santos
@since   22/06/2015
/*/
//---------------------------------------------------------------------------
Function JurCopyS2T(cFile, cCrysPath, lAltName, lForce, cMsgLog)
Local lRet       := .F.
Local aArea     := GetArea()
Local aRet      := {'', ''}
Local cUsrPath  := ""
Local nPos      := 0
Local cUsrFile  := ""
Local lServer    := SuperGetMV('MV_JCRYSER',,.F.) //Verifica se � servidor
Local cCopia     := STR0144 //#_Copia

Default lAltName := .F.
Default lForce   := .F.

If lServer .Or. lForce //Se � sevidor e copia o arquivo para a pasta temp do usu�rio
	cUsrPath  := JurFixPath(GetTempPathAdmin(.T.), 0, 1) //Extrai o diretorio temp do usu�rio, retirado do crytal.prw
	If (CpyS2TEx(cCrysPath + cFile, cUsrPath + cFile)) //copia para uma pasta temp do usu�rio
		lRet := .T.
	ElseIf (CpyS2T(cCrysPath + cFile, cUsrPath ))
		lRet := .T.
	Else
		cMsgLog += I18N("JurCopyS2T.: "+ STR0135, {cCrysPath + cFile}) //# "N�o foi poss�vel transferir o arquivo #1 para a esta��o de trabalho."
		aRet    := {cFile, cUsrPath}
	EndIf

	If lRet
		If lAltName
			nPos := At(".", cFile)
			cUsrFile := SubStr(cFile, 1, nPos-1)+ cCopia + SubStr(cFile, nPos) //Sinaliza para o usu�rio que o arquivo se trata de uma c�pia

			If File(cUsrPath+cUsrFile) //Verifica e apaga uma vers�o anterior do arquivo
				If FErase(cUsrPath + cUsrFile) == -1
					cMsgLog += "JurCopyS2T.: " + I18N(STR0143, {cUsrPath + cUsrFile} ) //# "N�o foi possivel sobrescrever o arquivo '#1'."
				EndIf
			EndIf

			If FRename(cUsrPath+cFile, cUsrPath+cUsrFile) <= (-1)
				cUsrFile := cFile
			EndIf
		Else
			cUsrFile := cFile
		EndIf
		aRet  := {cUsrFile, cUsrPath}
	EndIf

Else
	aRet  := {cFile, cCrysPath}
EndIf

RestArea(aArea)

Return aRet

//---------------------------------------------------------------------------
/*/{Protheus.doc} JurCrysPath(cMsgLog)
Rotina para obter o caminho dos arquivos exportados pelo Crystal a partir do
Parametro MV_JCRYPAS, se preenchido ou da configura��o da chave EXPORT do crysini.ini.

@Param  cMsgLog  mensagem de log da rotina, passada por refer�ncia

@Obs  Foi necess�rio criar a rotina pois n�o � possivel recuperar o local do arquivo
dentro da thread de relat�rio, que � vista pelo Protheus como um Job.
Se o servidor estiver rodando em Cloud, configure o caminho relativo a apartir do rootpath
no parametro MV_JCRYPAS Ex:'\Spool', Esse caminho deve coincidir com o item EXPORT do
pois rotinas como File(), ExistDir(), FErase()
executam local quando informado um caminho absoluto como '\\Totvs\Protheus_data\Spool' ou
'D:\Totvs\Protheus_data\Spool' causando erro.

@since   10/12/2015
/*/
//---------------------------------------------------------------------------
Function JurCrysPath(cMsgLog)
Local cCrysIni   := 'crysini.ini'
Local cCrysPas   := SuperGetMV("MV_JCRYPAS",,"" ) //Indica que os arquivos nao pode ser acessados por um caminho absoluto eu precisam estar de baixo do rootpath
Local lServer    := .F. //Verifica se � servidor
Local cRootPath  := ''
Local cAppCrIni  := ''
Local cMsgRet    := ''
Local cDirCrIni  := ''

Default cMsgLog  := ''

If Empty(cCrysPas)
	lServer := SuperGetMV('MV_JCRYSER',,.F.)
	If lServer
		cRootPath := JurFixPath(GetSrvProfString("RootPath",""),0,1)
		cAppCrIni := JurFixPath( GetPvProfString( GetEnvServer(), "CRWINSTALLPATH", "" , GetADV97() ), 0, 1 ) //Extrai o diretorio da instala��o do crystal, retirado do crytal.prw
		If (WaitRunSrv( "xcopy " + cAppCrIni+cCrysIni+" " + cRootPath +" /Y" , .T., "C:\" )) //� preciso copiar o arquivo para o rootpath para o protheus poder enxergar
			cDirCrIni := "\"
		Else
			cMsgLog += CRLF + "JurCrysPath.: " + I18N(STR0140, {cAppCrIni+cCrysIni, cRootPath+cCrysIni} ) //"N�o foi poss�vel copiar o arquivo '#1' para '#2'.
		EndIf
	Else
		cDirCrIni := JurFixPath( GetClientDir(), 0, 1 ) //Se nao � servidor, extrai o diret�rio do SmartClient da esta��o, esse comando n�o funciona em job
	EndIf

	cCrysPas := JurCrysInf('EXPORT', cCrysIni, cDirCrIni, @cMsgRet)[1][2] //L� o item Export do crysini.ini utilizado
	If !Empty(cMsgRet)
		cMsgLog += CRLF + "JurCrysPath-> " + cMsgRet
	EndIf

	If lServer //Remove o arquivo tempor�rio no servidor
		FErase(cDirCrIni+cCrysIni)
	EndIf

Else
	cCrysPas := JurFixPath(cCrysPas, 1, 1) //Extrai do parametro MV_JCRYPAS
EndIf

Return cCrysPas


//---------------------------------------------------------------------------
/*/{Protheus.doc} JurCrysInf(xItem, cCrysIni, cCryPath, cMsgLog)
Rotina para obter informa��o de item do arquivo de configura��o Crysini.ini. Ex: EXPORT, PATHLOG

@Param  xItem        String ou array com os itens do arquivo de configura��o Crysini.ini. Ex: EXPORT, ['LOG','PATHLOG']
@Param  cCrysIni     Nome do de configura��o do Crystal. Por padr�o: Crysini.ini.
@Param  cCryPath     Caminho do arquivo Crysini.ini. Obs: ver rotina JurCrysPath()
@Param  cMsgLog      cMsgLog  mensagem de log da rotina, passada por refer�ncia

@Return aRet        aRet[nI][1] Item do arquivo de configura��o
                      aRet[nI][2] Informa��o do item do Crysini.ini
                      aRet[nI][3] Messagem de critica da rotina

@Obs Configurar o crysini.ini com item a ser extraido
Ex: "EXPORT=C:\Protheus\Protheus_Data\spool"

@author  Luciano Pereira dos Santos
@since   27/11/2015
/*/
//---------------------------------------------------------------------------
Function JurCrysInf(xItem, cCrysIni, cCryPath, cMsgLog)
Local cBuffer    := ''
Local cRetItem   := ''
Local aRet       := {}
Local cItem      := ''
Local aItem      := {}
Local nI         := 0

Default cCrysIni := 'crysini.ini'
Default cMsgLog  := ''

If valtype(xItem) == "C"
	aItem := {xItem}
Else
	aItem := aClone(xItem)
EndIf

If Empty(cCryPath)
	cMsgLog += CRLF + "JurCrysInf.: " + Iif(lServer, STR0136, I18N(STR0137, {cCrysIni}) ) //# "A chave CRWINSTALLPATH n�o est� configurada no servidor!" ## "N�o possivel recuperar o caminho do arquivo '#1' da esta��o."

	For nI := 1 to Len(aItem)
		AaDD(aRet, {aItem[nI] , '', cMsgLog})
	Next nI
Else
	If (FT_FUse(cCryPath+cCrysIni) > -1) // Se houver erro de abertura abandona processamento

		For nI := 1 to Len(aItem)
			FT_FGoTop() // posiciona na primeira linha do arquivo
			cItem := Upper(AllTrim(aItem[nI]))
			While !(FT_FEof())
				cBuffer := AllTrim(FT_FReadLn()) // Retorna a linha corrente
				If Upper(Substr(cBuffer,1,Len(cItem))) == cItem
					cRetItem := Substr(cBuffer, At("=",cBuffer)+1, Len(cBuffer))
					Exit
				EndIf
				FT_FSkip() //Move o ponteiro para proxima linha
			EndDo

			If Empty( cRetItem )
				cMsgLog +=  CRLF + "JurCrysInf.: " + I18N(STR0138, {cItem, IIf(lServer,cCryIniServ,cCryPath) + cCrysIni}) //"N�o foi poss�vel obter o conte�do do item '#1'. Verifique o arquivo '#2'."
				cRetItem := ""
			EndIf

			AaDD(aRet, {aItem[nI], cRetItem, cMsgLog})
		Next nI

		FT_FUse() // Fecha o Arquivo

	Else
		cMsgLog += CRLF + "JurCrysInf.: " + I18N(STR0139, {cCryPath+cCrysIni}) //"N�o foi poss�vel abrir o arquivo '#1'."
		For nI := 1 to Len(aItem)
			AaDD(aRet, {aItem[nI] , '', cMsgLog})
		Next nI
	EndIf
EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurFixPath(cPath, nIniBar, nFimBar, cBar)
Rotina para fazer tratamento das barras em caminhos de diretorios

@Param  cPath      Caminho de diret�rio ser tratado pela rontina
@Param  nIniBar    1=Adiciona a barra no inicio; 2=Remove a barra. Por padr�o: 0
@Param  nFimBar    1=Adiciona a barra no final; 2=Remove a barra. Por padr�o: 0
@Param  cBar       Tipo de barra. Por padr�o: "\"

@author Luciano Pereira dos Santos

@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurFixPath(cPath, nIniBar, nFimBar, cBar)
Default cBar     := "\"
Default nIniBar  := 0
Default nFimBar  := 0

If !Empty(cPath)
	cPath := Alltrim(cPath)
	cPath := StrTran(cPath, "\", cBar)
	cPath := StrTran(cPath, "/", cBar)

	If nIniBar == 1
		cPath := Iif( (Left(cPath,1) == cBar), cPath, "\" + cPath)
	ElseIf nIniBar == 2
		cPath := Iif( (Left(cPath,1) == cBar), Iif(SubStr(cPath,2,1) == cBar , cPath , SubStr(cPath,2)) , cPath) // Se for um caminho de rede '\\dir' n�o remove a barra
	EndIf

	If nFimBar == 1
		cPath := Iif( (Right(cPath,1) == cBar), cPath, cPath + "\" )
	ElseIf nFimBar == 2
		cPath := Iif( (Right(cPath,1) == cBar), SubStr(cPath,1,Len(cPath)-1) , cPath)
	EndIf
EndIf

Return cPath


//-------------------------------------------------------------------
/*/{Protheus.doc} JurMvRelat
Fun��o utilizada para imprimir, exibir em tela ou mover o relat�rio da
pasta EXPORT do crystal para a pasta a pasta do caminho de destino.

@Param   cArquivo   Nome do Arquivo
@Param   cDestPath  Caminho de destino para (pr�-)fatura. Obs Ver JurImgPre e JurImgFat
@Param   cAction    1 - Imprime o arquivo
                      2 - Abre para visualiza��o
                      3 - Copia o arquivo para a pasta de (pr�-)fatura
                      4 - Copia o arquivo para a pasta de (pr�-)fatura (Compatibilidade com resultado de emiss�o "Nenhum")
@Param  cMsgLog     Log da rotina, passada por refer�ncia

@Return  aRet       aRet[1] .T. Se a rotina realizou a opera��o com exito
                      aRet[2] messagem de critica da rotina

@author Luciano Pereira dos Santos
@since 27/11/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMvRelat(cArquivo, cCrysPath, cDestPath, cAction, cMsgLog)
Local lRet       := .T.
Local aArea      := GetArea()
Local lIsFatura  := FWIsInCallStack("JURA203") .Or. FWIsInCallStack("JURA204")
Local lIsEmiPF   := FwIsInCallStack("J201Imprimi")
Local lOriginal  := (SuperGetMV("MV_JPFORIG",.F.,'2') == '1')
Local nVezes     := 0
Local lArqGerado := .F.
Local cMsgRet    := ''

Default cAction  := '2' //Visualizar
Default cMsgLog  := ''

cCrysPath := JurFixPath(cCrysPath, 0, 1)

If ExistDir(cCrysPath)
	While !lArqGerado .And. nVezes <= 30
		lArqGerado := File(cCrysPath + cArquivo, 0, .T.)  //nome arquivo, local de pesquisa: 0 -indicado pelo nome / 1 - appserver / 2 - local, .T. - pesquisa m�nusculo / .F. - como foi digitado
		If !lArqGerado
			Sleep(2000)
			nVezes += 1
		EndIf
	EndDo

	If lArqGerado
		If cAction $ "1|2|3|4" //Sempre copia o arquivo da (pr�-)fatura se existir um diretorio de destino

			If !Empty(cDestPath)
				If (ExistDir(cDestPath))
					If File(cDestPath+cArquivo) //Apaga o arquivo antigo
						If FErase(cDestPath+cArquivo) == -1
							cMsgLog += CRLF + "JurMvRelat..: " + I18N(STR0143, {cDestPath+cArquivo} ) //# "N�o foi possivel sobrescrever o arquivo '#1'."
							lRet := .F.
						EndIf
					EndIf

					If __COPYFILE( cCrysPath+cArquivo , cDestPath+cArquivo )
						If lOriginal .And. lIsEmiPF
							__COPYFILE( cCrysPath+cArquivo , cDestPath+Substr(cArquivo, 1, (Len(cArquivo) - 4))+"_ORIGINAL"+Right(cArquivo, 4) )
						EndIf
						FErase( cCrysPath+cArquivo )
					Else
						cMsgLog += CRLF + "JurMvRelat..: " + I18N(STR0140, {cCrysPath+cArquivo, cDestPath+cArquivo} ) //"N�o foi poss�vel copiar o arquivo '#1' para '#2'.
						lRet := .F.
					EndIf
				Else
					cMsgLog += CRLF + "JurMvRelat..: " + I18N(STR0142, {cDestPath, cArquivo}) //#"N�o foi possivel localizar o diret�rio de destino '#1' para o arquivo '#2'."
					lRet := .F.
				EndIf
			Else
				lRet := .F.
			EndIf

			If lRet .And. cAction $ "1|2"

				If !(lRet := JurOpenFile(cArquivo, cDestPath, cAction, .F., @cMsgRet))
					cMsgLog += CRLF + "JurMvRelat--> " + cMsgRet
				EndIf

			EndIf

		EndIf

	Else
		cMsgLog += CRLF + "JurMvRelat..: " + I18N(STR0139, {cCrysPath+ cArquivo}) //# "N�o foi poss�vel abrir o arquivo '#1'."
		lRet := .F.
	EndIf

Else
	cMsgLog += CRLF + "JurMvRelat..: " + I18N(STR0141, {cArquivo, cCrysPath }) //# "N�o foi poss�vel localizar o diret�rio de origem '#1' para o arquivo '#2'."
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurOpenFile(cArquivo, cPath, cAction, lShowErr, cMsgLog)
Fun��o para abrir um arquivo do servidor

@Param cArquivo   Nome do arquivo
@Param cPath      Caminho do arquivo no servidor
@Param cAction    1 - Imprime o arquivo.
                    2 - Abre para visualiza��o. Padr�o
@Param lShowErr  .T. - Exibe a mensagem de erro
@Param cMsgLog   Log da rotina, passada por refer�ncia

@Return  aRet     aRet[1] .T. (padr�o) Se a rotina realizou a opera��o com exito
                    aRet[2] Messagem de critica da rotina

@author Luciano Pereira dos Santos

@since 27/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurOpenFile(cArquivo, cPath, cAction, lShowErr, cMsgLog)
Local aArea    := GetArea()
Local lRet     := .T.
Local nErro    := 0
Local aFile    := {}
Local cRetMsg  := ''

Default cAction  := "2" //Abrir
Default lShowErr := .T. //Abrir
Default cMsgLog  := ''

If !(Empty(cArquivo) .Or. Empty(cPath))

	aFile    := JurCopyS2T(cArquivo, cPath, .T., .T. , @cRetMsg)
	cArquivo := aFile[1]
	cPath    := aFile[2]

	If Empty(cRetMsg)
		If cAction == "1"
			nErro := ShellExecute("Print", cPath+cArquivo, cPath, cPath, SW_HIDE )
		ElseIf cAction == "2"
			nErro := ShellExecute("open" , cPath+cArquivo, cPath, cPath, SW_SHOW )
		EndIf

		If !(lRet := J204ShowEr(nErro, lShowErr, @cRetMsg))
			cMsgLog += CRLF + "JurOpenFile ->" + cRetMsg
		EndIf
	Else
		lRet := .F.
		cMsgLog += CRLF + "JurOpenFile ->" + cRetMsg
	EndIf

EndIf

RestArea(aArea)

Return lRet


//---------------------------------------------------------------------------
/*/{Protheus.doc} JurInput ( cDescricao, cTitulo, nTamanho, lObrig )

Fun��o que exibe uma janela na tela para que o usu�rio fa�a o input de uma string.
Exemplo:
cNome := JurInput("Informe um nome para o filtro:","Novo Filtro",40,.T.)

@param  cDescricao Descri��o da informa��o
@param  cTitulo
@param  nTamanho
@param  lObrig
@author  Andr� Spirigoni Pinto
@since   26/01/2015
/*/
//---------------------------------------------------------------------------
Function JurInput( cDescricao, cTitulo, nTamanho, lObrig )
Local cRet := Space(nTamanho)
Local oDlgInput
Local oDesc
Local oText
Local bValid

Default lObrig := .F.

If lObrig
	bValid := {|| IIF(Empty(cRet),(Alert(STR0131),.F.),.T.) }//"Campo Obrigat�rio !"
Else
	bValid := {|| .T. }
EndIf

oDlgInput := MSDialog():New(0,0,120,430,cTitulo,,,,,CLR_BLACK,CLR_WHITE,,,.T.)

oDesc := TSay():New(10,10,{||cDescricao},oDlgInput,,,,,,.T.,CLR_RED,CLR_WHITE,200,20)
@ 20,10 MSGET oText VAR cRet SIZE 200,8 Picture "@!" OF oDlgInput PIXEL ;
                    VALID (Eval(bValid))

DEFINE SBUTTON FROM 40,140 TYPE 1 ENABLE OF oDlgInput ACTION (oDlgInput:End())//OK
DEFINE SBUTTON FROM 40,170 TYPE 2 ENABLE OF oDlgInput ACTION (cRet:="", oDlgInput:End())//CANCELA

oDlgInput:Activate( , , , , , , ) //ativa a janela

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSumHora
Fun��o que realiza a soma de duas horas informadas.
@Return cRet	   String com a hora atual.
@author Andr� Spirigoni Pinto
@since 20/02/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSumHora(cHora1,cHora2)
Local cRes
Local nMinutos
Local nHora

nMinutos := Val(SubStr(cHora1,4,2)) + Val(SubStr(cHora2,4,2))
nHora := Val(SubStr(cHora1,1,2)) + Val(SubStr(cHora2,1,2))

if nHora > 24 //caso a soma retorne mais de 24 horas, � desconsiderado um dia e retornado apenas a diferen�a das horas.
	nHora := nHora - 24
endif

if nMinutos >= 60
	nHora++
	nMinutos := nMinutos - 60
endif

cRes := PADL(AllTrim(str(nHora)),2,"0") + ":" + PADL(AllTrim(str(nMinutos)),2,"0")

Return cRes

//-------------------------------------------------------------------
/*/{Protheus.doc} JurFormat(cCampo, lAcentua, lPontua)
Fun��o utilizada para formatar o conteudo a ser pesquisado.

@param  cCampo Nome do campo
@param  lAcentua Se deve ou n�o ser tratada a acentua��o
@param  lPontua Se deve ou n�o ser tratada a pontua��o

@Return cRet	   Replace formatado.
@author Wellington Coelho
@since 24/04/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurFormat(cCampo, lAcentua, lPontua)
Local cRet := ""
Local cBanco  := Upper(TcGetDb())

Do Case
	Case	(cBanco == "ORACLE")
		If (lAcentua)
			cRet :=	"regexp_replace(regexp_replace(regexp_replace(regexp_replace(regexp_replace(
			cRet +=	"regexp_replace(regexp_replace("
			cRet +=	JurLower(TamSx3(cCampo)[3],cCampo, cBanco)
			cRet +=	",'�|�|�|�|�','a')"
			cRet +=	",'�','c'),'�|�|�','e'),'�|�|�','i'),'�|�|�|�|�|�','o'),'�|�|�','u'),'�|''',' ')" + CRLF
			If (lPontua)
				cRet := "regexp_replace(regexp_replace(" + cRet + ",'\.|,|/',''),'-',' ')"
			EndIf
		Elseif (lPontua)
			cRet :=	"regexp_replace(regexp_replace(Lower("+ cCampo +"),'\.|,|/',''),'-',' ')" + CRLF
		EndIf

	Otherwise
		If (lAcentua)
			cRet :=	" REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE("
			cRet +=	"REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE("
			cRet +=	"REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE("
			cRet +=	JurLower(TamSx3(cCampo)[3],cCampo, cBanco)
			cRet +=	",'�','a'),'�','a'),'�','a'),'�','a'),'�','o'),'�','o'),'�','a'),'''',' '),"
			cRet +=	"'�','c'),'�','e'),'�','e'),'�','e'),'�','i'),'�','i'),'�','i'),'�',' '),"
			cRet +=	"'�','o'),'�','o'),'�','o'),'�','o'),'�','u'),'�','u'),'�','u')" + CRLF

			If (lPontua)
				cRet :=	"REPLACE(REPLACE(REPLACE(REPLACE(" + cRet +	",'.',''),',',''),'-',' '),'/','') " + CRLF
			EndIf
		Elseif (lPontua)
			cRet :=	"REPLACE(REPLACE(REPLACE(REPLACE("
			cRet +=	JurLower(TamSx3(cCampo)[3],cCampo, cBanco)
			cRet +=	",'.',''),',',''),'-',' '),'/','') "
		EndIf
EndCase

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurLower(cTipoCpo, cCampo, cBanco)
Fun��o utilizada para validar a convers�o do campo para formar o replace

@param  cCampo Nome do campo
@param  cTipoCpo Tipo do campo
@param  cBanco Nome do banco de dados

@Return cRet	   conteudo formatado.
@author Wellington Coelho
@since 29/04/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLower(cTipoCpo, cCampo, cBanco)
Local cRet := ""

Do Case
	Case	(cBanco $ "MSSQL/MSSQL7") .AND. (cTipoCpo == "M")
		cRet += "Lower(CAST("+ cCampo + " AS VARCHAR(MAX))) " + CRLF

	Case  (cBanco == "DB2") .AND. (cTipoCpo == "M")
		cRet += "Lower(CAST(" +  cCampo + " AS VARCHAR(32000))) " + CRLF

	Otherwise
		cRet += "Lower(" +  cCampo + ") " + CRLF
EndCase

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FEXP_ENVC
Fun��o de exemplo para formulas da exporta��o personalizada, que retorna os envolvidos concatenados

@Param  aParametro  [] O tamanho e posi��es dos parametros do Array, est�o de acordo com o cadastro
da formula na exporta��o personalizada
@Return cRet	Resultado da formula

@author Wellington Coelho
@since 03/06/2015
@version 1.0
/*/
//-------------------------------------------------------------------
FUNCTION FEXP_ENVC ( aParams )
Local cRet   := ""
Local aArea  := GetArea()
Local cLista := GetNextAlias()
Local nCont  := 0
Local cSQL

aParams[2] := StrTran(aParams[2],"'","")

cSQL := "SELECT NT9.NT9_NOME FROM " + RetSQLName("NT9") + " NT9 " + CRLF
cSQL += " WHERE NT9.NT9_CAJURI = '" + aParams[1] + "'" + CRLF
cSQL += " AND NT9.NT9_TIPOEN = '" + aParams[2] + "'" + CRLF
cSQL += " AND NT9.NT9_FILIAL = '" + xFilial("NT9") + "'" + CRLF
cSQL += " AND NT9.D_E_L_E_T_ = ' '" + CRLF

cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL ), cLista,.T.,.T.)

dbSelectArea(cLista)
(cLista)->(dbGoTop())

While (cLista)->(!Eof())
	If nCont == 0
		cRet += (cLista)->NT9_NOME
		nCont := 1
	Else
		cRet += " / " + (cLista)->NT9_NOME
	Endif
(cLista)->(dbSkip())
End

(cLista)->( dbcloseArea() )
RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FEXP_PEDC
Fun��o de exemplo para formulas da exporta��o personalizada, que retorna os pedidos concatenados

@Param  aParametro  [] O tamanho e posi��es dos parametros do Array, est�o de acordo com o cadastro
da formula na exporta��o personalizada
aParametro  [1] NSY_CAJURI

@Return cRet	Resultado da formula

@author Wellington Coelho
@since 15/06/2015
@version 1.0
/*/
//-------------------------------------------------------------------
FUNCTION FEXP_PEDC ( aParams )
Local cRet   := ""
Local aArea  := GetArea()
Local cLista := GetNextAlias()
Local nCont  := 0
Local cQuery

cQuery := "SELECT NSP.NSP_DESC FROM " + RetSQLName("NSP") + " NSP " + CRLF
cQuery += " INNER JOIN " + RetSQLName("NSY") + " NSY ON (" + CRLF
cQuery += " NSY.NSY_CAJURI = '" + aParams[1]+"'" + CRLF
cQuery += " AND NSY.NSY_CPEVLR = NSP.NSP_COD" + CRLF
cQuery += " AND NSY.D_E_L_E_T_ = ' '" + CRLF
cQuery += " AND NSY.NSY_FILIAL = '" + xFilial("NSY") + "')" + CRLF
cQuery += " WHERE  NSP.D_E_L_E_T_ = ' '" + CRLF
cQuery += " AND NSP.NSP_FILIAL = '" + xFilial("NSP") + "'" + CRLF

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery ), cLista,.T.,.T.)

dbSelectArea(cLista)
(cLista)->(dbGoTop())

While (cLista)->(!Eof())
	If nCont == 0
		cRet += (cLista)->NSP_DESC
		nCont := 1
	Else
		cRet += " / " + (cLista)->NSP_DESC
	Endif
(cLista)->(dbSkip())
End

(cLista)->( dbcloseArea() )
RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JDocFluig
Fun��o de envio arquivos para o Fluig

@Param cNomArq Caminho do arquivo que deve ser enviado ao FLUIG
@Param cPasta Id da pasta destino no Fluig

@Return cDocID   Id do documento criado no fluig

@author Andr� Spirigoni Pinto
@since 04/11/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function JDocFluig(cNomArq, cPasta)
Local oWsdl
Local xRet := ""
Local cUrl 		:= StrTran(AllTrim(SuperGetMV('MV_ECMURL' ,,""))+"/ECMDocumentService?wsdl","//E","/E") //URL do Web Service

Local aComplex   := {}
Local nOccurs    := 0
Local cMsg				:= ""

//Dados da configura��o de Proxy no Configurador
Local lProxy     := (FWSFPolice("COMUNICATION","USR_PROXY") == "T")
Local cPrxServer := Alltrim( FWSFPolice("COMUNICATION","USR_PROXYIP") )
Local nPrxPort   := Val(FWSFPolice("COMUNICATION","USR_PROXYPORT"))
Local cPrxUser   := Alltrim( FWSFPolice("COMUNICATION","USR_PROXYLOGON") )
Local cPrxPass   := Alltrim( FWSFPolice("COMUNICATION","USR_PROXYPSW") )

Local aSimple	:= {}
Local cUsuario := SuperGetMV('MV_ECMUSER',,'')
Local cSenha := SuperGetMV('MV_ECMPSW',,'')
Local cEmpresa := SuperGetMV('MV_ECMEMP',,'0')
Local cColId	:= JColId(cUsuario,cSenha,cEmpresa,cUsuario)

Local cErro := ""
Local cAviso := ""
Local cIdDoc := "0"
Local cfilecontent := ""
Local cPathCab  := ":_SOAP_ENVELOPE:_SOAP_BODY:_NS1_CREATESIMPLEDOCUMENTRESPONSE:_RESULT:_ITEM"

Local nBloco  := 128
Local cBuffer := SPACE(512)
Local cCodArq := FOPEN(cNomArq,0)  // Grava o ID do arquivo
Local nBytes  := 0
Local nTam    := 0

//le os bytes do arquivo que ser� enviado ao FLUIG.
While (nBytes := FREAD(cCodArq, @cBuffer, nBloco)) > 0      // L� os bytes
	cfilecontent += cBuffer
	nTam := nTam + nBytes
End

FCLOSE(cCodArq)

// Cria o objeto da classe TWsdlManager
oWsdl := TWsdlManager():New()

If  lProxy
	oWsdl:SetProxy( cPrxServer, nPrxPort )
	oWsdl:SetCredentials( cPrxUser, cPrxPass )
EndIf

// Faz o parse de uma URL
xRet := oWsdl:ParseURL( cUrl )

If xRet == .F.
	xRet := oWsdl:cError //"Erro: "
	Return ""
Endif

// Define a opera��o
xRet := oWsdl:SetOperation( "createSimpleDocument" )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
Endif

//Alterada a loca��o pois o wsdl do fluig traz o endere�o como localhost.
oWsdl:cLocation := StrTran(AllTrim(SuperGetMV('MV_ECMURL' ,,""))+"/ECMDocumentService","//E","/E")

// Lista os tipos complexos da mensagem de input envolvida na opera��o e informa que ser� enviado um anexo.
aComplex := oWsdl:NextComplex()
While ValType( aComplex ) == "A"
	If  (aComplex[2] == "item") .And. (aComplex[5] == "Attachments#1")
		nOccurs := 1
	Else
		nOccurs := 0
	EndIf

	xRet := oWsdl:SetComplexOccurs( aComplex[1], nOccurs )
	if xRet == .F.
		xRet := I18N(STR0133,{aComplex[2],cValToChar( aComplex[1] ),cValToChar( nOccurs )}) //"Erro ao definir elemento #1, ID #2, com #3 ocorrencias"
		Return ""
	endif
���
	aComplex := oWsdl:NextComplex()
EndDo

aSimple := oWsdl:SimpleInput()

nPos := aScan( aSimple, {|x| x[2] == "username" } )
xRet := oWsdl:SetValue( aSimple[nPos][1], cUsuario )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
Endif

nPos := aScan( aSimple, {|x| x[2] == "password" } )
xRet := oWsdl:SetValue( aSimple[nPos][1], cSenha )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
endif

nPos := aScan( aSimple, {|x| x[2] == "companyId" } )
xRet := oWsdl:SetValue( aSimple[nPos][1], cEmpresa )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
Endif

nPos := aScan( aSimple, {|x| x[2] == "parentDocumentId" } )
xRet := oWsdl:SetValue( aSimple[nPos][1], cPasta )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
Endif

nPos := aScan( aSimple, {|x| x[2] == "publisherId" } )
xRet := oWsdl:SetValue( aSimple[nPos][1], cColId )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
Endif

nPos := aScan( aSimple, {|x| x[2] == "documentDescription" } )
xRet := oWsdl:SetValue( aSimple[nPos][1], JurEncUTF8(substr(substr(cNomArq,RAT("/",cNomArq)+1),RAT("\",cNomArq)+1)) )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
endif

nPos := aScan( aSimple, {|x| x[2] == "principal" .AND. x[5] == "Attachments#1.item#1"} )
xRet := oWsdl:SetValue( aSimple[nPos][1], "true" )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
endif

nPos := aScan( aSimple, {|x| x[2] == "filecontent" .AND. x[5] == "Attachments#1.item#1"} )
xRet := oWsdl:SetValue( aSimple[nPos][1], Encode64(cfilecontent) )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
endif

nPos := aScan( aSimple, {|x| x[2] == "fileName" .AND. x[5] == "Attachments#1.item#1"} )
xRet := oWsdl:SetValue( aSimple[nPos][1], JurEncUTF8(substr(substr(cNomArq,RAT("/",cNomArq)+1),RAT("\",cNomArq)+1)) )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
endif

nPos := aScan( aSimple, {|x| x[2] == "fileSize" .AND. x[5] == "Attachments#1.item#1"} )
xRet := oWsdl:SetValue( aSimple[nPos][1], AllTrim(str(nTam)) )
if xRet == .F.
	xRet := oWsdl:cError
	Return ""
endif

xRet := oWsdl:GetSoapMsg()

//Retirado o elemento da tag devido o obj nao suportar
cMsg := StrTran(xRet, ' xmlns="http://ws.dm.ecm.technology.totvs.com/"', '')
cMsg := StrTran(cMsg, "<?xml version='1.0' encoding='UTF-8' standalone='no' ?>", '')

// Envia a mensagem SOAP ao servidor
xRet := oWsdl:SendSoapMsg(cMsg)

// Pega a mensagem de resposta
xRet := oWsdl:GetSoapResponse()

If "WEBSERVICEMESSAGE" $ Upper(xRet)
		//Localizo o id da pasta craida
		oXmlDoc := XmlParser( xRet, "_", @cErro, @cAviso )

		If oXmlDoc <> Nil
			If XmlChildEx(&("oXmlDoc" + cPathCab),"_WEBSERVICEMESSAGE") <> Nil
				If &("oXmlDoc" + cPathCab + ":_WEBSERVICEMESSAGE:TEXT") <> "ok"
					cErro := &("oXmlDoc" + cPathCab + ":_WEBSERVICEMESSAGE:TEXT")
				Else
					cIdDoc := AllTrim(&("oXmlDoc" + cPathCab + ":_DOCUMENTID:TEXT"))
				EndIf
			EndIf
		Else
			//�Retorna falha no parser do XML�
			cErro := STR0134 //"Upload de documento ao fluig:Falha ao interpretar xml de retorno"
		EndIf
Endif

Return cIdDoc

//-------------------------------------------------------------------
/*/{Protheus.doc} JurEncUTF8
Fun��o que altera alguns caracteres que o servidor do FLUIG exige, como
&, <,  > e " e chama tamb�m a fun��o EncodeUTF8 da tecnologia. Usado em
Web Services

@Param cPalavra String que deve ter estes caracteres convertidos

@Return cRet   Palavra com os caracteres convertidos

@author Andr� Spirigoni Pinto
@since 14/10/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurEncUTF8(cPalavra)
Local cRet := ""
cRet := EncodeUTF8(cPalavra)

/*Importante que a substitui��o do caracter & deve vir primeiro para que
n�o seja substitu�do nas pr�ximas ocorr�ncias que v�o surgir desde o primeiro STRTRAN.*/

cRet := STRTRAN(cRet,"&","&#38;")
cRet := STRTRAN(cRet,"<","&#60;")
cRet := STRTRAN(cRet,">","&#62;")
cRet := STRTRAN(cRet,'"',"&#34;")
cRet := STRTRAN(cRet,"&#38;#","&#")

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JDelFilho(aRet, cCodPai)
Exclui os registros vinculados ao processo. Andamento, Follow-up etc...
Uso Geral.

@param 	aRet Array com dados SX9 da tabela
@param 	cCodPai Valor chave para gerar query principal

@Return Nil

@author Wellington Coelho
@since 10/03/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JDelFilho(aRet, cCodPai)
Local aArea     := GetArea()
Local cQryRes   := ''
Local cQuery    := ''
Local nI        := 0
Local nY        := 0
Local cTabfilho := ''
Local cTabPai   := ''
Local cCpoPai   := ''
Local cCpoFil   := ''
Local aNeto     := {}
Local cCodFil   := ''

ProcRegua(0)

For nI := 1 to Len(aRet)

	cTabfilho  := Alltrim(aRet[nI][1])
	cTabPai    := Alltrim(aRet[nI][4])
	cCpoPai    := StrTran(Alltrim(aRet[nI][2]), '+', '||'+cTabPai+'.')
	cCpoFil    := StrTran(Alltrim(aRet[nI][3]), '+', '||'+cTabfilho+'.')

	IncProc(I18N(STR0146, {JurX2Nome(cTabfilho)}))

	cQuery := "SELECT "+cTabfilho+".R_E_C_N_O_ RECNO "
	cQuery += " FROM "+RetSqlName(cTabfilho)+" "+cTabfilho+ ","
	cQuery += " "+RetSqlName(cTabPai)+" "+cTabPai
	cQuery += " WHERE "+cTabfilho+"."+cTabfilho+"_FILIAL = '" + xFilial( cTabfilho ) + "'"
	cQuery +=   " AND "+cTabPai+"."+cTabPai+"_FILIAL = '" + xFilial( cTabPai ) + "'"
	cQuery +=   " AND "+cTabPai+"."+cCpoPai+ " = " +cTabfilho+"."+cCpoFil
	If "NXX" $ cCpoFil
		cQuery +=   " AND "+cTabPai+"."+cCpoPai+ " = '" + xFilial( cTabPai )  + cCodPai + "'"
	Else
		cQuery +=   " AND "+cTabPai+"."+cCpoPai+ " = '" + cCodPai + "'"
	EndIf
	cQuery +=   " AND "+cTabfilho+".D_E_L_E_T_ = ' '"
	cQuery +=   " AND "+cTabPai+".D_E_L_E_T_ = ' '"

	cQuery  := ChangeQuery(cQuery)
	cQryRes := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	While !(cQryRes)->( EOF() )
		&(cTabfilho)->(Dbgoto((cQryRes)->RECNO))
		If Len(aNeto := JURCPOSX9(cTabfilho)) > 0
			For nY := 1 to Len(aNeto)
				cCodFil := &(cTabfilho+"->"+ StrTran( Alltrim(aNeto[nY][2]), '+', '+'+cTabfilho+'->'))
				JDelFilho(aNeto, cCodFil)
			Next nY
		EndIf
		RecLock( (cTabfilho),.F. )
		&(cTabfilho)->(Dbdelete())
		&(cTabfilho)->( MsUnlock() )
		(cQryRes)->( dbSkip() )
	EndDo
	(cQryRes)->(DbCloseArea())
Next nI

RestArea( aArea )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURCPOSX9(cTabela)
Retorna Array com os campos da SX9
Uso Geral.

@param 	cTabela		Tabela de Referencia (X9_DOM)

@Return aRet		Campos SX9
      [1]X9_CDOM
      [2]X9_EXPDOM
      [3]X9_EXPCDOM

@author Wellington Coelho
@since 16/10/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURCPOSX9(cTabela)
Local aRet := {}

SX9->(dbsetorder(1))

IF SX9->(DBSeek(cTabela))
	While !(SX9->(Eof())) .And. (SX9->X9_DOM == cTabela)
		aAdd(aRet, {SX9->X9_CDOM, SX9->X9_EXPDOM, SX9->X9_EXPCDOM, SX9->X9_DOM})
		SX9->(dbSkip())
	EndDo
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCarEsp(cCompara)
Fun��o utilizada para verificar se existe caracteres especiais numa determinada string

@param  cTab Nome da tabela

@Return aIndex  Indices da tabela
@author Marcelo Dente
@since 24/09/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCarEsp(cCompara,cExcessao)
Local aASCChar:= {}
Local nRangeASCII:= 0
Local lExist:= .F.
Local nASCG :=0

aADD(aASCChar,{33,34,35,36,37,38,39,40,41,42,43,44,45,46,47})
aADD(aASCChar,{58,59,60,61,62,63,64})
aADD(aASCChar,{91,92,93,94,95,96})
aADD(aASCChar,{123,124,125,126})


For nASCG:=1 To 4
	For nRangeASCII:=1  To Len(aASCChar[nASCG])
		If ( CHR(aASCChar[nASCG][nRangeASCII]) $ cCompara ) .AND. !(CHR(aASCChar[nASCG][nRangeASCII]) $ cExcessao)
			lExist:= .T.

		EndIF
	Next nRangeASCII
Next nASCG

Return lExist

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIndex(cTab)
Fun��o utilizada para buscar os campos que s�o utilizados como indices na tabela selecionada

@param  cTab Nome da tabela

@Return aIndex  Indices da tabela
@author Wellington Coelho
@since 11/09/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIndex(cTab)
Local aArea    := GetArea()
Local aAreaSIX := SIX->(GetArea())
Local cIndice  := cTab
Local cCampos  := ""
Local nI       := 1
Local aIndex   := {}

SIX->( dbSetOrder( 1 ) )
While !Empty(cIndice := &(cTab)->(IndexKey(nI)))
	If Empty(cCampos)
		cCampos := cIndice
		nI++
	Else
		cCampos += "+" + cIndice
		nI++
	EndIf
End

RestArea(aAreaSIX)
RestArea(aArea)

aIndex := JStrArrDst(cCampos,"+")

Return aIndex

//------------------------------------------------------------------
/*/{Protheus.doc} JurAnexos(cTab, cCajuri, cCod )
Abre a janela de Anexos na op��o Anexos do Menu.

@param 	cTab						Nome da tabela
@param 	cCajuri					Nome do campo que faz rela��o com o assunto jur�dico
@param 	cCod						Nome do campo do codigo

@sample JurAnexos('NT2',NT2->NT2_CAJURI,NT2->NT2_COD)

@return nil
@author Reginaldo Soares
@since 17/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurAnexos( cTab, cCajuri, cCod )

JURANEXDOC(cTab,'',cCajuri,cCod,,,,,,,,.T./*lBrowse*/)

Return nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JurInfBox(cCampo, cValor )
Fun��o que retorna o a descri��o amigavel da op��o de combobox

@param cCampo  Nome do campo (Ex: NSZ_SITUAC)
@param cValor  Op��o selecionada no combo (Ex: 1)

@Return cRet   Valor referente a op��o selecionada (Ex: Em Andamento)

@author Luciano Pereira dos Santos / Jorge Luis Branco Martins Junior
@since 05/07/16
@version 1.0

@Sample JurInfBox('NSZ_SITUAC', '1')
/*/
//-------------------------------------------------------------------
Function JurInfBox(cCampo, cValor )
Local cRet    := ""
Local aArea   := GetArea()
Local aAreaX3 := SX3->( GetArea() )
Local aX3CBox := {}
Local cX3CBox := ''

If !Empty(cValor)
	cValor := AlltoChar(cValor)
	SX3->(DbSetOrder(2)) //X3_CAMPO
	If SX3->(dbSeek(cCampo))
		cX3CBox := AllTrim(X3Cbox())

		aX3CBox := Separa(cX3CBox ,";",.F.)

		If (nPos := aScan( aX3CBox, { |aX| cValor $ aX} )) > 0
			cRet := AllTrim(SubStr(aX3CBox[nPos], 3))
		EndIf
	EndIf
EndIf

RestArea(aArea)
RestArea(aAreaX3)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIndiceN
Fun��o para converter e validar um indice alfanum�rico de uma tabela


@param cIndice    Indice da tabela. Ex: '1', 'A', 'D'
@param cTabela    Tabela para validar o �ndice Ex: 'SA1', 'NT2'

@return nRet	   Indice numerico para ser usado no DbsetOrder()

@Sample NUE->(DbsetOrder(JurIndiceN('A','NUE')))
]
@author Marcelo Araujo Dente
@since 27/09/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIndiceN(cIndice, cTabela)
Local nRet := 0

Default cTabela := ''

nRet := IIF(cIndice <= '9',VAL(cIndice),ASC(cIndice)-55)

If nRet > 0
	If !Empty(cTabela)
		If !SIX->(dbSeek(cTabela + cIndice))
			nRet := 1
		EndIf
	EndIf
Else
	nRet := 1
Endif

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurAuto()
Fun��o que retorna se a rotina atual est� sendo executada pelo Mile
ou via rotinas autom�ticas, como Web Service

@Return lRet   Retorno l�gico se a rotina est� ou n�o sendo executada
				de forma autom�tica (Mile ou Web Service)

@author Andr� Spirigoni Pinto
@since 02/02/17
@version 1.0

/*/
//-------------------------------------------------------------------
Function JurAuto()
Local lRet := .F.

//valida se esta em execu��o o MILE ou se n�o existe interface aberta.
lRet := (IsBlind() .OR. IsInCallStack("MILESCHIMP") .OR. IsInCallStack("FWMILEMVC")  .OR. IsInCallStack("CFGA600"))

Return lRet

//------------------------------------------------------------------
/*/{Protheus.doc} JStrArrDst(cCmpList, cLimitador)
Quebra a string em array utilizando o limitador definido verificando
se o valor n�o est� sendo duplicado dentro do array

@param 	cCmpList    Lista a ser quebrada
@param 	cLimitador  Limitador 

@return Array com os valores 
@author Willian Kazahaya
@since 20/06/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JStrArrDst(cCmpList, cLimitador)
Local aReturn := {}
Local aAux    := {}
Local nCount  := 0
Local cTotal  := ""

aAux := StrToKArr(cCmpList, cLimitador)

For nCount:=1 To Len(aAux)
	If aScan(aReturn, UPPER(AllTrim(aAux[nCount] ))) = 0
		Aadd(aReturn, UPPER(AllTrim(aAux[nCount] )))
	EndIf
Next nCount 

Return aReturn