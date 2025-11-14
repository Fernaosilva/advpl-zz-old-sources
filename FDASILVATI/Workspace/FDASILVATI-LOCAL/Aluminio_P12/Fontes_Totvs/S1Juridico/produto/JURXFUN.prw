#INCLUDE 'JURXFUN.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'
#define SD_FFOLDER		17	//Pasta			VLD_FOLDER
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
	JurMsgErro( STR0001 + cTabela + STR0002, ProcName() ) // "A tabela "###" não faz parte do módulo SIGAJURI."
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurCabLog
Cria cabeçalho com informacoes de ambiemte para uso com AutoGrLog.
Uso Geral.

@param 	cTitulo  	Titulo a ser gravado no LOGS

@sample
JurCabLog( 'ROTINA DE IMPORTAÇÃO' ))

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
AutoGrLog( STR0038 + DToC( dDataBase() )                   ) // "DataBase ...........: "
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
				JurMsgErro( 'Erro ao criar pasta ' + cDirCriar )
			EndIf
			Exit
		EndIf
	EndIf

	cDirTrb   := SubStr( cDirTrb, nPosBarra + 1 )
End

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurRmvDir
Rotina para remover de diretorios e subdiretorios.
Uso Geral.

@param 	cDir	    Diretorio/subdiretorio a ser criado
@param 	lCompleto   Se remove ou não todos os niveis do Diretorio/subdiretorio informado
@param 	lElimArq	Se remove ou não as pastas dos Diretorio/subdiretorio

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
	//End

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
Verifica de o data é um dia util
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
	JurMsgErro( STR0003, ProcName() ) // "Não foi possível a abertura da tabela de empresas de forma exclusiva."
EndIf

Return lOpen


//-------------------------------------------------------------------
/*/{Protheus.doc} JurMsgErro
Exibe Mensagem de erro.
Uso Geral.

@param 	cMsg		Mensagem de erro
@param 	cRotina		Nome da rotina a ser exibida na janela

@Return lRet	 	 .F. Sempre retorna .F. indicando um erro para poder
usar em gatilhos e validações onde exibira a mensagem
e retornara .F.

@sample
lRetorno := IIf(nTotal > 0 , .T.,  JurMsgErro( 'Total esta zerado', 'MinhaRotina' )

@see JurMsgOK

@author Ernani Forastieri
@since 01/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMsgErro( cMsg, cRotina, cSolu )
Local oModel := FWModelActive()

ParamType 0 Var cMsg       As Character Optional Default STR0004 // "Erro ..."
ParamType 1 Var cRotina    As Character Optional Default ProcName( 1 )

	If oModel <> NIL .And. !Empty(oModel:AERRORMESSAGE[6])
		cMsg := cMsg + CRLF+"-----------------"+CRLF + ;
			      STR0105 + CRLF + STR0106 + " " + oModel:AERRORMESSAGE[4] + CRLF+CRLF + oModel:AERRORMESSAGE[6]
	EndIF

	//Help( ,, 'HELP', cRotina, cMsg, 1, 0)
	Help(2,cRotina,cMsg,cSolu)

Return .F.


//-------------------------------------------------------------------
/*/{Protheus.doc} JurMsgOk
Exibe Mensagem de Ok.
Uso Geral.

@param 	cMsg		Mensagem de erro
@param 	cRotina		Nome da rotina a ser exibida na janela

@Return lRet	 	 .T. Sempre retorna .T. para poder
usar em gatilhos e validações, onde exibira a mensagem e retornara .T.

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
Function JurEnvMail( cDe, cPara, cCc, cCCO, cAssunto, cAnexo, cMsg, cServer, cEmail, cPass, lAuth, cContAuth, cPswAuth)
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
ParamType 7  Var cServer   As Character Optional Default Trim( GetMV( 'MV_RELSERV',, '' ) )  // smtp.dominio.com.br ou 200.181.100.51
ParamType 8  Var cEmail    As Character Optional Default Trim( GetMV( 'MV_RELACNT',, '' ) )  // fulano@dominio.com.br
ParamType 9  Var cPass     As Character Optional Default Trim( GetMV( 'MV_RELPSW' ,, '' ) )  // senha
ParamType 9  Var lAuth     As Logical   Optional Default       GetMV( 'MV_RELAUTH',, .F.  )  // Tem Autenticacao ?
ParamType 10 Var cContAuth As Character Optional Default Trim( GetMV( 'MV_RELACNT',, '' ) )  // Conta Autenticacao
ParamType 11 Var cPswAuth  As Character Optional Default Trim( GetMV( 'MV_RELAPSW',, '' ) )  // Senha Autenticacao

If Empty( cServer ) .AND. Empty( cEmail ) .AND. Empty( cPass )
	lRet := .F.
	cMsg := STR0006 // "Não foram definidos um ou mais parâmetros de configuração para envio de e-mail pelo Protheus."

	ConOut( JurTimeStamp( 2 ) + ' ' + cMsg )

	If !IsBlind()
		JurMsgErro( cMsg, cAssunto )
	EndIf

	Return lRet
EndIf

cDe      := IIf( cDe == NIL, GetMV( 'MV_RELFROM',, STR0007 + GetVersao() ), AllTrim( cDe ) ) // "Microsiga Protheus "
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

CONNECT SMTP SERVER cServer ACCOUNT cEmail PASSWORD cPass RESULT lResulConn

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
			cContAuth := If( nA > 0, SubStr( cContAuth, 1, nA - 1 ), cContAuth )

			If !( lRet  := MailAuth( cContAuth, cPswAuth ) )
				lRet := .F.
				cMsg := STR0011 + ' ( ' + cContAuth + ' )' // "Não conseguiu autenticar conta de e-mail"

				ConOut( JurTimeStamp( 2 ) + ' ' + cMsg )

				If !IsBlind()
					ApMsgAlert( cMsg )
				EndIf

				DISCONNECT SMTP SERVER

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

ParamType 0 Var dData      As Date      Optional Default dDataBase()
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³LimpaCpo  ºAutor  ³Ernani Forastieri   º Data ³  10/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao auxiliar para "limpar" o campo                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function JurLmpCpo( cCpoLmp )
Local cAcentos  := "çÇ€‡áéíóúÁÉÍÓÚâêîôûÂÊÎÔÛàéíóúÁÉÍÓÚäëïöüÄËÏÖÜãõÃÕÀÅ…† „¦åÈˆ‚èÌ¡ÒÖ“”•¢§ğÙ£ùÑñ%$ş÷İ°ºª¬"
Local cAcSubst  := "cCCcaeiouAEIOUaeiouAEIOUaeiouAEIOUaeiouAEIOUaoAOAAAAaaaaaaEEeeeIiiOOooooooUuuuNnPScoiooaq"
Local cCaraPont := "/\.,;:!@#$%&*()-+='[]{}~<>|?¨`"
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³JurBarFim ºAutor  ³Ernani Forastieri   º Data ³  26/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para colocar a barra final numa string de diretorio º±±
±±º          ³ local ou FTP                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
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

	End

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
Cria os AddRules do Model conforme definição.
Uso Geral.

@param 	oModel    	Modelo de Dados
@param 	cIdSource 	Identificador do modelo de origem
@param 	cIdTarget 	Identificador do campo do modelo destino
@param 	cTabSource  Tabela de origem
@param 	cTabTarget	Tabela de destino
@param 	cFunction 	Nome da Funcao referente as regras. Se nao for especificado pega as definiçoes cadastradas com o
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
Cria Arrays com os campos envolvidos nos AddRules do Model de tabelas conforme definição.
Uso Geral.

@param 	cTabOrigem  Tabela de origem
@param 	cTabDestino	Tabela de destino
@param 	cFunction 	Nome da Funcao referente as regras. Se nao for especificado pega as definiçoes cadastradas com o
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
End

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
//End

RestArea( aAreaNTZ )
RestArea( aArea )

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetLeg
Cria os legendas do Browse conforme definição.
Uso Geral.

@param 	oBrowse    	Objeto Browse
@param 	cTable	  	Tabela de origem
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao for especificado pega as definiçoes cadastradas com o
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
Cria Arrays com as legendas conforme definição.
Uso Geral.

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente as legendas. Se nao for especificado pega as definiçoes cadastradas com o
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
	End

EndIf

aRet := aClone( aLegenda[nAt][4] )

RestArea( aAreaNTY )
RestArea( aArea )

Return aClone( aRet )


//-------------------------------------------------------------------
/*/ { Protheus.doc } JurSetAgrp
Cria os agrupamentos de campos de em tela nas rotinas conforme definição.
Uso Geral.

@param 	cTable	  	Tabela de origem
@param 	cFunction 	Nome da Funcao referente aos agrupamentos. Se nao For especificado pega as definiçoes cadastradas com o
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
 Function JurSetAgrp( cTable, cFunction, oStruct )
Local aArea      := GetArea()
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


// FolderList()


JurLoadAgp( cTable, cFunction )

aGrp := JurGetAgrp( cTable, cFunction )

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
            //-------------------------------------------------------------------------
			// Passa o grupo com nome em branco para nao criar a tarja de separacao
            //-------------------------------------------------------------------------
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
							/*SXA->( dbSetOrder( 1 ) )
							If SXA->( dbSeek( cTable + aGrp[4][nFolder][1] ) )
								If	    __Language == 'PORTUGUESE'
									cAux := SXA->XA_DESCRIC
								ElseIf  __Language == 'ENGLISH'
									cAux := SXA->XA_DESCENG
								ElseIf  __Language == 'SPANISH'
									cAux := SXA->XA_DESCSPA
								EndIf
							Else*/
								cAux := 'Outros'
							//EndIf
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

//RestArea( aAreaSXA )
RestArea( aArea )
Return NIL


//-------------------------------------------------------------------
/*/ { Protheus.doc } JurGetAgrp
Cria Arrays com os agrupamentos de campos conforme definição.
Uso Geral.

@param 	cTabela     Tabela de referencia
@param 	cFunction 	Nome da Funcao referente aos agrupamentos. Se nao For especificado pega as definiçoes cadastradas com o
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
Function JurGetAgrp( cTabela, cFunction )
Local aArea     := GetArea()
Local aAreaNVX  := NVX->( GetArea() )
Local aAreaNUX  := NUX->( GetArea() )
Local aAreaNUY  := NUY->( GetArea() )
//Local aAreaSX3  := SX3->( GetArea() )
Local aRet      := { '', '', {} }
Local cChave    := ''
Local cChaveNUX := ''
Local cChaveNVX := ''
Local cFilNVX   := ''
Local nAtFolder := 0
Local nAt       := 0
Local nAtAgrp   := 0
Local aField	:= {}

ParamType 0 Var cTabela    As Character  Optional Default Alias()
ParamType 1 Var cFunction  As Character  Optional Default ''

dbSelectArea( 'NVX' )
dbSelectArea( 'NUX' )
dbSelectArea( 'NUY' )

cFunction  := PadR( cFunction, 10 )
cTabela    := PadR( cTabela  ,  3 )
cFilNVX    := xFilial( 'NVX' )
cChave     := cFilNVX + cTabela + cFunction

//SX3->( dbSetOrder( 2 ) )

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

		While !NUX->( EOF() ) .AND. NUX->( NUX_FILIAL + NUX_TABELA + NUX_FUNCAO ) == cChaveNVX

			cChaveNUX := NUX->( NUX_FILIAL + NUX_TABELA + NUX_FUNCAO + NUX->NUX_CODGRP )

			//
			// Seleciona os campos
			//
			NUY->( dbSeek( cChaveNUX ) )

			While !NUY->( EOF() ) .AND. NUY->( NUY_FILIAL + NUY_TABELA + NUY_FUNCAO + NUY->NUY_CODGRP ) == cChaveNUX

				//SX3->( dbSeek( NUY->NUY_CAMPO ) )
				aField := FieldInfo(NUY->NUY_CAMPO)
				If ( nATFolder := aScan( aGrupos[nAt][4][4], { | aX | aX[1] == Alltrim(Str(aField[SD_FFOLDER]))} ) ) == 0
					aAdd( aGrupos[nAt][4][4], {  Alltrim(Str(aField[SD_FFOLDER])), {} } )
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
			End

			aSort( aGrupos[nAt][4][4],,, { | aX, aY | aX[1] < aY[1] } )

			NUX->( dbSkip() )

		End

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
Determinia o percentual a ser utilizado para a grid em um FWMBROWSE connforme resolução de tela.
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
ParamType 1 Var cPercs     As Character Optional Default GetMV( 'MV_JBSIZE',, '60,70,80' )

aAux  := StrTokArr( cPercs, ',' )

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
@param 	lVerUso     Verifica ou nao se o campo é usado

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
//Local aAreaSX3 := SX3->( GetArea() )

ParamType 0 Var cCampo     As Character  Optional Default ReadVar()
ParamType 1 Var lVerUso    As Logical    Optional Default .F.

//SX3->( dbSetOrder( 2 ) )
//If !SX3->( dbSeek( PadR( cCampo, 10 ) ) )        
If M->NW8_CTABEL == SUBSTR(cCampo,1,3)
	cNome  := FieldDIC(cCampo,1,SubStr(cCampo,1,3))
	if Valtype(cNome) <> "C" .OR. Empty(cNome)
		lRet := .F. 
		Help(2,"ExistCpo","Campo não existe.","Informe um campo valido.")
	Else
		If lVerUso .and. !(FieldDIC(cCampo,19,SubStr(cCampo,1,3)))
			lRet := .F.
			JurMsgErro( STR0015 ) // "Campo não está configurado como usado."
		EndIf
	EndIf
Else
	Help(2,,"Campo não pertence a tabela selecionada.","Informe um campo valido.")      
	lRet:=.F.
Endif	
//RestArea( aAreaSX3 )
RestArea( aArea    )

Return lRet


Function JURSX3SEL()
JurMsgErro( 'Ainda não disponível.' )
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

@return	aRet		Vetor com as informações do sigamat.emp, onde:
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
	aEVal( aEmprSM0, { | aX | If( aX[1] == cEmp, aAdd( aRet, aX ), ) } )

ElseIf nTipo == 3 // So Empresas ( 1a. Filial )
	aEVal( aEmprSM0, { | aX | uAux := aX, If( aScan( aRet, { | aY | aY[1] == uAux[1] } ) == 0, aAdd( aRet, aX ), ) } )

EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSM0Cod
Retorna a empresa/filial do sigamat.emp para o CNPJ Informado
Uso Geral.

@param 	cCNPJ 		CNPJ para verificacao

@return	cRet		Informação de Empresa+Filial, para o CNPJ. Se o mesmo nao for encontrado retorna vazio. Retorna sempre a primeira ocorrencia encontrada se houver CNPJ repetidos.

@sample

Local cEmpFil

cInfo := JurPropCli( '53113791000122' )

If Empty( cInfo  )
	JurMsgErro( 'CNPJ nao consta do SIGAMAT.' )
Else
	JurMsgOk( 'Empresa/Filial do CNPJ é ' + cInfo )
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
Função genérica para montagem de tela de consulta padrao baseado em query especifica
Uso Geral.

@param 	cQuery          Query a ser executada
@param 	cCodCon 	    Codigo da consulta
@param 	cCpoRecno 		Campo com o Recno()
@param 	nRetorno 		Campo onde sera retornado o recno() do registro selecionado
@param 	aCoord          Coordenadas da tela, se nao espeficicado será usado o tamanho padrão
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
Function JurF3Qry( cQuery, cCodCon, cCpoRecno, uRetorno, aCoord, aSearch )
Local aArea       := GetArea()
Local aCampos     := {}
Local aJurF3      := {}
Local aStru       := {}
Local aSeek	  	  := {}
Local aIndex      := {}
Local cIdBrowse   := ''
Local cIdRodape   := ''
Local cTrab       := GetNextAlias()
Local lRet        := .F.
Local nAt         := 0
Local nI          := 0
Local oBrowse, oColumn, oDlg, oBtnOk, oBtnCan, oTela, oPnlBrw, oPnlRoda
Local aCamposFilt := {}
Local cTitCpo     :=  ''
Local cPicCpo     :=  ''


ParamType 0 Var cQuery     As Character
ParamType 1 Var cCodCon    As Character
ParamType 2 Var cCpoRecno  As Character
ParamType 3 Var uRetorno   As Character, Date, Numeric
ParamType 4 Var aCoord     As Array Optional Default { 0, 0, 390, 515 }
ParamType 5 Var aSearch    As Array Optional Default {}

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

Define MsDialog oDlg FROM aCoord[1], aCoord[2] To aCoord[3], aCoord[4] Title 'Consulta Padrão' Pixel Of oMainWnd
nAt := aScan( aJurF3, { | aX | aX[1] == PadR( cCodCon, 10 ) } )

oTela     := FWFormContainer():New( oDlg )
cIdBrowse := oTela:CreateHorizontalBox( 85 )
cIdRodape := oTela:CreateHorizontalBox( 15 )
oTela:Activate( oDlg, .F. )

oPnlBrw   := oTela:GeTPanel( cIdBrowse )
oPnlRoda  := oTela:GeTPanel( cIdRodape )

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
Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery ;
DOUBLECLICK { || lRet := .T., uRetorno := (cTrab)->( FieldGet( FieldPos( cCpoRecno ) ) ), oDlg:End() } ;
NO LOCATE FILTER SEEK ORDER aSeek INDEXQUERY aIndex Of oPnlBrw         

//TcSetField( cTrab, 'NT2_DATA' , 'D',8,0)
TcSetField( cTrab, 'NT2_DATA' , 'D', TamSX3('NT2_DATA' )[1], 0 )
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
			//				[n][2] Título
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
 		ADD COLUMN oColumn  DATA &( '{ || substr( &("' + aCampos[nI][1] + '"),7,2) + "/" + substr( &("' + aCampos[nI][1] + '"),5,2) + "/" + substr( &("' + aCampos[nI][1] + '"),1,4 ) }' ) Title aCampos[nI][2] PICTURE aCampos[nI][6] Of oBrowse	 		   			     
    else
	    ADD COLUMN oColumn  DATA &( '{ ||' + aCampos[nI][1] + ' }' ) Title aCampos[nI][2]  PICTURE aCampos[nI][6] Of oBrowse
	endif
	
Next




/*
For nI := 1 To Len( aCampos )   


       if AT("RECNO",aCampos[nI][1]) == 0
  		  
  		  cTipoCpo  := AvSX3( aCampos[nI][1] )
				if   cTipoCpo[2]  == "D"
		             scampo := &( aCampos[nI][1] )
	   			     scampo  := substr(scampo,7,2)+"/"+substr(scampo,5,2)+"/"+substr(scampo,1,4)         
				endif
        endif                

	    	if   cTipoCpo[2]  == "D"
                ADD COLUMN oColumn  DATA { || sCampo   }  Title aCampos[nI][2]  PICTURE aCampos[nI][6] Of oBrowse	 	
			 else				                                                                                                     

			 	ADD COLUMN oColumn DATA &( '{ || ' + aCampos[nI][1] + ' }' ) Title aCampos[nI][2]  PICTURE aCampos[nI][6] Of oBrowse
	      endif
Next

     */


//-------------------------------------------------------------------
// Adiciona as colunas do Filtro
//-------------------------------------------------------------------
oBrowse:SetFieldFilter( aCampos )
oBrowse:SetUseFilter()

//-------------------------------------------------------------------
// Ativação do Browse
//-------------------------------------------------------------------
Activate FWBrowse oBrowse

@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 003 Button oBtnOk  Prompt 'Confirma' Size 25, 12 Of oPnlRoda Pixel Action ( lRet := .T., uRetorno := ( cTrab )->( FieldGet( FieldPos( cCpoRecno ) ) ) , oDlg:End() )
@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 033 Button oBtnCan Prompt 'Cancela'  Size 25, 12 Of oPnlRoda Pixel Action ( lRet := .F., oDlg:End() )

//-------------------------------------------------------------------
// Ativação do janela
//-------------------------------------------------------------------
Activate MsDialog oDlg Centered

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FWFldGet
Retorna o valor de um campo do Modelo
Uso Geral.

@param 	cCampo 		Nome do campo que se deseja pegar o conteudo
@param 	nLinha 		Numero da linhas do campo que se deseja pegar o conteudo quando ele esta numa FORMGRID
@param 	lShowMsg 	.T./.F. Exibe ou não mensagem de erro quando o campo não é encontrado no Model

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
	Help( ,, 'HELP', ProcName( 1 ), STR0048 + cCampo + STR0049, 1, 0) // "Campo "###" não pertence ao Model."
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
Local aDiaSemana := { STR0050, STR0051, STR0052, STR0053, STR0054, STR0055, STR0056 } // "Domingo"###"Segunda"###"Terça"###"Quarta"###"Quinta"###"Sexta"###"Sábado"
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
Função genérica para verificar um campo de código e obrigar a execução
do gatilho para trazer sua descrição
Uso Geral. Para quando algum campo da tela vir com o valor do código
preenchido e for necessário trazer a descrição do mesmo

@param 	cCod 	     	Campo de código a ser verificado
@param 	cEntidade 	    Nome da Entidade (range da tabela)
@param 	cDesc		 	Campo de descrição a ser verificado
@param 	cMaster	 		Nome do master a ser verificado

@return cResultPad	 	Descrição do código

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

Return cResultPad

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
	End

EndIf

aEval( aObrigat[nAt][2], { |cX| cAux := cX, If( aScan( aVet, { |cX| PadR( cX, 10 ) == PadR( cAux, 10 ) } ) == 0, aAdd( aVet, cAux ), ) } )
aRet := aClone( aVet )

RestArea( aAreaSX3 )
RestArea( aArea )
Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurShowErro
Formata vetor de erro do model para exibicao
Uso Geral.

@param 	aErro		Vetor de erro
@param 	aMaster		Vetor com os dados do master
@param 	aDetail		Vetor com os dados do detail ( se houver )
@param 	lShowTela 	Exibe ou nao na tela

@sample
aErro := oModel:GetErrorMessage()
JurShowErro( aErro )

@author Ernani Forastieri
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurShowErro( aErro, aMaster, aDetail, lShowTela )
/*
[1] Id do formulário de origem
[2] Id do campo de origem
[3] Id do formulário de erro
[4] Id do campo de erro
[5] Id do erro
[6] mensagem do erro
[7] mensagem da solução
[8] Valor atribuido
[9] Valor anterior
*/
Local aArea   := GetArea()
Local nTamVet := Len( aErro )
Local cRet    := ''
Local cAux    := ''
Local aAux    := {}

ParamType 0 Var lShowTela  As Logical   Optional Default .T.

//dbSelectArea( 'SX3' )

cRet += STR0070 + ' [' + aErro[1] + ']' + CRLF // "Id do formulário de origem:"
cRet += STR0071 + ' [' + aErro[2] + ']' + CRLF // "Id do campo de origem:     "
cRet += STR0072 + ' [' + aErro[3] + ']' + CRLF // "Id do formulário de erro:  "
cRet += STR0073 + ' [' + aErro[4] + ']' + CRLF // "Id do campo de erro:       "
cRet += STR0074 + ' [' + aErro[5] + ']' + CRLF // "Id do erro:                "

If nTamVet >= 6 .And. ValType(aErro[6])<>'U'
	aAux := JurTxt2Arr( aErro[6] )
	cAux := STR0075 + ' [' // "Mensagem do erro:          "
	aEval( aAux, { |x| cRet += cAux + AllToChar( x ) + ']' + CRLF, cAux := Space( Len( cAux ) - 1 ) + '[' } )
EndIf

If nTamVet >= 7 .And. ValType(aErro[7])<>'U'
	aAux := JurTxt2Arr( aErro[7] )
	cAux := STR0076 + ' [' // "Mensagem da solução:       "
	aEval( aAux, { |x| cRet += cAux +  x + ']' + CRLF, cAux := Space( Len( cAux ) - 1 ) + '[' } )
EndIf

If nTamVet >= 8 .And. ValType(aErro[8])<>'U'
	cRet += STR0077 + ' [' + aErro[8]  + ']' + CRLF // "Valor atribuido:           "
EndIf

If nTamVet >= 9 .And. ValType(aErro[9])<>'U'
	cRet += STR0078 + ' [' + aErro[9]  + ']' + CRLF // "Valor anterior:            "
EndIf

AutoGrLog( cRet )

If aMaster <> NIL
	aAux := {}
	aEval( aMaster, { |x| aAdd( aAux, { x[1], RetTitle( x[1] ), x[2], GetCbSource( AvSx3( x[1], 7 ) ) } ) } )
	AutoGrLog( STR0079 ) // "Dados Informados: "
	AutoGrLog( "----------------- " )
	AutoGrLog( VarInfo( STR0080, aAux, 0, .F., .F. ) ) // "Dados"
EndIf

If aDetail <> NIL

	aAux  := {}
	aAux2 := {}
	aEval( aDetail, { |x| aAux2 := {}, aEval( x, { |z| aAdd( aAux2, { z[1], RetTitle( z[1] ), z[2], GetCbSource( AvSx3( z[1], 7 ) ) }  ) } ), aAdd( aAux, aAux2 )  } )
	AutoGrLog( STR0081 ) // "Dados Informados Itens: "
	AutoGrLog( "----------------------- " )
	AutoGrLog( VarInfo( STR0082, aAux, 0, .F., .F. ) ) // "Itens "

EndIf

AutoGrLog( Replicate( '-', 78 ) )

If lShowTela
	MostraErro()
EndIf

RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSpell
Executa o corretor ortografico para um campo texto.
Uso Geral.

@param 	oCampo		Objeto de tela refenrente ao campo
@param 	cTexto		Texto para ser verificada a coreção ortográfica.
@param 	cDll		DLL a ser utilizada. Default 'SIGAADDICT.DLL'
@param 	lShowMsg	Exibe ou não as mensagens de erro

@return	lRet		Encontrou oou não erros na execução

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

	If ( lRet := GetMV( 'MV_JURSPEL',, .T. ) )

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
				JurMsgErro( STR0031 + CRLF + STR0032 + cDLL ) // "Erro de conexão com a DLL de Corretor Ortográfico."###"Verifique se a existe a DLL "
			EndIf

		EndIf

	Else
		If lShowMsg
			JurMsgErro( STR0033 ) // "Correcão ortográfica está desabilitada. Verifique o parâmetro MV_JURSPEL"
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
@param 	lItens		O Vetor é ou não de itens de uma rotina automatica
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
End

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

ParamType 0 Var cAnoMes    As Character Optional Default SubStr( DToS( dDataBase() ), 1, 6 )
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

ParamType 0 Var dData      As Date      Optional Default dDataBase()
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
Função genérica para montagem de tela de consulta padrao para campos do sistema
Uso Geral.

@param 	cFiltro 	    Filtro para a consulta
@sample JURF3SX3( "X3_ARQUIVO =='SA1'" )
@author Ernani Forastieri
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3SX3( cFiltro )
Local aArea    := GetArea()
Local lRet     := .F.
Local oDlg, oBrowse, oMainPanel, oPanelBtn, oBtnOK, oBtnCan
Local oColumn1, oColumn2, oColumn3, oColumn4

ParamType 0 Var cFiltro    As Character Optional Default ''

If Select( 'JURSX3' ) == 0
	dbUseArea( .T.,, 'SX3' + cEmpAnt + '0', 'JURSX3', .T., .F. )
	dbSetIndex( 'SX3' + cEmpAnt + '0' + IndexExt() )
EndIf

Define MsDialog oDlg From 0, 0 To 390, 515 Title STR0089 Pixel Of oMainWnd // "Consulta Padrão - Campos do Sistema"

@00, 00 MsPanel oMainPanel Size 250, 80
oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT

@00, 00 MsPanel oPanelBtn Size 250, 15
oPanelBtn:Align := CONTROL_ALIGN_BOTTOM

Define FWBrowse oBrowse DATA TABLE ALIAS 'JURSX3'  NO LOCATE  NO CONFIG  NO REPORT ;
DOUBLECLICK { || lRet := .T.,  oDlg:End() } Of oMainPanel
ADD COLUMN oColumn1  DATA { || JURSX3->X3_CAMPO   }  Title STR0090  Size Len( JURSX3->X3_CAMPO   ) Of oBrowse // "Campo"
ADD COLUMN oColumn2  DATA { || JURSX3->X3_DESCRIC }  Title STR0091  Size Len( JURSX3->X3_DESCRIC ) Of oBrowse // "Descrição"
ADD COLUMN oColumn3  DATA { || JURSX3->X3_ARQUIVO }  Title STR0092  Size Len( JURSX3->X3_ARQUIVO ) Of oBrowse // "Tabela"
ADD COLUMN oColumn4  DATA { || IIf(JURSX3->X3_CONTEXT == 'V', STR0093, STR0094 ) }  Title STR0095  Size 10 Of oBrowse // "Virtual"###"Real"###"Contexto"
If !Empty( cFiltro )
	oBrowse:SetFilterDefault( cFiltro )
EndIf
oBrowse:Activate()

Define SButton oBtnOK  From 02, 02 Type 1 Enable Of oPanelBtn ONSTOP STR0087 ; // "Ok <Ctrl-O>"
Action ( lRet := .T., oDlg:End() )

Define SButton oBtnCan From 02, 32 Type 2 Enable Of oPanelBtn ONSTOP STR0088; // "Cancelar <Ctrl-X>"
Action ( lRet := .F., oDlg:End() )

Activate MsDialog oDlg Centered

JURSX3->( dbClearFilter() )

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurQtdReg
Função genérica para contagem de registros de uma tabela do sistema. Apenas para TOP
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
Guarda os valores de um array para utilização posterior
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
End

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURRELASX9
Retorna Array com as tabelas relacionadas.
Uso Geral.

@param 	cTabela			Tabela de Referencia
@param 	lDescricao 		Indica se as tabelas terão a descrição junto entre parentesês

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

If cTipoRel == 1

	If lDescricao
		aAdd(aRet, SX9->X9_CDOM+' ('+AllTrim(InfoSX2(SX9->X9_CDOM, 'X2_NOME'))+')')
	Else
		aAdd(aRet,"NT9" )
		aAdd(aRet,"NT4" )
		aAdd(aRet,"NTA" )
		aAdd(aRet,"NUV" )
		aAdd(aRet,"NT2" )
		aAdd(aRet,"NSY" )
		aAdd(aRet,"NUN" )
		aAdd(aRet,"NUQ" )
		aAdd(aRet,"NT3" )
		aAdd(aRet,"NTF" )
		aAdd(aRet,"NSU" )
		
	EndIF
	

ElseIf cTipoRel == 2

		While !(SX9->(Eof())) .And. (SX9->X9_CDOM == cTabela)
			If lDescricao
				aAdd(aRet, SX9->X9_DOM+' ('+AllTrim(InfoSX2(SX9->X9_DOM, 'X2_NOME'))+')')
			Else
				aAdd(aRet, SX9->X9_DOM)
			EndIF
			SX9->(dbSkip())
		End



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
Local cAliasQry := GetNextAlias()

	BeginSql Alias cAliasQry
	  SELECT RD0_CODIGO
	    FROM %Table:RD0% RD0
	   WHERE RD0.RD0_FILIAL = %xFilial:CTO%
	     AND RD0.%NotDEL%
	     AND RD0.RD0_USER   = %Exp:cUserID%
	EndSql
	dbSelectArea(cAliasQry)

	cUser := (cAliasQry)->RD0_CODIGO

	(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return cUser

//-------------------------------------------------------------------
/*/{Protheus.doc} IsPesquisa()
Retorna .T. se esta sendo chamado pela pesquisa, sendo a pesquisa de
Assuntos jurídicos ou o configurador da pesquisa.
Uso Geral.

@Return 	Boolean		Se é pesquisa ou não.

@author Felipe Bonvicini Conti
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function IsPesquisa()
Return (IsMemVar('lPesquisa') .And. lPesquisa) .Or. IsInCallStack('JURA163')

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
	aPK := StrTokArr( SX2->X2_UNICO, '+' )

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
Local cAliasQry := GetNextAlias()
Local lRet      := .T.
Local cQuery

/*
cQuery := " SELECT CTO_DTINIC, CTO_DTFINA " +CRLF
cQuery += " FROM " + RetSqlName ("CTO") + " CTO " +CRLF
cQuery += " WHERE CTO.CTO_FILIAL = '"+ xFilial("CTO") + "'" + CRLF   
cQuery += " AND CTO.CTO_MOEDA  = '" + cMoeda + "' "
     AND CTO.%NotDEL%
EndSql
dbSelectArea(cAliasQry)
*/
If Empty((cAliasQry)->CTO_DTINIC) .Or. Empty((cAliasQry)->CTO_DTFINA)

	Return lRet

Else

	If dDtMoeda < sToD((cAliasQry)->CTO_DTINIC)
		JurMsgErro(STR0097 + DToC(SToD((cAliasQry)->CTO_DTINIC))) //Para essa moeda, a data deve ser maior que
		lRet := .F.
		Return lRet
	Endif

	If dDtMoeda > sToD((cAliasQry)->CTO_DTFINA)
		JurMsgErro(STR0098 + DToC(SToD((cAliasQry)->CTO_DTFINA))) //Para essa moeda, a data deve ser menor que
		lRet := .F.
		Return lRet
	Endif
Endif

(cAliasQry)->(dbCloseArea())
cAliasQry := GetNextAlias()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsOpera
Retorna True se a operação passada for a mesma do model.
Uso Geral.

@param 	nOperation		Operação a ser verificada.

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
Retorna True se o model esstiver como Inclusão.
Uso Geral.

@param 	nOperation		Operação a ser verificada.

@author Felipe Bonvicini Conti
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsInc()
Return  JurIsOpera( MODEL_OPERATION_INSERT )

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsAlt
Retorna True se o model esstiver como Alteração.
Uso Geral.

@param 	nOperation		Operação a ser verificada.

@author Felipe Bonvicini Conti
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsAlt()
Return JurIsOpera( MODEL_OPERATION_UPDATE )

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsExc
Retorna True se o model esstiver como Exclusão.
Uso Geral.

@param 	nOperation		Operação a ser verificada.

@author Felipe Bonvicini Conti
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsExc()
Return JurIsOpera( MODEL_OPERATION_DELETE )


//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsAdmin
Verifica se o usuario é administrador ou pertence ao grupo
Uso Geral.

@param 	cUser			Codigo de usuario, se nao for informado usara o corrente

@sample
If JurIsAdmin()
	JurMsgOk( 'Usuario é administrador.' )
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
Função genérica para verificar se o campo digitado pertence a tabela
Uso Geral.

@param 	cCampo 	    Nome do campo
@param 	cTabela 	Nome do campo de tabela

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURVALCT( cCampo , cCampoTab )
Local aArea    := GetArea()
//Local aAreaSX3 := SX3->( GetArea() )
Local lRet     := .T.
Local cTabela  := FwFldGet( cCampoTab )

cCampo := Alltrim( cCampo )

//SX3->( dbSetOrder( 2 ) )
//SX3->( dbSeek( cCampo ) )

If !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO <> cTabela
	lRet := .F.
	JurMsgErro( STR0099 )
End

//RestArea( aAreaSX3 )
RestArea( aArea    )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AtoC
Transforma um array de uma dimensão em uma string.
Uso Geral.

@param 		aArray		Array.
@param 		cSepara		Caracter de separação.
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

@Return lRet	 	.T./.F. As informações são válidas ou não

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
//Local aAreaSX9:= SX9->(GetArea())

//SX9->(dbsetorder(1))
//SX9->(dbGoTop())

//IF SX9->(DBSeek(cTabela))

	//While !(SX9->(Eof())) .And. (SX9->X9_DOM == cTabela)

		//If SX9->X9_CDOM == cTabela2
		
		
	 //		aAdd(aRet, { SX9->X9_EXPDOM, SX9->X9_EXPCDOM, 1 })
		//EndIf
		//SX9->(dbSkip())
	//End

//EndIf

If Empty (aRet)
  //	SX9->(dbsetorder(2))
//	SX9->(dbGoTop())

  //	IF SX9->(DBSeek(cTabela))
	//	While !(SX9->(Eof())) .And. (SX9->X9_CDOM == cTabela)

	  //		If SX9->X9_DOM == cTabela2
IF cTabela == "NT2"                                   
aAdd(aRet, { 'NW7_COD', 'NT2_CCOMON', 2 })     
ELSEIF cTabela == "NSZ"                                   
aAdd(aRet, { 'NW7_COD', 'NSZ_CFCORR', 2 })     
ELSE
aAdd(aRet, { 'NW7_COD', 'NSY_CCOMON', 2 })     
ENDIF			  
//	aAdd(aRet, { SX9->X9_EXPDOM, SX9->X9_EXPCDOM, 2 })
		//	EndIf
		  //	SX9->(dbSkip())
//		End
//	EndIf

EndIf

//RestArea( aAreaSX9 )
RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JFindMdl
Função utilizada para buscar no model e trazer o valor de um campo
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
Local aValor   := {}
Local nI, nY, nQtd := Len(oModel:aCols)
Local nLinOld  := oModel:nLine

	For nI := 1 to nQtd
		oModel:GoLine(nI)
		If !oModel:IsDeleted() .And. FwFldGet(cCpoBusca) == cBusca
			For nY := 1 to Len(aCampos)
			  If aCampos[nY] == "POSICAO"
					aAdd(aValor, nI)
			  Else
					aAdd(aValor, FwFldGet(aCampos[nY]))
			  Endif
			Next
		EndIf
	Next

	oModel:GoLine(nLinOld)

Return aValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JFindMdlM
Função utilizada para buscar no model e trazer o valor de um campo
utilizando macro substituição.
Uso Geral.

@param 	oModel 			Model
@param 	cCondicao		Condição para a macrosubstituição.
@param 	cCampo			Nome do campo de retorno

@Return cValor	 	Valor do campo

@author Felipe Bonvicini Conti
@since 28/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFindMdlM(oModel, cCondicao, aCampos)
Local aValor   := {}
Local nI, nY, nQtd := Len(oModel:aCols)
Local nLinOld  := oModel:nLine

	For nI := 1 to nQtd
		oModel:GoLine(nI)
		If !oModel:IsDeleted() .And. &(cCondicao)
			For nY := 1 to Len(aCampos)
			  If aCampos[nY] == "POSICAO"
					aAdd(aValor, nI)
			  Else
					aAdd(aValor, FwFldGet(aCampos[nY]))
				EndIF
			Next
//			Exit
		EndIf
	Next

	oModel:GoLine(nLinOld)

Return aValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JModelGoLn
Função utilizada para setar a linha no model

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
Função utilizada para rodar uma query e trazer o result em um array.

@author Felipe Bonvicini Conti
@since 05/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSQL(cSQL, aCamposRet)
Local aValor := {}
Local aArea  := GetArea()
Local cQry	 := "", cTmp := "", cAux
Local nI     := 1
Local nY     := 1

	IF ValType(aCamposRet) == "C"
		cAux := aCamposRet
		aCamposRet := {}
		aAdd(aCamposRet, cAux)
	EndIF

	cQry  := ChangeQuery(cSQL)

	cTmp  := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQry ), cTmp, .T., .F. )

	While !(cTmp)->(EOF())

		aAdd(aValor, {})
		For nI := 1 to Len(aCamposRet)
			aAdd(aValor[nY], (cTmp)->&(aCamposRet[nI]))
		Next
		nY += 1
		(cTmp)->(dbSkip())

	End

	(cTmp)->( dbCloseArea() )
	RestArea( aArea )

Return aValor

//----------------------------------------------------------------------
/*/{Protheus.doc} JurCodPai(cCajur)
Função que retorna o processo origem de uma familia de incidentes.
Uso Geral.
@param cCajur - Código do Assunto Jurídico
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//----------------------------------------------------------------------
Function JurCodPai(cCajur)
Local cAliasQry := GetNextAlias()
Local cCajurPai := ''

	BeginSql Alias cAliasQry

  	SELECT NSZ.NSZ_COD, NSZ.NSZ_CPRORI
  	  FROM %table:NSZ% NSZ
     WHERE NSZ.NSZ_COD    = %Exp:cCajur%
	     AND NSZ.NSZ_FILIAL = %xFilial:NSZ%
   		 AND NSZ.%notDEL%

	EndSql
	dbSelectArea(cAliasQry)

	If !Empty((cAliasQry)->NSZ_CPRORI)
	  cCajurPai := JurCodPai((cAliasQry)->NSZ_CPRORI)
	Else
	  cCajurPai := ((cAliasQry)->NSZ_COD)
	Endif

(cAliasQry)->(dbCloseArea())
cAliasQry := GetNextAlias()

Return cCajurPai


//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsEMail
Rotina para validar de formato de um e-mail
Uso Geral.

@param 	cEmail   	Email a ser validado

@sample

If !JurIsEMail( 'fulano@dominio.com.br' )
	JurMsgErro( 'O e-mail parece não estar escrito num formato de e-mail válido.' )
EndIf

@author Ernani Forastieri
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsEMail( cEmail )
Local cLit   := ' {}()<>[]|\/&*$ %?!^~`,;:=#'
Local lRet   := .T.
Local nResto := 0
Local nI     := 0
//Local nChar  := 0

ParamType 0 Var cEmail    As Character

cEmail := AllTrim( cEmail )

For nI := 1 To Len( cEmail )
	If At( SubStr( cEmail, nI, 1 ), cLit ) >  0
		lRet   := .F.
		Exit
	EndIf
Next

If lRet
	If ( nResto := At( '@', cEmail ) ) > 0 .AND. At( '@', Right( cEmail, Len( cEmail ) - nResto ) ) == 0
		If ( nResto := At( '.', Right( cEmail, nResto ) ) ) == 0
			lRet := .F.
		Else
			//			nChar := Asc( SubStr( cEmail, RAt(  '.', cEmail ) + 1, 1 ) )
			//			If  !( ( nChar > 64 .AND. nChar < 91 ) .OR. ( nChar > 97 .AND. nChar < 122 ) )
			If !IsAlPha( SubStr( cEmail, RAt(  '.', cEmail ) + 1, 1 ) )
				lRet := .F.
			EndIf
		EndIf
	Else
		lRet := .F.
	EndIf
EndIf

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
Local aEmails := StrTokArr( cEmails, ';' )
Local nI      := 0

ParamType 0 Var cEmails    As Character
ParamType 1 Var lShowMsg   As Logical   Optional Default .T.


For nI := 1 To Len( aEmails )
	If !JurIsEMail( aEmails[nI] )
		lRet := .F.
		If lShowMsg
			JurMsgErro( STR0102 + '"' + aEmails[nI] + '"' + STR0103 ) //"O e-mail "###" parece não estar escrito num formato de e-mail válido."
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
Função genérica para retornar o nome do usuário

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
Função genérica para retornar informacoes do SX3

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
Função utilizada para adicionar ou subtrair dias, meses ou anos a uma data no formato System

@param 	cDate		Campo de data no formato YYYYMMDD.
@param 	cTipo		Tipo que será adicionado, "D", "M", "Y" ou "A"..
@param 	nQtd		Quantidade a ser adicionada ou subtraída.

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

	End Case

	cRet := StrZero(nAno, 4) + StrZero(nMes, 2) + StrZero(nDia, 2)

	While Empty(StoD(cRet))
		nDia--
		cRet := StrZero(nAno, 4) + StrZero(nMes, 2) + StrZero(nDia, 2)
	End

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JSToFormat
Função utilizada para converter uma data no formato System para qualquer formato de data.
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
		End Case
	Next

	If SubStr(cRet,Len(cRet),1) == cSeparador
		cRet := SubStr(cRet,1, Len(cRet)-1)
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JbF3LookUp
Função utilizada para consulta padrão que tenha fonte feito a mão no MVC.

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
Função utilizada para consulta padrão que tenha fonte feito a mão no MVC.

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

	//aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x[2] + '}' ) ) } )
	aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x + '}' ) ) } )

	cVar := AllTrim( xValue )

	oObj:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} LKRetSimp
Função utilizada para consulta padrão que tenha fonte feito a mão no MVC para retorno múltiplo.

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

//aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x[2] + '}' ) ) } )
aEval( aReturns, { |x| xValue += Eval( & ( '{||' + x + '}' ) ) } )

cVar := AllTrim( cVar ) + AllTrim( xValue ) + ';'

oObj:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JbF3LookUp
Função utilizada para consulta padrão que tenha fonte feito a mão no MVC para retorno multiplo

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
Function JURF3CONT( cEntidade, cChave, cFilter )
Local lRet   := .F.
Local aArea  := GetArea()
Local cQuery := ""

Default cEntidade := "SA1"
Default cChave    := ""
Default cFilter   := ""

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

If JurF3Qry( cQuery, 'SU5NT0', 'SU5RECNO', @uRetorno, { 0, 0, 400, 600 }, { "U5_CODCONT", "U5_CONTAT" } )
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
Local aAreaSX2 := SX2->( GetArea() )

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
			SX2->( dbSetOrder( 1 ) )
			SX2->( dbSeek( cEntidade ) )
			JurMsgErro( STR0109 + Capital( X2NOME( cEntidade ) ) + STR0110, ProcName() ) //"Relacionamento deste contato com a tabela "###" não existe."
		EndIf
	Else
		JurMsgErro( STR0107, ProcName() ) // "Contato invalido."
	EndIf
Else
	JurMsgErro( STR0108, ProcName() ) // "Contato não existe."
EndIf

//JURCONTOK('SA1',M->NVV_CCONT, xFilial("SA1")+M->NVV_CCLIEN+M->NVV_CLOJA,"SU5->U5_ATIVO=='1'" )

RestArea( aAreaSX2 )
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

//*********************************************
Function JURX2PAD()

Local nX
Local aStru  := {}
Public JUR_IXB := {"",""}

acpos:=SmallBra()
aCabec := { "TABELA", "DESCRICAO" } 
aItens := {} 

AADD(aStru,{ 'Tabela' , 'C',3, 0})
AADD(aStru,{ 'Desc' , 'C', 50, 0})

cArqTrab := CriaTrab( aStru, .T. )

dbUseArea(.T.,,cArqTrab,"TRAB",.F.,.F.)				
IndRegua( "TRAB", cArqTrab, "Tabela" ) 	
dbSelectArea("TRAB")
DbSetOrder(1)			
DbGoTop()
For nX:=1 to len(aCpos)
 If aCpos[nX][1] $ "NT2|NSZ|NSY" 
    RecLock('TRAB', .T.)
	TRAB->TABELA:=aCpos[nX][1]	
	TRAB->DESC:=aCpos[nX][2]
	TRAB->(MsUnlock()) 
	AAdd( aItens, {TRAB->TABELA, TRAB->DESC,RecNo() } ) 
 Endif
Next 

DEFINE MSDIALOG oDlg TITLE 'CONSULTA PADRAO' FROM 000, 000 TO 200, 600 PIXEL STYLE DS_MODALFRAME
oDlg:LESCCLOSE := .F.
 
oBrw := TWBrowse():New( NIL,NIL,NIL,NIL,, aCabec,,oDlg,,,,,,,,,,,,.T. ) 
oBrw:Align := CONTROL_ALIGN_ALLCLIENT 
oBrw:SetArray( aItens ) 
oBrw:bLine := { || aItens[ oBrw:nAT ] } 
oBrw:bLDblClick := { || RetVAR_IXB(aItens, oBrw:nAt), oDlg:End() }                                

@ 80,010 Button 'Ok' Size 20,10 of oDlg PIXEL Action {|| RetVAR_IXB(aItens, oBrw:nAt),oDlg:End()}

ACTIVATE MSDIALOG oDlg CENTERED 

TRAB->(DBCLOSEAREA())
Return(.t.) 

Static Function RetVAR_IXB(aItens, nLinhaItem) 
DbSelectArea( "TRAB" ) 
DbGoTo( aItens[nLinhaItem][3] ) 
JUR_IXB[1] := TRAB->TABELA //VAR_IXB variável pública de uso livre 
JUR_IXB[2] := TRAB->DESC
Return JUR_IXB 

Return()

//*********************************************************************************
Function JURSX3G()
Local nX
Local aStru  := {}
Local cTabela :=M->NW8_CTABEL
Public JUR_IXB

If Empty(cTabela)
	Aviso("Tabela não informada","Preencher o campo Cód Tabela.",{"Ok"})
	JurIxb:=""
	Return .F.
Endif

acpos:=SMALLBRA()
aCabec := { "CAMPO", "DESCRICAO","TABELA" } 
aItens1 := {} 

AADD(aStru,{ 'Campo' , 'C', 10, 0})
AADD(aStru,{ 'Desc' , 'C', 50, 0})
AADD(aStru,{ 'Tabela' , 'C',3, 0})

cArqTrab := CriaTrab( aStru, .T. )

dbUseArea(.T.,,cArqTrab,"TRAB",.F.,.F.)				
IndRegua( "TRAB", cArqTrab, "Campo" ) 	
dbSelectArea("TRAB")
DbSetOrder(1)			
DbGoTop()
nAt1 := aScan(aCpos, {|aX|  aX[1] == cTabela})

For nX:=1 to len(aCpos[nat1][4])
   	If FieldDic(aCpos[nat1][4][nX][1],2,cTabela)=="N" .And. !(FieldDic(aCpos[nat1][4][nX][1],13,cTabela)) .And. FieldDic(aCpos[nat1][4][nX][1],19,cTabela)
   			RecLock('TRAB', .T.)
			TRAB->CAMPO:=aCpos[nat1][4][nX][1]
			TRAB->DESC:=aCpos[nat1][4][nX][6][1]
			TRAB->TABELA:=cTabela	
			TRAB->(MsUnlock()) 
			AAdd( aItens1, {TRAB->CAMPO, TRAB->DESC,TRAB->TABELA,RecNo() } ) 
	Endif
Next
	DEFINE MSDIALOG oDlg TITLE 'CONSULTA PADRAO' FROM 000, 000 TO 400, 600 PIXEL STYLE DS_MODALFRAME
	oDlg:LESCCLOSE := .F.
 
	oBrw := TWBrowse():New( NIL,NIL,NIL,NIL,, aCabec,,oDlg,,,,,,,,,,,,.T. ) 
	oBrw:Align := CONTROL_ALIGN_ALLCLIENT 
	oBrw:SetArray( aItens1 ) 
	oBrw:bLine := { || aItens1[ oBrw:nAT ] } 
	oBrw:bLDblClick := { || RetVAR_IX1(aItens1, oBrw:nAt), oDlg:End() } 

	@ 180,010 Button 'Ok' Size 20,10 of oDlg PIXEL Action {|| RetVAR_IX1(aItens1, oBrw:nAt),oDlg:End()}

	ACTIVATE MSDIALOG oDlg CENTERED 

	TRAB->(DBCLOSEAREA())
	Return(.t.) 
	
Static Function RetVAR_IX1(aItens1, nLinhaItem) 
DbSelectArea( "TRAB" ) 
DbGoTo( aItens1[nLinhaItem][4] ) 
JUR_IXB := TRAB->CAMPO //VAR_IXB variável pública de uso livre 
Return JUR_IXB 

Return()

//*********************************************************************************
Function JURSX3H()
Local nX
Local aStru  := {}
Local cTabela :=M->NW8_CTABEL
Public JUR_IXB         

If Empty(cTabela)
	Aviso("Tabela não informada","Preencher o campo Cód Tabela.",{"Ok"})
	JurIxb:=""
	Return .F.
Endif

acpos:=SMALLBRA()
aCabec := { "CAMPO", "DESCRICAO","TABELA" } 
aItens2 := {} 

AADD(aStru,{ 'Campo' , 'C', 10, 0})
AADD(aStru,{ 'Desc' , 'C', 50, 0})
AADD(aStru,{ 'Tabela' , 'C',3, 0})

cArqTrab := CriaTrab( aStru, .T. )

dbUseArea(.T.,,cArqTrab,"TRAB",.F.,.F.)				
IndRegua( "TRAB", cArqTrab, "Campo" ) 	
dbSelectArea("TRAB")
DbSetOrder(1)			
DbGoTop()
nAt1 := aScan(aCpos, {|aX|  aX[1] == cTabela})

	For nX:=1 to len(aCpos[nat1][4])
    	If FieldDic(aCpos[nat1][4][nX][1],2,cTabela)=="D" .And. !(FieldDic(aCpos[nat1][4][nX][1],13,cTabela)) .And. FieldDic(aCpos[nat1][4][nX][1],19,cTabela)
    			RecLock('TRAB', .T.)
				TRAB->CAMPO:=aCpos[nat1][4][nX][1]
				TRAB->DESC:=aCpos[nat1][4][nX][6][1]
				TRAB->TABELA:=cTabela	
				TRAB->(MsUnlock()) 
				AAdd( aItens2, {TRAB->CAMPO, TRAB->DESC,TRAB->TABELA,RecNo() } ) 
		Endif
	Next

	DEFINE MSDIALOG oDlg TITLE 'CONSULTA PADRAO' FROM 000, 000 TO 400, 600 PIXEL STYLE DS_MODALFRAME
	oDlg:LESCCLOSE := .F.
 
	oBrw := TWBrowse():New( NIL,NIL,NIL,NIL,, aCabec,,oDlg,,,,,,,,,,,,.T. ) 
	oBrw:Align := CONTROL_ALIGN_ALLCLIENT 
	oBrw:SetArray( aItens2 ) 
	oBrw:bLine := { || aItens2[ oBrw:nAT ] } 
	oBrw:bLDblClick := { || RetVAR_IX2(aItens2, oBrw:nAt), oDlg:End() } 

	@ 180,010 Button 'Ok' Size 20,10 of oDlg PIXEL Action {|| RetVAR_IX2(aItens2, oBrw:nAt),oDlg:End()}

	ACTIVATE MSDIALOG oDlg CENTERED 

	TRAB->(DBCLOSEAREA())
	Return(.t.) 

Static Function RetVAR_IX2(aItens2, nLinhaItem) 
DbSelectArea( "TRAB" ) 
DbGoTo( aItens2[nLinhaItem][4] ) 
JUR_IXB := TRAB->CAMPO //VAR_IXB variável pública de uso livre 
Return JUR_IXB 

Return()                  

//*********************************************************************************
Function JUSX3I()
Local nX
Local aStru  := {}
Local cTabela :=M->NW8_CTABEL
Public JUR_IXB

If Empty(cTabela)
	Aviso("Tabela não informada","Preencher o campo Cód Tabela.",{"Ok"})
	JurIxb:=""
	Return .F.
Endif

acpos:=SMALLBRA()
aCabec := { "CAMPO", "DESCRICAO","TABELA" } 
aItens3 := {} 

AADD(aStru,{ 'Campo' , 'C', 10, 0})
AADD(aStru,{ 'Desc' , 'C', 50, 0})
AADD(aStru,{ 'Tabela' , 'C',3, 0})

cArqTrab := CriaTrab( aStru, .T. )

dbUseArea(.T.,,cArqTrab,"TRAB",.F.,.F.)				
IndRegua( "TRAB", cArqTrab, "Campo" ) 	
dbSelectArea("TRAB")
DbSetOrder(1)			
DbGoTop()
nAt1 := aScan(aCpos, {|aX|  aX[1] == cTabela})

	For nX:=1 to len(aCpos[nat1][4])
		If FieldDic(aCpos[nat1][4][nX][1],2,cTabela)=="C" .And. !(FieldDic(aCpos[nat1][4][nX][1],13,cTabela)) .And. ;
	    FieldDic(aCpos[nat1][4][nX][1],19,cTabela) .And. "PERMUL" $ FieldDic(aCpos[nat1][4][nX][1],1,cTabela)
    			RecLock('TRAB', .T.)
				TRAB->CAMPO:=aCpos[nat1][4][nX][1]
				TRAB->DESC:=aCpos[nat1][4][nX][6][1]
				TRAB->TABELA:=cTabela	
				TRAB->(MsUnlock()) 
				AAdd( aItens3, {TRAB->CAMPO, TRAB->DESC,TRAB->TABELA,RecNo() } ) 
		Endif
	Next

	DEFINE MSDIALOG oDlg TITLE 'CONSULTA PADRAO' FROM 000, 000 TO 400, 600 PIXEL STYLE DS_MODALFRAME
	oDlg:LESCCLOSE := .F.

	oBrw := TWBrowse():New( NIL,NIL,NIL,NIL,, aCabec,,oDlg,,,,,,,,,,,,.T. ) 
	oBrw:Align := CONTROL_ALIGN_ALLCLIENT 
	oBrw:SetArray( aItens3 ) 
	oBrw:bLine := { || aItens3[ oBrw:nAT ] } 
	oBrw:bLDblClick := { || RetVAR_IX3(aItens3, oBrw:nAt), oDlg:End() } 

	@ 180,010 Button 'Ok' Size 20,10 of oDlg PIXEL Action {|| RetVAR_IX3(aItens3, oBrw:nAt),oDlg:End()}

	ACTIVATE MSDIALOG oDlg CENTERED 

	TRAB->(DBCLOSEAREA())
	Return(.t.) 

Static Function RetVAR_IX3(aItens3, nLinhaItem) 
DbSelectArea( "TRAB" ) 
DbGoTo( aItens3[nLinhaItem][4] ) 
JUR_IXB := TRAB->CAMPO //VAR_IXB variável pública de uso livre 
Return JUR_IXB 

Return()                  

//*********************************************************************************
Function JUSX3IA()
Local nX
Local aStru  := {}
Local cTabela :=M->NW8_CTABEL
Public JUR_IXB

If Empty(cTabela)
	Aviso("Tabela não informada","Preencher o campo Cód Tabela.",{"Ok"})
	JurIxb:=""
	Return .F.
Endif

acpos:=SMALLBRA()
aCabec := { "CAMPO", "DESCRICAO","TABELA" } 
aItensA := {} 

AADD(aStru,{ 'Campo' , 'C', 10, 0})
AADD(aStru,{ 'Desc' , 'C', 50, 0})
AADD(aStru,{ 'Tabela' , 'C',3, 0})

cArqTrab := CriaTrab( aStru, .T. )

dbUseArea(.T.,,cArqTrab,"TRAB",.F.,.F.)				
IndRegua( "TRAB", cArqTrab, "Campo" ) 	
dbSelectArea("TRAB")
DbSetOrder(1)			
DbGoTop()
nAt1 := aScan(aCpos, {|aX|  aX[1] == cTabela})

	For nX:=1 to len(aCpos[nat1][4])
		If FieldDic(aCpos[nat1][4][nX][1],2,cTabela)=="C" .And. !(FieldDic(aCpos[nat1][4][nX][1],13,cTabela)) .And. ;
	    FieldDic(aCpos[nat1][4][nX][1],19,cTabela) .And. ("_CCOMON" $ FieldDic(aCpos[nat1][4][nX][1],1,cTabela) .Or. "_CFCOR" $ FieldDic(aCpos[nat1][4][nX][1],1,cTabela))
    			RecLock('TRAB', .T.)
				TRAB->CAMPO:=aCpos[nat1][4][nX][1]
				TRAB->DESC:=aCpos[nat1][4][nX][6][1]
				TRAB->TABELA:=cTabela	
				TRAB->(MsUnlock()) 
				AAdd( aItensA, {TRAB->CAMPO, TRAB->DESC,TRAB->TABELA,RecNo() } ) 
		Endif
	Next

	DEFINE MSDIALOG oDlg TITLE 'CONSULTA PADRAO' FROM 000, 000 TO 400, 600 PIXEL STYLE DS_MODALFRAME
	oDlg:LESCCLOSE := .F.

	oBrw := TWBrowse():New( NIL,NIL,NIL,NIL,, aCabec,,oDlg,,,,,,,,,,,,.T. ) 
	oBrw:Align := CONTROL_ALIGN_ALLCLIENT 
	oBrw:SetArray( aItensA ) 
	oBrw:bLine := { || aItensA[ oBrw:nAT ] } 
	oBrw:bLDblClick := { || RetVAR_IXA(aItensA, oBrw:nAt), oDlg:End() } 

	@ 180,010 Button 'Ok' Size 20,10 of oDlg PIXEL Action {|| RetVAR_IXA(aItensA, oBrw:nAt),oDlg:End()}

	ACTIVATE MSDIALOG oDlg CENTERED 

	TRAB->(DBCLOSEAREA())
	Return(.t.) 

Static Function RetVAR_IXA(aItensA, nLinhaItem) 
DbSelectArea( "TRAB" ) 
DbGoTo( aItensA[nLinhaItem][4] ) 
JUR_IXB := TRAB->CAMPO //VAR_IXB variável pública de uso livre 
Return JUR_IXB 

Return()                  

