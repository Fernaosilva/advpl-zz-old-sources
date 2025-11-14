#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDJUR.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} UMJUR001
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  17/10/13
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UMJUR001( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := STR0004 //"usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := STR0005 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := STR0006 //"ocorram eventuais falhas, esse backup possa ser restaurado."
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.
Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

Private oMainWnd  := NIL
Private oProcess  := NIL

#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

__cInterNet := NIL
__lPYME     := .F.

Set Dele On

// Mensagens de Tela Inicial
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
aAdd( aSay, cDesc4 )
aAdd( aSay, cDesc5 )
//aAdd( aSay, cDesc6 )
//aAdd( aSay, cDesc7 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

If lAuto
	lOk := .T.
Else
	FormBatch(  cTitulo,  aSay,  aButton )
EndIf

If lOk
	If lAuto
		aMarcadas :={{ cEmpAmb, cFilAmb, "" }}
	Else
		aMarcadas := EscEmpresa()
	EndIf

	If !Empty( aMarcadas )
		If lAuto .OR. MsgNoYes( STR0007, cTitulo ) //"Confirma a atualização dos dicionários ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto  ) }, STR0008+" UMJUR001", STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

		If lAuto
			If lOk
				If !IsInCallStack("U_JURTO118")
					MsgStop( STR0011, "UMJUR001" ) //"Atualização Realizada."
				EndIf
				dbCloseAll()
			Else
				MsgStop( STR0011, "UMJUR001" ) //"Atualização não Realizada."
				dbCloseAll()
			EndIf
		Else
			If lOk
				Alert( STR0010 ) //"Atualização Concluída."
			Else
				Alert( STR0011 ) //"Atualização não Realizada."
			EndIf
		EndIf

		Else
			MsgStop( STR0011, "UMJUR001" ) //"Atualização não Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UMJUR001" ) //"Atualização não Realizada."

	EndIf

EndIf

Return lOk


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  17/10/13
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0012 + "(*.TXT)|*.txt|" //"Arquivos Texto"
Local   cTCBuild  := "TCGetBuild"
Local   cTexto    := ""
Local   cTopBuild := ""
Local   lOpen     := .F.
Local   lRet      := .T.
Local   nI        := 0
Local   nPos      := 0
Local   nRecno    := 0
Local   nX        := 0
Local   oDlg      := NIL
Local   oFont     := NIL
Local   oMemo     := NIL
Local cTxtSX2 := ""
Local cTxtSX3 := ""
Local cTxtDB  := ""
Local cTxtSX6 := ""
Local cTxtSX7 := ""
Local cTxtSX9 := ""
Local cTxtSIX := ""
Local cTxtSXB := ""



Private aArqUpd   := {}

If ( lOpen := MyOpenSm0(.T.) )

	dbSelectArea( "SM0" )
	dbGoTop()

	While !SM0->( EOF() )
		// Só adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
		EndIf
		SM0->( dbSkip() )
	End

	SM0->( dbCloseArea() )

	If lOpen

		For nI := 1 To Len( aRecnoSM0 )

			If !( lOpen := MyOpenSm0(.F.) )
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualização da empresa "###" não efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )
			
			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( STR0016 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos"
			cTxtSX2 += FSAtuSX2( .F. )
			
			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			cTxtSX3 += FSAtuSX3( .F. )		

			// Alteração física dos arquivos
			__SetX31Mode( .F. )

			If FindFunction(cTCBuild)
				cTopBuild := &cTCBuild.()
			EndIf

			For nX := 1 To Len( aArqUpd )

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND.;
						!aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
						TcInternal( 25, "CLOB" )
					EndIf
				EndIf

				If Select( aArqUpd[nX] ) > 0
					dbSelectArea( aArqUpd[nX] )
					dbCloseArea()
				EndIf

				X31UpdTable( aArqUpd[nX] )

				If __GetX31Error()
					Alert( __GetX31Trace() )
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
					cTexto += STR0023 + aArqUpd[nX] + CRLF //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX
			
			//------------------------------------
			// Atualiza a base de dados
			//------------------------------------
			oProcess:SetRegua1( 0 )
			cTxtDB +=  AlltoChar(FSAtuDB())
			
			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( STR0016 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos"
			cTxtSX2 += AlltoChar(FSAtuSX2())
			
			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			cTxtSX3 := AlltoChar(FSAtuSX3())		

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( STR0017 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de índices"
			cTxtSIX += AlltoChar(FSAtuSIX())
					
			oProcess:IncRegua1( STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de dados"
			oProcess:IncRegua2( STR0019 ) //"Atualizando campos/índices"
			
			For nX := 1 To Len( aArqUpd )

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND.;
						!aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
						TcInternal( 25, "CLOB" )
					EndIf
				EndIf

				If Select( aArqUpd[nX] ) > 0
					dbSelectArea( aArqUpd[nX] )
					dbCloseArea()
				EndIf

				X31UpdTable( aArqUpd[nX] )

				If __GetX31Error()
					Alert( __GetX31Trace() )
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
					cTexto += STR0023 + aArqUpd[nX] + CRLF //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX
			

			//------------------------------------
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de parâmetros"
			cTxtSX6 += AlltoChar(FSAtuSX6())
			
			//------------------------------------
			// Atualiza o dicionário SX7
			//------------------------------------
			oProcess:IncRegua1( STR0025 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de gatilhos"
			cTxtSX7 += AlltoChar(FSAtuSX7( ))

			//------------------------------------
			// Atualiza o dicionário SX9
			//------------------------------------
			oProcess:IncRegua1( STR0029 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de relacionamentos"
			cTxtSX9 += AlltoChar(FSAtuSX9( ))

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( STR0027 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
			cTxtSXB := AlltoChar(FSAtuSXB( ))		
				
			
			//------------------------------------
			// Atualiza a base de dados
			//------------------------------------
			JA158AAsj()

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0032 + CRLF //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0033 + CRLF //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0034 + cEmpAnt + "/" + cFilAnt  + CRLF //" Empresa / Filial...: "
			cAux += STR0035 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Empresa.......: "
			cAux += STR0036 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Filial........: "
			cAux += STR0037 + DtoC( dDataBase )  + CRLF //" DataBase...........: "
			cAux += STR0038 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Ínicio.: "
			cAux += STR0039 + GetEnvServer()  + CRLF //" Environment........: "
			cAux += STR0040 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
			cAux += STR0041 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "
			cAux += STR0042 + GetVersao(.T.)  + CRLF //" Versão.............: "
			cAux += STR0043 + __cUserId + " " +  cUserName + CRLF //" Usuário TOTVS .....: "
			cAux += STR0044 + GetComputerName() + CRLF //" Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += STR0045 + CRLF //" Dados Thread"
				cAux += " --------------------"  + CRLF
				cAux += STR0046 + aInfo[nPos][1] + CRLF //" Usuário da Rede....: "
				cAux += STR0047 + aInfo[nPos][2] + CRLF //" Estação............: "
				cAux += STR0048 + aInfo[nPos][5] + CRLF //" Programa Inicial...: "
				cAux += STR0039 + aInfo[nPos][6] + CRLF //" Environment........: "
				cAux += STR0049 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF //" Conexão............: "
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0050 + DtoC( Date() ) + " / " + Time()  + CRLF //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto := cTexto + cTxtSX2 +  cTxtSX3 +  cTxtDB +  cTxtSX6 +  cTxtSX7 +  cTxtSX9 +  cTxtSIX + cTxtSXB
			
			If !lAuto
				cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )
	
				Define Font oFont Name "Mono AS" Size 5, 12
	
				Define MsDialog oDlg Title STR0051 From 3, 0 to 340, 417 Pixel //"Atualização concluida."
	
				@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
				oMemo:bRClicked := { || AllwaysTrue() }
				oMemo:oFont     := oFont
	
				Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
				Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
				MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel
	
				Activate MsDialog oDlg Center
			Else
				AutoGrLog(cTexto)
			EndIf

		EndIf

	EndIf

Else

	lRet := .F.

EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  12/11/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2( lExist )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0
Local cTexto    := ""
Default lExist := .T.

cTexto  += STR0055 + " SX2" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )


If lExist
//
// Tabela NVJ
//
aAdd( aSX2, { ;
	'NVJ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NVJ'+cEmpr																, ; //X2_ARQUIVO
	'Tipo Assunto X Usuário'												, ; //X2_NOME
	'Tipo Asunto vs Usuario'												, ; //X2_NOMESPA
	'Tp.Subject x User'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	76																		} ) //X2_MODULO
	
Endif

//
// Tabela NYB
//
aAdd( aSX2, { ;
	'NYB'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NYB'+cEmpr																, ; //X2_ARQUIVO
	'TIPOS DE ASSUNTOS JURIDICOS'											, ; //X2_NOME
	'TIPOS DE ASSUNTOS JURIDICOS'											, ; //X2_NOMESPA
	'TIPOS DE ASSUNTOS JURIDICOS'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NYB_FILIAL+NYB_COD'													, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela NYC
//
aAdd( aSX2, { ;
	'NYC'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NYC'+cEmpr																, ; //X2_ARQUIVO
	'ASSUNTOS JURIDICOS X GUIAS'											, ; //X2_NOME
	'ASSUNTOS JURIDICOS X GUIAS'											, ; //X2_NOMESPA
	'ASSUNTOS JURIDICOS X GUIAS'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NYC_FILIAL+NYC_CTPASJ+NYC_TABELA'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela NYD
//
aAdd( aSX2, { ;
	'NYD'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NYD'+cEmpr																, ; //X2_ARQUIVO
	'EXCECOES CAMPOS'														, ; //X2_NOME
	'EXCECOES CAMPOS'														, ; //X2_NOMESPA
	'EXCECOES CAMPOS'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NYD_FILIAL+NYD_CTPASJ+NYD_CAMPO'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO
	
//
// Tabela NYE
//
aAdd( aSX2, { ;
	'NYE'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NYE'+cEmpr																, ; //X2_ARQUIVO
	'TABELAS CONFIG GRID PESQUISA'											, ; //X2_NOME
	'TABELAS CONFIG GRID PESQUISA'											, ; //X2_NOMESPA
	'TABELAS CONFIG GRID PESQUISA'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NYE_FILIAL+NYE_CPESQ+NYE_TABELA+NYE_APELID'							, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela NYF
//
aAdd( aSX2, { ;
	'NYF'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NYF'+cEmpr																, ; //X2_ARQUIVO
	'TABELAS RELAC CONFIG GRID PESQ'										, ; //X2_NOME
	'I'																		, ; //X2_NOMESPA
	'TABELAS RELAC CONFIG GRID PESQ'										, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NYF_FILIAL+NYF_CTABPR+NYF_TABELA+NYF_APELID'							, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela NYG
//
aAdd( aSX2, { ;
	'NYG'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NYG'+cEmpr																, ; //X2_ARQUIVO
	'CAMPOS CONFIG GRID PESQUISA'											, ; //X2_NOME
	'CAMPOS CONFIG GRID PESQUISA'											, ; //X2_NOMESPA
	'CAMPOS CONFIG GRID PESQUISA'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NYG_FILIAL+NYG_CTABPR+NYG_CTABRE+NYG_CAMPO'							, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO	

//
// Tabela NYH
//
aAdd( aSX2, { ;
	'NYH'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NYH'+cEmpr																, ; //X2_ARQUIVO
	'ORDEM DOS CAMPOS NO GRID'												, ; //X2_NOME
	'ORDEM DOS CAMPOS NO GRID'												, ; //X2_NOMESPA
	'ORDEM DOS CAMPOS NO GRID'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NYH_FILIAL+NYH_CPESQ+NYH_APELID+NYH_CAMPO'								, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO	

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0056 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0057 + aSX2[nI][1] + CRLF //"Foi incluída a tabela "
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			EndIf

			cTexto += STR0058 + aSX2[nI][1] + CRLF //"Foi alterada a chave única da tabela "
		EndIf

	EndIf

Next nI

cTexto += CRLF + STR0060 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return cTexto


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  17/10/13
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3( lVirtual )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local lTodosNao := .F.
Local lTodosSim := Iif(IsInCallStack("U_JURTO118"), .T., .F.)
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cTexto    := ""
Default lVirtual :=.T.

cTexto  += STR0055 + " SX3" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   , ;
             "X3_AGRUP" }

//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//

//
// Campos Tabela NT2
//
aAdd( aSX3, { ;
	{ 'NT2'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NT2_CAJURI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cód Assunto'															, .F. }, ; //X3_TITULO
	{ 'Cod Asunto'															, .F. }, ; //X3_TITSPA
	{ 'Subj.Code'															, .F. }, ; //X3_TITENG
	{ 'Cód Assunto Jurídico'												, .F. }, ; //X3_DESCRIC
	{ 'Cod Asunto Juridico'													, .F. }, ; //X3_DESCSPA
	{ 'Legal Subject Code'													, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ "(ExistCpo('NSZ',M->NT2_CAJURI,1).And.JurValTpAs(M->NT2_CAJURI) .and. J162VTPAS('3'))", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'JA098CAJUR()'														, .F. }, ; //X3_RELACAO
	{ 'JURNSZ'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ 'JA098HABCJ()'														, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '035'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NT4
//
aAdd( aSX3, { ;
	{ 'NT4'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NT4_CAJURI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cód Ass Jur'															, .F. }, ; //X3_TITULO
	{ 'Cod As Jur'															, .F. }, ; //X3_TITSPA
	{ 'Legal M Code'														, .F. }, ; //X3_TITENG
	{ 'Código Assunto Jurídico'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo Asunto Juridico'												, .F. }, ; //X3_DESCSPA
	{ 'Legal Matter  Code'													, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ "ExistCpo('NSZ',M->NT4_CAJURI,1).And.JurValTpAs(M->NT4_CAJURI).And.J162VTPAS('4')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'JA100CAJUR()'														, .F. }, ; //X3_RELACAO
	{ 'JURNSZ'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ 'J100HABCAJ()'														, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '035'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NTA
//
aAdd( aSX3, { ;
	{ 'NTA'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NTA_CAJURI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cód Ass Jur'															, .F. }, ; //X3_TITULO
	{ 'Cod As Jur'															, .F. }, ; //X3_TITSPA
	{ 'Legal Mat Cd'														, .F. }, ; //X3_TITENG
	{ 'Código Assunto Jurídico'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo Asunto Juridico'												, .F. }, ; //X3_DESCSPA
	{ 'Legal Matter Code'													, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ "ExistCpo('NSZ',M->NTA_CAJURI,1).And.JurValTpAs(M->NTA_CAJURI).And.J162VTPAS('2')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'JA106CAJUR()'														, .F. }, ; //X3_RELACAO
	{ 'JURNSZ'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ 'J106HABCAJ()'														, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '035'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	
//
// Campos Tabela NVA
//
aAdd( aSX3, { ;
	{ 'NVA'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NVA_CPESQ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITULO
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITSPA
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITENG
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCRIC
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCSPA
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Vazio().OR.ExistCPO("NVG",M->NVA_CPESQ)'								, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NVGCPE'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'NVA'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NVA_TIPO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo'																, .T. }, ; //X3_TITULO
	{ 'Tipo'																, .T. }, ; //X3_TITSPA
	{ 'Type'																, .T. }, ; //X3_TITENG
	{ 'Tipo da Pesquisa'													, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Investig.'													, .T. }, ; //X3_DESCSPA
	{ 'Search Type'															, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("1234")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '#LstPesq()'															, .T. }, ; //X3_CBOX
	{ '#LstPesq()'															, .T. }, ; //X3_CBOXSPA
	{ '#LstPesq()'															, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NVG
//
aAdd( aSX3, { ;
	{ 'NVG'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NVG_CPESQ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITULO
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITSPA
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITENG
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCRIC
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCSPA
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ 'IIF(INCLUI,GETSXENUM("NVG","NVG_CPESQ"),"")'							, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }} ) //X3_PYME
	
aAdd( aSX3, { ;
	{ 'NVG'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NVG_DESC'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 50																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Descricao'															, .F. }, ; //X3_TITULO
	{ 'Descripcion'															, .F. }, ; //X3_TITSPA
	{ 'Description'															, .F. }, ; //X3_TITENG
	{ 'Descricao'															, .F. }, ; //X3_DESCRIC
	{ 'Descripcion'															, .F. }, ; //X3_DESCSPA
	{ 'Description'															, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

/*aAdd( aSX3, { ;
	{ 'NVG'																	, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NVG_CCAMPO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 9																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cod. Campo'															, .F. }, ; //X3_TITULO
	{ 'Cod. Campo'															, .F. }, ; //X3_TITSPA
	{ 'Field Code'															, .F. }, ; //X3_TITENG
	{ 'Codigo do Campo'														, .F. }, ; //X3_DESCRIC
	{ 'Codigo del Campo'													, .F. }, ; //X3_DESCSPA
	{ 'Field Code'															, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ "ExistCpo('NVH',M->NVH_COD,1)"										, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NVG'																	, .F. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NVG_SUGEST'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 50																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Sugestao'															, .F. }, ; //X3_TITULO
	{ 'Sugerencia'															, .F. }, ; //X3_TITSPA
	{ 'Suggestion'															, .F. }, ; //X3_TITENG
	{ 'Sugestao dos Campos'													, .F. }, ; //X3_DESCRIC
	{ 'Sugerencia de los Campos'											, .F. }, ; //X3_DESCSPA
	{ 'Field Suggestion'													, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NVG'																	, .F. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'NVG_ENABLE'															, .F. }, ; //X3_CAMPO
	{ 'L'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Habilitado?'															, .F. }, ; //X3_TITULO
	{ '¿Habilitado?'														, .F. }, ; //X3_TITSPA
	{ 'Enabled?'															, .F. }, ; //X3_TITENG
	{ 'Habilitado?'															, .F. }, ; //X3_DESCRIC
	{ '¿Habilitado?'														, .F. }, ; //X3_DESCSPA
	{ 'Enabled?'															, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ '.T.'																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NVG'																	, .F. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'NVG_VISIVE'															, .F. }, ; //X3_CAMPO
	{ 'L'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cpo Visivel?'														, .F. }, ; //X3_TITULO
	{ '¿Cpo Visibl?'														, .F. }, ; //X3_TITSPA
	{ 'Visible Fld?'														, .F. }, ; //X3_TITENG
	{ 'Campo Visivel?'														, .F. }, ; //X3_DESCRIC
	{ '¿Campo Visible?'														, .F. }, ; //X3_DESCSPA
	{ 'Visible Field?'														, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ '.T.'																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NVG'																	, .F. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'NVG_TPPESQ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Tipo Pesq.'															, .F. }, ; //X3_TITULO
	{ 'Tipo Invest.'														, .F. }, ; //X3_TITSPA
	{ 'Search Tp'															, .F. }, ; //X3_TITENG
	{ 'Tipo de Pesquisa'													, .F. }, ; //X3_DESCRIC
	{ 'Tipo de Investigacion'												, .F. }, ; //X3_DESCSPA
	{ 'Type of Search'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '#LstPesq()'															, .F. }, ; //X3_CBOX
	{ '#LstPesq()'															, .F. }, ; //X3_CBOXSPA
	{ '#LstPesq()'															, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
*/
//
// Campos Tabela NVJ
//
aAdd( aSX3, { ;
	{ 'NVJ'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NVJ_CPESQ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITULO
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITSPA
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITENG
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCRIC
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCSPA
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Vazio().OR.(ExistCPO("NVG",M->NVJ_CPESQ))'							, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NVGCPE'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NVK
//
aAdd( aSX3, { ;
	{ 'NVK'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NVK_CPESQ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITULO
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITSPA
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITENG
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCRIC
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCSPA
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Vazio().OR.(ExistCPO("NVG",M->NVK_CPESQ,1))'							, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NVGCPE'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP


//
// Campos Tabela NYB
//
aAdd( aSX3, { ;
	{ 'NYB'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NYB_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ; //X3_DESCSPA
	{ 'Branch of the System'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYB'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NYB_COD'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Codigo'																, .T. }, ; //X3_TITULO
	{ 'Codigo'																, .T. }, ; //X3_TITSPA
	{ 'Codigo'																, .T. }, ; //X3_TITENG
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCRIC
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCSPA
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistChav('NYB',M->NYB_COD,1).AND.M->NYB_COD>'050'"					, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ 'JA158NEWCPQ()'														, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'IIF(INCLUI, .F. , .F.)'												, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYB'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NYB_DESC'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descricao'															, .T. }, ; //X3_TITULO
	{ 'Descricao'															, .T. }, ; //X3_TITSPA
	{ 'Descricao'															, .T. }, ; //X3_TITENG
	{ 'Descricao tipo'														, .T. }, ; //X3_DESCRIC
	{ 'Descricao tipo'														, .T. }, ; //X3_DESCSPA
	{ 'Descricao tipo'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ "IIF(!INCLUI,IIF(M->NYB_COD<='050',.F.,.T.),.T.)"						, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYB'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NYB_CORIG'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Origem'																, .T. }, ; //X3_TITULO
	{ 'Origem'																, .T. }, ; //X3_TITSPA
	{ 'Origem'																, .T. }, ; //X3_TITENG
	{ 'Codigo Tipo Origem'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo Tipo Origem'													, .T. }, ; //X3_DESCSPA
	{ 'Codigo Tipo Origem'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "Vazio().Or.(M->NYB_CORIG>='001'.And.M->NYB_CORIG<='050'.And.ExistCpo('NYB',M->NYB_CORIG,1))", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NYB'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ "(INCLUI) .AND. (M->NYB_COD > '050')"																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'NYB'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NYB_DORIG'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descricao'															, .T. }, ; //X3_TITULO
	{ 'Descricao'															, .T. }, ; //X3_TITSPA
	{ 'Descricao'															, .T. }, ; //X3_TITENG
	{ 'Descricao tipo origem'												, .T. }, ; //X3_DESCRIC
	{ 'Descricao tipo origem'												, .T. }, ; //X3_DESCSPA
	{ 'Descricao tipo origem'												, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ 'IIF(!INCLUI, JurGetDados(' + DUPLAS  + 'NYB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ')+NYB->NYB_CORIG,' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')', .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ 'JurGetDados("NYB",1,XFILIAL("NYB")+ NYB->NYB_CORIG,"NYB_DESC")'		, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NYC
//
aAdd( aSX3, { ;
	{ 'NYC'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NYC_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ; //X3_DESCSPA
	{ 'Branch of the System'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYC'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NYC_CTPASJ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod Tipo'															, .T. }, ; //X3_TITULO
	{ 'Cod Tipo'															, .T. }, ; //X3_TITSPA
	{ 'Cod Tipo'															, .T. }, ; //X3_TITENG
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCRIC
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCSPA
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NYB',M->NYC_CTPASJ,1)"										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYC'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NYC_TABELA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tabela'																, .T. }, ; //X3_TITULO
	{ 'Tabela'																, .T. }, ; //X3_TITSPA
	{ 'Tabela'																, .T. }, ; //X3_TITENG
	{ 'Tabela'																, .T. }, ; //X3_DESCRIC
	{ 'Tabela'																, .T. }, ; //X3_DESCSPA
	{ 'Tabela'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Vazio().OR.JA158VlNYC()'												, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NYCSX2'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYC'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NYC_DTABEL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 30																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descricao'															, .T. }, ; //X3_TITULO
	{ 'Descricao'															, .T. }, ; //X3_TITSPA
	{ 'Descricao'															, .T. }, ; //X3_TITENG
	{ 'Descricao Tabela'													, .T. }, ; //X3_DESCRIC
	{ 'Descricao Tabela'													, .T. }, ; //X3_DESCSPA
	{ 'Descricao Tabela'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ 'IF(!INCLUI,JURGETDADOS(' + DUPLAS  + 'SX2' + DUPLAS  + ',1,NYC->NYC_TABELA,' + DUPLAS  + 'X2_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')', .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NYD
//
aAdd( aSX3, { ;
	{ 'NYD'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NYD_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ; //X3_DESCSPA
	{ 'Branch of the System'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYD'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NYD_CAMPO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Campo'																, .T. }, ; //X3_TITULO
	{ 'Campo'																, .T. }, ; //X3_TITSPA
	{ 'Campo'																, .T. }, ; //X3_TITENG
	{ 'Campo'																, .T. }, ; //X3_DESCRIC
	{ 'Campo'																, .T. }, ; //X3_DESCSPA
	{ 'Campo'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Vazio().OR.(JurExistSX3(M->NYD_CAMPO).And.JA158VlNYD())'				, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NYD'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYD'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NYD_DCAMPO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 12																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descricao'															, .T. }, ; //X3_TITULO
	{ 'Descricao'															, .T. }, ; //X3_TITSPA
	{ 'Descricao'															, .T. }, ; //X3_TITENG
	{ 'Descricao'															, .T. }, ; //X3_DESCRIC
	{ 'Descricao'															, .T. }, ; //X3_DESCSPA
	{ 'Descricao'															, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ "IIF( !INCLUI, RETTITLE( NYD->NYD_CAMPO ), '' )"						, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYD'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NYD_CTPASJ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod. Tipo'															, .T. }, ; //X3_TITULO
	{ 'Cod. Tipo'															, .T. }, ; //X3_TITSPA
	{ 'Cod. Tipo'															, .T. }, ; //X3_TITENG
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCRIC
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCSPA
	{ 'Codigo Tipo'															, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Vazio().OR.(ExistCPO("NYB",M->NYD_CTPASJ))'							, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NSZ
//
aAdd( aSX3, { ;
	{ 'NSZ'																	, .F. }, ; //X3_ARQUIVO
	{ '06'																	, .F. }, ; //X3_ORDEM
	{ 'NSZ_TIPOAS'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cod Assunto'															, .F. }, ; //X3_TITULO
	{ 'Cod Asunto'															, .F. }, ; //X3_TITSPA
	{ 'Subject Code'														, .F. }, ; //X3_TITENG
	{ 'Codigo do tipo de assunto'											, .F. }, ; //X3_DESCRIC
	{ 'Codigo del tipo de asunto'											, .F. }, ; //X3_DESCSPA
	{ 'Subject Type Code'													, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ 'ExistCPO("NYB",M->NSZ_TIPOAS,1)'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "IF( (ISINCALLSTACK( 'JURA162' ) .And. INCLUI) , cTipoAJ, IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cTipoAJ, '' ))", .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ 'EMPTY(M->NSZ_TIPOAS)'												, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

If lVirtual

aAdd( aSX3, { ;
	{ 'NSZ'																	, .F. }, ; //X3_ARQUIVO
	{ '07'																	, .F. }, ; //X3_ORDEM
	{ 'NSZ_DTIPAS'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Assunto'																, .F. }, ; //X3_TITULO
	{ 'Asunto'																, .F. }, ; //X3_TITSPA
	{ 'Subject'																, .F. }, ; //X3_TITENG
	{ 'Descrição tipo de assunto'											, .F. }, ; //X3_DESCRIC
	{ 'Descrip tipo de asunto'												, .F. }, ; //X3_DESCSPA
	{ 'Subject type description'											, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ')+NSZ->NSZ_TIPOAS,' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')', .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'V'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

Endif	

//
// Campos Tabela NUZ
//
aAdd( aSX3, { ;
	{ 'NUZ'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NUZ_CAMPO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Campo'																, .F. }, ; //X3_TITULO
	{ 'Campo'																, .F. }, ; //X3_TITSPA
	{ 'Field'																, .F. }, ; //X3_TITENG
	{ 'Campo'																, .F. }, ; //X3_DESCRIC
	{ 'Campo'																, .F. }, ; //X3_DESCSPA
	{ 'Field'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio().OR.(JurExistSX3(M->NUZ_CAMPO).And.JA158VlNUZ())'				, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NUZ'																	, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ; //X3_RESERV
	{ '0'																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NUZ'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NUZ_CTAJUR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cod Assunto'															, .F. }, ; //X3_TITULO
	{ 'Cod Tema'															, .F. }, ; //X3_TITSPA
	{ 'Subject Code'														, .F. }, ; //X3_TITENG
	{ 'Codigo Tipo de Assunto'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo Tipo de Tema'													, .F. }, ; //X3_DESCSPA
	{ 'Subject Type Code'													, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ 'Vazio().OR.(ExistCPO("NYB",M->NUZ_CTAJUR).AND.ExistChav("NUZ",M->NUZ_CAMPO+M->NUZ_CTAJUR,1))', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NUZ'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NUZ_DESCPO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 12																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Descricao'															, .F. }, ; //X3_TITULO
	{ 'Descricao'															, .F. }, ; //X3_TITSPA
	{ 'Descricao'															, .F. }, ; //X3_TITENG
	{ 'Descricao Campo'														, .F. }, ; //X3_DESCRIC
	{ 'Descricao Campo'														, .F. }, ; //X3_DESCSPA
	{ 'Descricao Campo'														, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "IIF( !INCLUI, RETTITLE( NUZ->NUZ_CAMPO ), '' )"						, .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ 'RetTitle(NUZ->NUZ_CAMPO)'											, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

If lVirtual

aAdd( aSX3, { ;
	{ 'NUZ'																	, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .F. }, ; //X3_ORDEM
	{ 'NUZ_DTAJUR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 50																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Desc Assunto'														, .F. }, ; //X3_TITULO
	{ 'Desc Tema'															, .F. }, ; //X3_TITSPA
	{ 'Subject Desc'														, .F. }, ; //X3_TITENG
	{ 'Descricao Tipo Assunto'												, .F. }, ; //X3_DESCRIC
	{ 'Descripcion Tipo Tema'												, .F. }, ; //X3_DESCSPA
	{ 'Subject Type Description'											, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'IIF(!INCLUI, POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ')+NUZ->NUZ_CTAJUR,' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')', .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'V'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ 'Posicione("NYB",1,xFilial("NYB")+NUZ->NUZ_CTAJUR,"NYB_DESC")'		, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

Endif

If lVirtual
//
// Campos Tabela NVA
//
aAdd( aSX3, { ;
	{ 'NVA'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NVA_PESQ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 50																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Pesquisa'															, .F. }, ; //X3_TITULO
	{ 'Pesquisa'															, .F. }, ; //X3_TITSPA
	{ 'Pesquisa'															, .F. }, ; //X3_TITENG
	{ 'Descricao da Pesquisa'												, .F. }, ; //X3_DESCRIC
	{ 'Descricao da Pesquisa'												, .F. }, ; //X3_DESCSPA
	{ 'Descricao da Pesquisa'												, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NVG',1,XFILIAL('NVG')+NVA->NVA_CPESQ,'NVG_DESC'),'')", .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ "POSICIONE('NVG',1,XFILIAL('NVG')+NVA->NVA_CPESQ,'NVG_DESC')"			, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	
Endif

//
// Campos Tabela NVJ
//
aAdd( aSX3, { ;
	{ 'NVJ'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NVJ_CASJUR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cod Assunto'															, .F. }, ; //X3_TITULO
	{ 'Cod Tema'															, .F. }, ; //X3_TITSPA
	{ 'Subject Code'														, .F. }, ; //X3_TITENG
	{ 'Codigo Tipo de Assunto'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo Tipo de Tema'													, .F. }, ; //X3_DESCSPA
	{ 'Subject Type Code'													, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ 'Vazio().OR.(ExistCPO("NYB",M->NVJ_CASJUR).AND.ExistChav("NVJ",M->NVJ_CASJUR+M->NVJ_CPESQ,1))', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

If lVirtual

aAdd( aSX3, { ;
	{ 'NVJ'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NVJ_DASJUR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 100																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Desc Assunto'														, .F. }, ; //X3_TITULO
	{ 'Desc Asunto'															, .F. }, ; //X3_TITSPA
	{ 'Subj. Desc.'															, .F. }, ; //X3_TITENG
	{ 'Descricao Tipo Assunto'												, .F. }, ; //X3_DESCRIC
	{ 'Descripcion Tipo Asunto'												, .F. }, ; //X3_DESCSPA
	{ 'Descr. of Subject Type'												, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ')+NVJ->NVJ_CASJUR,' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')', .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'V'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ 'Posicione("NYB",1,xFilial("NYB")+NVJ->NVJ_CASJUR,"NYB_DESC")'		, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

Endif

iF lVirtual

aAdd( aSX3, { ;
	{ 'NVJ'																	, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NVJ_PESQUI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 50																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Pesquisa'															, .F. }, ; //X3_TITULO
	{ 'Pesquisa'															, .F. }, ; //X3_TITSPA
	{ 'Pesquisa'															, .F. }, ; //X3_TITENG
	{ 'Pesquisa'															, .F. }, ; //X3_DESCRIC
	{ 'Pesquisa'															, .F. }, ; //X3_DESCSPA
	{ 'Pesquisa'															, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NVG',1,XFILIAL('NVG')+NVJ->NVJ_CPESQ,'NVG_DESC'),'')", .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ "POSICIONE('NVG',1,XFILIAL('NVG')+NVJ->NVJ_CPESQ,'NVG_DESC')"			, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NVK
//
aAdd( aSX3, { ;
	{ 'NVK'																	, .F. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NVK_PESQ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 50																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Pesquisa'															, .F. }, ; //X3_TITULO
	{ 'Pesquisa'															, .F. }, ; //X3_TITSPA
	{ 'Pesquisa'															, .F. }, ; //X3_TITENG
	{ 'Descricao da Pesquisa'												, .F. }, ; //X3_DESCRIC
	{ 'Descricao da Pesquisa'												, .F. }, ; //X3_DESCSPA
	{ 'Descricao da Pesquisa'												, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NVG',1,XFILIAL('NVG')+NVK->NVK_CPESQ,'NVG_DESC'),'')", .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ "POSICIONE('NVG',1,XFILIAL('NVG')+NVK->NVK_CPESQ,'NVG_DESC')"			, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	
Endif

aAdd( aSX3, { ;
	{ 'NVK'																	, .F. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'NVK_CCORR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cód Corresp'															, .F. }, ; //X3_TITULO
	{ 'Cód Corresp'															, .F. }, ; //X3_TITSPA
	{ 'Rel.Code'															, .F. }, ; //X3_TITENG
	{ 'Código Correspondente'												, .F. }, ; //X3_DESCRIC
	{ 'Cod.Correspondiente'													, .F. }, ; //X3_DESCSPA
	{ 'Related Code'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "ExistCpo('SA2',M->NVK_CCORR,1).Or.Vazio()"							, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'SA2NUQ'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '001'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NVK'																	, .F. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'NVK_CLOJA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Loja Corresp'														, .F. }, ; //X3_TITULO
	{ 'Tienda Corre'														, .F. }, ; //X3_TITSPA
	{ 'Rel.Unit'															, .F. }, ; //X3_TITENG
	{ 'Loja Correspondente'													, .F. }, ; //X3_DESCRIC
	{ 'TiendaCorrespondiente'												, .F. }, ; //X3_DESCSPA
	{ 'Related Unit'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "(ExistCpo('SA2',FWFldGet('NVK_CCORR')+FWFldGet('NVK_CLOJA')).AND.JurValSA2('NVK_CCORR','NVK_CLOJA')).Or.Vazio()", .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '002'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NVK'																	, .F. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'NVK_DCORR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome'																, .F. }, ; //X3_TITULO
	{ 'Nombre'																, .F. }, ; //X3_TITSPA
	{ 'Name'																, .F. }, ; //X3_TITENG
	{ 'Nome Correspondente'													, .F. }, ; //X3_DESCRIC
	{ 'Nombre Correspondiente'												, .F. }, ; //X3_DESCSPA
	{ 'Related Name'														, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "IF(!INCLUI,Posicione('SA2',1,xFilial('SA2')+NVK->NVK_CCORR+NVK-> NVK_CLOJA,'A2_NOME'),'')", .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'V'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ "Posicione('SA2',1,xFilial('SA2')+NVK->NVK_CCORR+NVK-> NVK_CLOJA,'A2_NOME')", .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	
//
// Campos Tabela NVL
//
aAdd( aSX3, { ;
	{ 'NVL'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NVL_CTIPOA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cód Tipo Ass'														, .F. }, ; //X3_TITULO
	{ 'Cód Tipo Asi'														, .F. }, ; //X3_TITSPA
	{ 'SubjTypeCode'														, .F. }, ; //X3_TITENG
	{ 'Código do tipo de assunto'											, .F. }, ; //X3_DESCRIC
	{ 'Código Tipo Asunto'													, .F. }, ; //X3_DESCSPA
	{ 'Code of Subject Type'												, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ 'Vazio().OR.(ExistCPO("NYB",M->NVL_CTIPOA).AND.ExistChav("NVL",FwFldGet("NQY_COD")+M->NVL_CTIPOA,1))', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NYBALL'																, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

If lVirtual

aAdd( aSX3, { ;
	{ 'NVL'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NVL_DTIPOA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 50																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Desc Tipo A'															, .F. }, ; //X3_TITULO
	{ 'Des.Tip.Asun'														, .F. }, ; //X3_TITSPA
	{ 'Type A Desc'															, .F. }, ; //X3_TITENG
	{ 'Desc do Tipo de Assunto'												, .F. }, ; //X3_DESCRIC
	{ 'Descr.Tipo de Asunto'												, .F. }, ; //X3_DESCSPA
	{ 'Desc of Subject Type'												, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ')+NVL->NVL_CTIPOA,' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')', .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ 'POSICIONE("NYB",1,XFILIAL("NYB")+NVL->NVL_CTIPOA,"NYB_DESC")'		, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

Endif

//
// Campos Tabela NVH
//
aAdd( aSX3, { ;
	{ 'NVH'																	, .T. }, ; //X3_ARQUIVO
	{ '11'																	, .T. }, ; //X3_ORDEM
	{ 'NVH_F3MULT'															, .T. }, ; //X3_CAMPO
	{ 'L'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'F3 múltiplo?'														, .T. }, ; //X3_TITULO
	{ 'F3 múltiplo?'														, .T. }, ; //X3_TITSPA
	{ 'F3 múltiplo?'														, .T. }, ; //X3_TITENG
	{ 'F3 com retorno múltiplo?'											, .T. }, ; //X3_DESCRIC
	{ 'F3 com retorno múltiplo?'											, .T. }, ; //X3_DESCSPA
	{ 'F3 com retorno múltiplo?'											, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NVH'																	, .F. }, ; //X3_ARQUIVO
	{ '12'																	, .T. }, ; //X3_ORDEM
	{ 'NVH_TPPESQ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Tipo Pesq'															, .F. }, ; //X3_TITULO
	{ 'Tipo Invest'															, .F. }, ; //X3_TITSPA
	{ 'Search Type'															, .F. }, ; //X3_TITENG
	{ 'Tipo de Pesquisa'													, .F. }, ; //X3_DESCRIC
	{ 'Tipo de Investigacion'												, .F. }, ; //X3_DESCSPA
	{ 'Type of Search'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '#LstPesq()'															, .F. }, ; //X3_CBOX
	{ '#LstPesq()'															, .F. }, ; //X3_CBOXSPA
	{ '#LstPesq()'															, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	

//
// Campos Tabela NYE
//
aAdd( aSX3, { ;
	{ 'NYE'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NYE_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ; //X3_DESCSPA
	{ 'Branch of the System'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYE'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NYE_COD'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Codigo'																, .T. }, ; //X3_TITULO
	{ 'Codigo'																, .T. }, ; //X3_TITSPA
	{ 'Codigo'																, .T. }, ; //X3_TITENG
	{ 'Codigo Sequencial'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo Sequencial'													, .T. }, ; //X3_DESCSPA
	{ 'Codigo Sequencial'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NVG',M->NYE_CPESQ,1)"										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ 'GETSXENUM("NYE","NYE_COD")'											, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYE'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NYE_CPESQ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITULO
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITSPA
	{ 'Cod Pesquisa'														, .T. }, ; //X3_TITENG
	{ 'Codigo'																, .T. }, ; //X3_DESCRIC
	{ 'Codigo'																, .T. }, ; //X3_DESCSPA
	{ 'Codigo'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NVG', M->NYE_CPESQ, 1)"									, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ "IIF(INCLUI,J160getPesq(),'')"										, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYE'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NYE_TABELA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tabela'																, .T. }, ; //X3_TITULO
	{ 'Tabela'																, .T. }, ; //X3_TITSPA
	{ 'Tabela'																, .T. }, ; //X3_TITENG
	{ 'Tabela'																, .T. }, ; //X3_DESCRIC
	{ 'Tabela'																, .T. }, ; //X3_DESCSPA
	{ 'Tabela'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYE'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NYE_DTABEL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 30																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descricao'															, .T. }, ; //X3_TITULO
	{ 'Descricao'															, .T. }, ; //X3_TITSPA
	{ 'Descricao'															, .T. }, ; //X3_TITENG
	{ 'Descricao tabela'													, .T. }, ; //X3_DESCRIC
	{ 'Descricao tabela'													, .T. }, ; //X3_DESCSPA
	{ 'Descricao tabela'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ 'IF(!INCLUI,POSICIONE("SX2",1,NYE->NYE_TABELA,"X2_NOME"),"")'			, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ 'POSICIONE("SX2",1,NYE->NYE_TABELA,"X2_NOME")'						, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYE'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NYE_APELID'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Apelido'																, .T. }, ; //X3_TITULO
	{ 'Apelido'																, .T. }, ; //X3_TITSPA
	{ 'Apelido'																, .T. }, ; //X3_TITENG
	{ 'Apelido Tabela'														, .T. }, ; //X3_DESCRIC
	{ 'Apelido Tabela'														, .T. }, ; //X3_DESCSPA
	{ 'Apelido Tabela'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistChav('NYE',M->NYE_CPESQ+M->NYE_TABELA+M->NYE_APELID,1)"			, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NYF
//
aAdd( aSX3, { ;
	{ 'NYF'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NYF_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ; //X3_DESCSPA
	{ 'Branch of the System'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYF'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NYF_CTABPR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Codigo'																, .T. }, ; //X3_TITULO
	{ 'Codigo'																, .T. }, ; //X3_TITSPA
	{ 'Codigo'																, .T. }, ; //X3_TITENG
	{ 'Codigo Tabela Principal'												, .T. }, ; //X3_DESCRIC
	{ 'Codigo Tabela Principal'												, .T. }, ; //X3_DESCSPA
	{ 'Codigo Tabela Principal'												, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NYE',M->NYF_CTABPR,3)"										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYF'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NYF_COD'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Codigo'																, .T. }, ; //X3_TITULO
	{ 'Codigo'																, .T. }, ; //X3_TITSPA
	{ 'Codigo'																, .T. }, ; //X3_TITENG
	{ 'Codigo Sequencial'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo Sequencial'													, .T. }, ; //X3_DESCSPA
	{ 'Codigo Sequencial'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYF'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NYF_TABELA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tabela'																, .T. }, ; //X3_TITULO
	{ 'Tabela'																, .T. }, ; //X3_TITSPA
	{ 'Tabela'																, .T. }, ; //X3_TITENG
	{ 'Tabela'																, .T. }, ; //X3_DESCRIC
	{ 'Tabela'																, .T. }, ; //X3_DESCSPA
	{ 'Tabela'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('SX2',FwFldGet('NYF_TABELA'),1).AND.JURVLDSX2(FwFldGet('NYE_TABELA'),FwFldGet('NYF_TABELA'))", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'JUSX9A'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYF'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NYF_DTABEL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 30																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descricao'															, .T. }, ; //X3_TITULO
	{ 'Descricao'															, .T. }, ; //X3_TITSPA
	{ 'Descricao'															, .T. }, ; //X3_TITENG
	{ 'Descricao Tabela'													, .T. }, ; //X3_DESCRIC
	{ 'Descricao Tabela'													, .T. }, ; //X3_DESCSPA
	{ 'Descricao Tabela'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ 'IF(!INCLUI,POSICIONE("SX2",1,NYF->NYF_TABELA,"X2_NOME"),"")'			, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYF'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NYF_APELID'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Apelido'																, .T. }, ; //X3_TITULO
	{ 'Apelido'																, .T. }, ; //X3_TITSPA
	{ 'Apelido'																, .T. }, ; //X3_TITENG
	{ 'Apelido da Tabela'													, .T. }, ; //X3_DESCRIC
	{ 'Apelido da Tabela'													, .T. }, ; //X3_DESCSPA
	{ 'Apelido da Tabela'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYF'																	, .T. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'NYF_FILTRO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 200																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filtro'																, .T. }, ; //X3_TITULO
	{ 'Filtro'																, .T. }, ; //X3_TITSPA
	{ 'Filtro'																, .T. }, ; //X3_TITENG
	{ 'Filtro'																, .T. }, ; //X3_DESCRIC
	{ 'Filtro'																, .T. }, ; //X3_DESCSPA
	{ 'Filtro'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NYG
//
aAdd( aSX3, { ;
	{ 'NYG'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NYG_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ; //X3_DESCSPA
	{ 'Branch of the System'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYG'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NYG_CTABPR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tsbela Princ'														, .T. }, ; //X3_TITULO
	{ 'Tsbela Princ'														, .T. }, ; //X3_TITSPA
	{ 'Tsbela Princ'														, .T. }, ; //X3_TITENG
	{ 'Tabela Principal'													, .T. }, ; //X3_DESCRIC
	{ 'Tabela Principal'													, .T. }, ; //X3_DESCSPA
	{ 'Tabela Principal'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NYE',M->NYG_CTABPR,3)"										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYG'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NYG_CTABRE'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Codigo'																, .T. }, ; //X3_TITULO
	{ 'Codigo'																, .T. }, ; //X3_TITSPA
	{ 'Codigo'																, .T. }, ; //X3_TITENG
	{ 'Codigo tabela relacionada'											, .T. }, ; //X3_DESCRIC
	{ 'Codigo tabela relacionada'											, .T. }, ; //X3_DESCSPA
	{ 'Codigo tabela relacionada'											, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NYF',M->NYG_CTABRE,2)"										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYG'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NYG_CAMPO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Campo'																, .T. }, ; //X3_TITULO
	{ 'Campo'																, .T. }, ; //X3_TITSPA
	{ 'Campo'																, .T. }, ; //X3_TITENG
	{ 'Campo'																, .T. }, ; //X3_DESCRIC
	{ 'Campo'																, .T. }, ; //X3_DESCSPA
	{ 'Campo'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "JurExistSX3(M->NYG_CAMPO,.F.) .AND. J160VLCAMPO(M->NYG_CAMPO,'NYF_TABELA')", .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'JUSX3K'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYG'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NYG_DCAMPO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 25																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descricao'															, .T. }, ; //X3_TITULO
	{ 'Descricao'															, .T. }, ; //X3_TITSPA
	{ 'Descricao'															, .T. }, ; //X3_TITENG
	{ 'Descricao'															, .T. }, ; //X3_DESCRIC
	{ 'Descricao'															, .T. }, ; //X3_DESCSPA
	{ 'Descricao'															, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NYH
//
aAdd( aSX3, { ;
	{ 'NYH'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NYH_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ; //X3_DESCSPA
	{ 'Branch of the System'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYH'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NYH_CPESQ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Pesquisa'															, .T. }, ; //X3_TITULO
	{ 'Pesquisa'															, .T. }, ; //X3_TITSPA
	{ 'Pesquisa'															, .T. }, ; //X3_TITENG
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCRIC
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCSPA
	{ 'Codigo Pesquisa'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NVG', M->NYH_CPESQ, 1)"									, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYH'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NYH_APELID'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Apelido'																, .T. }, ; //X3_TITULO
	{ 'Apelido'																, .T. }, ; //X3_TITSPA
	{ 'Apelido'																, .T. }, ; //X3_TITENG
	{ 'Apelido Tabela'														, .T. }, ; //X3_DESCRIC
	{ 'Apelido Tabela'														, .T. }, ; //X3_DESCSPA
	{ 'Apelido Tabela'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYH'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NYH_CAMPO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Campo'																, .T. }, ; //X3_TITULO
	{ 'Campo'																, .T. }, ; //X3_TITSPA
	{ 'Campo'																, .T. }, ; //X3_TITENG
	{ 'Campo'																, .T. }, ; //X3_DESCRIC
	{ 'Campo'																, .T. }, ; //X3_DESCSPA
	{ 'Campo'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'JurExistSX3(M->NYH_CAMPO ,.F.)'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NYH'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NYH_ORDEM'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ordem'																, .T. }, ; //X3_TITULO
	{ 'Ordem'																, .T. }, ; //X3_TITSPA
	{ 'Ordem'																, .T. }, ; //X3_TITENG
	{ 'Ordem do campo'														, .T. }, ; //X3_DESCRIC
	{ 'Ordem do campo'														, .T. }, ; //X3_DESCSPA
	{ 'Ordem do campo'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP


//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1]+x[nPosCpo][1] < y[nPosArq][1]+y[nPosOrd][1]+y[nPosCpo][1] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				cTexto += STR0061 + aSX3[nI][nPosCpo][1] + STR0062 //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0063 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq][1] $ cAlias )
		cAlias += aSX3[nI][nPosArq][1] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq][1] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo][1], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq][1] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq][1]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == nPosOrd  // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ][1] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += STR0064 + aSX3[nI][nPosCpo][1] + CRLF //"Criado o campo "

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					cTexto +=  STR0061 + aSX3[nI][nPosCpo][1] + STR0062 //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  STR0063 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
				EndIf
			EndIf
		EndIf
		
    // By JPP - 14/03/2014 - 09:04 - Requisito 003231 - Roadmap 2014 - Força a alteração da ordem de todos os campos do Array.
		SX3->(RecLock( "SX3", .F. ))
		SX3->X3_ORDEM := 	ASX3[nI,2,1]
		dbCommit()
		SX3->(MsUnLock())
    // By JPP - 14/03/2014 - 09:04 - Requisito 003231 - Roadmap 2014 - Fim da alteração da ordem dos campos.		

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			//
			// Se o campo estiver diferente da estrutura
			//
			If aSX3[nI][nJ][2]
				If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
					PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )           , " ", "" ), 250 ) .AND. ;
					AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM"

					cMsg := STR0065 + aSX3[nI][nPosCpo][1] + STR0066 + SX3->( FieldName( nJ ) ) + ; //"O campo "###" está com o "
					STR0067 + CRLF + ; //" com o conteúdo"
					"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0068 + CRLF + ; //"que será substituído pelo NOVO conteúdo"
					"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) ) + "]" + CRLF + ;
					STR0069 //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0001, cMsg, { STR0070, STR0071, STR0072, STR0073 }, 3, STR0074 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SX3"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0075 + CRLF + STR0076 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0077 + CRLF + STR0078 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						cTexto += STR0079 + aSX3[nI][nPosCpo][1] + CRLF //"Alterado o campo "
						cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0080 + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF //" de ["
						cTexto += STR0081 + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF //"            para ["

						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ][1] )
						dbCommit()
						MsUnLock()
						
					EndIf

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( STR0082 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

cTexto += CRLF + STR0060 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return cTexto


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  17/10/13
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6(  )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := Iif(IsInCallStack("U_JURTO118"), .T., .F.)
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )
Local cTexto    := ""

cTexto  += STR0055 + " SX6" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_JHBPESA'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Habilita a tela de pesquisa de andamentos (1=Sim;'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'2=Nao)'																, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	'1'																		, ; //X6_CONTSPA
	'1'																		, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_JHBPESF'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Habilita a tela de pesquisa de follow-ups (1=Sim;'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'2=Nao).'																, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	'1'																		, ; //X6_CONTSPA
	'1'																		, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX6 ) )

dbSelectArea( "SX6" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .F.
	lReclock  := .F.

	If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
		lContinua := .T.
		lReclock  := .T.
		cTexto += STR0099 + aSX6[nI][1] + aSX6[nI][2] + STR0100 + AllTrim( aSX6[nI][13] ) + "]"+ CRLF //"Foi incluído o parâmetro "###" Conteúdo ["
	Else
		lContinua := .T.
		lReclock  := .F.
		If !StrTran( SX6->X6_CONTEUD, " ", "" ) == StrTran( aSX6[nI][13], " ", "" )

			cMsg := STR0101 + aSX6[nI][2] + STR0102 + CRLF + ; //"O parâmetro "###" está com o conteúdo"
			"[" + RTrim( StrTran( SX6->X6_CONTEUD, " ", "" ) ) + "]" + CRLF + ;
			STR0103 + CRLF + ; //", que é será substituido pelo NOVO conteúdo "
			"[" + RTrim( StrTran( aSX6[nI][13]   , " ", "" ) ) + "]" + CRLF + ;
			STR0069 //"Deseja substituir ? "

			If      lTodosSim
				nOpcA := 1
			ElseIf  lTodosNao
				nOpcA := 2
			Else
				nOpcA := Aviso( STR0001, cMsg, { STR0070, STR0071, STR0072, STR0073 }, 3, STR0074 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SX6"
				lTodosSim := ( nOpcA == 3 )
				lTodosNao := ( nOpcA == 4 )

				If lTodosSim
					nOpcA := 1
					lTodosSim := MsgNoYes( STR0105 + CRLF + STR0076 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SX6 e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
				EndIf

				If lTodosNao
					nOpcA := 2
					lTodosNao := MsgNoYes( STR0106 + CRLF + STR0078 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX6 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
				EndIf

			EndIf

			lContinua := ( nOpcA == 1 )

			If lContinua
				cTexto += STR0107 + aSX6[nI][1] + aSX6[nI][2] + STR0080 + ; //"Foi alterado o parâmetro "###" de ["
				AllTrim( SX6->X6_CONTEUD ) + "]" + STR0108 + AllTrim( aSX6[nI][13] ) + "]" + CRLF //" para ["
			EndIf

		Else
			lContinua := .F.
		EndIf
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf

	oProcess:IncRegua2( STR0109 ) //"Atualizando Arquivos (SX6)..."

Next nI

cTexto += CRLF + STR0060 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return cTexto


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  17/10/13
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB( )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := Iif(IsInCallStack("U_JURTO118"), .T., .F.)
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local cTexto    := ""

cTexto  += STR0055 + " SXB" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta JURNSZ
//
aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Assuntos Jurídicos'													, ; //XB_DESCRI
	'Asuntos juridicos'														, ; //XB_DESCSPA
	'Legal Subjects'														, ; //XB_DESCENG
	'NSZ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NSZ_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cod  cliente'															, ; //XB_DESCRI
	'Cod  cliente'															, ; //XB_DESCSPA
	'Customer Code'															, ; //XB_DESCENG
	'NSZ_CCLIEN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Loja cliente'															, ; //XB_DESCRI
	'Tienda cliente'														, ; //XB_DESCSPA
	'Customer Store'														, ; //XB_DESCENG
	'NSZ_LCLIEN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Razao Social'															, ; //XB_DESCRI
	'Razon social'															, ; //XB_DESCSPA
	'Company Name'															, ; //XB_DESCENG
	"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')"} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Numero caso'															, ; //XB_DESCRI
	'Numero caso'															, ; //XB_DESCSPA
	'Case Number'															, ; //XB_DESCENG
	'NSZ_NUMCAS'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Titulo caso'															, ; //XB_DESCRI
	'Titulo caso'															, ; //XB_DESCSPA
	'Case Title'															, ; //XB_DESCENG
	"Posicione('NVE',1,xFilial('NVE')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN+NSZ->NSZ_NUMCAS,'NVE_TITULO')"} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Numero Processo'														, ; //XB_DESCRI
	'Numero proceso'														, ; //XB_DESCSPA
	'Process Number'														, ; //XB_DESCENG
	'Posicione(' + DUPLAS  + 'NUQ' + DUPLAS  + ',2,xFilial(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+NSZ->NSZ_COD+' + SIMPLES + '1' + SIMPLES + ',' + SIMPLES + 'NUQ_NUMPRO' + SIMPLES + ')'} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Polo Ativo Princ'														, ; //XB_DESCRI
	'Polo activo princ'														, ; //XB_DESCSPA
	'Main Act Pole'															, ; //XB_DESCENG
	"Posicione('NT9',3,xFilial('NT9')+NSZ->NSZ_COD+'1'+'1','NT9_NOME')"		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NSZ->NSZ_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JURNSZ'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JA162F3NSZ()'															} ) //XB_CONTEM

//
// Consulta JUSX3D
//
aAdd( aSXB, { ;
	'JUSX3D'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos do Sistema'														, ; //XB_DESCRI
	'Campos del sistema'													, ; //XB_DESCSPA
	'System Fields'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JUSX3D'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURF3SX3(' + DUPLAS  + '(X3_ARQUIVO==' + SIMPLES + 'NSZ' + SIMPLES + ' .or. X3_ARQUIVO==' + SIMPLES + 'NT9' + SIMPLES + ' .or. X3_ARQUIVO==' + SIMPLES + 'NUQ' + SIMPLES + ' .or. X3_ARQUIVO==' + SIMPLES + 'NT4' + SIMPLES + ' .or. X3_ARQUIVO==' + SIMPLES + 'NTA' + SIMPLES + ').And.X3USO(X3_USADO)' + DUPLAS  + ')'} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JUSX3D'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURSX3->X3_CAMPO'														} ) //XB_CONTEM


//
// Consulta SU5FWP
//
aAdd( aSXB, { ;
	'SU5FWP'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Advg do Corresponden'													, ; //XB_DESCRI
	'Abog del correspondi'														, ; //XB_DESCSPA
	'Correspondent Lawyer'														, ; //XB_DESCENG
	'SU5'																	} ) //XB_CONTEM


aAdd( aSXB, { ;
	'SU5FWP'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	'JA162F3SU5()'																		} ) //XB_CONTEM


aAdd( aSXB, { ;
	'SU5FWP'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	'SU5->U5_CODCONT'																} ) //XB_CONTEM

//
// Consulta NQCNQ6
//
aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Loc 2o Niv.c/Comarca'													, ; //XB_DESCRI
	'Loc 2o Niv.c/Jurisdi'														, ; //XB_DESCSPA
	'Sec Lev Loc w/Distri'														, ; //XB_DESCENG
	'NQC'																	} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'																, ; //XB_DESCSPA
	'Description'																	, ; //XB_DESCENG
	''																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NQC_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'																, ; //XB_DESCSPA
	'Description'																	, ; //XB_DESCENG
	'NQC_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NQC_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'																, ; //XB_DESCSPA
	'Description'																	, ; //XB_DESCENG
	'NQC_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	'NQC->NQC_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQCNQ6'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	'JURA162NQC()'																} ) //XB_CONTEM


//
// Consulta NQENQC
//
aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Loc 3o Niv c/ 2o Niv'													, ; //XB_DESCRI
	'Loc 3o Niv c/ 2o Niv'														, ; //XB_DESCSPA
	'3rd Lv Loc w/ 2nd Lv'														, ; //XB_DESCENG
	'NQE'																	} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'																, ; //XB_DESCSPA
	'Description'																	, ; //XB_DESCENG
	''																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NQE_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'																, ; //XB_DESCSPA
	'Description'																	, ; //XB_DESCENG
	'NQE_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NQE_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'																, ; //XB_DESCSPA
	'Description'																	, ; //XB_DESCENG
	'NQE_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	'NQE->NQE_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NQENQC'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	'JURA162NQE()'																} ) //XB_CONTEM

//
// Consulta NVEFOL
//
aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Caso No Processo'													, ; //XB_DESCRI
	'Caso en el proceso'														, ; //XB_DESCSPA
	'Case in Process'														, ; //XB_DESCENG
	'NVE'																	} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Cliente+cod Loja'																, ; //XB_DESCRI
	'Cod Cliente+cod Tien'																, ; //XB_DESCSPA
	'Client Cd + Store Cd'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Num Caso'																, ; //XB_DESCRI
	'Num Caso'																, ; //XB_DESCSPA
	'Case No.'																	, ; //XB_DESCENG
	''																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Num caso'																, ; //XB_DESCRI
	'Num caso'																, ; //XB_DESCSPA
	'Case No.'																	, ; //XB_DESCENG
	'NVE_NUMCAS'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Titulo'																, ; //XB_DESCRI
	'Titulo'																, ; //XB_DESCSPA
	'Bill'																	, ; //XB_DESCENG
	'NVE_TITULO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cod cliente'																, ; //XB_DESCRI
	'Cod cliente'																, ; //XB_DESCSPA
	'Customer Code'																	, ; //XB_DESCENG
	'NVE_CCLIEN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Cod loja'																, ; //XB_DESCRI
	'Cod Tienda'																, ; //XB_DESCSPA
	'Store Cd'																	, ; //XB_DESCENG
	'NVE_LCLIEN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Num caso'																, ; //XB_DESCRI
	'Num caso'																, ; //XB_DESCSPA
	'Case No.'																	, ; //XB_DESCENG
	'NVE_NUMCAS'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Titulo'																, ; //XB_DESCRI
	'Titulo'																, ; //XB_DESCSPA
	'Bill'																	, ; //XB_DESCENG
	'NVE_TITULO'																} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Cod cliente'																, ; //XB_DESCRI
	'Cod cliente'																, ; //XB_DESCSPA
	'Customer Code'																	, ; //XB_DESCENG
	'NVE_CCLIEN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Cod loja'																, ; //XB_DESCRI
	'Cod Tienda'																, ; //XB_DESCSPA
	'Store Cd'																	, ; //XB_DESCENG
	'NVE_LCLIEN'																} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	'NVE->NVE_NUMCAS'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVEFOL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	'@#JURA162NVE()'																} ) //XB_CONTEM
	
//
// Consulta NVGCPE
//
aAdd( aSXB, { ;
	'NVGCPE'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Codigo da Pesquisa'													, ; //XB_DESCRI
	'Codigo da Pesquisa'													, ; //XB_DESCSPA
	'Codigo da Pesquisa'													, ; //XB_DESCENG
	'NVG'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVGCPE'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JUR163F3CP()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVGCPE'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NVG->NVG_CPESQ'														} ) //XB_CONTEM

//
// Consulta NVGDES
//
aAdd( aSXB, { ;
	'NVGDES'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Descricao Pesquisa'													, ; //XB_DESCRI
	'Descripcion busqueda'													, ; //XB_DESCSPA
	'Search Description'													, ; //XB_DESCENG
	'NVG'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVGDES'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JUR163F3PESQ()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NVGDES'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NVG->NVG_DESC'															} ) //XB_CONTEM

//
// Consulta NYB
//
aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipo Ass Juridico'														, ; //XB_DESCRI
	'Tipo Ass Juridico'														, ; //XB_DESCSPA
	'Tipo Ass Juridico'														, ; //XB_DESCENG
	'NYB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'NYB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'NYB_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'NYB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'NYB_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NYB->NYB_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYB'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'@#JA158F3NYB()'														} ) //XB_CONTEM

//
// Consulta NYBALL
//
aAdd( aSXB, { ;
	'NYBALL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Todos Tipos de Ass J'													, ; //XB_DESCRI
	'Todos Tipos de Ass J'													, ; //XB_DESCSPA
	'Todos Tipos de Ass J'													, ; //XB_DESCENG
	'NYB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYBALL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYBALL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYBALL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'NYB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYBALL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'NYB_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYBALL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'NYB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYBALL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'NYB_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYBALL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NYB->NYB_COD'															} ) //XB_CONTEM

//
// Consulta NYCSX2
//
aAdd( aSXB, { ;
	'NYCSX2'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Guias - Tabelas'														, ; //XB_DESCRI
	'Guias - Tabelas'														, ; //XB_DESCSPA
	'Guias - Tabelas'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYCSX2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JA158F3NYC()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYCSX2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURSX2->X2_CHAVE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYCSX2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURSX2->X2_NOME'														} ) //XB_CONTEM

//
// Consulta NYD
//
aAdd( aSXB, { ;
	'NYD'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Excecao Campos'														, ; //XB_DESCRI
	'Excecao Campos'														, ; //XB_DESCSPA
	'Excecao Campos'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYD'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JA158F3CPO("2")'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NYD'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURSX3->X3_CAMPO'														} ) //XB_CONTEM	
	
//
// Consulta NUZ
//
aAdd( aSXB, { ;
	'NUZ'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos'																, ; //XB_DESCRI
	'Campos'																, ; //XB_DESCSPA
	'Campos'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NUZ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JA158F3CPO("1")'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NUZ'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURSX3->X3_CAMPO'														} ) //XB_CONTEM	

//
// Consulta JUSX3K
//
aAdd( aSXB, { ;
	'JUSX3K'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos do Sistema'														, ; //XB_DESCRI
	'Campos do Sistema'														, ; //XB_DESCSPA
	'Campos do Sistema'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JUSX3K'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + '' + DUPLAS  + '+FwFldGet(' + SIMPLES + 'NYF_TABELA' + SIMPLES + ')+' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + '+JA023NCAMP()+' + DUPLAS  + ' .AND. X3_CONTEXT<>' + SIMPLES + 'V' + SIMPLES + '' + DUPLAS  + ')'} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JUSX3K'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURSX3->X3_CAMPO'														} ) //XB_CONTEM

//
// Consulta JUSX9A
//
aAdd( aSXB, { ;
	'JUSX9A'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Tabelas Relacionadas'													, ; //XB_DESCRI
	'Tabelas Relacionadas'													, ; //XB_DESCSPA
	'Tabelas Relacionadas'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JUSX9A'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURF3SX9(' + DUPLAS  + 'X9_DOM==' + SIMPLES + '' + DUPLAS  + '+FwFldGet(' + SIMPLES + 'NYE_TABELA' + SIMPLES + ')+' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + ')'} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JUSX9A'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'JURSX9->X9_CDOM'														} ) //XB_CONTEM

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += STR0089 + aSXB[nI][1] + CRLF //"Foi incluída a consulta padrão "
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If !Empty( FieldName( FieldPos( aEstrut[nJ] ) ) )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		Else

			//
			// Verifica todos os campos
			//
			For nJ := 1 To Len( aSXB[nI] )

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					cMsg := STR0090 + aSXB[nI][1] + STR0066 + SXB->( FieldName( nJ ) ) + ; //"A consulta padrão "###" está com o "
					STR0067 + CRLF + ; //" com o conteúdo"
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0091 + CRLF + ; //", e este é diferente do conteúdo"
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					STR0069 //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0001, cMsg, { STR0070, STR0071, STR0072, STR0073 }, 3, STR0074 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SXB"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0093 + CRLF + STR0076 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0094 + CRLF + STR0078 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							cTexto += STR0095 + aSXB[nI][1] + CRLF //"Foi alterada a consulta padrão "
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0096 ) //"Atualizando Consultas Padrões (SXB)..."

Next nI

cTexto += CRLF + STR0060 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return cTexto

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  12/11/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX( )
Local aEstrut   := {}
Local aSIX      := {}
Local aSIXDel   := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0
Local cTexto    := ""

cTexto  += STR0055 + " SIX" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela NVA
//
aAdd( aSIX, { ;
	'NVA'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NVA_FILIAL+NVA_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVA'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NVA_FILIAL+NVA_CPESQ+NVA_TIPO'											, ; //CHAVE
	'Pesquisa + Tipo'														, ; //DESCRICAO
	'Busqueda + Tipo'														, ; //DESCSPA
	'Search + Type'															, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela NVG
//
aAdd( aSIX, { ;
	'NVG'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NVG_FILIAL+NVG_CPESQ+NVG_CCAMPO'										, ; //CHAVE
	'Pesquisa + Cod. Campo'													, ; //DESCRICAO
	'Pesquisa + Cod. Campo'													, ; //DESCSPA
	'Pesquisa + Cod. Campo'													, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVG'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NVG_FILIAL+NVG_COD+NVG_CPESQ+NVG_CCAMPO'								, ; //CHAVE
	'Codigo + Pesquisa + Cod. Campo'										, ; //DESCRICAO
	'Codigo + Pesquisa + Cod. Campo'										, ; //DESCSPA
	'Codigo + Pesquisa + Cod. Campo'										, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'NVG'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'NVG_FILIAL+NVG_COD+NVG_DESC+NVG_CCAMPO'								, ; //CHAVE
	'Codigo + Descricao + Cod. Campo'										, ; //DESCRICAO
	'Codigo + Descripcion + Cod. Campo'										, ; //DESCSPA
	'Code + Description + Field Code'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVG'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'NVG_FILIAL+NVG_CPESQ+NVG_COD'											, ; //CHAVE
	'Codigo + Pesquisa + Codigo'											, ; //DESCRICAO
	'Codigo + Pesquisa + Codigo'											, ; //DESCSPA
	'Codigo + Pesquisa + Codigo'											, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVG'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'NVG_FILIAL+NVG_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
//
// Tabela NVJ
//
aAdd( aSIX, { ;
	'NVJ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ'										, ; //CHAVE
	'Cod Assunto + Pesquisa'												, ; //DESCRICAO
	'Cod Tema'																, ; //DESCSPA
	'Subject Code'															, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVJ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NVJ_FILIAL+NVJ_CPESQ'													, ; //CHAVE
	'Pesquisa'																, ; //DESCRICAO
	'Pesquisa'																, ; //DESCSPA
	'Pesquisa'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NVK
//
aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NVK_FILIAL+NVK_COD'													, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NVK_FILIAL+NVK_CUSER'													, ; //CHAVE
	'Cód Usuário'															, ; //DESCRICAO
	'Cod Usuario'															, ; //DESCSPA
	'User Code'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'NVK_FILIAL+NVK_CPESQ'													, ; //CHAVE
	'Pesquisa'																, ; //DESCRICAO
	'Investigacio'															, ; //DESCSPA
	'Search'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'NVK_FILIAL+NVK_CUSER+NVK_CPESQ'										, ; //CHAVE
	'Cód Usuário + Pesquisa'												, ; //DESCRICAO
	'Cod Usuario + Investigacio'											, ; //DESCSPA
	'User Code + Search'													, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'NVK_FILIAL+NVK_CCORR+NVK_CLOJA'										, ; //CHAVE
	'Cód Corresp + Loja Corresp'											, ; //DESCRICAO
	'Cód Corresp + Tienda Corre'											, ; //DESCSPA
	'Rel.Code + Rel.Unit'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NYB
//
aAdd( aSIX, { ;
	'NYB'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NYB_FILIAL+NYB_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NYB'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NYB_FILIAL+NYB_DESC'													, ; //CHAVE
	'Descricao'																, ; //DESCRICAO
	'Descricao'																, ; //DESCSPA
	'Descricao'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela NYC
//
aAdd( aSIX, { ;
	'NYC'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NYC_FILIAL+NYC_CTPASJ+NYC_TABELA'										, ; //CHAVE
	'Tipo Assunto + Tabela'													, ; //DESCRICAO
	'Tipo Assunto + Tabela'													, ; //DESCSPA
	'Tipo Assunto + Tabela'													, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NYD
//
aAdd( aSIX, { ;
	'NYD'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NYD_FILIAL+NYD_CTPASJ+NYD_CAMPO'										, ; //CHAVE
	'Assunto + Campo'														, ; //DESCRICAO
	'Assunto + Campo'														, ; //DESCSPA
	'Assunto + Campo'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
//
// Tabela NUZ
//
aAdd( aSIX, { ;
	'NUZ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NUZ_FILIAL+NUZ_CTAJUR+NUZ_CAMPO'										, ; //CHAVE
	'Campo + Cod Assunto'													, ; //DESCRICAO
	'Campo + Cod Tema'														, ; //DESCSPA
	'Field + Subject Code'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NVA
//
aAdd( aSIX, { ;
	'NVA'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NVA_FILIAL+NVA_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVA'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NVA_FILIAL+NVA_CPESQ+NVA_TIPO'											, ; //CHAVE
	'Pesquisa + Tipo'														, ; //DESCRICAO
	'Busqueda + Tipo'														, ; //DESCSPA
	'Search + Type'															, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela NVJ
//
aAdd( aSIX, { ;
	'NVJ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ'										, ; //CHAVE
	'Cod Assunto + Pesquisa'												, ; //DESCRICAO
	'Cod Tema'																, ; //DESCSPA
	'Subject Code'															, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVJ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NVJ_FILIAL+NVJ_CPESQ'													, ; //CHAVE
	'Pesquisa'																, ; //DESCRICAO
	'Pesquisa'																, ; //DESCSPA
	'Pesquisa'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NVK
//
aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NVK_FILIAL+NVK_COD'													, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NVK_FILIAL+NVK_CUSER'													, ; //CHAVE
	'Cód Usuário'															, ; //DESCRICAO
	'Cod Usuario'															, ; //DESCSPA
	'User Code'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'NVK_FILIAL+NVK_CPESQ'													, ; //CHAVE
	'Pesquisa'																, ; //DESCRICAO
	'Investigacio'															, ; //DESCSPA
	'Search'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'NVK_FILIAL+NVK_CUSER+NVK_CPESQ'										, ; //CHAVE
	'Cód Usuário + Pesquisa'												, ; //DESCRICAO
	'Cod Usuario + Investigacio'											, ; //DESCSPA
	'User Code + Search'													, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NVK'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'NVK_FILIAL+NVK_CCORR+NVK_CLOJA'										, ; //CHAVE
	'Cód Corresp + Loja Corresp'											, ; //DESCRICAO
	'Cód Corresp + Tienda Corre'											, ; //DESCSPA
	'Rel.Code + Rel.Unit'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NVL
//
aAdd( aSIX, { ;
	'NVL'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NVL_FILIAL+NVL_CODCON+NVL_CTIPOA'										, ; //CHAVE
	'Cod. Config + Cód Tipo Ass'											, ; //DESCRICAO
	'Cod. Config + Cód Tipo Asi'											, ; //DESCSPA
	'ConfigCode + SubjTypeCode'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

// Inidces a serem deletados

aAdd( aSIXDel, { ;
	'NVJ'																	, ; //INDICE
	'3'																		, ; //ORDEM
	''																		, ; //CHAVE
	'Cod Assunto'												, ; //DESCRICAO
	'Cod Tema'														, ; //DESCSPA
	'Subject Code'											, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NYE
//
aAdd( aSIX, { ;
	'NYE'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NYE_FILIAL+NYE_CPESQ+NYE_TABELA+NYE_APELID'							, ; //CHAVE
	'Pesquisa+Tabela'														, ; //DESCRICAO
	'Pesquisa+Tabela'														, ; //DESCSPA
	'Pesquisa+Tabela'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NYE'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NYE_FILIAL+NYE_TABELA'													, ; //CHAVE
	'Tabela'																, ; //DESCRICAO
	'Tabela'																, ; //DESCSPA
	'Tabela'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NYE'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'NYE_FILIAL+NYE_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela NYF
//
aAdd( aSIX, { ;
	'NYF'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NYF_FILIAL+NYF_CTABPR+NYF_TABELA+NYF_APELID'							, ; //CHAVE
	'Tabela+Apelido'														, ; //DESCRICAO
	'Tabela+Apelido'														, ; //DESCSPA
	'Tabela+Apelido'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NYF'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NYF_FILIAL+NYF_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela NYG
//
aAdd( aSIX, { ;
	'NYG'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NYG_FILIAL+NYG_CTABPR+NYG_CTABRE+NYG_CAMPO'							, ; //CHAVE
	'Tabela+Campo'															, ; //DESCRICAO
	'Tabela+Campo'															, ; //DESCSPA
	'Tabela+Campo'															, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela NYH
//
aAdd( aSIX, { ;
	'NYH'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NYH_FILIAL+NYH_CPESQ+NYH_APELID+NYH_CAMPO'								, ; //CHAVE
	'Pesquisa+Campo'														, ; //DESCRICAO
	'Pesquisa+Campo'														, ; //DESCSPA
	'Pesquisa+Campo'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0083 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Índice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0143 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Chave do índice alterado "
			lDelInd := .T. // Se for alteração precisa apagar o indice do banco
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	oProcess:IncRegua2( STR0085 ) //"Atualizando índices..."

Next nI

For nI := 1 To Len(aSIXDel)

	If SIX->( dbSeek( aSIXDel[nI][1] + aSIXDel[nI][2] ) )
		RecLock( "SIX", .F. )
		DbDelete()
		MsUnLock()
	
		dbCommit()
	EndIf

	TcInternal( 60, RetSqlName( aSIXDel[nI][1] ) + "|" + RetSqlName( aSIXDel[nI][1] ) + aSIXDel[nI][2] )

Next

cTexto += CRLF + STR0060 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return cTexto


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  12/11/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7( )
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )
Local cTexto    := ""

cTexto  += STR0055 + " SX7" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo NVA_CPESQ
//
aAdd( aSX7, { ;
	'NVA_CPESQ'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NVG->NVG_TPPESQ'														, ; //X7_REGRA
	'NVA_TIPO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NVG'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('NVG')+M->NVA_CPESQ"											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NVA_CPESQ'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'NVG->NVG_DESC'															, ; //X7_REGRA
	'NVA_PESQ'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'NVG'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('NVG')+M->NVA_CPESQ"											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NVJ_CPESQ
//
aAdd( aSX7, { ;
	'NVJ_CPESQ'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NVG->NVG_DESC'															, ; //X7_REGRA
	'NVJ_PESQUI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NVG'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("NVG")+M->NVJ_CPESQ'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NVK_CPESQ
//
aAdd( aSX7, { ;
	'NVK_CPESQ'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NVG->NVG_DESC'															, ; //X7_REGRA
	'NVK_PESQ'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NVG'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("NVG")+M->NVK_CPESQ'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NYB_CORIG
//
aAdd( aSX7, { ;
	'NYB_CORIG'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'JA158LDP()'															, ; //X7_REGRA
	'NYB_CORIG'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NYC_TABELA
//
aAdd( aSX7, { ;
	'NYC_TABELA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'InfoSX2(M->NYC_TABELA,"X2_NOME")'										, ; //X7_REGRA
	'NYC_DTABEL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NYD_CAMPO
//
aAdd( aSX7, { ;
	'NYD_CAMPO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'RetTitle(M->NYD_CAMPO)'												, ; //X7_REGRA
	'NYD_DCAMPO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
//
// Campo NSZ_TIPOAS
//
aAdd( aSX7, { ;
	'NSZ_TIPOAS'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NYB->NYB_DESC'															, ; //X7_REGRA
	'NSZ_DTIPAS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NYB'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'XFILIAL("NYB")+M->NSZ_TIPOAS'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NUZ_CTAJUR
//
aAdd( aSX7, { ;
	'NUZ_CTAJUR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NYB->NYB_DESC'															, ; //X7_REGRA
	'NUZ_DTAJUR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NYB'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("NYB")+M->NUZ_CTAJUR'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NVJ_CASJUR
//
aAdd( aSX7, { ;
	'NVJ_CASJUR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NYB->NYB_DESC'															, ; //X7_REGRA
	'NVJ_DASJUR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'NYB'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NVJ_CASJUR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'""'																	, ; //X7_REGRA
	'NVJ_DASJUR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	'EMPTY(NVJ_CASJUR)'														, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'EMPTY(NVJ_CASJUR)'														} ) //X7_CONDIC

//
// Campo NVL_CTIPOA
//
aAdd( aSX7, { ;
	'NVL_CTIPOA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NYB->NYB_DESC'															, ; //X7_REGRA
	'NVL_DTIPOA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NYB'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'XFILIAL("NYB")+M->NVL_CTIPOA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC	
	
//
// Campo NYE_TABELA
//
aAdd( aSX7, { ;
	'NYE_TABELA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"InfoSX2( M->NYE_TABELA, 'X2_NOME' )"									, ; //X7_REGRA
	'NYE_DTABEL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NYF_TABELA
//
aAdd( aSX7, { ;
	'NYF_TABELA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"InfoSX2( M->NYF_TABELA, 'X2_NOME' )"									, ; //X7_REGRA
	'NYF_DTABEL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NYG_CAMPO
//
aAdd( aSX7, { ;
	'NYG_CAMPO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'JA160X3Des(M->NYG_CAMPO)'												, ; //X7_REGRA
	'NYG_DCAMPO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0086 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi incluído o gatilho "
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0087 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi alterado o gatilho "
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	If SX3->( dbSeek( SX7->X7_CAMPO ) )
		RecLock( "SX3", .F. )
		SX3->X3_TRIGGER := "S"
		MsUnLock()
	EndIf

	oProcess:IncRegua2( STR0088 ) //"Atualizando Arquivos (SX7)..."

Next nI

RestArea( aAreaSX3 )

cTexto += CRLF + STR0060 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return cTexto

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  12/11/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9(  )
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )
Local cTexto    := ""

cTexto  += STR0055 + " SX9" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

//
// Domínio NVA
//
aAdd( aSX9, { ;
	'NVA'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'NVB'																	, ; //X9_CDOM
	'NVA_COD'																, ; //X9_EXPDOM
	'NVB_CPESQ'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Domínio NYB
//
aAdd( aSX9, { ;
	'NYB'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'NSZ'																	, ; //X9_CDOM
	'NYB_COD'																, ; //X9_EXPDOM
	'NSZ_TIPOAS'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NYB'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'NYC'																	, ; //X9_CDOM
	'NYB_COD'																, ; //X9_EXPDOM
	'NYC_CTPASJ'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NYB'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'NVJ'																	, ; //X9_CDOM
	'NYB_COD'																, ; //X9_EXPDOM
	'NVJ_CASJUR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NYB'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'NUZ'																	, ; //X9_CDOM
	'NYB_COD'																, ; //X9_EXPDOM
	'NUZ_CTAJUR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Domínio NSZ
//
aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'NSY'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NSY_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'NT2'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NT2_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'NUQ'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NUQ_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'NUV'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NUV_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'NT3'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NT3_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'NSU'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NSU_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'NWU'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NWU_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'NUN'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NUN_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'NTF'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NTF_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'NTA'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NTA_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'NY0'																	, ; //X9_CDOM
	'NSZ_CODCON'															, ; //X9_EXPDOM
	'NY0_COD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'NT9'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NT9_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'NT4'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NT4_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NSZ'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'NXY'																	, ; //X9_CDOM
	'NSZ_COD'																, ; //X9_EXPDOM
	'NXY_CAJURI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Domínio NVA
//
aAdd( aSX9, { ;
	'NVA'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'NVB'																	, ; //X9_CDOM
	'NVA_COD'																, ; //X9_EXPDOM
	'NVB_CPESQ'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Domínio NVK
//
aAdd( aSX9, { ;
	'NVK'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'NWO'																	, ; //X9_CDOM
	'NVK_COD'																, ; //X9_EXPDOM
	'NWO_CCONF'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'NVK'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'NWP'																	, ; //X9_CDOM
	'NVK_COD'																, ; //X9_EXPDOM
	'NWP_CCONF'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE	

//
// Domínio NYE
//
aAdd( aSX9, { ;
	'NYE'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'NYF'																	, ; //X9_CDOM
	'NYE_COD'																, ; //X9_EXPDOM
	'NYF_CTABPR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Domínio NYF
//
aAdd( aSX9, { ;
	'NYF'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'NYG'																	, ; //X9_CDOM
	'NYF_COD'																, ; //X9_EXPDOM
	'NYG_CTABRE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX9 ) )

dbSelectArea( "SX9" )
dbSetOrder( 2 )

For nI := 1 To Len( aSX9 )

	If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek ) + PadR( aSX9[nI][1], nTamSeek ) ) )

		If !( aSX9[nI][1]+aSX9[nI][3] $ cAlias )
			cAlias += aSX9[nI][1]+aSX9[nI][3] + "/"
		EndIf

		RecLock( "SX9", .T. )
		For nJ := 1 To Len( aSX9[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		cTexto += STR0113 + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF //"Foi incluído o relacionamento "

		oProcess:IncRegua2( STR0114 ) //"Atualizando Arquivos (SX9)..."

	EndIf

Next nI

cTexto += CRLF + STR0060 + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return cTexto


//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
Local   aSalvAmb := GetArea()
Local   aSalvSM0 := {}
Local   aRet     := {}
Local   aVetor   := {}
Local   oDlg     := NIL
Local   oChkMar  := NIL
Local   oLbx     := NIL
Local   oMascEmp := NIL
Local   oMascFil := NIL
Local   oButMarc := NIL
Local   oButDMar := NIL
Local   oButInv  := NIL
Local   oSay     := NIL
Local   oOk      := LoadBitmap( GetResources(), "LBOK" )
Local   oNo      := LoadBitmap( GetResources(), "LBNO" )
Local   lChk     := .F.
Local   lOk      := .F.
Local   lTeveMarc:= .F.
Local   cVar     := ""
Local   cNomEmp  := ""
Local   cMascEmp := "??"
Local   cMascFil := "??"

Local   aMarcadas  := {}


If !MyOpenSm0(.F.)
	Return aRet
EndIf


dbSelectArea( "SM0" )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
	EndIf

	dbSkip()
End

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title "" From 0, 0 To 270, 396 Pixel

oDlg:cToolTip := STR0117 //"Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0118 //"Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0119 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0120   Message  Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0122  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0123 Of oDlg //"Inverter Seleção"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0119 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0124  Of oDlg //"Máscara Empresa ( ?? )"
@ 123, 50 Button oButMarc Prompt STR0125    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0126    Of oDlg //"Marcar usando máscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0127 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0128 Of oDlg //"Desmarcar usando máscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0129  Enable Of oDlg //"Confirma a Seleção"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0130 Enable Of oDlg //"Abandona a Seleção"
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author TOTVS Protheus
@since  17/10/13
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MyOpenSM0(lShared)

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )

	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex( "SIGAMAT.IND" )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If !lOpen
	MsgStop( STR0052 + ; //"Não foi possível a abertura da tabela "
	IIf( lShared, STR0053, STR0054 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO"
EndIf

Return lOpen

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuDB  º Autor ³ TOTVS Protheus     º Data ³  16/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao para alterar o conteúdo dos campos de tipo de       ³±±
±±º          ³ pesquisa                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuDB   -  UPDJUR02                                      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuDB()
Local aArea       := GetArea()
Local aAreaNVH    := {}
Local aAreaNVG    := {}
Local aAreaNVJ    := {}
Local aAreaNVK    := {}
Local cQuery      := ""
Local cAliasPesq  := GetNextAlias()
Local nCt         := 0
Local lRet        := .T.
Local cTpNovo     := ""
Local cTabela     := ""
Local nCountOk    := 0
Local nCountEr    := 0
Local cCabecOk    := ""
Local cCabecEr    := ""
Local cTextoOk    := ""
Local cTextoEr    := ""
Local aPesq       := {}
Local nPesq       := 0
Local nPos        := 0
Local cTexto		:=""

If ExistTab({"NVH","NVG","NVJ","NVK"})
	
	aAreaNVH := NVH->( GetArea() )
	aAreaNVG := NVG->( GetArea() )
	aAreaNVJ := NVJ->( GetArea() )
	aAreaNVK := NVK->( GetArea() )
	
	If J74CpoReal("NVJ_PESQUI") .And. J74CpoReal("NVJ_CPESQ")
		//Verifica inconsistências de bases de dados.
		cQuery := " SELECT NVJ.R_E_C_N_O_ RECNO"
		cQuery += " FROM "+ RetSQLName("NVJ") + " NVJ "
		cQuery += " WHERE NVJ.NVJ_FILIAL = '" + xFilial( 'NVJ' ) +"' "
		cQuery += " AND NVJ.D_E_L_E_T_ = ' ' "
		cQuery += " AND NOT EXISTS ("
		cQuery += " SELECT 1 FROM "+ RetSQLName("NVG") + " NVG WHERE NVG_DESC = NVJ.NVJ_PESQUI AND NVG.NVG_FILIAL = '" + xFilial( 'NVG' ) +"'"
		cQuery += " AND NVG.D_E_L_E_T_ = ' ') "
		
		cQuery := ChangeQuery( cQuery, .F.)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAliasPesq, .T., .F. )
		
		//Cria lista de pesquisas, numerando as mesmas
		Do while !(cAliasPesq)->( Eof() )
			dbSelectArea("NVJ")
			NVJ->( dbGoto( (cAliasPesq)->RECNO ) )
			RecLock('NVJ', .F.)
			NVJ->(dbDelete())
			NVJ->(MsUnlock())
			
			(cAliasPesq)->( dbSkip() )
		EndDo
		
		(cAliasPesq)->( dbcloseArea() )
		
		//Verifica inconsistências de bases de dados.
		cQuery := " SELECT NVK.R_E_C_N_O_ RECNO"
		cQuery += " FROM "+ RetSQLName("NVK") + " NVK "
		cQuery += " WHERE NVK.NVK_FILIAL = '" + xFilial( 'NVK' ) +"' "
		cQuery += " AND NVK.D_E_L_E_T_ = ' ' "
		cQuery += " AND NOT EXISTS ("
		cQuery += " SELECT 1 FROM "+ RetSQLName("NVG") + " NVG WHERE NVG_DESC = NVK.NVK_PESQ AND NVG.NVG_FILIAL = '" + xFilial( 'NVG' ) +"'"
		cQuery += " AND NVG.D_E_L_E_T_ = ' ') "
		
		cQuery := ChangeQuery( cQuery, .F.)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAliasPesq, .T., .F. )
		
		//Cria lista de pesquisas, numerando as mesmas
		Do while !(cAliasPesq)->( Eof() )
			dbSelectArea("NVK")
			NVK->( dbGoto( (cAliasPesq)->RECNO ) )
			RecLock('NVK', .F.)
			NVK->(dbDelete())
			NVK->(MsUnlock())
			
			(cAliasPesq)->( dbSkip() )
		EndDo
		
		(cAliasPesq)->( dbcloseArea() )
	EndIf
	
	
	cQuery := " SELECT DISTINCT NVG_DESC"
	cQuery += " FROM "+ RetSQLName("NVG") + " NVG "
	cQuery += " WHERE NVG.NVG_FILIAL = '" + xFilial( 'NVG' ) +"' "
	cQuery += " AND NVG.NVG_TPPESQ IN ('A','P','G','F') "
	cQuery += " AND NVG.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery( cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAliasPesq, .T., .F. )
	
	//Cria lista de pesquisas, numerando as mesmas
	Do while !(cAliasPesq)->( Eof() )
		
		nPesq := nPesq + 1
		aAdd(aPesq,{nPesq,(cAliasPesq)->NVG_DESC})
		
		(cAliasPesq)->( dbSkip() )
		
	EndDo
	
	(cAliasPesq)->( dbcloseArea() )
	
	
	cQuery := " SELECT NVG.R_E_C_N_O_ RECNO, NVG_COD COD, NVG_TPPESQ PESQ,'NVG' TABELA  "
	cQuery += " FROM "+ RetSQLName("NVG") + " NVG "
	cQuery += " WHERE NVG.NVG_FILIAL = '" + xFilial( 'NVG' ) +"' "
	cQuery += " AND NVG.NVG_TPPESQ IN ('A','P','G','F') "
	cQuery += " AND NVG.D_E_L_E_T_ = ' ' "
	cQuery += " UNION "
	cQuery += " SELECT NVH.R_E_C_N_O_ RECNO, NVH_COD COD, NVH_TPPESQ PESQ,'NVH' TABELA  "
	cQuery += " FROM "+ RetSQLName("NVH") + " NVH "
	cQuery += " WHERE NVH.NVH_FILIAL = '" + xFilial( 'NVH' ) +"' "
	cQuery += " AND NVH.NVH_TPPESQ IN ('A','P','G','F') "
	cQuery += " AND NVH.D_E_L_E_T_ = ' ' "
	
	
	cQuery := ChangeQuery( cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAliasPesq, .T., .F. )
	
	
	(cAliasPesq)->( dbEVal( { || nCt++ } ,, { || !EOF() } ) )
	(cAliasPesq)->( dbGoTop() )
	
	oProcess:SetRegua2( nCt )
	
	If nCt == 0
		cTexto += "Não foram identificados registros para ajuste."
		lRet := .F.
	Else
		cCabecOk := "Registros atualizados com sucesso:"+ CRLF
		cCabecOk += " Código  | Tabela"+ CRLF
		
		cCabecEr := "Não foi possível atualizar os seguintes registros:"+ CRLF
		cCabecEr += " Código  | Tabela"+ CRLF
	EndIf
	
	If lRet .and. !Empty(aPesq)
		
		Do while !(cAliasPesq)->( Eof() )
			
			oProcess:IncRegua2( "Atualizando o registro '" + (cAliasPesq)->COD + "' ..." )
			
			If (cAliasPesq)->PESQ == "P"
				cTpNovo := "1"
			ElseIf (cAliasPesq)->PESQ == "F"
				cTpNovo := "2"
			ElseIf (cAliasPesq)->PESQ == "G"
				cTpNovo := "3"
			Else
				cTpNovo := "4"
			EndIf
			
			
			If ((cAliasPesq)->TABELA) == "NVH"
				
				NVH->(dbGoto( (cAliasPesq)->RECNO) )
				
				lOk := .F.
				
				If RecLock("NVH",.F.)
					NVH->NVH_TPPESQ := cTpNovo
					NVH->(MsUnlock())
					NVH->(DbCommit())
					lOk := .T.
				EndIf
				
			Else
				
				NVG->(dbGoto( (cAliasPesq)->RECNO) )
				
				lOk := .F.
				
				If RecLock("NVG",.F.)
					NVG->NVG_TPPESQ := cTpNovo
					If (nPos := aScan(aPesq,{|aX| aX[2] == NVG->NVG_DESC})) > 0
						NVG->NVG_CPESQ  := Padl(aPesq[nPos][1],3,'0')
					EndIf
					NVG->(MsUnlock())
					NVG->(DbCommit())
					lOk := .T.
				EndIf
				
			EndIf
			
			If lOk
				nCountOk++
				cTextoOk += Transform((cAliasPesq)->COD,"@# XXXXXXXXX")+'|'
				cTextoOk += Transform((cAliasPesq)->TABELA,"@# XXXXXXXXX") + CRLF
			Else
				nCountEr++
				cTextoEr += Transform((cAliasPesq)->COD,"@# XXXXXXXXX")+'|'
				cTextoEr += Transform((cAliasPesq)->TABELA,"@# XXXXXXXXX") + CRLF
			EndIf
			
			(cAliasPesq)->( dbSkip() )
			
		EndDo
		
		(cAliasPesq)->( dbcloseArea() )
		
		If nCountOk > 0
			cTexto += cCabecOk + cTextoOk
			cTexto += Replicate( "-", 128 ) + CRLF+CRLF
		EndIf
		
		If nCountEr > 0
			cTexto += cCabecEr + cTextoEr
			cTexto += Replicate( "-", 128 ) + CRLF+CRLF
		EndIf
		
	EndIf
	

	If !Empty(aPesq)
	
		DbSelectArea("NVJ")
		NVJ->(DbGoTop())

		Do While NVJ->(!Eof())
			If Len(AllTrim(NVJ->NVJ_CASJUR)) < 3
				RecLock("NVJ",.F.)
				If (nPos := aScan(aPesq,{|aX| aX[2] == NVJ->NVJ_PESQUI})) > 0
					NVJ->NVJ_CASJUR := '0' + NVJ->NVJ_CASJUR
					NVJ->NVJ_CPESQ := Padl(aPesq[nPos][1],3,'0')
				Else
					NVJ->(dbDelete())
				EndIf
				NVJ->(MsUnlock())
			EndIf
			NVJ->(DbSkip())
		EndDo
		
		DbSelectArea("NVK")
		NVK->(DbGoTop())
		Do While NVK->(!Eof())
			If Empty(NVK->NVK_CPESQ)
				RecLock("NVK",.F.)
				If (nPos := aScan(aPesq,{|aX| aX[2] == NVK->NVK_PESQ})) > 0
					NVK->NVK_CPESQ := Padl(aPesq[nPos][1],3,'0')
				EndIf
				NVK->(MsUnlock())
			EndIf
			NVK->(DbSkip())
		EndDo
	EndIf
	
	RestArea( aAreaNVG )
	RestArea( aAreaNVH )
	RestArea( aAreaNVJ )
	RestArea( aAreaNVK )
	
EndIf

RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA158AAsj()
Função que ajusta o código de assunto jurídico das tabelas, passando de
tamanho 2 para 3

Uso Geral
@author Jorge Luis Branco Martins Junior
@since 17/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA158AAsj()
Local aArea			:= GetArea()

DbSelectArea("NSZ")
NSZ->(DbGoTop())
Do While NSZ->(!Eof())
	If Len(AllTrim(NSZ->NSZ_TIPOAS)) < 3
		RecLock("NSZ",.F.)
		NSZ->NSZ_TIPOAS := '0' + NSZ->NSZ_TIPOAS
		NSZ->(MsUnlock())
	EndIf
	NSZ->(DbSkip())
End

DbSelectArea("NVJ")
NVJ->(DbGoTop())
Do While NVJ->(!Eof())
	If Len(AllTrim(NVJ->NVJ_CASJUR)) < 3
		RecLock("NVJ",.F.)
		NVJ->NVJ_CASJUR := '0' + NVJ->NVJ_CASJUR
		NVJ->(MsUnlock())
	EndIf
	NVJ->(DbSkip())
End

DbSelectArea("NVL")
NVL->(DbGoTop())
Do While NVL->(!Eof())
	If Len(AllTrim(NVL->NVL_CTIPOA)) < 3
		RecLock("NVL",.F.)
		NVL->NVL_CTIPOA := '0' + NVL->NVL_CTIPOA
		NVL->(MsUnlock())
	EndIf
	NVL->(DbSkip())
End

DbSelectArea("NUZ")
NUZ->(DbGoTop())
Do While NUZ->(!Eof())
	If Len(AllTrim(NUZ->NUZ_CTAJUR)) < 3
		RecLock("NUZ",.F.)
		NUZ->NUZ_CTAJUR := '0' + NUZ->NUZ_CTAJUR
		NUZ->(MsUnlock())
	EndIf
	NUZ->(DbSkip())
End

RestArea(aArea)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J74CpoReal
Retorna se o contexto do campo é real.
Uso Geral.

@param 	cTabela		Tabela de referencia

@author André Spirigoni Pinto
@since 03/06/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J74CpoReal( cCampo )
Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )
Local lRet     := .F.
Local nTamSeek  := 0

DbSelectArea("SX3")
SX3->( dbSetOrder( 2 ) )

nTamSeek  := Len( SX3->X3_CAMPO )

If SX3->( dbSeek( PadR(cCampo, nTamSeek ) ) )
	lRet := (SX3->X3_CONTEXT != 'V')
EndIf

RestArea( aAreaSX3 )
RestArea( aArea )
Return lRet


/////////////////////////////////////////////////////////////////////////////



//-------------------------------------------------------------------
/*/{Protheus.doc} ExistTab()
Verifica se existe a tabala no dicionário e cria no banco

@param 	 aTabela	array de Tabela para verifição.

@author Luciano Pereira dos Santos
@since 07/08/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExistTab(aTabelas )
Local aArea    := GetArea()
Local aAreaSX2 := SX2->( GetArea() )
Local aAreaSIX := SIX->( GetArea() )
Local aAreaSX3 := SX3->( GetArea() )
Local lRet     := .T.
Local nI       := 0

For nI := 1 to Len(aTabelas)
	SX2->( dbSetOrder( 1 ) ) //X2_CHAVE
	If SX2->( dbSeek( aTabelas[nI] ) )
		SIX->( dbSetOrder( 1 ) ) //INDICE+ORDEM
		If SIX->( dbSeek( aTabelas[nI] ) )
			SX3->( dbSetOrder( 1 ) ) //X3_ARQUIVO+X3_ORDEM
			If SX3->( dbSeek( aTabelas[nI] ) )
				If !(lRet := ChkFile(aTabelas[nI]))
					Exit
				EndIf
			Else
				lRet := .F.
				Exit
			EndIf
		Else
			lRet := .F.
			Exit
		EndIf
	Else
		lRet := .F.
		Exit
	EndIf
Next nI

RestArea( aAreaSX2 )
RestArea( aAreaSIX )
RestArea( aAreaSX3 )
RestArea( aArea )

Return lRet



/////////////////////////////////////////////////////////////////////////////
