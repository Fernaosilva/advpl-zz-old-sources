#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} UPAGR001
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  17/07/14sxb
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPAGR001( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := "ocorram eventuais falhas, esse backup possa ser restaurado."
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
		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( "Atualização Realizada.", "UPAGR001" )
				Else
					MsgStop( "Atualização não Realizada.", "UPAGR001" )
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "UPAGR001" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPAGR001" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  16/06/14
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := "Arquivos Texto" + "(*.TXT)|*.txt|"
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
				MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )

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
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SX7
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SXA
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de pastas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SX9
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9( @cTexto )
			
			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de consultas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )
			
			// Alexandre José Cuchi	
			// Função para marcar update como usado.			
			If FindFunction("AGRUPDATU") 
					AGRUPDATU("U_UPAGR001")
			EndIf
			
			RpcClearEnv()

		Next nI
		
		
		If IsInCallStack("U_AGRUPD"); Return lRet;EndIf  
		
		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += " Dados Ambiente" + CRLF
			cAux += " --------------------"  + CRLF
			cAux += " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt  + CRLF
			cAux += " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
			cAux += " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
			cAux += " DataBase...........: " + DtoC( dDataBase )  + CRLF
			cAux += " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time()  + CRLF
			cAux += " Environment........: " + GetEnvServer()  + CRLF
			cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
			cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
			cAux += " Versão.............: " + GetVersao(.T.)  + CRLF
			cAux += " Usuário TOTVS .....: " + __cUserId + " " +  cUserName + CRLF
			cAux += " Computer Name......: " + GetComputerName() + CRLF

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += " Dados Thread" + CRLF
				cAux += " --------------------"  + CRLF
				cAux += " Usuário da Rede....: " + aInfo[nPos][1] + CRLF
				cAux += " Estação............: " + aInfo[nPos][2] + CRLF
				cAux += " Programa Inicial...: " + aInfo[nPos][5] + CRLF
				cAux += " Environment........: " + aInfo[nPos][6] + CRLF
				cAux += " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time()  + CRLF
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12 


 			

			Define MsDialog oDlg Title "Atualização concluida." From 3, 0 to 340, 417 Pixel

			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont

			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
			Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
			MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel

			Activate MsDialog oDlg Center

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
@since  16/06/14
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SX2" + CRLF + CRLF

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DXD
//
aAdd( aSX2, { ;
	'DXD'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DXD'+cEmpr																, ; //X2_ARQUIVO
	'Cadastro de Blocos'													, ; //X2_NOME
	'Cadastro de Blocos'											, ; //X2_NOMESPA
	'Cadastro de Blocos'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DXD_FILIAL+DXD_SAFRA+DXD_CODIGO'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	67																		} ) //X2_MODULO

//
// Tabela DXM
//
aAdd( aSX2, { ;
	'DXM'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DXM'+cEmpr																, ; //X2_ARQUIVO
	'Romaneio de Entrada'													, ; //X2_NOME
	'Lista de Embarque de Entrada'											, ; //X2_NOMESPA
	'Packing List'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DXM_FILIAL+DXM_CODIGO'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	67																		} ) //X2_MODULO

//
// Tabela NP0
//
aAdd( aSX2, { ;
	'NP0'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NP0'+cEmpr																, ; //X2_ARQUIVO
	'CLASSES DA CULTURA'													, ; //X2_NOME
	'CLASSES DA CULTURA'													, ; //X2_NOMESPA
	'CLASSES DA CULTURA'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	67																		} ) //X2_MODULO

//
// Tabela NPT
//
aAdd( aSX2, { ;
	'NPT'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NPT'+cEmpr																, ; //X2_ARQUIVO
	'Tipo de Análise'														, ; //X2_NOME
	'Tipo de Análise'														, ; //X2_NOMESPA
	'Tipo de Análise'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NPT_FILIAL+NPT_CODTA'													, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	67																		} ) //X2_MODULO

//
// Tabela NPU
//
aAdd( aSX2, { ;
	'NPU'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NPU'+cEmpr																, ; //X2_ARQUIVO
	'Variaveis de Análise'													, ; //X2_NOME
	'Variaveis de Análise'													, ; //X2_NOMESPA
	'Variaveis de Análise'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NPU_FILIAL+NPU_CODTA+NPU_CODVA'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	67																		} ) //X2_MODULO

//
// Tabela NPV
//
aAdd( aSX2, { ;
	'NPV'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NPV'+cEmpr															, ; //X2_ARQUIVO
	'Cadastro de Layout Análise'										, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NPV_FILIAL+NPV_CODIGO'												, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	67																		} ) //X2_MODULO

//
// Tabela NPW
//
aAdd( aSX2, { ;
	'NPW'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NPW'+cEmpr															, ; //X2_ARQUIVO
	'Campos do Layout de Análise'										, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NPW_FILIAL+NPW_LAYOUT+NPW_COL+NPW_CODTA+NPW_CAMPO'						, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	67																		} ) //X2_MODULO

//
// Tabela NPX
//
aAdd( aSX2, { ;
	'NPX'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NPX'+cEmpr															, ; //X2_ARQUIVO
	'Resultado de Análise'												, ; //X2_NOME
	'Resultado de Análise'												, ; //X2_NOMESPA
	'Resultado de Análise'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NPX_FILIAL+NPX_SAFRA+NPX_CODPRO+NPX_LOTE+NPX_CODTA+NPX_CODVA+NPX_SEQ'		, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	67																		} ) //X2_MODULO		


//
// Tabela NKV
//
aAdd( aSX2, { ;
	'NKV'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NKV'+cEmpr														, ; //X2_ARQUIVO
	'Usuários X análise de lote'	   						, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NKV_FILIAL+NKV_USUARI+NKV_LAYOUT' 					, ; //X2_UNICO
	'E'																	, ; //X2_MODOEMP
	'E'																	, ; //X2_MODOUN
	0																		} ) //X2_MODULO
	

//
// Tabela NKW
//
aAdd( aSX2, { ;
	'NKW'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NKW'+cEmpr																, ; //X2_ARQUIVO
	'Produto X Documentos'													, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NKW_FILIAL+NKW_COMPON+NKW_DOCUME'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela NKX
//
aAdd( aSX2, { ;
	'NKX'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NKX'+cEmpr																, ; //X2_ARQUIVO
	'Documento do componente'												, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NKX_FILIAL+NKX_DOCUME'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela NKY
//
aAdd( aSX2, { ;
	'NKY'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'NKY'+cEmpr																, ; //X2_ARQUIVO
	'Configuracao impressao docment'										, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'NKY_FILIAL+NKY_DOCUME+NKY_SEQUEN'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO
	
															
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += "Foi incluída a tabela " + aSX2[nI][1] + CRLF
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

			cTexto += "Foi alterada a chave única da tabela " + aSX2[nI][1] + CRLF
		EndIf

	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  16/06/14
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cSeqAtu   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
// altera tamanho de campos
Local vVetSx3C  := {"DX0_TALHAO","DXL_TALHAO","NN3_TALHAO","NN4_TALHAO","NNP_TALHAO","NP1_TALHAO",;
	                 "NP5_TALHAO","NPA_TALHAO","NPO_TALHAO","DXL_FAZ","DXL_CODVAR"}


cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


//Altera tamanho de campos
DbselectArea("SX3")
DbSetOrder(2)
For nI := 1 To Len(vVetSx3c)
   cSx3C := vVetSx3C[nI]+Space(Len(SXB->XB_ALIAS)- len(vVetSx3C[nI]))
   If Dbseek(cSx3C)
      nTam := If(nI < 10,10,SX3->X3_TAMANHO)  
      aAdd(aSX3,{{SX3->X3_ARQUIVO,.T.},{SX3->X3_ORDEM,.T.},{SX3->X3_CAMPO,.T.},{SX3->X3_TIPO,.T.},{nTam,.T.},{SX3->X3_DECIMAL,.T.},;
	              {SX3->X3_TITULO,.T.},{SX3->X3_TITSPA,.T.},{SX3->X3_TITENG,.T.},{SX3->X3_DESCRIC,.T.},{SX3->X3_DESCSPA,.T.},{SX3->X3_DESCENG,.T.},;
	              {SX3->X3_PICTURE,.T.},{SX3->X3_VALID,.T.},{SX3->X3_USADO,.T.},{SX3->X3_RELACAO,.T.},{SX3->X3_F3,.T.},{SX3->X3_NIVEL,.T.},; 
	              {SX3->X3_RESERV,.T.},{SX3->X3_CHECK,.T.},{SX3->X3_TRIGGER,.T.},{SX3->X3_PROPRI,.T.},{SX3->X3_BROWSE,.T.},{SX3->X3_VISUAL,.T.},; 
	              {SX3->X3_CONTEXT,.T.},{SX3->X3_OBRIGAT,.T.},{SX3->X3_VLDUSER,.T.},{SX3->X3_CBOX,.T.},{SX3->X3_CBOXSPA,.T.},{SX3->X3_CBOXENG,.T.},;
	              {SX3->X3_PICTVAR,.T.},{SX3->X3_WHEN,.T.},{SX3->X3_INIBRW,.T.},{SX3->X3_GRPSXG,.T.},{SX3->X3_FOLDER,.T.},{SX3->X3_PYME,.T.}})
	EndIf
Next nI

//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//


//
// Campos Tabela ADA
//
aAdd( aSX3, { ;
	{ 'ADA'																, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'ADA_SAFRA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Safra'																, .F. }, ; //X3_TITULO
	{ 'Cosecha'															, .F. }, ; //X3_TITSPA
	{ 'Crop'																, .F. }, ; //X3_TITENG
	{ 'Safra Contratada'													, .F. }, ; //X3_DESCRIC
	{ 'Cosecha Contratada'												, .F. }, ; //X3_DESCSPA
	{ 'Contracted Crop'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCpo( "NN1" )'												, .F. }, ; //X3_VALID
	{	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NN1'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'S'																	, .F. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'ADA'																, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'ADA_CODSAF'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cod. Safra'														, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ ''																	, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJU').Or.Vazio()"										, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NJU'																, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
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
	{ ''																	, .F. }} ) //X3_PYME	
//
// Campos Tabela ADB
//	
aAdd( aSX3, { ;
	{ 'ADB'																	,.F. }, ; //X3_ARQUIVO
	{ ''																	,.F. }, ; //X3_ORDEM
	{ 'ADB_LOCAL'															,.F. }, ; //X3_CAMPO
	{ 'C'																	,.F. }, ; //X3_TIPO
	{ 10																	,.F. }, ; //X3_TAMANHO
	{ 0																		,.F. }, ; //X3_DECIMAL
	{ 'Local'																,.F. }, ; //X3_TITULO
	{ 'Local'																,.F. }, ; //X3_TITSPA
	{ 'Local'																,.F. }, ; //X3_TITENG
	{ 'Local'																,.F. }, ; //X3_DESCRIC
	{ 'Local'																,.F. }, ; //X3_DESCSPA
	{ 'Local'																,.F. }, ; //X3_DESCENG
	{ '@!'																	,.F. }, ; //X3_PICTURE
	{ 'Vazio() .or. ExistCpo("NNR") .And. Ft400Multt()'						,.T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				,.T. }, ; //X3_USADO
	{ ''																	,.F. }, ; //X3_RELACAO
	{ 'NNR'																	,.F. }, ; //X3_F3
	{ 1																		,.F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													,.F. }, ; //X3_RESERV
	{ ''																	,.F. }, ; //X3_CHECK
	{ ''																	,.F. }, ; //X3_TRIGGER
	{ ''																	,.F. }, ; //X3_PROPRI
	{ 'S'																	,.F. }, ; //X3_BROWSE
	{ 'A'																	,.F. }, ; //X3_VISUAL
	{ 'R'																	,.F. }, ; //X3_CONTEXT
	{ ''																	,.F. }, ; //X3_OBRIGAT
	{ ''																	,.F. }, ; //X3_VLDUSER
	{ ''																	,.F. }, ; //X3_CBOX
	{ ''																	,.F. }, ; //X3_CBOXSPA
	{ ''																	,.F. }, ; //X3_CBOXENG
	{ ''																	,.F. }, ; //X3_PICTVAR
	{ ''																	,.F. }, ; //X3_WHEN
	{ ''																	,.F. }, ; //X3_INIBRW
	{ ''																	,.F. }, ; //X3_GRPSXG
	{ ''																	,.F. }, ; //X3_FOLDER
	{ ''																	,.F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'ADB'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'ADB_CULTRA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cultura'															, .F. }, ; //X3_TITULO
	{ 'Cultura'															, .F. }, ; //X3_TITSPA
	{ 'Cultura'															, .F. }, ; //X3_TITENG
	{ 'Cultura'															, .F. }, ; //X3_DESCRIC
	{ 'Cultura'															, .F. }, ; //X3_DESCSPA
	{ 'Cultura'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGR840ADBV() .And. ExistCpo("NP3",M->ADB_CULTRA,1) .Or. Vazio()'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	  Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	  Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NP3'																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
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
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'ADB'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'ADB_CTVAR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cultivar'															, .F. }, ; //X3_TITULO
	{ 'Cultivar'															, .F. }, ; //X3_TITSPA
	{ 'Cultivar'															, .F. }, ; //X3_TITENG
	{ 'Cultivar'															, .F. }, ; //X3_DESCRIC
	{ 'Cultivar'															, .F. }, ; //X3_DESCSPA
	{ 'Cultivar'															, .F. }, ; //X3_DESCENG
	{ '@'																	, .F. }, ; //X3_PICTURE
	{ 'AGR840ADBV() .And. ExistCpo("NP4",M->ADB_CTVAR,1) .Or. Vazio()'			, .T. }, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NP4'																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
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
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'ADB'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'ADB_CATEG'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Categoria'															, .F. }, ; //X3_TITULO
	{ 'Categoria'															, .F. }, ; //X3_TITSPA
	{ 'Categoria'															, .F. }, ; //X3_TITENG
	{ 'Categoria'															, .F. }, ; //X3_DESCRIC
	{ 'Categoria'															, .F. }, ; //X3_DESCSPA
	{ 'Categoria'															, .F. }, ; //X3_DESCENG
	{ '@'																	, .F. }, ; //X3_PICTURE
	{ 'AGR840ADBV() .And. ExistCpo("SX5","K1"+M->ADB_CATEG,1) .Or. Vazio()'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	  Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	  Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'K1'																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ 'N'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'ADB'																, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'ADB_PENE'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 4																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Peneira'															, .F. }, ; //X3_TITULO
	{ 'Peneira'															, .F. }, ; //X3_TITSPA
	{ 'Peneira'															, .F. }, ; //X3_TITENG
	{ 'Peneira'							 								, .F. }, ; //X3_DESCRIC
	{ 'Peneira'															, .F. }, ; //X3_DESCSPA
	{ 'Peneira'															, .F. }, ; //X3_DESCENG
	{ '@'																	, .F. }, ; //X3_PICTURE
	{ 'AGR840ADBV() .And. ExistCpo("NP7",M->ADB_PENE,1) .Or. Vazio()'				, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	  Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	  Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NP7'																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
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
	{ ''																	, .F. }} ) //X3_PYME



aAdd( aSX3, { ;
	{ 'DX0'																, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'DX0_FARDAO'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Fardao'																, .F. }, ; //X3_TITULO
	{ 'Fardo'																, .F. }, ; //X3_TITSPA
	{ 'Bale'																, .F. }, ; //X3_TITENG
	{ 'Código do Fardão'													, .F. }, ; //X3_DESCRIC
	{ 'Codigo del Fardo'													, .F. }, ; //X3_DESCSPA
	{ 'Bale Code'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGRA600VFD() .and. AGRA600RFD()'								, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'DXLROM'																, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }} ) //X3_PYME
	
//
// Tabela DX2  
//
aAdd( aSX3, { ;
{ 'DX2'															, .F. }, ; //X3_ARQUIVO
{ '09'																, .F. }, ; //X3_ORDEM
{ 'DX2_FORM'														, .F. }, ; //X3_CAMPO
{ 'C'																, .F. }, ; //X3_TIPO
{ 10																, .F. }, ; //X3_TAMANHO
{ 0																	, .F. }, ; //X3_DECIMAL
{ 'Formula'														, .F. }, ; //X3_TITULO
{ 'Formula'														, .F. }, ; //X3_TITSPA
{ 'Formula'														, .F. }, ; //X3_TITENG
{ 'Formula'														, .F. }, ; //X3_DESCRIC
{ 'Formula'														, .F. }, ; //X3_DESCSPA
{ 'Formula'														, .F. }, ; //X3_DESCENG
{ '@!'																, .F. }, ; //X3_PICTURE
{ ''																, .F. }, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F. }, ; //X3_USADO
{ ''																, .F. }, ; //X3_RELACAO
{ ''																, .F. }, ; //X3_F3
{ 0																	, .F. }, ; //X3_NIVEL
{ Chr(254) + Chr(192)											, .F. }, ; //X3_RESERV
{ ''																, .F. }, ; //X3_CHECK
{ ''																, .F. }, ; //X3_TRIGGER
{ ''																, .F. }, ; //X3_PROPRI
{ 'S'																, .F. }, ; //X3_BROWSE
{ 'A'																, .F. }, ; //X3_VISUAL
{ 'R'																, .F. }, ; //X3_CONTEXT
{ ''																, .F. }, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F. }, ; //X3_CBOX
{ ''																, .F. }, ; //X3_CBOXSPA
{ ''																, .F. }, ; //X3_CBOXENG
{ ''																, .F. }, ; //X3_PICTVAR
{ ''																, .F. }, ; //X3_WHEN
{ ''																, .F. }, ; //X3_INIBRW
{ ''																, .F. }, ; //X3_GRPSXG
{ ''																, .F. }, ; //X3_FOLDER
{ ''																, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX2'															, .F. }, ; //X3_ARQUIVO
{ '10'																, .F. }, ; //X3_ORDEM
{ 'DX2_OPE'														, .F. }, ; //X3_CAMPO
{ 'C'																, .F. }, ; //X3_TIPO
{ 1																	, .F. }, ; //X3_TAMANHO
{ 0																	, .F. }, ; //X3_DECIMAL
{ 'Operador'														, .F. }, ; //X3_TITULO
{ 'Operador'														, .F. }, ; //X3_TITSPA
{ 'Operador'														, .F. }, ; //X3_TITENG
{ 'Operador'														, .F. }, ; //X3_DESCRIC
{ 'Operador'														, .F. }, ; //X3_DESCSPA
{ 'Operador'														, .F. }, ; //X3_DESCENG
{ '@!'																, .F. }, ; //X3_PICTURE
{ 'PERTENCE("+-*/")'												, .F. }, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)		, .F. }, ; //X3_USADO
{ ''																, .F. }, ; //X3_RELACAO
{ ''																, .F. }, ; //X3_F3
{ 0																	, .F. }, ; //X3_NIVEL
{ Chr(254) + Chr(192)											, .F. }, ; //X3_RESERV
{ ''																, .F. }, ; //X3_CHECK
{ ''																, .F. }, ; //X3_TRIGGER
{ ''																, .F. }, ; //X3_PROPRI
{ 'S'																, .F. }, ; //X3_BROWSE
{ 'A'																, .F. }, ; //X3_VISUAL
{ 'R'																, .F. }, ; //X3_CONTEXT
{ ''																, .F. }, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F. }, ; //X3_CBOX
{ ''																, .F. }, ; //X3_CBOXSPA
{ ''																, .F. }, ; //X3_CBOXENG
{ ''																, .F. }, ; //X3_PICTVAR
{ ''																, .F. }, ; //X3_WHEN
{ ''																, .F. }, ; //X3_INIBRW
{ ''																, .F. }, ; //X3_GRPSXG
{ ''																, .F. }, ; //X3_FOLDER
{ ''																, .F. }} ) //X3_PYME

//
// Tabela DX7
//
aAdd( aSX3, { ;
{ 'DX7'															, .F.}, ; //X3_ARQUIVO
{ '06'																, .F.}, ; //X3_ORDEM
{ 'DX7_NMLAB'														, .F.}, ; //X3_CAMPO
{ 'C'																, .F.}, ; //X3_TIPO
{ 50																, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'Nome Lab.'														, .F.}, ; //X3_TITULO
{ 'Nom Lab.'														, .F.}, ; //X3_TITSPA
{ 'Lab. Name'														, .F.}, ; //X3_TITENG
{ 'Nome do Laboratório'											, .F.}, ; //X3_DESCRIC
{ 'Nombre del Laboratorio'										, .F.}, ; //X3_DESCSPA
{ 'Laboratory Name'												, .F.}, ; //X3_DESCENG
{ ''																, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ 'IF(!INCLUI, Posicione("SA2",1,xFilial("SA2")+DX7->(DX7_LAB+DX7_UNI),"A2_NREDUZ"),"")', .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(214) + Chr(128)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'V'																, .F.}, ; //X3_VISUAL
{ 'V'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ 'Posicione("SA2",1,xFilial("SA2")+DX7->(DX7_LAB+DX7_UNI),"A2_NREDUZ")'	, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ 'N'																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '11'																, .F.}, ; //X3_ORDEM
{ 'DX7_SFI'															, .F.}, ; //X3_CAMPO
{ 'N'																, .F.}, ; //X3_TIPO
{ 4																	, .F.}, ; //X3_TAMANHO
{ 1																	, .F.}, ; //X3_DECIMAL
{ 'SFI'																, .F.}, ; //X3_TITULO
{ 'SFI'																, .F.}, ; //X3_TITSPA
{ 'SFI'																, .F.}, ; //X3_TITENG
{ 'Qte fib curtas da amostra'										, .F.}, ; //X3_DESCRIC
{ 'Ctd.fib.cortas de la mues'										, .F.}, ; //X3_DESCSPA
{ 'Amt short fibers in samp.'										, .F.}, ; //X3_DESCENG
{ '@E 99.9'															, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(222) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ 'S'																, .F.}} ) //X3_PYME
		
aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '14'																, .F.}, ; //X3_ORDEM
{ 'DX7_AREA'														, .F.}, ; //X3_CAMPO
{ 'N'																, .F.}, ; //X3_TIPO
{ 4																	, .F.}, ; //X3_TAMANHO
{ 2																	, .F.}, ; //X3_DECIMAL
{ 'Area'															, .F.}, ; //X3_TITULO
{ 'Area'															, .F.}, ; //X3_TITSPA
{ 'Area'															, .F.}, ; //X3_TITENG
{ 'Total de impurezas'												, .F.}, ; //X3_DESCRIC
{ 'Total de impurezas'												, .F.}, ; //X3_DESCSPA
{ 'Total of impurities'												, .F.}, ; //X3_DESCENG
{ '@E 9.99'															, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(222) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ 'S'																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '15'																, .F.}, ; //X3_ORDEM
{ 'DX7_CSP'															, .F.}, ; //X3_CAMPO
{ 'N'																, .F.}, ; //X3_TIPO
{ 7																	, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'CSP'																, .F.}, ; //X3_TITULO
{ 'CSP'																, .F.}, ; //X3_TITSPA
{ 'CSP'																, .F.}, ; //X3_TITENG
{ 'Indice de fiabilidade'											, .F.}, ; //X3_DESCRIC
{ 'Indice de fiabilidad'											, .F.}, ; //X3_DESCSPA
{ 'Reliability Index'												, .F.}, ; //X3_DESCENG
{ '@E 9999'															, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(222) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ 'S'																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '16'																, .F.}, ; //X3_ORDEM
{ 'DX7_CG'															, .F.}, ; //X3_CAMPO
{ 'C'																, .F.}, ; //X3_TIPO
{ 4																	, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'C.G'																, .F.}, ; //X3_TITULO
{ 'C.G'																, .F.}, ; //X3_TITSPA
{ 'C.D.'															, .F.}, ; //X3_TITENG
{ 'Grau de cor'														, .F.}, ; //X3_DESCRIC
{ 'Grado de color'													, .F.}, ; //X3_DESCSPA
{ 'Color Degree'													, .F.}, ; //X3_DESCENG
{ '@E 9999'															, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(222) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'N'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ 'S'																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '17'																, .F.}, ; //X3_ORDEM
{ 'DX7_MAISB'														, .F.}, ; //X3_CAMPO
{ 'N'																, .F.}, ; //X3_TIPO
{ 4																	, .F.}, ; //X3_TAMANHO
{ 1																	, .F.}, ; //X3_DECIMAL
{ '+B'																, .F.}, ; //X3_TITULO
{ '+B'																, .F.}, ; //X3_TITSPA
{ '+B'																, .F.}, ; //X3_TITENG
{ 'Grau de amarelamento'											, .F.}, ; //X3_DESCRIC
{ 'Nivel de amarilleo'												, .F.}, ; //X3_DESCSPA
{ 'Yellowing Degree'												, .F.}, ; //X3_DESCENG
{ '@E 99.9'															, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(214) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'V'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ 'S'																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '20'																, .F.}, ; //X3_ORDEM
{ 'DX7_UHM'															, .F.}, ; //X3_CAMPO
{ 'N'																, .F.}, ; //X3_TIPO
{ 20																, .F.}, ; //X3_TAMANHO
{ 2																	, .F.}, ; //X3_DECIMAL
{ 'UHM'																, .F.}, ; //X3_TITULO
{ 'UHM'																, .F.}, ; //X3_TITSPA
{ 'UHM'																, .F.}, ; //X3_TITENG
{ 'Comprimento de Fibra'											, .F.}, ; //X3_DESCRIC
{ 'Tamano de Fibra'													, .F.}, ; //X3_DESCSPA
{ 'Fiber Lenght'													, .F.}, ; //X3_DESCENG
{ '@E 9.99'															, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(222) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ 'S'																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '21'																, .F.}, ; //X3_ORDEM
{ 'DX7_MATU'														, .F.}, ; //X3_CAMPO
{ 'N'																, .F.}, ; //X3_TIPO
{ 4																	, .F.}, ; //X3_TAMANHO
{ 2																	, .F.}, ; //X3_DECIMAL
{ 'MATU100'															, .F.}, ; //X3_TITULO
{ 'MATU100'															, .F.}, ; //X3_TITSPA
{ 'MATU100'															, .F.}, ; //X3_TITENG
{ 'Maturidade.'														, .F.}, ; //X3_DESCRIC
{ 'Maturidad'														, .F.}, ; //X3_DESCSPA
{ 'Maturity'														, .F.}, ; //X3_DESCENG
{ '@E 9.99'															, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(222) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ 'S'																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '22'																, .F.}, ; //X3_ORDEM
{ 'DX7_SCI'															, .F.}, ; //X3_CAMPO
{ 'N'																, .F.}, ; //X3_TIPO
{ 3																	, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'Sci'																, .F.}, ; //X3_TITULO
{ 'Sci'																, .F.}, ; //X3_TITSPA
{ 'Sci'																, .F.}, ; //X3_TITENG
{ 'Sci'																, .F.}, ; //X3_DESCRIC
{ 'Sci'																, .F.}, ; //X3_DESCSPA
{ 'Sci'																, .F.}, ; //X3_DESCENG
{ '@E 999'															, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 1																	, .F.}, ; //X3_NIVEL
{ Chr(254) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'N'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ ''																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '23'																, .F.}, ; //X3_ORDEM
{ 'DX7_ATIVO'														, .F.}, ; //X3_CAMPO
{ 'C'																, .F.}, ; //X3_TIPO
{ 1																	, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'Ativo'															, .F.}, ; //X3_TITULO
{ 'Ativo'															, .F.}, ; //X3_TITSPA
{ 'Ativo'															, .F.}, ; //X3_TITENG
{ 'Ativo'															, .F.}, ; //X3_DESCRIC
{ 'Ativo'															, .F.}, ; //X3_DESCSPA
{ 'Ativo'															, .F.}, ; //X3_DESCENG
{ '@!'																, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ "'1'"																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 0																	, .F.}, ; //X3_NIVEL
{ Chr(254) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ '1=Sim;2=Nao'														, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ ''																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '24'																, .F.}, ; //X3_ORDEM
{ 'DX7_DATU'														, .F.}, ; //X3_CAMPO
{ 'D'																, .F.}, ; //X3_TIPO
{ 8																	, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'Dt Atual'														, .F.}, ; //X3_TITULO
{ 'Dt Atual'														, .F.}, ; //X3_TITSPA
{ 'Dt Atual'														, .F.}, ; //X3_TITENG
{ 'Data Atualizacao'												, .F.}, ; //X3_DESCRIC
{ 'Data Atualizacao'												, .F.}, ; //X3_DESCSPA
{ 'Data Atualizacao'												, .F.}, ; //X3_DESCENG
{ ''																, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 0																	, .F.}, ; //X3_NIVEL
{ Chr(254) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ ''																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '25'																, .F.}, ; //X3_ORDEM
{ 'DX7_USUATU'														, .F.}, ; //X3_CAMPO
{ 'C'																, .F.}, ; //X3_TIPO
{ 50																, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'Usuario'															, .F.}, ; //X3_TITULO
{ 'Usuario'															, .F.}, ; //X3_TITSPA
{ 'Usuario'															, .F.}, ; //X3_TITENG
{ 'Usuario Atualiz'													, .F.}, ; //X3_DESCRIC
{ 'Usuario Atualiz'													, .F.}, ; //X3_DESCSPA
{ 'Usuario Atualiz'													, .F.}, ; //X3_DESCENG
{ ''																, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 0																	, .F.}, ; //X3_NIVEL
{ Chr(254) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ ''																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '26'																, .F.}, ; //X3_ORDEM
{ 'DX7_FARDO'														, .F.}, ; //X3_CAMPO
{ 'C'																, .F.}, ; //X3_TIPO
{ 6																	, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'Cod. Fardo'														, .F.}, ; //X3_TITULO
{ 'Cod. Fardo'														, .F.}, ; //X3_TITSPA
{ 'Cod. Fardo'														, .F.}, ; //X3_TITENG
{ 'Codigo do Fardo'													, .F.}, ; //X3_DESCRIC
{ 'Codigo do Fardo'													, .F.}, ; //X3_DESCSPA
{ 'Codigo do Fardo'													, .F.}, ; //X3_DESCENG
{ '@!'																, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 0																	, .F.}, ; //X3_NIVEL
{ Chr(254) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ ''																, .F.}} ) //X3_PYME

aAdd( aSX3, { ;
{ 'DX7'																, .F.}, ; //X3_ARQUIVO
{ '27'																, .F.}, ; //X3_ORDEM
{ 'DX7_PRENSA'														, .F.}, ; //X3_CAMPO
{ 'C'																, .F.}, ; //X3_TIPO
{ 1																	, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'Num. Prensa'														, .F.}, ; //X3_TITULO
{ 'Num. Prensa'														, .F.}, ; //X3_TITSPA
{ 'Num. Prensa'														, .F.}, ; //X3_TITENG
{ 'Numero da Prensa'												, .F.}, ; //X3_DESCRIC
{ 'Numero da Prensa'												, .F.}, ; //X3_DESCSPA
{ 'Numero da Prensa'												, .F.}, ; //X3_DESCENG
{ '@!'																, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 0																	, .F.}, ; //X3_NIVEL
{ Chr(254) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ ''																, .F.}} ) //X3_PYME
aAdd( aSX3, { ;
{ 'DX7'															, .F.}, ; //X3_ARQUIVO
{ '28'																, .F.}, ; //X3_ORDEM
{ 'DX7_HORA'														, .F.}, ; //X3_CAMPO
{ 'C'																, .F.}, ; //X3_TIPO
{ 5																	, .F.}, ; //X3_TAMANHO
{ 0																	, .F.}, ; //X3_DECIMAL
{ 'Hora'															, .F.}, ; //X3_TITULO
{ 'Hora'															, .F.}, ; //X3_TITSPA
{ 'Hora'															, .F.}, ; //X3_TITENG
{ 'Hora'															, .F.}, ; //X3_DESCRIC
{ 'Hora'															, .F.}, ; //X3_DESCSPA
{ 'Hora'															, .F.}, ; //X3_DESCENG
{ '@9 99:99'														, .F.}, ; //X3_PICTURE
{ ''																, .F.}, ; //X3_VALID
{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, .F.}, ; //X3_USADO
{ ''																, .F.}, ; //X3_RELACAO
{ ''																, .F.}, ; //X3_F3
{ 0																	, .F.}, ; //X3_NIVEL
{ Chr(254) + Chr(192)												, .F.}, ; //X3_RESERV
{ ''																, .F.}, ; //X3_CHECK
{ ''																, .F.}, ; //X3_TRIGGER
{ ''																, .F.}, ; //X3_PROPRI
{ 'S'																, .F.}, ; //X3_BROWSE
{ 'A'																, .F.}, ; //X3_VISUAL
{ 'R'																, .F.}, ; //X3_CONTEXT
{ ''																, .F.}, ; //X3_OBRIGAT
{ ''																, .F. }, ; //X3_VLDUSER
{ ''																, .F.}, ; //X3_CBOX
{ ''																, .F.}, ; //X3_CBOXSPA
{ ''																, .F.}, ; //X3_CBOXENG
{ ''																, .F.}, ; //X3_PICTVAR
{ ''																, .F.}, ; //X3_WHEN
{ ''																, .F.}, ; //X3_INIBRW
{ ''																, .F.}, ; //X3_GRPSXG
{ ''																, .F.}, ; //X3_FOLDER
{ ''																, .F.}} ) //X3_PYME

//
// Campos Tabela DXC
//

aAdd( aSX3, { ;
	{ 'DXC'																, .F. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'DXC_RATEIO'														, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 7																		, .T. }, ; //X3_TAMANHO
	{ 4																		, .T. }, ; //X3_DECIMAL
	{ '% Rateio'															, .F. }, ; //X3_TITULO
	{ '% prorrateo'														, .F. }, ; //X3_TITSPA
	{ 'Proration %'														, .F. }, ; //X3_TITENG
	{ '% Rateio de custo'												, .F. }, ; //X3_DESCRIC
	{ '% prorrateo de costo'												, .F. }, ; //X3_DESCSPA
	{ '% of cost proration'												, .F. }, ; //X3_DESCENG
	{ '@E 999.99'															, .F. }, ; //X3_PICTURE
	{ 'positivo()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	
//
// Campos Tabela DXD
//
aAdd( aSX3, { ;
	{ 'DXD'																, .F. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_FILIAL'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Filial'																, .F. }, ; //X3_TITULO
	{ 'Sucursal'															, .F. }, ; //X3_TITSPA
	{ 'Branch'																, .F. }, ; //X3_TITENG
	{ 'Filial do Sistema'												, .F. }, ; //X3_DESCRIC
	{ 'Sucursal del Sistema'												, .F. }, ; //X3_DESCSPA
	{ 'System Branch'														, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ '033'																, .F. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_SAFRA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Safra'																, .T. }, ; //X3_TITULO
	{ 'Cosecha'																, .T. }, ; //X3_TITSPA
	{ 'Yield'																, .T. }, ; //X3_TITENG
	{ 'Safra de Produção'													, .T. }, ; //X3_DESCRIC
	{ 'Cosecha de produccion'												, .T. }, ; //X3_DESCSPA
	{ 'Production Yield'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGRA650CPO()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NN1'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_CODIGO'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Bloco'																, .F. }, ; //X3_TITULO
	{ 'Bloco'																, .F. }, ; //X3_TITSPA
	{ 'Bloco'																, .F. }, ; //X3_TITENG
	{ 'Código do Bloco'													, .F. }, ; //X3_DESCRIC
	{ 'Codigo del Bloque'												, .F. }, ; //X3_DESCSPA
	{ 'Block Code'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistChav("DXD",M->DXD_SAFRA+M->DXD_CODIGO,1)'				, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'Inclui'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_CLACOM'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 4																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Class.Com.'														, .F. }, ; //X3_TITULO
	{ 'Clas.Com.'															, .F. }, ; //X3_TITSPA
	{ 'Com. Class.'														, .F. }, ; //X3_TITENG
	{ 'Classificação Comercial'											, .F. }, ; //X3_DESCRIC
	{ 'Clasificacion Comercial'											, .F. }, ; //X3_DESCSPA
	{ 'Commercial Classification'										, .F. }, ; //X3_DESCENG
	{ '@9 99-9'															, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("DXA",M->DXD_CLACOM)'					, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'DXA'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_QTDMAX'														, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Qtd. Max.'															, .F. }, ; //X3_TITULO
	{ 'Cant Max.'															, .F. }, ; //X3_TITSPA
	{ 'Max Amt.'															, .F. }, ; //X3_TITENG
	{ 'Quantidade Maxima'												, .F. }, ; //X3_DESCRIC
	{ 'Cantidad Maxima'													, .F. }, ; //X3_DESCSPA
	{ 'Maximum Amount'													, .F. }, ; //X3_DESCENG
	{ '@E 999'																, .F. }, ; //X3_PICTURE
	{ 'Positivo()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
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
	{ 'DXD'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_PRDTOR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Produtor'															, .T. }, ; //X3_TITULO
	{ 'Productor'															, .T. }, ; //X3_TITSPA
	{ 'Producer'															, .T. }, ; //X3_TITENG
	{ 'Código do Produtor'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo de Productor'													, .T. }, ; //X3_DESCSPA
	{ 'Producer Code'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("DX8",M->DXD_PRDTOR+IIF(!Empty(M->DXD_LJPRO),M->DXD_LJPRO,""))', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'DX8'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_LJPRO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Lj. Produtor'														, .T. }, ; //X3_TITULO
	{ 'Td Productor'														, .T. }, ; //X3_TITSPA
	{ 'Producer Sto'														, .T. }, ; //X3_TITENG
	{ 'Loja do produtor'													, .T. }, ; //X3_DESCRIC
	{ 'Tienda del Productor'												, .T. }, ; //X3_DESCSPA
	{ 'Producer Store'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("DX8",M->(DXD_PRDTOR+DXD_LJPRO))'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_NMPRDT'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Nome Prodtor'														, .T. }, ; //X3_TITULO
	{ 'Nom Prod.'															, .T. }, ; //X3_TITSPA
	{ 'ProducerName'														, .T. }, ; //X3_TITENG
	{ 'Nome do produtor'													, .T. }, ; //X3_DESCRIC
	{ 'Nombre del productor'												, .T. }, ; //X3_DESCSPA
	{ 'Producer Name'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ 'IF(!INCLUI,POSICIONE("DX8",1,XFILIAL("DX8")+M->(DXD_PRDTOR+DXD_LJPRO),"DX8_NOME")," ")', .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .T. }, ; //X3_RESERV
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
	{ 'Posicione("DX8",1,xFilial("DX8")+DXD->(DXD_PRDTOR+DXD_LJPRO),"DX8_NOME")', .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_FAZ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Fazenda'															, .T. }, ; //X3_TITULO
	{ 'Hacienda'															, .T. }, ; //X3_TITSPA
	{ 'Farm'																, .T. }, ; //X3_TITENG
	{ 'Fazenda do produtor'												, .T. }, ; //X3_DESCRIC
	{ 'Hacienda del Productor'											, .T. }, ; //X3_DESCSPA
	{ 'Producer Farm'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("NN2",M->(DXD_PRDTOR+DXD_LJPRO+DXD_FAZ),3)'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NN2DXD'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '10'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_NMFAZ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 30																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Nome Fazenda'														, .T. }, ; //X3_TITULO
	{ 'Nom. Hacien.'														, .T. }, ; //X3_TITSPA
	{ 'Farm Name'															, .T. }, ; //X3_TITENG
	{ 'Nome da fazen. do produto'										, .T. }, ; //X3_DESCRIC
	{ 'Nombre hacienda producto'										, .T. }, ; //X3_DESCSPA
	{ 'Product farm name'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("NN2",2,xFilial("NN2")+M->DXD_FAZ,"NN2_NOME")," ")'	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .T. }, ; //X3_RESERV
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
	{ 'Posicione("NN2",2,xFilial("NN2")+DXD->DXD_FAZ,"NN2_NOME")'	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '11'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_CODVAR'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Variedade'															, .T. }, ; //X3_TITULO
	{ 'Variedad'															, .T. }, ; //X3_TITSPA
	{ 'Variety'															, .T. }, ; //X3_TITENG
	{ 'Código da Variedade'												, .T. }, ; //X3_DESCRIC
	{ 'Codigo de la variedad'											, .T. }, ; //X3_DESCSPA
	{ 'Variety Code'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGRA650CPO()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NNV'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '12'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_DESCVR'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 30																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Desc. Var.'														, .T. }, ; //X3_TITULO
	{ 'Desc. Var.'														, .T. }, ; //X3_TITSPA
	{ 'Var. Desc.'														, .T. }, ; //X3_TITENG
	{ 'Descrição da Variedade'											, .T. }, ; //X3_DESCRIC
	{ 'Descripcion de Variedad'											, .T. }, ; //X3_DESCSPA
	{ 'Variety Description'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .T. }, ; //X3_RESERV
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
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '13'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_ENDXYZ'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'End. XYZ'															, .T. }, ; //X3_TITULO
	{ 'Dir XYZ'															, .T. }, ; //X3_TITSPA
	{ 'XYZ Add.'															, .T. }, ; //X3_TITENG
	{ 'Código do Endereço'												, .T. }, ; //X3_DESCRIC
	{ 'Codigo de Direccion'												, .T. }, ; //X3_DESCSPA
	{ 'Address Code'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '14'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_QTDVNC'														, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Qtd. Vinc.'														, .T. }, ; //X3_TITULO
	{ 'Ctd. Vinc.'														, .T. }, ; //X3_TITSPA
	{ 'Ass. Amt.'															, .T. }, ; //X3_TITENG
	{ 'Quantidade Vinculada'												, .T. }, ; //X3_DESCRIC
	{ 'Cantidad Vinculada'												, .T. }, ; //X3_DESCSPA
	{ 'Associated Amount'												, .T. }, ; //X3_DESCENG
	{ '@E 999'																, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXD'																, .T. }, ; //X3_ARQUIVO
	{ '16'																	, .T. }, ; //X3_ORDEM
	{ 'DXD_DATAEM'														, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Data Embal.'														, .T. }, ; //X3_TITULO
	{ 'Data Embal.'														, .T. }, ; //X3_TITSPA
	{ 'Data Embal.'														, .T. }, ; //X3_TITENG
	{ 'Data da Embalagem'												, .T. }, ; //X3_DESCRIC
	{ 'Data da Embalagem'												, .T. }, ; //X3_DESCSPA
	{ 'Data da Embalagem'												, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)												, .T. }, ; //X3_RESERV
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
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
//
// Tabela NPM
//
aAdd( aSX3, { ;
	{ 'NPM'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NPM_CODAC'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Autorização'															, .F. }, ; //X3_TITULO
	{ 'Autorizacion'														, .F. }, ; //X3_TITSPA
	{ 'Authoriz.'															, .F. }, ; //X3_TITENG
	{ 'Autorização Carregamento'											, .F. }, ; //X3_DESCRIC
	{ 'Autorizacion cargamento'												, .F. }, ; //X3_DESCSPA
	{ 'Load Authoriz.'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGRA900CPO()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NPGORD'																, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME


//
//
//
aAdd( aSX3, { ;
	{ 'DXI'																, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .F. }, ; //X3_ORDEM
	{ 'DXI_PSLIQU'														, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 2																		, .F. }, ; //X3_DECIMAL
	{ 'Peso Liquido'														, .F. }, ; //X3_TITULO
	{ 'Peso Neto'															, .F. }, ; //X3_TITSPA
	{ 'Net Weight'														, .F. }, ; //X3_TITENG
	{ 'Peso Liquido'														, .F. }, ; //X3_DESCRIC
	{ 'Peso Neto'															, .F. }, ; //X3_DESCSPA
	{ 'Net Weight'														, .F. }, ; //X3_DESCENG
	{ '@E 999.99'															, .F. }, ; //X3_PICTURE
	{ 'Positivo()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME
	
aAdd( aSX3, { ;
	{ 'DXI'																, .F. }, ; //X3_ARQUIVO
	{ '12'																	, .F. }, ; //X3_ORDEM
	{ 'DXI_DATA'															, .F. }, ; //X3_CAMPO
	{ 'D'																	, .F. }, ; //X3_TIPO
	{ 8																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Data'																, .F. }, ; //X3_TITULO
	{ 'Fecha'																, .F. }, ; //X3_TITSPA
	{ 'Date'																, .F. }, ; //X3_TITENG
	{ 'Data'																, .F. }, ; //X3_DESCRIC
	{ 'Fecha'																, .F. }, ; //X3_DESCSPA
	{ 'Date'																, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXI'																, .F. }, ; //X3_ARQUIVO
	{ '13'																	, .F. }, ; //X3_ORDEM
	{ 'DXI_HORA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 5																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Hora'																, .F. }, ; //X3_TITULO
	{ 'Hora'																, .F. }, ; //X3_TITSPA
	{ 'Time'																, .F. }, ; //X3_TITENG
	{ 'Hora'																, .F. }, ; //X3_DESCRIC
	{ 'Hora'																, .F. }, ; //X3_DESCSPA
	{ 'Time'																, .F. }, ; //X3_DESCENG
	{ '@! 99:99'															, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'N'																	, .F. }} ) //X3_PYME
		
//
// Campos Tabela DXJ
//
aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_FILIAL'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Filial'																, .F. }, ; //X3_TITULO
	{ 'Sucursal'															, .F. }, ; //X3_TITSPA
	{ 'Branch'																, .F. }, ; //X3_TITENG
	{ 'Filial do Sistema'												, .F. }, ; //X3_DESCRIC
	{ 'Sucursal del Sistema'												, .F. }, ; //X3_DESCSPA
	{ 'System Branch'														, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ '033'																, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_CODIGO'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Código'																, .F. }, ; //X3_TITULO
	{ 'Codigo'																, .F. }, ; //X3_TITSPA
	{ 'Code'																, .F. }, ; //X3_TITENG
	{ 'Código do Romaneio'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo de L Embarque'												, .F. }, ; //X3_DESCSPA
	{ 'Packing List Code'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistChav("DXJ")'													, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ 'GETSXENUM("DXJ","DXJ_CODIGO")'									, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'Inclui'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_TIPO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Tipo'																, .F. }, ; //X3_TITULO
	{ 'Tipo'																, .F. }, ; //X3_TITSPA
	{ 'Type'																, .F. }, ; //X3_TITENG
	{ 'Tipo do Romaneio'													, .F. }, ; //X3_DESCRIC
	{ 'Tipo de Lista de Embarque'										, .F. }, ; //X3_DESCSPA
	{ 'Packing List Type'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Pertence("12")'													, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ '"1"'																, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Visual;2=HVI'													, .F. }, ; //X3_CBOX
	{ '1=Visual;2=HVI'													, .F. }, ; //X3_CBOXSPA
	{ '1=Visual;2=HVI'													, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ 'Inclui'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_DATA'															, .F. }, ; //X3_CAMPO
	{ 'D'																	, .F. }, ; //X3_TIPO
	{ 8																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Data'																, .F. }, ; //X3_TITULO
	{ 'Fecha'																, .F. }, ; //X3_TITSPA
	{ 'Date'																, .F. }, ; //X3_TITENG
	{ 'Data do Romaneio'													, .F. }, ; //X3_DESCRIC
	{ 'Fecha de L Embarque'												, .F. }, ; //X3_DESCSPA
	{ 'Packing List Date'												, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ 'ddatabase'															, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'Inclui'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_CODCLA'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cod.Classifi'														, .F. }, ; //X3_TITULO
	{ 'Cod. Classif'														, .F. }, ; //X3_TITSPA
	{ 'Class. Cd.'														, .F. }, ; //X3_TITENG
	{ 'Código do Classificador'											, .F. }, ; //X3_DESCRIC
	{ 'Codigo del Clasificador'											, .F. }, ; //X3_DESCSPA
	{ 'Classificator Code'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("NNA")'									, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NNA'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_NOMCLA'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 35																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome Class.'														, .F. }, ; //X3_TITULO
	{ 'Nom Class.'														, .F. }, ; //X3_TITSPA
	{ 'Class. Name'														, .F. }, ; //X3_TITENG
	{ 'Nome do Classificador'											, .F. }, ; //X3_DESCRIC
	{ 'Nombre de Clasificador'											, .F. }, ; //X3_DESCSPA
	{ 'Classifier Name'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("NNA",1,xFilial("NNA")+M->DXJ_CODCLA,"NNA_NOME")," ")', .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'Posicione("NNA",1,xFilial("NNA")+DXJ->DXJ_CODCLA,"NNA_NOME")'		, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_CODCNJ'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Conjunto'															, .F. }, ; //X3_TITULO
	{ 'Conjunto'															, .F. }, ; //X3_TITSPA
	{ 'Set'																, .F. }, ; //X3_TITENG
	{ 'Código do Conjunto'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo del conjunto'												, .F. }, ; //X3_DESCSPA
	{ 'Set Code'														 	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("DXE")'									, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'DXE'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_SAFRA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Safra'																, .F. }, ; //X3_TITULO
	{ 'Cosecha'															, .F. }, ; //X3_TITSPA
	{ 'Crop'																, .F. }, ; //X3_TITENG
	{ 'Código da Safra'													, .F. }, ; //X3_DESCRIC
	{ 'Codigo de la cosecha'												, .F. }, ; //X3_DESCSPA
	{ 'Crop Code'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NN1")'									, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NN1'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_PRDTOR'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Produtor'															, .F. }, ; //X3_TITULO
	{ 'Productor'															, .F. }, ; //X3_TITSPA
	{ 'Producer'															, .F. }, ; //X3_TITENG
	{ 'Proprietário do Fardo'											, .F. }, ; //X3_DESCRIC
	{ 'Propietario del Fardo'											, .F. }, ; //X3_DESCSPA
	{ 'Bale Owner'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("DX8",M->(DXJ_PRDTOR+IIF(!Empty(M->DXJ_LJPRO),M->DXJ_LJPRO,"")))', .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'DX8'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'Inclui'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '001'																, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '10'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_LJPRO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'LJ. Produtor'														, .F. }, ; //X3_TITULO
	{ 'Td Productor'														, .F. }, ; //X3_TITSPA
	{ 'Producer Sto'														, .F. }, ; //X3_TITENG
	{ 'Loja do Produtor'													, .F. }, ; //X3_DESCRIC
	{ 'Tienda del Productor'												, .F. }, ; //X3_DESCSPA
	{ 'Producer Store'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("DX8",M->(DXJ_PRDTOR+DXJ_LJPRO))'		, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '11'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_NMPDTR'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome Prodtor'														, .F. }, ; //X3_TITULO
	{ 'Nom Prodtor'														, .F. }, ; //X3_TITSPA
	{ 'Prod. Name'														, .F. }, ; //X3_TITENG
	{ 'Nome do Produtor'													, .F. }, ; //X3_DESCRIC
	{ 'Nombre del productor'												, .F. }, ; //X3_DESCSPA
	{ 'Producer Name'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("DX8",1,xFilial("DX8")+M->(DXJ_PRDTOR+DXJ_LJPRO),"DX8_NOME"),"")', .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'Posicione("DX8",1,xFilial("DX8")+DXJ->(DXJ_PRDTOR+DXJ_LJPRO),"DX8_NOME")', .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '12'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_FAZ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Fazenda'															, .F. }, ; //X3_TITULO
	{ 'Hacienda'															, .F. }, ; //X3_TITSPA
	{ 'Farm'																, .F. }, ; //X3_TITENG
	{ 'Fazenda do Produtor'												, .F. }, ; //X3_DESCRIC
	{ 'Hacienda del Productor'											, .F. }, ; //X3_DESCSPA
	{ 'Producer Farm'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("NN2",M->(DXJ_PRDTOR+DXJ_LJPRO+DXJ_FAZ),3)'	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NN2DXJ'																, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'Inclui'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '002'																, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '13'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_NMFAZ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome Fazenda'														, .F. }, ; //X3_TITULO
	{ 'Nom Hacienda'														, .F. }, ; //X3_TITSPA
	{ 'Farm Name'															, .F. }, ; //X3_TITENG
	{ 'Nome da Fazenda'													, .F. }, ; //X3_DESCRIC
	{ 'Nombre de la Hacienda'											, .F. }, ; //X3_DESCSPA
	{ 'Farm Name'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("NN2",2,xFilial("NN2")+M->DXJ_FAZ,"NN2_NOME"),"")'	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'Posicione("NN2",2,xFilial("NN2")+DXJ->DXJ_FAZ,"NN2_NOME")'	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '14'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_CODVAR'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Variedade'															, .F. }, ; //X3_TITULO
	{ 'Variedad'															, .F. }, ; //X3_TITSPA
	{ 'Variety'															, .F. }, ; //X3_TITENG
	{ 'Codigo da variedade'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo de la variedad'											, .F. }, ; //X3_DESCSPA
	{ 'Code of Variety'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGRA630CPO()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NNV'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }} ) //X3_PYME
		
aAdd( aSX3, { ;
	{ 'DXJ'																, .F. }, ; //X3_ARQUIVO
	{ '15'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_DESCVR'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 30																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Desc. Var.'														, .F. }, ; //X3_TITULO
	{ 'Desc. Var.'														, .F. }, ; //X3_TITSPA
	{ 'Var. Desc.'														, .F. }, ; //X3_TITENG
	{ 'Descrição da Variedade'											, .F. }, ; //X3_DESCRIC
	{ 'Descripcion de Variedad'											, .F. }, ; //X3_DESCSPA
	{ 'Variety Description'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME
	
aAdd( aSX3, { ;
	{ 'DXJ'																	, .F. }, ; //X3_ARQUIVO
	{ '15'																	, .T. }, ; //X3_ORDEM
	{ 'DXJ_STATUS'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Status'																, .F. }, ; //X3_TITULO
	{ 'Estatus'																, .F. }, ; //X3_TITSPA
	{ 'Status'																, .F. }, ; //X3_TITENG
	{ 'Status do Romaneio'													, .F. }, ; //X3_DESCRIC
	{ 'Estatus lista empaque'												, .F. }, ; //X3_DESCSPA
	{ 'Packing List Status'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ '"1"'																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Visual Pendente;2=Visual Parcial;3=Visual Classificado;4=Classificação HVI', .F. }, ; //X3_CBOX
	{ '1=Visual pendiente;2=Visual parcial;3=Visual clasificado;4=Clasificacion HVI', .F. }, ; //X3_CBOXSPA
	{ '1=Pending Visual;2=Partial Visual;3=Classified Visual;4=HVI Classified'	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP


//
// Campos Tabela DXK
//

aAdd( aSX3, { ;
	{ 'DXK'																, .F. }, ; //X3_ARQUIVO
	{ '08'																, .F. }, ; //X3_ORDEM
	{ 'DXK_PSLIQU'														, .F. }, ; //X3_CAMPO
	{ 'N'																, .F. }, ; //X3_TIPO
	{ 6																	, .F. }, ; //X3_TAMANHO
	{ 2																	, .F. }, ; //X3_DECIMAL
	{ 'Peso Líquido'													, .F. }, ; //X3_TITULO
	{ 'Peso Neto'														, .F. }, ; //X3_TITSPA
	{ 'Net weight'														, .F. }, ; //X3_TITENG
	{ 'Peso Líquido do Fardo'											, .F. }, ; //X3_DESCRIC
	{ 'Peso neto del fardo'												, .F. }, ; //X3_DESCSPA
	{ 'Bale net weight'													, .F. }, ; //X3_DESCENG
	{ '@E 999,999.99'													, .T. }, ; //X3_PICTURE
	{ ''																, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																, .F. }, ; //X3_RELACAO
	{ ''																, .F. }, ; //X3_F3
	{ 1																	, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																, .F. }, ; //X3_CHECK
	{ ''																, .F. }, ; //X3_TRIGGER
	{ 'S'																, .F. }, ; //X3_PROPRI
	{ 'S'																, .F. }, ; //X3_BROWSE
	{ 'V'																, .F. }, ; //X3_VISUAL
	{ 'R'																, .F. }, ; //X3_CONTEXT
	{ ''																, .F. }, ; //X3_OBRIGAT
	{ ''																, .F. }, ; //X3_VLDUSER
	{ ''																, .F. }, ; //X3_CBOX
	{ ''																, .F. }, ; //X3_CBOXSPA
	{ ''																, .F. }, ; //X3_CBOXENG
	{ ''																, .F. }, ; //X3_PICTVAR
	{ ''																, .F. }, ; //X3_WHEN
	{ ''																, .F. }, ; //X3_INIBRW
	{ ''																, .F. }, ; //X3_GRPSXG
	{ ''																, .F. }, ; //X3_FOLDER
	{ 'S'																, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXK'															, .F. }, ; //X3_ARQUIVO
	{ '09'																, .F. }, ; //X3_ORDEM
	{ 'DXK_PSBRUT'													, .F. }, ; //X3_CAMPO
	{ 'N'																, .F. }, ; //X3_TIPO
	{ 6																	, .F. }, ; //X3_TAMANHO
	{ 2																	, .F. }, ; //X3_DECIMAL
	{ 'Peso Bruto'													, .F. }, ; //X3_TITULO
	{ 'Peso Bruto'													, .F. }, ; //X3_TITSPA
	{ 'Gross weight'													, .F. }, ; //X3_TITENG
	{ 'Peso bruto do fardo'											, .F. }, ; //X3_DESCRIC
	{ 'Peso bruto del fardo'											, .F. }, ; //X3_DESCSPA
	{ 'Bale gross weight'												, .F. }, ; //X3_DESCENG
	{ '@E 999,999.99'													, .T. }, ; //X3_PICTURE
	{ ''																, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																, .F. }, ; //X3_RELACAO
	{ ''																, .F. }, ; //X3_F3
	{ 1																	, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																, .F. }, ; //X3_CHECK
	{ ''																, .F. }, ; //X3_TRIGGER
	{ 'S'																, .F. }, ; //X3_PROPRI
	{ ''																, .F. }, ; //X3_BROWSE
	{ ''																, .F. }, ; //X3_VISUAL
	{ ''																, .F. }, ; //X3_CONTEXT
	{ ''																, .F. }, ; //X3_OBRIGAT
	{ ''																, .F. }, ; //X3_VLDUSER
	{ ''																, .F. }, ; //X3_CBOX
	{ ''																, .F. }, ; //X3_CBOXSPA
	{ ''																, .F. }, ; //X3_CBOXENG
	{ ''																, .F. }, ; //X3_PICTVAR
	{ ''																, .F. }, ; //X3_WHEN
	{ ''																, .F. }, ; //X3_INIBRW
	{ ''																, .F. }, ; //X3_GRPSXG
	{ ''																, .F. }, ; //X3_FOLDER
	{ 'S'																, .F. }} ) //X3_PYME
//
// Campos Tabela DXL
//

aAdd( aSX3, { ;
	{ 'DXL'																, .F. }, ; //X3_ARQUIVO
	{ '09'																	, .F. }, ; //X3_ORDEM
	{ 'DXL_FAZ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 02																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Fazenda'															, .F. }, ; //X3_TITULO
	{ 'Hacienda '															, .F. }, ; //X3_TITSPA
	{ 'Farm	'															, .F. }, ; //X3_TITENG
	{ 'Nome Da Fazenda'													, .F. }, ; //X3_DESCRIC
	{ 'Hacienda de Produccion'											, .F. }, ; //X3_DESCSPA
	{ 'Production Farm '													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGRA601FAZ() .And. AGRA601KEY()'								, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NN2FIL'																, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXL'																, .F. }, ; //X3_ARQUIVO
	{ '11'																	, .F. }, ; //X3_ORDEM
	{ 'DXL_TALHAO'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Talhão'																, .F. }, ; //X3_TITULO
	{ 'Talon'																, .F. }, ; //X3_TITSPA
	{ 'Cult.Land'															, .F. }, ; //X3_TITENG
	{ 'Talhão de Produção'												, .F. }, ; //X3_DESCRIC
	{ 'Talon de Produccion'												, .F. }, ; //X3_DESCSPA
	{ 'Production CultivatedLand'										, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCpo("NN3",M->(DXL_SAFRA+DXL_FAZ+DXL_TALHAO))'			, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NN3FIL'																, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'N'																	, .F. }} ) //X3_PYME

	
aAdd( aSX3, { ;
	{ 'DXL'																, .F. }, ; //X3_ARQUIVO
	{ '12'																	, .F. }, ; //X3_ORDEM
	{ 'DXL_CODVAR'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Variedade'															, .F. }, ; //X3_TITULO
	{ 'Variedad'															, .F. }, ; //X3_TITSPA
	{ 'Variety'															, .F. }, ; //X3_TITENG
	{ 'Variedade do Algodão'												, .F. }, ; //X3_DESCRIC
	{ 'Variedad de Algodon'												, .F. }, ; //X3_DESCSPA
	{ 'Cotton Variety'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCPO("NNV",M->(DXL_CODPRO+DXL_CODVAR)).AND. ExistCPO("NN4",M->(DXL_SAFRA+DXL_FAZ+DXL_TALHAO+DXL_CODVAR),2)'	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NN4'																, .F. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXL'																, .F. }, ; //X3_ARQUIVO
	{ '16'																	, .F. }, ; //X3_ORDEM
	{ 'DXL_PSESTI'														, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 14																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Peso Est.'															, .F. }, ; //X3_TITULO
	{ 'Peso Est.'															, .F. }, ; //X3_TITSPA
	{ 'Est. Weight'														, .F. }, ; //X3_TITENG
	{ 'Peso Estimado do Fardão'											, .F. }, ; //X3_DESCRIC
	{ 'Peso Estimado de Fardo'											, .F. }, ; //X3_DESCSPA
	{ 'BIg Bale Estimated Weight'										, .F. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ; //X3_PICTURE
	{ 'Positivo()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXL'																, .F. }, ; //X3_ARQUIVO
	{ '17'																	, .F. }, ; //X3_ORDEM
	{ 'DXL_PSLIQU'														, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 14																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Peso Liquido'														, .F. }, ; //X3_TITULO
	{ 'Peso Neto'															, .F. }, ; //X3_TITSPA
	{ 'Net Weight'														, .F. }, ; //X3_TITENG
	{ 'Peso Liquido do Fardão'											, .F. }, ; //X3_DESCRIC
	{ 'Peso Neto de Fardo'												, .F. }, ; //X3_DESCSPA
	{ 'Big Bale Net Weight'												, .F. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ; //X3_PICTURE
	{ 'Positivo()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXL'																, .F. }, ; //X3_ARQUIVO
	{ '23'																	, .F. }, ; //X3_ORDEM
	{ 'DXL_STATUS'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Status'																, .F. }, ; //X3_TITULO
	{ 'Estatus'															, .F. }, ; //X3_TITSPA
	{ 'Status'																, .F. }, ; //X3_TITENG
	{ 'Status do Fardão'													, .F. }, ; //X3_DESCRIC
	{ 'Estatus de Fardo'													, .F. }, ; //X3_DESCSPA
	{ 'Big Bale Status'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Pertence("1234456")'												, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ '"1"'																, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Previsto;2=Em Romaneio de Entrada;3=Disponivel;4=Em Beneficiamento;5=Beneficiado;6=Finalizado'		, .T. }, ; //X3_CBOX
	{ '1=Previsto;2=Em Romaneio de Entrada;3=Disponible;4=En Mejora;5=Mejorado;6=Finalizado'					, .T. }, ; //X3_CBOXSPA
	{ '1=Planned;2=Em Romaneio de Entrada;3=Available;4=In Processing;5=Processed;6=Finished'					, .T. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME
//TODO Alterar para .F. após rodar no ambiente de teste - 31/10/14
aAdd( aSX3, { ;
	{ 'DXL'																, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'DXL_DTBEN'															, .F. }, ; //X3_CAMPO
	{ 'D'																	, .F. }, ; //X3_TIPO
	{ 8																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'DT. Beneficiamento'												, .F. }, ; //X3_TITULO
	{ 'DT. Beneficiamento'												, .F. }, ; //X3_TITSPA
	{ 'DT. Beneficiamento'												, .F. }, ; //X3_TITENG
	{ 'DT. Beneficiamento'												, .F. }, ; //X3_DESCRIC
	{ 'DT. Beneficiamento'												, .F. }, ; //X3_DESCSPA
	{ 'DT. Beneficiamento'												, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID															
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			 	, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ 'ALTERA'																, .T. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
//TODO Alterar para .F. após rodar no ambiente de teste - 31/10/14	
aAdd( aSX3, { ;
	{ 'DXL'																, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'DXL_CODTUR'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Turno'																, .T. }, ; //X3_TITULO	
	{ 'Turno'																, .F. }, ; //X3_TITSPA
	{ 'Shift'																, .F. }, ; //X3_TITENG
	{ 'Turno de Beneficiamento'											, .F. }, ; //X3_DESCRIC
	{ 'Turno de Mejora'													, .F. }, ; //X3_DESCSPA
	{ 'Processing Type'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			 	, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'SH7'																, .T. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'ALTERA'																, .T. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME
	
//
// Campos Tabela DXM
//
aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '01'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_FILIAL'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Filial'																, .F. }, ; //X3_TITULO
	{ 'Sucursal'															, .F. }, ; //X3_TITSPA
	{ 'Branch'																, .F. }, ; //X3_TITENG
	{ 'Filial do Sistema'												, .F. }, ; //X3_DESCRIC
	{ 'Sucursal del Sistema'												, .F. }, ; //X3_DESCSPA
	{ 'System Branch'														, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ '033'																, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_CODIGO'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Código'																, .F. }, ; //X3_TITULO
	{ 'Codigo'																, .F. }, ; //X3_TITSPA
	{ 'Code'																, .F. }, ; //X3_TITENG
	{ 'Código do Romaneio'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo Lista Embarque'											, .F. }, ; //X3_DESCSPA
	{ 'Packing List Code'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistChav("DXM")'													, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ 'GetSXENum("DXM","DXM_CODIGO")'									, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_DTEMIS'														, .F. }, ; //X3_CAMPO
	{ 'D'																	, .F. }, ; //X3_TIPO
	{ 8																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'DT. Emissão'														, .F. }, ; //X3_TITULO
	{ 'Fc Emision'														, .F. }, ; //X3_TITSPA
	{ 'Issue Dt'															, .F. }, ; //X3_TITENG
	{ 'Data de Emissão'													, .F. }, ; //X3_DESCRIC
	{ 'Fecha de Emision'													, .F. }, ; //X3_DESCSPA
	{ 'Issue Date'														, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ 'ddatabase'															, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_SAFRA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Safra'																, .F. }, ; //X3_TITULO
	{ 'Cosecha'															, .F. }, ; //X3_TITSPA
	{ 'Crop'																, .F. }, ; //X3_TITENG
	{ 'Código da Safra'													, .F. }, ; //X3_DESCRIC
	{ 'Codigo de Cosecha'												, .F. }, ; //X3_DESCSPA
	{ 'Crop Code'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCpo("NN1")'													, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NN1'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_PRDTOR'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Produtor'															, .F. }, ; //X3_TITULO
	{ 'Productor'															, .F. }, ; //X3_TITSPA
	{ 'Producer'															, .F. }, ; //X3_TITENG
	{ 'Código do Produtor'												, .F. }, ; //X3_DESCRIC
	{ 'Codigo del Productor'												, .F. }, ; //X3_DESCSPA
	{ 'Producer Code'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCpo("DX8",M->DXM_PRDTOR+IIF(!Empty(M->DXM_LJPRO),M->DXM_LJPRO,""))'	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'DX8'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '06'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_LJPRO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'LJ. Produto'														, .F. }, ; //X3_TITULO
	{ 'Td Producto'														, .F. }, ; //X3_TITSPA
	{ 'ProductStore'														, .F. }, ; //X3_TITENG
	{ 'Loja do Produtor'													, .F. }, ; //X3_DESCRIC
	{ 'Tienda del Productor'												, .F. }, ; //X3_DESCSPA
	{ 'Producer Store'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCpo("DX8",M->(DXM_PRDTOR+DXM_LJPRO))'						, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '07'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_NMPDTR'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome Prodtor'														, .F. }, ; //X3_TITULO
	{ 'Nom. Prdtor'														, .F. }, ; //X3_TITSPA
	{ 'ProducerName'														, .F. }, ; //X3_TITENG
	{ 'Nome do Produtor'													, .F. }, ; //X3_DESCRIC
	{ 'Nombre del Productor'												, .F. }, ; //X3_DESCSPA
	{ 'Producer Name'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("DX8",1,xFilial("DX8")+M->(DXM_PRDTOR+DXM_LJPRO),"DX8_NOME")," ")', .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'Posicione("DX8",1,xFilial("DX8")+DXM->(DXM_PRDTOR+DXM_LJPRO),"DX8_NOME")', .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '08'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_FAZ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Fazenda'															, .F. }, ; //X3_TITULO
	{ 'Hacienda'															, .F. }, ; //X3_TITSPA
	{ 'Farm'																, .F. }, ; //X3_TITENG
	{ 'Fazenda de Origem'												, .F. }, ; //X3_DESCRIC
	{ 'Hacienda de Origen'												, .F. }, ; //X3_DESCSPA
	{ 'Origin Farm'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCpo("NN2",M->(DXM_PRDTOR+DXM_LJPRO+DXM_FAZ),3)'			, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NN2DXM'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '09'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_NMFAZ'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome Fazenda'														, .F. }, ; //X3_TITULO
	{ 'Nom Hacienda'														, .F. }, ; //X3_TITSPA
	{ 'Farm Name'															, .F. }, ; //X3_TITENG
	{ 'Nome da Fazenda'													, .F. }, ; //X3_DESCRIC
	{ 'Nombre de Hacienda'												, .F. }, ; //X3_DESCSPA
	{ 'Farm Name'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ 'If(!INCLUI,Posicione("NN2",3,xFilial("NN2")+M->(DXM_PRDTOR+DXM_LJPRO+DXM_FAZ),"NN2_NOME")," ")', .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .F. }, ; //X3_RESERV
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
	{ 'Posicione("NN2",3,xFilial("NN2")+DXM->(DXM_PRDTOR+DXM_LJPRO+DXM_FAZ),"NN2_NOME")', .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .F. }, ; //X3_ARQUIVO
	{ '10'																	, .F. }, ; //X3_ORDEM
	{ 'DXM_MOTORA'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Motorista'															, .F. }, ; //X3_TITULO
	{ 'Conductor'															, .F. }, ; //X3_TITSPA
	{ 'Driver'																, .F. }, ; //X3_TITENG
	{ 'Nome do Motorista'												, .F. }, ; //X3_DESCRIC
	{ 'Nombre del conductor'												, .F. }, ; //X3_DESCSPA
	{ 'Driver Name'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCPO("DA4",M->DXM_MOTORA)'									, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'DA4'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '11'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_LOCAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Local'																, .T. }, ; //X3_TITULO
	{ 'Almacen'																, .T. }, ; //X3_TITSPA
	{ 'Warehouse'															, .T. }, ; //X3_TITENG
	{ 'Local do Estoque'													, .T. }, ; //X3_DESCRIC
	{ 'Local de Stock'														, .T. }, ; //X3_DESCSPA
	{ 'Stock Location'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'ExistCpo("NNR")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NNR'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ '024'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '12'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_DTDIGI'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Dt.Digitação'														, .T. }, ; //X3_TITULO
	{ 'Fc.Digitacio'														, .T. }, ; //X3_TITSPA
	{ 'Typing Dt.'															, .T. }, ; //X3_TITENG
	{ 'Data de Digitação'													, .T. }, ; //X3_DESCRIC
	{ 'Fecha de Digitacion'													, .T. }, ; //X3_DESCSPA
	{ 'Typing Date'															, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ 'ddatabase'															, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '13'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_TRANSP'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod.Trans.'															, .T. }, ; //X3_TITULO
	{ 'Cod.Trans.'															, .T. }, ; //X3_TITSPA
	{ 'Carrier Code'														, .T. }, ; //X3_TITENG
	{ 'Codigo da Transportadora'											, .T. }, ; //X3_DESCRIC
	{ 'Codigo de Transportadora'											, .T. }, ; //X3_DESCSPA
	{ 'Carrier Code'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'ExistCPO("SA4")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SA4'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '14'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PLACA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Placa'																, .T. }, ; //X3_TITULO
	{ 'Placa'																, .T. }, ; //X3_TITSPA
	{ 'Plate'																, .T. }, ; //X3_TITENG
	{ 'Placa do Veículo'													, .T. }, ; //X3_DESCRIC
	{ 'Placa de Vehiculo'													, .T. }, ; //X3_DESCSPA
	{ 'Vehicle Plate'														, .T. }, ; //X3_DESCENG
	{ '@R XXX-9999'															, .T. }, ; //X3_PICTURE
	{ 'ExistCPO("DA3",M->DXM_PLACA,3)'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'DA302'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '15'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PLACA2'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Placa 2'																, .T. }, ; //X3_TITULO
	{ 'Placa 2'																, .T. }, ; //X3_TITSPA
	{ 'Plate 2'																, .T. }, ; //X3_TITENG
	{ 'Segunda Placa do Veiculo'											, .T. }, ; //X3_DESCRIC
	{ 'Segunda Placa de vehiculo'											, .T. }, ; //X3_DESCSPA
	{ 'Vehicle Second Plate'												, .T. }, ; //X3_DESCENG
	{ '@R XXX-9999'															, .T. }, ; //X3_PICTURE
	{ 'ExistCPO("DA3",M->DXM_PLACA2,3)'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'DA302'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '16'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PLACA3'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Placa 3'																, .T. }, ; //X3_TITULO
	{ 'Placa 3'																, .T. }, ; //X3_TITSPA
	{ 'Plate 3'																, .T. }, ; //X3_TITENG
	{ 'Terceira placa do Veículo'											, .T. }, ; //X3_DESCRIC
	{ 'Tercera placa del vehicul'											, .T. }, ; //X3_DESCSPA
	{ 'Vehicle Third Plate'													, .T. }, ; //X3_DESCENG
	{ '@R XXX-9999'															, .T. }, ; //X3_PICTURE
	{ 'ExistCPO("DA3",M->DXM_PLACA3,3)'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'DA302'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '17'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PROPRI'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Próprio?'															, .T. }, ; //X3_TITULO
	{ 'Propio'																, .T. }, ; //X3_TITSPA
	{ 'Own?'																, .T. }, ; //X3_TITENG
	{ 'Produção Própria?'													, .T. }, ; //X3_DESCRIC
	{ 'Produccion Propia'													, .T. }, ; //X3_DESCSPA
	{ 'Own Production?'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"1"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															, .T. }, ; //X3_CBOX
	{ '1=Si;2=No'															, .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '18'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_ORIGEM'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Origem'																, .T. }, ; //X3_TITULO
	{ 'Origen'																, .T. }, ; //X3_TITSPA
	{ 'Origin'																, .T. }, ; //X3_TITENG
	{ 'Origem do Fardão'													, .T. }, ; //X3_DESCRIC
	{ 'Origen del Fardo'													, .T. }, ; //X3_DESCSPA
	{ 'Big Bale Origin'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"1"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Producao;2=Documento de Entrada'									, .T. }, ; //X3_CBOX
	{ '1=Produccion;2=Documento de Entrada'									, .T. }, ; //X3_CBOXSPA
	{ '1=Production;2=Inbound Document'										, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '19'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_NOTA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 9																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'NF Entrada'															, .T. }, ; //X3_TITULO
	{ 'Fac Entrada'															, .T. }, ; //X3_TITSPA
	{ 'Inflow Inv.'															, .T. }, ; //X3_TITENG
	{ 'Nota Fiscal de Entrada'												, .T. }, ; //X3_DESCRIC
	{ 'Factura de Entrada'													, .T. }, ; //X3_DESCSPA
	{ 'Inflow Invoice'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE Vazio() .And. AGRA600NFE()
	{ ''											, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																, .T. }, ; //X3_F3 SD1DXM
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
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
	{ 'If(M->DXM_PROPRI == "1" .And. M->DXM_ORIGEM =="1",.F.,.T.)'			, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '018'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '20'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_SERIE'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Série NFE'															, .T. }, ; //X3_TITULO
	{ 'Serie Fact-e'														, .T. }, ; //X3_TITSPA
	{ 'El.Inv.Serie'														, .T. }, ; //X3_TITENG
	{ 'Série da NFE'														, .T. }, ; //X3_DESCRIC
	{ 'Serie de Fact-e'														, .T. }, ; //X3_DESCSPA
	{ 'Elect.Inv. Series'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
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
	{ 'If(M->DXM_PROPRI == "1" .And. M->DXM_ORIGEM =="1",.F.,.T.)'			, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '21'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_VLFISC'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 14																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Vl. Fiscal'															, .T. }, ; //X3_TITULO
	{ 'Vl. Fiscal'															, .T. }, ; //X3_TITSPA
	{ 'Tax Weight'															, .T. }, ; //X3_TITENG
	{ 'Valor Fiscal do Fardão'												, .T. }, ; //X3_DESCRIC
	{ 'Valor Fiscal de Fardo'												, .T. }, ; //X3_DESCSPA
	{ 'Big Bale Tax Weight'													, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'													, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'If(M->DXM_PROPRI == "1" .And. M->DXM_ORIGEM =="1",.F.,.T.)'	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '22'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PSFISC'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 11																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ps. Fiscal'															, .T. }, ; //X3_TITULO
	{ 'Ps. Fiscal'															, .T. }, ; //X3_TITSPA
	{ 'Tax Weight'															, .T. }, ; //X3_TITENG
	{ 'Peso Fiscal do Fardão'												, .T. }, ; //X3_DESCRIC
	{ 'Peso Fiscal de Fardo'												, .T. }, ; //X3_DESCSPA
	{ 'Big Bale Tax Weight'													, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99'													, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'If(M->DXM_PROPRI == "1" .And. M->DXM_ORIGEM =="1",.F.,.T.)'	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '23'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PSLONA'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 14																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Peso da Lona'														, .T. }, ; //X3_TITULO
	{ 'Peso de Lona'														, .T. }, ; //X3_TITSPA
	{ 'CanvasWeight'														, .T. }, ; //X3_TITENG
	{ 'Peso da Lona no Caminhão'											, .T. }, ; //X3_DESCRIC
	{ 'Peso de Lona en Camion'												, .T. }, ; //X3_DESCSPA
	{ 'Truck Canvas Weight'													, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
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
	{ 'Empty(M->DXM_PSLIQU)'												, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '24'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PSBRUT'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 11																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Peso Bruto'															, .T. }, ; //X3_TITULO
	{ 'Peso Bruto'															, .T. }, ; //X3_TITSPA
	{ 'Gross Weight'														, .T. }, ; //X3_TITENG
	{ 'Peso Bruto do Veículo'												, .T. }, ; //X3_DESCRIC
	{ 'Peso bruto del vehiculo'												, .T. }, ; //X3_DESCSPA
	{ 'Vehicle Gross Weight'												, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99'													, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ '.F.'																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '25'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PSTARA'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 11																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Peso Tara'															, .T. }, ; //X3_TITULO
	{ 'Peso Tara'															, .T. }, ; //X3_TITSPA
	{ 'Tare Weight'															, .T. }, ; //X3_TITENG
	{ 'Peso Tara do Veículo'												, .T. }, ; //X3_DESCRIC
	{ 'Peso tara del vehiculo'												, .T. }, ; //X3_DESCSPA
	{ 'Tare Weight Vehicle'													, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99'													, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ '.F.'																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '26'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_PSLIQU'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 11																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Peso Liquido'														, .T. }, ; //X3_TITULO
	{ 'Peso Neto'															, .T. }, ; //X3_TITSPA
	{ 'Net Weight'															, .T. }, ; //X3_TITENG
	{ 'Peso Liquido do Fardão'												, .T. }, ; //X3_DESCRIC
	{ 'Peso Neto de Fardo'													, .T. }, ; //X3_DESCSPA
	{ 'Bale Net Weight'														, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99'													, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '27'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_STATUS'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Status'																, .T. }, ; //X3_TITULO
	{ 'Estatus'																, .T. }, ; //X3_TITSPA
	{ 'Status'																, .T. }, ; //X3_TITENG
	{ 'Status do Romaneio'													, .T. }, ; //X3_DESCRIC
	{ 'Estatus de l de embarque'											, .T. }, ; //X3_DESCSPA
	{ 'Packing List Status'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("123")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"1"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Aberto;2=Fechado;3=Cancelado'										, .T. }, ; //X3_CBOX
	{ '1=Abierto;2=Cerrado;3=Anulado'										, .T. }, ; //X3_CBOXSPA
	{ '1=Open;2=Closed;3=Canceled'											, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '28'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_OBS'																, .T. }, ; //X3_CAMPO
	{ 'M'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Observação'															, .T. }, ; //X3_TITULO
	{ 'Observacion'															, .T. }, ; //X3_TITSPA
	{ 'Note'																, .T. }, ; //X3_TITENG
	{ 'Observações Diversas'												, .T. }, ; //X3_DESCRIC
	{ 'Observaciones Diversas'												, .T. }, ; //X3_DESCSPA
	{ 'Other Notes'															, .T. }, ; //X3_DESCENG
	{ '@S25'																, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '29'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_NUMDOC'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 9																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Num. Doc.'															, .T. }, ; //X3_TITULO
	{ 'Num. Doc.'															, .T. }, ; //X3_TITSPA
	{ 'Doc. Nr.'															, .T. }, ; //X3_TITENG
	{ 'Numero do Documento'													, .T. }, ; //X3_DESCRIC
	{ 'Numero de Documento'													, .T. }, ; //X3_DESCSPA
	{ 'Document Number'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '018'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '30'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_OP'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 13																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ord.Produção'														, .T. }, ; //X3_TITULO
	{ 'Ord.Producc.'														, .T. }, ; //X3_TITSPA
	{ 'ProductionO.'														, .T. }, ; //X3_TITENG
	{ 'Ordem de Produção'													, .T. }, ; //X3_DESCRIC
	{ 'Orden de Produccion'													, .T. }, ; //X3_DESCSPA
	{ 'Production Order'													, .T. }, ; //X3_DESCENG
	{ '@9'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																	, .T. }, ; //X3_ARQUIVO
	{ '31'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_NFCOMP'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 9																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'NF Complemen'														, .T. }, ; //X3_TITULO
	{ 'NF Complemen'														, .T. }, ; //X3_TITSPA
	{ 'NF Complemen'														, .T. }, ; //X3_TITENG
	{ 'NF Complemen'														, .T. }, ; //X3_DESCRIC
	{ 'NF Complemen'														, .T. }, ; //X3_DESCSPA
	{ 'NF Complemen'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXM'																, .T. }, ; //X3_ARQUIVO
	{ '32'																	, .T. }, ; //X3_ORDEM
	{ 'DXM_SRCOMP'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Serie Compl.'														, .T. }, ; //X3_TITULO
	{ 'Serie Compl.'														, .T. }, ; //X3_TITSPA
	{ 'Serie Compl.'														, .T. }, ; //X3_TITENG
	{ 'Serie Compl.'														, .T. }, ; //X3_DESCRIC
	{ 'Serie Compl.'														, .T. }, ; //X3_DESCSPA
	{ 'Serie Compl.'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

//
// Campos Tabela DXN
//
aAdd( aSX3, { ;
	{ 'DXN'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'DXN_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Suc. del Sistema'													, .T. }, ; //X3_DESCSPA
	{ 'System branch'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXN'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'DXN_CODIGO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Codigo'																, .T. }, ; //X3_TITULO
	{ 'Codigo'																, .T. }, ; //X3_TITSPA
	{ 'Code'																, .T. }, ; //X3_TITENG
	{ 'Codigo Inst. de Embarque'											, .T. }, ; //X3_DESCRIC
	{ 'Codigo Inst. de Embarque'											, .T. }, ; //X3_DESCSPA
	{ 'Shipment Inst. Code'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'ExistChav("DXN")'													, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ 'GetSXENum("DXN","DXN_CODIGO")'										, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXN'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'DXN_CLIENT'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cliente'																, .T. }, ; //X3_TITULO
	{ 'Cliente'																, .T. }, ; //X3_TITSPA
	{ 'Cliente'																, .T. }, ; //X3_TITENG
	{ 'Cliente'																, .T. }, ; //X3_DESCRIC
	{ 'Cliente'																, .T. }, ; //X3_DESCSPA
	{ 'Cliente'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SA1",M->(DXN_CLIENT)+IF( !Empty( M->(DXN_LOJA) ), M->(DXP_LJCLI), ""), 1)', .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SA1'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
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
	{ 'AGR740WHEN()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '001'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXN'																, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'DXN_LOJA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Loja'																, .T. }, ; //X3_TITULO
	{ 'Tienda'																, .T. }, ; //X3_TITSPA
	{ 'Store'																, .T. }, ; //X3_TITENG
	{ 'Loja do Cliente'													, .T. }, ; //X3_DESCRIC
	{ 'Tienda del Cliente'												, .T. }, ; //X3_DESCSPA
	{ 'Customer Store'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SA1",M->(DXN_CLIENT+DXN_LOJA))'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .T. }, ; //X3_RESERV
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
	{ 'AGR740WHEN()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '002'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXN'																, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'DXN_SAFRA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Safra'																, .T. }, ; //X3_TITULO
	{ 'Cosecha'															, .T. }, ; //X3_TITSPA
	{ 'Crop'																, .T. }, ; //X3_TITENG
	{ 'Codigo da safra'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo de Cosecha'												, .T. }, ; //X3_DESCSPA
	{ 'Crop Code'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("NN1")'									, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NN1'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)												, .T. }, ; //X3_RESERV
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
	{ 'AGR740WHEN()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }} ) //X3_PYME
				
aAdd( aSX3, { ;
	{ 'DXN'																, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'DXN_IECLI'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Nº I.E. Cli.'														, .T. }, ; //X3_TITULO
	{ 'Nº I.E. Cli.'														, .T. }, ; //X3_TITSPA
	{ 'No.I.E.Clien'														, .T. }, ; //X3_TITENG
	{ 'Nº Ins. Emb. do Cliente'											, .T. }, ; //X3_DESCRIC
	{ 'Nº Ins. Emb. de Cliente'											, .T. }, ; //X3_DESCSPA
	{ 'No.Ins. Emb. of Client'											, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(214) + Chr(192)												, .T. }, ; //X3_RESERV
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
	{ 'S'																	, .T. }} ) //X3_PYME
	
aAdd( aSX3, { ;
	{ 'DXN'																	, .T. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'DXN_QTD'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Lim. Fardos'															, .T. }, ; //X3_TITULO
	{ 'Lim. Fardos'															, .T. }, ; //X3_TITSPA
	{ 'Lim. Fardos'															, .T. }, ; //X3_TITENG
	{ 'Limite de Fardos'													, .T. }, ; //X3_DESCRIC
	{ 'Limite de Fardos'													, .T. }, ; //X3_DESCSPA
	{ 'Limite de Fardos'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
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
	{ ''																	, .T. }} ) //X3_PYME

//
// Campos Tabela DXP
//


aAdd( aSX3, { ;
	{ 'DXP'																	, .T. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'DXP_CODCTP'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Contrato'															, .T. }, ; //X3_TITULO
	{ 'Contrato'															, .T. }, ; //X3_TITSPA
	{ 'Contract'															, .T. }, ; //X3_TITENG
	{ 'Contrato de venda'													, .T. }, ; //X3_DESCRIC
	{ 'Contrato de venta'													, .T. }, ; //X3_DESCSPA
	{ 'Sales Contract'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGRA720CPO()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'ADBDXP'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65)													, .T. }, ; //X3_RESERV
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
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXP'																	, .T. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'DXP_ITECTP'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Item Contrat'														, .T. }, ; //X3_TITULO
	{ 'Item contrat'														, .T. }, ; //X3_TITSPA
	{ 'Contract It.'														, .T. }, ; //X3_TITENG
	{ 'Item do Contrato de Venda'											, .T. }, ; //X3_DESCRIC
	{ 'Item de contrato de venta'											, .T. }, ; //X3_DESCSPA
	{ 'Sales Contract Item'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGRA720CPO()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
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
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXP'																	, .T. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'DXP_CLACOM'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Clas. Comerc'														, .T. }, ; //X3_TITULO
	{ 'Clas. Comerc'														, .T. }, ; //X3_TITSPA
	{ 'Bus. Clas.'															, .T. }, ; //X3_TITENG
	{ 'Classificação Comercial'												, .T. }, ; //X3_DESCRIC
	{ 'Clasificacion comercial'												, .T. }, ; //X3_DESCSPA
	{ 'Business Classification'												, .T. }, ; //X3_DESCENG
	{ '@9 99-9'																, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(65)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ 'S'																	, .T. }} ) //X3_PYME

//
// Campos Tabela DXQ
//

aAdd( aSX3, { ;
	{ 'DXQ'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'DXQ_ITEM'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Item Reserva'														, .T. }, ; //X3_TITULO
	{ 'Item Reserva'														, .T. }, ; //X3_TITSPA
	{ 'Reserv. Item'														, .T. }, ; //X3_TITENG
	{ 'Item da Rese. do Contrato'											, .T. }, ; //X3_DESCRIC
	{ 'Item de Res. de Contrato'											, .T. }, ; //X3_DESCSPA
	{ 'Contract Reversation Item'											, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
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
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXQ'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'DXQ_BLOCO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Bloco'																, .T. }, ; //X3_TITULO
	{ 'Bloque'																, .T. }, ; //X3_TITSPA
	{ 'Block'																, .T. }, ; //X3_TITENG
	{ 'Codigo do Bloco'														, .T. }, ; //X3_DESCRIC
	{ 'Codigo del Bloque'													, .T. }, ; //X3_DESCSPA
	{ 'Block Code'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. AGRA720CPO()"						, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'DXD'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(128)													, .T. }, ; //X3_RESERV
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
	{ 'Empty(FwFldGet("DXQ_QUANT"))'										, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXQ'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'DXQ_TIPO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo'																, .T. }, ; //X3_TITULO
	{ 'Tipo'																, .T. }, ; //X3_TITSPA
	{ 'Type'																, .T. }, ; //X3_TITENG
	{ 'Tipo de Classificação'												, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Clasificacion'												, .T. }, ; //X3_DESCSPA
	{ 'Classification Type'													, .T. }, ; //X3_DESCENG
	{ '@9 99-9'																, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'DXA'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXQ'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'DXQ_QUANT'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Qtd. Fardos'															, .T. }, ; //X3_TITULO
	{ 'Cant. Fardos'														, .T. }, ; //X3_TITSPA
	{ 'Bale Amt.'															, .T. }, ; //X3_TITENG
	{ 'Quant. Fardos Reservados'											, .T. }, ; //X3_DESCRIC
	{ 'Cant. Fardos Reservados'												, .T. }, ; //X3_DESCSPA
	{ 'Reserved Bales Amt.'													, .T. }, ; //X3_DESCENG
	{ '@E 9,999'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ 'N'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXQ'																	, .T. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'DXQ_SLDISP'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Saldo Disp.'															, .T. }, ; //X3_TITULO
	{ 'Saldo Disp.'															, .T. }, ; //X3_TITSPA
	{ 'Av. Balance'															, .T. }, ; //X3_TITENG
	{ 'Saldo Disponivel'													, .T. }, ; //X3_DESCRIC
	{ 'Saldo Disponible'													, .T. }, ; //X3_DESCSPA
	{ 'Available Balance'													, .T. }, ; //X3_DESCENG
	{ '@E 9,999'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXQ'																	, .T. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'DXQ_PSBRUT'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 14																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Peso Bruto'															, .T. }, ; //X3_TITULO
	{ 'Peso Bruto'															, .T. }, ; //X3_TITSPA
	{ 'Gross Weight'														, .T. }, ; //X3_TITENG
	{ 'Peso Bruto dos Fardos'												, .T. }, ; //X3_DESCRIC
	{ 'Peso bruto de los fardos'											, .T. }, ; //X3_DESCSPA
	{ 'Bale Gross Weight'													, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DXQ'																	, .T. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'DXQ_PSLIQU'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 14																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Peso Líquido'														, .T. }, ; //X3_TITULO
	{ 'Peso neto'															, .T. }, ; //X3_TITSPA
	{ 'Net Weight'															, .T. }, ; //X3_TITENG
	{ 'Peso Líquido dos Fardos'												, .T. }, ; //X3_DESCRIC
	{ 'Peso neto de los fardos'												, .T. }, ; //X3_DESCSPA
	{ 'Bale Net Weight'														, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(198) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ 'S'																	, .T. }} ) //X3_PYME


//
// Campos Tabela DXS
//

aAdd( aSX3, { ;
	{ 'DXS'																	, .T. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'DXS_PLACA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Placa'																, .T. }, ; //X3_TITULO
	{ 'Placa'																, .T. }, ; //X3_TITSPA
	{ 'Plate'																, .T. }, ; //X3_TITENG
	{ 'Placa do Veículo'													, .T. }, ; //X3_DESCRIC
	{ 'Placa de Vehiculo'													, .T. }, ; //X3_DESCSPA
	{ 'Vehicle Plate'														, .T. }, ; //X3_DESCENG
	{ '@R XXX-9999'															, .T. }, ; //X3_PICTURE
	{ 'ExistCPO("DA3",M->DXS_PLACA,3)'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'DA302'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(199) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'DXS'																, .T. }, ; //X3_ARQUIVO
	{ '27'																	, .T. }, ; //X3_ORDEM
	{ 'DXS_TPFRET'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'TP Frete'															, .T. }, ; //X3_TITULO
	{ 'TP Frete'															, .T. }, ; //X3_TITSPA
	{ 'TP Frete'															, .T. }, ; //X3_TITENG
	{ 'Tipo de Frete'														, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Frete'														, .T. }, ; //X3_DESCSPA
	{ 'Tipo de Frete'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .T. }, ; //X3_USADO
	{ '"C"'																, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ 'C=CIF;F=FOB'														, .T. }, ; //X3_CBOX
	{ 'C=CIF;F=FOB'														, .T. }, ; //X3_CBOXSPA
	{ 'C=CIF;F=FOB'														, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

//
// Campos Tabela NN4
//
aAdd( aSX3, { ;
	{ 'NN4'																, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NN4_CODVAR'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod. Varied.'														, .T. }, ; //X3_TITULO
	{ 'Cod. Varied.'														, .T. }, ; //X3_TITSPA
	{ 'Var.code'															, .T. }, ; //X3_TITENG
	{ 'Codigo da Variedade'												, .T. }, ; //X3_DESCRIC
	{ 'Codigo de la Variedad'											, .T. }, ; //X3_DESCSPA
	{ 'Variety code'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGRA010D()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NNV'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(197) + Chr(128)												, .T. }, ; //X3_RESERV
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
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }} ) //X3_PYME
	
//
// Campos Tabela NP0
//
aAdd( aSX3, { ;
	{ 'NP0'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NP0_FILIAL'															, .T. }, ; //X3_CAMPO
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
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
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
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP0'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NP0_CULTRA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cultura'																, .T. }, ; //X3_TITULO
	{ 'Cultura'																, .T. }, ; //X3_TITSPA
	{ 'Cultura'																, .T. }, ; //X3_TITENG
	{ 'Cultura'																, .T. }, ; //X3_DESCRIC
	{ 'Cultura'																, .T. }, ; //X3_DESCSPA
	{ 'Cultura'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NP3'																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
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
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP0'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NP0_CLASS'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Classe'																, .T. }, ; //X3_TITULO
	{ 'Classe'																, .T. }, ; //X3_TITSPA
	{ 'Classe'																, .T. }, ; //X3_TITENG
	{ 'Classe'																, .T. }, ; //X3_DESCRIC
	{ 'Classe'																, .T. }, ; //X3_DESCSPA
	{ 'Classe'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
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
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP0'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NP0_IRINI'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'I.R.(%) >'															, .T. }, ; //X3_TITULO
	{ 'I.R.(%) >'															, .T. }, ; //X3_TITSPA
	{ 'I.R.(%) >'															, .T. }, ; //X3_TITENG
	{ 'I.R.(%) >'															, .T. }, ; //X3_DESCRIC
	{ 'I.R.(%) >'															, .T. }, ; //X3_DESCSPA
	{ 'I.R.(%) >'															, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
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
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP0'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NP0_IRFIM'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'I.R.(%) <='															, .T. }, ; //X3_TITULO
	{ 'I.R.(%) <='															, .T. }, ; //X3_TITSPA
	{ 'I.R.(%) <='															, .T. }, ; //X3_TITENG
	{ 'I.R.(%) <='															, .T. }, ; //X3_DESCRIC
	{ 'I.R.(%) <='															, .T. }, ; //X3_DESCSPA
	{ 'I.R.(%) <='															, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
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
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP0'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NP0_REJCQ'															, .T. }, ; //X3_CAMPO
	{ 'L'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Rej.CQ'																, .T. }, ; //X3_TITULO
	{ 'Rej.CQ'																, .T. }, ; //X3_TITSPA
	{ 'Rej.CQ'																, .T. }, ; //X3_TITENG
	{ 'Rej.CQ'																, .T. }, ; //X3_DESCRIC
	{ 'Rej.CQ'																, .T. }, ; //X3_DESCSPA
	{ 'Rejeitado CQ'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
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
	{ ''																	, .T. }} ) //X3_PYME	

//
// Campos Tabela NP9
//
aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NP9_PRDDES'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 30																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Produto'																, .F. }, ; //X3_TITULO
	{ 'Produto'																, .F. }, ; //X3_TITSPA
	{ 'Produto'																, .F. }, ; //X3_TITENG
	{ 'Descricao do Produto'												, .F. }, ; //X3_DESCRIC
	{ 'Descricao do Produto'												, .F. }, ; //X3_DESCSPA
	{ 'Descricao do Produto'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "If (Inclui,'',Posicione('SB1',1,xFilial('SB1')+NP9->NP9_PROD,'B1_DESC'))", .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
	{ "Posicione('SB1',1,xFilial('SB1')+NP9->NP9_PROD,'B1_DESC')"			, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NP9_CTRDES'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cultura'																, .F. }, ; //X3_TITULO
	{ 'Cultura'																, .F. }, ; //X3_TITSPA
	{ 'Cultura'																, .F. }, ; //X3_TITENG
	{ 'Cultura'																, .F. }, ; //X3_DESCRIC
	{ 'Cultura'																, .F. }, ; //X3_DESCSPA
	{ 'Cultura'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "if(Inclui,'',Posicione('NP3',1,xFilial('NP3')+NP9->NP9_CULTRA,'NP3_DESCRI'))", .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
	{ "Posicione('NP3',1,xFilial('NP3')+NP9->NP9_CULTRA,'NP3_DESCRI')"		, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NP9_CTVDES'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cultivar'																, .F. }, ; //X3_TITULO
	{ 'Cultivar'																, .F. }, ; //X3_TITSPA
	{ 'Cultivar'																, .F. }, ; //X3_TITENG
	{ 'Cultivar'																, .F. }, ; //X3_DESCRIC
	{ 'Cultivar'																, .F. }, ; //X3_DESCSPA
	{ 'Cultivar'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "if(Inclui,'',Posicione('NP4',1,xFilial('NP4')+NP9->NP9_CTVAR,'NP4_DESCRI'))", .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
	{ "Posicione('NP4',1,xFilial('NP4')+NP9->NP9_CTVAR,'NP4_DESCRI')"	, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NP9_PENDES'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Peneira'																, .F. }, ; //X3_TITULO
	{ 'Peneira'																, .F. }, ; //X3_TITSPA
	{ 'Peneira'																, .F. }, ; //X3_TITENG
	{ 'Peneira'																, .F. }, ; //X3_DESCRIC
	{ 'Peneira'																, .F. }, ; //X3_DESCSPA
	{ 'Peneira'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ "if(Inclui,'',Posicione('NP7',1,xFilial('NP7')+NP9->NP9_PENE,'NP7_DESCRI'))", .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
	{ "Posicione('NP7',1,xFilial('NP7')+NP9->NP9_PENE,'NP7_DESCRI')"		, .T. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_LOTE'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Lote'																, .T. }, ; //X3_TITULO
	{ 'Lote'																, .T. }, ; //X3_TITSPA
	{ 'Lot'																, .T. }, ; //X3_TITENG
	{ 'Numero do Lote'													, .T. }, ; //X3_DESCRIC
	{ 'Numero del Lote'													, .T. }, ; //X3_DESCSPA
	{ 'Lot Number'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistChav("NP9", M->(NP9_CODSAF+NP9_LOTE))'		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)												, .T. }, ; //X3_RESERV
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
	{ 'INCLUI'																, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '068'																, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_PROD'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 15																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Produto'															, .T. }, ; //X3_TITULO
	{ 'Producto'															, .T. }, ; //X3_TITSPA
	{ 'Product'															, .T. }, ; //X3_TITENG
	{ 'Produto'															, .T. }, ; //X3_DESCRIC
	{ 'Producto'															, .T. }, ; //X3_DESCSPA
	{ 'Product'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio().or.ExistCpo("SB5")'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SB5'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)												, .T. }, ; //X3_RESERV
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
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME


aAdd( aSX3, { ;
	{ 'NP9'																, .T. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_CULTRA'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cultura'															, .T. }, ; //X3_TITULO
	{ 'Cultura'															, .T. }, ; //X3_TITSPA
	{ 'Culture'															, .T. }, ; //X3_TITENG
	{ 'Cultura'															, .T. }, ; //X3_DESCRIC
	{ 'Cultura'															, .T. }, ; //X3_DESCSPA
	{ 'Culture'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGR840VCPO()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NP3'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)												, .T. }, ; //X3_RESERV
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
	{ 'N'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																, .T. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_CTVAR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cultivar'															, .T. }, ; //X3_TITULO
	{ 'Cultivos'															, .T. }, ; //X3_TITSPA
	{ 'Cultivar'															, .T. }, ; //X3_TITENG
	{ 'Código da Cultivar'												, .T. }, ; //X3_DESCRIC
	{ 'Codigo de Cultivos'												, .T. }, ; //X3_DESCSPA
	{ 'Cultivar Code'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGR840VCPO()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NP4'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)												, .T. }, ; //X3_RESERV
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
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																, .T. }, ; //X3_ARQUIVO
	{ '10'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_CATEG'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Categoria'															, .T. }, ; //X3_TITULO
	{ 'Categoria'															, .T. }, ; //X3_TITSPA
	{ 'Category'															, .T. }, ; //X3_TITENG
	{ 'Categoria'															, .T. }, ; //X3_DESCRIC
	{ 'Categoria'															, .T. }, ; //X3_DESCSPA
	{ 'Category'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGR840VCPO()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'K1'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ 'N'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '11'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_PENE'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Peneira'																, .T. }, ; //X3_TITULO
	{ 'Tamiz'																, .T. }, ; //X3_TITSPA
	{ 'Sieve'																, .T. }, ; //X3_TITENG
	{ 'Peneira'																, .T. }, ; //X3_DESCRIC
	{ 'Tamiz'																, .T. }, ; //X3_DESCSPA
	{ 'Sieve'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGR840VCPO()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NP7'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													, .T. }, ; //X3_RESERV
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
	{ 'N'																	, .T. }} ) //X3_PYME



aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '13'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_2UM'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Seg UM'																, .T. }, ; //X3_TITULO
	{ 'Seg UM'																, .T. }, ; //X3_TITSPA
	{ 'Sec MU'																, .T. }, ; //X3_TITENG
	{ 'Seg UM'																, .T. }, ; //X3_DESCRIC
	{ 'Seg UM'																, .T. }, ; //X3_DESCSPA
	{ 'Sec MU'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SAH'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV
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
	{ 'N'																	, .T. }} ) //X3_PYME




aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '17'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_TRATO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tratado?'															, .T. }, ; //X3_TITULO
	{ '¿Tratado?'															, .T. }, ; //X3_TITSPA
	{ 'Treated?'															, .T. }, ; //X3_TITENG
	{ 'Tratado?'															, .T. }, ; //X3_DESCRIC
	{ '¿Tratado?'															, .T. }, ; //X3_DESCSPA
	{ 'Treated?'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("123")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"2"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não;3=Consumido'															, .T. }, ; //X3_CBOX
	{ '1=Si;2=No;3=Consumido'															, .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No;3=Consumido'															, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '18'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_UMIDEN'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Umi. Entrada'														, .T. }, ; //X3_TITULO
	{ 'Hum.Entrada'															, .T. }, ; //X3_TITSPA
	{ 'Inf. Humidi'															, .T. }, ; //X3_TITENG
	{ 'Umidade de Entrada'													, .T. }, ; //X3_DESCRIC
	{ 'Humedad de Entrada'													, .T. }, ; //X3_DESCSPA
	{ 'Inflow Humidity'														, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(65)													, .T. }, ; //X3_RESERV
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
	{ 'S'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '19'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_UMIDAD'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ '% Umidade'															, .T. }, ; //X3_TITULO
	{ '% Humedad'															, .T. }, ; //X3_TITSPA
	{ 'Humidity %'															, .T. }, ; //X3_TITENG
	{ '% Umidade'															, .T. }, ; //X3_DESCRIC
	{ '% Humedad'															, .T. }, ; //X3_DESCSPA
	{ 'Humidity %'															, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(65)													, .T. }, ; //X3_RESERV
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
	{ 'N'																	, .T. }} ) //X3_PYME




aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '26'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_STATUS'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Status'																, .T. }, ; //X3_TITULO
	{ 'Estatus'																, .T. }, ; //X3_TITSPA
	{ 'Status'																, .T. }, ; //X3_TITENG
	{ 'Status'																, .T. }, ; //X3_DESCRIC
	{ 'Estatus'																, .T. }, ; //X3_DESCSPA
	{ 'Status'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Aguardando Resultado Laboratorial;2=Disponivel;3=Rejeitado CQ;4=Descartado', .T. }, ; //X3_CBOX
	{ '1=Aguardando Resultado Laboratorial;2=Disponivel;3=Rejeitado CQ;4=Descartado', .T. }, ; //X3_CBOXSPA
	{ '1=Aguardando Resultado Laboratorial;2=Disponivel;3=Rejeitado CQ;4=Descartado', .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '27'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_TIPLOT'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo de Lote'														, .T. }, ; //X3_TITULO
	{ 'Tipo de Lote'														, .T. }, ; //X3_TITSPA
	{ 'Tipo de Lote'														, .T. }, ; //X3_TITENG
	{ 'Tipo de Lote'														, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Lote'														, .T. }, ; //X3_DESCSPA
	{ 'Tipo de Lote'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"1"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Produzido;2=Comprado'												, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '28'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_EGF'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'EGF'																	, .T. }, ; //X3_TITULO
	{ 'EGF'																	, .T. }, ; //X3_TITSPA
	{ 'EGF'																	, .T. }, ; //X3_TITENG
	{ 'EGF'																	, .T. }, ; //X3_DESCRIC
	{ 'EGF'																	, .T. }, ; //X3_DESCSPA
	{ 'EGF'																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"2"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '29'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_IR'																, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'IR'																	, .T. }, ; //X3_TITULO
	{ 'IR'																	, .T. }, ; //X3_TITSPA
	{ 'IR'																	, .T. }, ; //X3_TITENG
	{ 'IR'																	, .T. }, ; //X3_DESCRIC
	{ 'IR'																	, .T. }, ; //X3_DESCSPA
	{ 'IR'																	, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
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
	{ "M->NP9_TIPLOT='2'"													, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '30'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_OK'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ok'																	, .T. }, ; //X3_TITULO
	{ 'Ok'																	, .T. }, ; //X3_TITSPA
	{ 'Ok'																	, .T. }, ; //X3_TITENG
	{ 'Ok'																	, .T. }, ; //X3_DESCRIC
	{ 'Ok'																	, .T. }, ; //X3_DESCSPA
	{ 'Ok'																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ ''																	, .T. }} ) //X3_PYME
	

aAdd( aSX3, { ;
	{ 'NPD'																	, .T. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'NPD_ARMDES'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 20																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Des. Arm.'															, .T. }, ; //X3_TITULO
	{ 'Des. Alm.'															, .T. }, ; //X3_TITSPA
	{ 'Wareh.Desc.'															, .T. }, ; //X3_TITENG
	{ 'Descricao do Armazem'												, .T. }, ; //X3_DESCRIC
	{ 'Descripcion del Almacen'												, .T. }, ; //X3_DESCSPA
	{ 'Warehouse Description'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ 'S'																	, .T. }} ) //X3_PYME	

	aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NP9_DANMEC'															, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Dano Mecanic'														, .F. }, ; //X3_TITULO
	{ 'Dano Mecanic'														, .F. }, ; //X3_TITSPA
	{ 'Dano Mecanic'														, .F. }, ; //X3_TITENG
	{ 'Dano Mecanico'														, .F. }, ; //X3_DESCRIC
	{ 'Dano Mecanico'														, .F. }, ; //X3_DESCSPA
	{ 'Dano Mecanico'														, .F. }, ; //X3_DESCENG
	{ '@E 999,999'															, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NP9_RETPEN'															, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Ret. Peneira'														, .F. }, ; //X3_TITULO
	{ 'Ret. Peneira'														, .F. }, ; //X3_TITSPA
	{ 'Ret. Peneira'														, .F. }, ; //X3_TITENG
	{ 'Retencao de Peneira'													, .F. }, ; //X3_DESCRIC
	{ 'Retencao de Peneira'													, .F. }, ; //X3_DESCSPA
	{ 'Retencao de Peneira'													, .F. }, ; //X3_DESCENG
	{ '@E 999,999'															, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
    	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ '38'																	, .F. }, ; //X3_ORDEM
	{ 'NP9_CODTUR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Turno'																, .F. }, ; //X3_TITULO
	{ 'Turno'																, .F. }, ; //X3_TITSPA
	{ 'Turno'																, .F. }, ; //X3_TITENG
	{ 'Turno'																, .F. }, ; //X3_DESCRIC
	{ 'Turno'																, .F. }, ; //X3_DESCSPA
	{ 'Turno'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'SH7'																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
  	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ '39'																	, .F. }, ; //X3_ORDEM
	{ 'NP9_PSMDEN'															, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 2																		, .F. }, ; //X3_DECIMAL
	{ 'Peso Med Ens'														, .F. }, ; //X3_TITULO
	{ 'Peso Med Ens'														, .F. }, ; //X3_TITSPA
	{ 'Peso Med Ens'														, .F. }, ; //X3_TITENG
	{ 'Peso Medio de Ensaque'												, .F. }, ; //X3_DESCRIC
	{ 'Peso Medio de Ensaque'												, .F. }, ; //X3_DESCSPA
	{ 'Peso Medio de Ensaque'												, .F. }, ; //X3_DESCENG
	{ '@E 999.99'															, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
   	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ '40'																	, .F. }, ; //X3_ORDEM
	{ 'NP9_VISTRA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Visual Trata'														, .F. }, ; //X3_TITULO
	{ 'Visual Trata'														, .F. }, ; //X3_TITSPA
	{ 'Visual Trata'														, .F. }, ; //X3_TITENG
	{ 'Visual de Tratamento'												, .F. }, ; //X3_DESCRIC
	{ 'Visual de Tratamento'												, .F. }, ; //X3_DESCSPA
	{ 'Visual de Tratamento'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Otimo;2=Bom;3=Normal;4=Medio;5=Ruim;6=Pessimo'						, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
   	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ '41'																	, .F. }, ; //X3_ORDEM
	{ 'NP9_HRINI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 5																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Hora Inicial'														, .F. }, ; //X3_TITULO
	{ 'Hora Inicial'														, .F. }, ; //X3_TITSPA
	{ 'Hora Inicial'														, .F. }, ; //X3_TITENG
	{ 'Hora Inicial'														, .F. }, ; //X3_DESCRIC
	{ 'Hora Inicial'														, .F. }, ; //X3_DESCSPA
	{ 'Hora Inicial'														, .F. }, ; //X3_DESCENG
	{ '@! 99:99'															, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
   	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ '42'																	, .F. }, ; //X3_ORDEM
	{ 'NP9_HRFIM'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 5																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Hora Final'															, .F. }, ; //X3_TITULO
	{ 'Hora Final'															, .F. }, ; //X3_TITSPA
	{ 'Hora Final'															, .F. }, ; //X3_TITENG
	{ 'Hora Final'															, .F. }, ; //X3_DESCRIC
	{ 'Hora Final'															, .F. }, ; //X3_DESCSPA
	{ 'Hora Final'															, .F. }, ; //X3_DESCENG
	{ '@! 99:99'															, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
   	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ '43'																	, .F. }, ; //X3_ORDEM
	{ 'NP9_HRTOT'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 5																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Hora Total'															, .F. }, ; //X3_TITULO
	{ 'Hora Total'															, .F. }, ; //X3_TITSPA
	{ 'Hora Total'															, .F. }, ; //X3_TITENG
	{ 'Hora Total'															, .F. }, ; //X3_DESCRIC
	{ 'Hora Total'															, .F. }, ; //X3_DESCSPA
	{ 'Hora Total'															, .F. }, ; //X3_DESCENG
	{ '@! 99:99'															, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
   	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .F. }, ; //X3_ARQUIVO
	{ '44'																	, .F. }, ; //X3_ORDEM
	{ 'NP9_PSMDSC'															, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 2																		, .F. }, ; //X3_DECIMAL
	{ 'Peso Med SC'															, .F. }, ; //X3_TITULO
	{ 'Peso Med SC'															, .F. }, ; //X3_TITSPA
	{ 'Peso Med SC'															, .F. }, ; //X3_TITENG
	{ 'Peso Medio SC'														, .F. }, ; //X3_DESCRIC
	{ 'Peso Medio SC'														, .F. }, ; //X3_DESCSPA
	{ 'Peso Medio SC'														, .F. }, ; //X3_DESCENG
	{ '@E 999.99'															, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
   	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NP9'																	, .T. }, ; //X3_ARQUIVO
	{ '46'																	, .T. }, ; //X3_ORDEM
	{ 'NP9_DATAFI'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Data Fim'															, .T. }, ; //X3_TITULO
	{ 'Data Fim'															, .T. }, ; //X3_TITSPA
	{ 'Data Fim'															, .T. }, ; //X3_TITENG
	{ 'Data Fim'															, .T. }, ; //X3_DESCRIC
	{ 'Data Fim'															, .T. }, ; //X3_DESCSPA
	{ 'Data Fim'															, .T. }, ; //X3_DESCENG
	{ '99/99/9999'														, .T. }, ; //X3_PICTURE
	{ 'M->NP9_DATAFI >= M->NP9_DATA'							, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(65)													, .T. }, ; //X3_RESERV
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
	{ 'N'																	, .T. }} ) //X3_PYME

//
// Campos Tabela NPG
//
aAdd( aSX3, { ;
	{ 'NPG'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_CONDPG'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cond.Pgto.'															, .F. }, ; //X3_TITULO
	{ 'Cond.Pago.'															, .F. }, ; //X3_TITSPA
	{ 'Paym.Term'															, .F. }, ; //X3_TITENG
	{ 'Condição Pagamento'													, .F. }, ; //X3_DESCRIC
	{ 'Condicion Pago'														, .F. }, ; //X3_DESCSPA
	{ 'Payment Term'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCpo("SE4")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'SE4'																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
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
	{ 'N'																	, .F. }} ) //X3_PYME


aAdd( aSX3, { ;
	{ 'NPG'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_MOTO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Motorista'															, .F. }, ; //X3_TITULO
	{ 'Motorista'															, .F. }, ; //X3_TITSPA
	{ 'Motorista'															, .F. }, ; //X3_TITENG
	{ 'Motorista'															, .F. }, ; //X3_DESCRIC
	{ 'Motorista'															, .F. }, ; //X3_DESCSPA
	{ 'Motorista'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'ExistCPO("DA4",M->NPG_MOTO)'											, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'DA4'																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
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
	{ ''																	, .F. }} ) //X3_PYME


aAdd( aSX3, { ;
	{ 'NPG'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_DTAUTO'															, .F. }, ; //X3_CAMPO
	{ 'D'																	, .F. }, ; //X3_TIPO
	{ 8																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Data'																, .F. }, ; //X3_TITULO
	{ 'Data'																, .F. }, ; //X3_TITSPA
	{ 'Data'																, .F. }, ; //X3_TITENG
	{ 'Data'																, .F. }, ; //X3_DESCRIC
	{ 'Data'																, .F. }, ; //X3_DESCSPA
	{ 'Data'																, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .F. }, ; //X3_USADO
	{ 'DDATABASE'															, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPG'																, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_QTDTOT'														, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 11																	, .F. }, ; //X3_TAMANHO
	{ 2																		, .F. }, ; //X3_DECIMAL
	{ 'Qntde'																, .F. }, ; //X3_TITULO
	{ 'Qntde'																, .F. }, ; //X3_TITSPA
	{ 'Qntde'																, .F. }, ; //X3_TITENG
	{ 'Quantidade Autorizada'											, .F. }, ; //X3_DESCRIC
	{ 'Quantidade Autorizada'											, .F. }, ; //X3_DESCSPA
	{ 'Quantidade Autorizada'											, .F. }, ; //X3_DESCENG
	{ '@E 99,999,999.99'													, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ ''																	, .F. }} ) //X3_PYME
	
aAdd( aSX3, { ;
	{ 'NPG'																, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_VLRTOT'														, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 11																	, .F. }, ; //X3_TAMANHO
	{ 2																		, .F. }, ; //X3_DECIMAL
	{ 'Total'																, .T. }, ; //X3_TITULO
	{ 'Total'																, .F. }, ; //X3_TITSPA
	{ 'Total'																, .F. }, ; //X3_TITENG
	{ 'Total Autorizado'													, .F. }, ; //X3_DESCRIC
	{ 'Total Autorizado'													, .F. }, ; //X3_DESCSPA
	{ 'Total Autorizado'													, .F. }, ; //X3_DESCENG
	{ '@E 99,999,999.99'													, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPG'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_NOMORI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 80																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome Cliente'														, .F. }, ; //X3_TITULO
	{ 'Nome Cliente'														, .F. }, ; //X3_TITSPA
	{ 'Nome Cliente'														, .F. }, ; //X3_TITENG
	{ 'Nome do Cliente de Origem'											, .F. }, ; //X3_DESCRIC
	{ 'Nome do Cliente de Origem'											, .F. }, ; //X3_DESCSPA
	{ 'Nome do Cliente de Origem'											, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPG'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_NOMDES'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 80																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome Cliente'														, .F. }, ; //X3_TITULO
	{ 'Nome Cliente'														, .F. }, ; //X3_TITSPA
	{ 'Nome Cliente'														, .F. }, ; //X3_TITENG
	{ 'Nome do Cliente Destino'												, .F. }, ; //X3_DESCRIC
	{ 'Nome do Cliente Destino'												, .F. }, ; //X3_DESCSPA
	{ 'Nome do Cliente Destino'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ ''																	, .F. }} ) //X3_PYME
	
aAdd( aSX3, { ;
	{ 'NPG'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_DESCPG'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'C. Pagamento'														, .F. }, ; //X3_TITULO
	{ 'C. Pagamento'														, .F. }, ; //X3_TITSPA
	{ 'C. Pagamento'														, .F. }, ; //X3_TITENG
	{ 'Condicao de Pagamento'												, .F. }, ; //X3_DESCRIC
	{ 'Condicao de Pagamento'												, .F. }, ; //X3_DESCSPA
	{ 'Condicao de Pagamento'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ ''																	, .F. }} ) //X3_PYME
	
aAdd( aSX3, { ;
	{ 'NPG'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPG_NOMMOT'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome Motoris'														, .F. }, ; //X3_TITULO
	{ 'Nome Motoris'														, .F. }, ; //X3_TITSPA
	{ 'Nome Motoris'														, .F. }, ; //X3_TITENG
	{ 'Nome do Motorista'													, .F. }, ; //X3_DESCRIC
	{ 'Nome do Motorista'													, .F. }, ; //X3_DESCSPA
	{ 'Nome do Motorista'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ ''																	, .F. }} ) //X3_PYME

//
// Campos Tabela NPH
//
aAdd( aSX3, { ;
	{ 'NPH'																	, .F. }, ; //X3_ARQUIVO
	{ ''																		, .F. }, ; //X3_ORDEM
	{ 'NPH_DESCPR'															, .F. }, ; //X3_CAMPO
	{ 'C'																		, .F. }, ; //X3_TIPO
	{ 50																		, .T. }, ; //X3_TAMANHO
	{ 0																			, .F. }, ; //X3_DECIMAL
	{ 'Desc. Prod. '															, .F. }, ; //X3_TITULO
	{ 'Desc. Prod. '															, .F. }, ; //X3_TITSPA
	{ 'Desc. Prod. '															, .F. }, ; //X3_TITENG
	{ 'Descrição do Produto'													, .F. }, ; //X3_DESCRIC
	{ 'Descrição do Produto'													, .F. }, ; //X3_DESCSPA
	{ 'Descrição do Produto'													, .F. }, ; //X3_DESCENG
	{ '@!'																		, .F. }, ; //X3_PICTURE
	{ ''																		, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'If(!INCLUI, Posicione("SB1",1,xFilial("SB1")+NPH->NPH_CODPRO,"B1_DESC"),"")'	, .T. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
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
	{ 'Posicione("SB1",1,xFilial("SB1")+NPH->NPH_CODPRO,"B1_DESC")', .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME	

aAdd( aSX3, { ;
	{ 'NPH'																	, .T. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'NPH_PRCVEN'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 9																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Preço Venda'														, .T. }, ; //X3_TITULO
	{ 'Preço Venda'														, .T. }, ; //X3_TITSPA
	{ 'Preço Venda'														, .T. }, ; //X3_TITENG
	{ 'Preço de Venda'														, .T. }, ; //X3_DESCRIC
	{ 'Preço de Venda'														, .T. }, ; //X3_DESCSPA
	{ 'Preço de Venda'														, .T. }, ; //X3_DESCENG
	{ '@E 999,999.99'																, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ ''																	, .T. }} ) //X3_PYME	
aAdd( aSX3, { ;
	{ 'NPH'																	, .T. }, ; //X3_ARQUIVO
	{ '12'																	, .T. }, ; //X3_ORDEM
	{ 'NPH_CATEG'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Categoria'														, .T. }, ; //X3_TITULO
	{ 'Categoria'														, .T. }, ; //X3_TITSPA
	{ 'Categoria'														, .T. }, ; //X3_TITENG
	{ 'Categoria'														, .T. }, ; //X3_DESCRIC
	{ 'Categoria'														, .T. }, ; //X3_DESCSPA
	{ 'Categoria'														, .T. }, ; //X3_DESCENG
	{ '@!'																, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SX5","K1"+M->NPH_CATEG,1)'			, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'K1'																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ 'N'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME	

aAdd( aSX3, { ;
	{ 'NPH'																	, .T. }, ; //X3_ARQUIVO
	{ '17'																	, .T. }, ; //X3_ORDEM
	{ 'NPH_QTDDIS'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 14																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Qtd.Disponiv'														, .T. }, ; //X3_TITULO
	{ 'Qtd.Disponiv'														, .T. }, ; //X3_TITSPA
	{ 'Qtd.Disponiv'														, .T. }, ; //X3_TITENG
	{ 'Qtd.Disponivel'														, .T. }, ; //X3_DESCRIC
	{ 'Qtd.Disponivel'														, .T. }, ; //X3_DESCSPA
	{ 'Qtd.Disponivel'														, .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ ''																	, .T. }} ) //X3_PYME	

aAdd( aSX3, { ;
	{ 'NPH'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPH_LOCAL'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Local'																, .F. }, ; //X3_TITULO
	{ 'Lugar'																, .F. }, ; //X3_TITSPA
	{ 'Local'																, .F. }, ; //X3_TITENG
	{ 'Local'																, .F. }, ; //X3_DESCRIC
	{ 'Lugar'																, .F. }, ; //X3_DESCSPA
	{ 'Local'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NNR")'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NNR'																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ; //X3_RESERV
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
	{ '024'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPH'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPH_CULTRA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cultura'																, .F. }, ; //X3_TITULO
	{ 'Cultura'																, .F. }, ; //X3_TITSPA
	{ 'Culture'																, .F. }, ; //X3_TITENG
	{ 'Cultura'																, .F. }, ; //X3_DESCRIC
	{ 'Cultura'																, .F. }, ; //X3_DESCSPA
	{ 'Culture'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("NP3",M->NPH_CULTRA,1)'						, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPH'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPH_CTVAR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cultivar'															, .F. }, ; //X3_TITULO
	{ 'Cultivar'															, .F. }, ; //X3_TITSPA
	{ 'Cultivar'															, .F. }, ; //X3_TITENG
	{ 'Cultivar'															, .F. }, ; //X3_DESCRIC
	{ 'Cultivar'															, .F. }, ; //X3_DESCSPA
	{ 'Cultivar'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NP4",M->NPH_CTVAR,1)'							, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPH'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPH_CATEG'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Categoria'															, .F. }, ; //X3_TITULO
	{ 'Categoria'															, .F. }, ; //X3_TITSPA
	{ 'Categoria'															, .F. }, ; //X3_TITENG
	{ 'Categoria'															, .F. }, ; //X3_DESCRIC
	{ 'Categoria'															, .F. }, ; //X3_DESCSPA
	{ 'Categoria'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SX5","K1"+M->NPH_CATEG,1)'					, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'K1'																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ 'N'																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPH'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NPH_PENE'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 4																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Peneira'																, .F. }, ; //X3_TITULO
	{ 'Filtro'																, .F. }, ; //X3_TITSPA
	{ 'Sieve'																, .F. }, ; //X3_TITENG
	{ 'Peneira'																, .F. }, ; //X3_DESCRIC
	{ 'Filtro'																, .F. }, ; //X3_DESCSPA
	{ 'Sieve'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("NP7",M->NPH_PENE,1)'							, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME
	
	
//
// Campos Tabela NPN
//
aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '01'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_FILIAL'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Filial'																, .F. }, ; //X3_TITULO
	{ 'Sucursal'															, .F. }, ; //X3_TITSPA
	{ 'Branch'																, .F. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .F. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema'												, .F. }, ; //X3_DESCSPA
	{ 'System Branch'														, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ ''																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '033'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_ITEMAC'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Item Autoriz'														, .F. }, ; //X3_TITULO
	{ 'Item Autoriz'														, .F. }, ; //X3_TITSPA
	{ 'Item Author'															, .F. }, ; //X3_TITENG
	{ 'Item Autoriz'														, .F. }, ; //X3_DESCRIC
	{ 'Item Autoriz'														, .F. }, ; //X3_DESCSPA
	{ 'Authorization Item'													, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_ORDEMC'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Ord. Carrega'														, .F. }, ; //X3_TITULO
	{ 'Ord. Cargam'															, .F. }, ; //X3_TITSPA
	{ 'Load Order'															, .F. }, ; //X3_TITENG
	{ 'Ordem de Carregamento'												, .F. }, ; //X3_DESCRIC
	{ 'Ord. Cargamento'														, .F. }, ; //X3_DESCSPA
	{ 'Load Order'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_ITEM'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Item'																, .F. }, ; //X3_TITULO
	{ 'Item'																, .F. }, ; //X3_TITSPA
	{ 'Item'																, .F. }, ; //X3_TITENG
	{ 'Item'																, .F. }, ; //X3_DESCRIC
	{ 'Item'																, .F. }, ; //X3_DESCSPA
	{ 'Item'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ; //X3_RESERV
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_CODPRO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Produto'																, .F. }, ; //X3_TITULO
	{ 'Producto'															, .F. }, ; //X3_TITSPA
	{ 'Product'																, .F. }, ; //X3_TITENG
	{ 'Produto'																, .F. }, ; //X3_DESCRIC
	{ 'Producto'															, .F. }, ; //X3_DESCSPA
	{ 'Product'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGRA900CPO()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '030'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '06'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_LOCAL'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Local'																, .F. }, ; //X3_TITULO
	{ 'Lugar'																, .F. }, ; //X3_TITSPA
	{ 'Local'																, .F. }, ; //X3_TITENG
	{ 'Local'																, .F. }, ; //X3_DESCRIC
	{ 'Lugar'																, .F. }, ; //X3_DESCSPA
	{ 'Local'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGRA900CPO()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NNR'																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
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
	{ '024'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '07'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_QUANT'															, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 14																	, .F. }, ; //X3_TAMANHO
	{ 2																		, .F. }, ; //X3_DECIMAL
	{ 'Quantidade'															, .F. }, ; //X3_TITULO
	{ 'Cantidad'															, .F. }, ; //X3_TITSPA
	{ 'Quantity'															, .F. }, ; //X3_TITENG
	{ 'Quantidade'															, .F. }, ; //X3_DESCRIC
	{ 'Cantidad'															, .F. }, ; //X3_DESCSPA
	{ 'Quantity'															, .F. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128)													, .F. }, ; //X3_RESERV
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '08'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_LOTE'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Lote'																, .F. }, ; //X3_TITULO
	{ 'Lote'																, .F. }, ; //X3_TITSPA
	{ 'Lot'																	, .F. }, ; //X3_TITENG
	{ 'Lote'																, .F. }, ; //X3_DESCRIC
	{ 'Lote'																, .F. }, ; //X3_DESCSPA
	{ 'Lot'																	, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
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
	{ '068'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '09'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_LOCALI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Posição'																, .F. }, ; //X3_TITULO
	{ 'Posicion'															, .F. }, ; //X3_TITSPA
	{ 'Status'																, .F. }, ; //X3_TITENG
	{ 'Posição'																, .F. }, ; //X3_DESCRIC
	{ 'Posicion'															, .F. }, ; //X3_DESCSPA
	{ 'Status'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("SBE",FwFldGet("NPN_LOCAL")+M->NPN_LOCALI,1)'		, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'SBE'																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '10'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_CULTRA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cultura'																, .F. }, ; //X3_TITULO
	{ 'Cultura'																, .F. }, ; //X3_TITSPA
	{ 'Culture'																, .F. }, ; //X3_TITENG
	{ 'Cultura'																, .F. }, ; //X3_DESCRIC
	{ 'Cultura'																, .F. }, ; //X3_DESCSPA
	{ 'Culture'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																, .F. }, ; //X3_ARQUIVO
	{ '11'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_CTVAR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cultivar'															, .F. }, ; //X3_TITULO
	{ 'Cultivar'															, .F. }, ; //X3_TITSPA
	{ 'Cultivar'															, .F. }, ; //X3_TITENG
	{ 'Cultivar'															, .F. }, ; //X3_DESCRIC
	{ 'Cultivar'															, .F. }, ; //X3_DESCSPA
	{ 'Cultivar'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																, .F. }, ; //X3_ARQUIVO
	{ '12'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_CATEG'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Categoria'															, .F. }, ; //X3_TITULO
	{ 'Categoria'															, .F. }, ; //X3_TITSPA
	{ 'Category'															, .F. }, ; //X3_TITENG
	{ 'Categoria'															, .F. }, ; //X3_DESCRIC
	{ 'Categoria'															, .F. }, ; //X3_DESCSPA
	{ 'Category'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''				,.T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'K1'																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{  Chr(254) + Chr(192)												, .T. }, ; //X3_RESERV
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
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																	, .F. }, ; //X3_ARQUIVO
	{ '13'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_PENE'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 4																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Peneira'																, .F. }, ; //X3_TITULO
	{ 'Filtro'																, .F. }, ; //X3_TITSPA
	{ 'Sieve'																, .F. }, ; //X3_TITENG
	{ 'Peneira'																, .F. }, ; //X3_DESCRIC
	{ 'Filtro'																, .F. }, ; //X3_DESCSPA
	{ 'Sieve'																, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'NPN'																, .F. }, ; //X3_ARQUIVO
	{ '11'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_CODAC'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Autorização'														, .F. }, ; //X3_TITULO
	{ 'Autorizacion'														, .F. }, ; //X3_TITSPA
	{ 'Authoriz.'															, .F. }, ; //X3_TITENG
	{ 'Autorização'														, .F. }, ; //X3_DESCRIC
	{ 'Autorizacion'														, .F. }, ; //X3_DESCSPA
	{ 'Authoriz.'															, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)												, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																, .F. }, ; //X3_ARQUIVO
	{ '12'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_NUMPV'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Num. Ped.'															, .F. }, ; //X3_TITULO
	{ 'Num. Ped.'															, .F. }, ; //X3_TITSPA
	{ 'Req Number'														, .F. }, ; //X3_TITENG
	{ 'N. Pedido de Venda'												, .F. }, ; //X3_DESCRIC
	{ 'N. Pedido de venta'												, .F. }, ; //X3_DESCSPA
	{ 'Sales Order No.'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128)													, .F. }, ; //X3_RESERV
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
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPN'																, .F. }, ; //X3_ARQUIVO
	{ '13'																	, .F. }, ; //X3_ORDEM
	{ 'NPN_ITEMPV'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Item PV'															, .F. }, ; //X3_TITULO
	{ 'Item PV'															, .F. }, ; //X3_TITSPA
	{ 'Item PV'															, .F. }, ; //X3_TITENG
	{ 'Item do Pedido de Vendas'										, .F. }, ; //X3_DESCRIC
	{ 'Item del pedido de ventas'										, .F. }, ; //X3_DESCSPA
	{ 'Sales Orders Item'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128)												, .F. }, ; //X3_RESERV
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
	{ 'N'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NPT
//
aAdd( aSX3, { ;
	{ 'NPT'																, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NPT_FILIAL'														, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Filial'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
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
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPT'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NPT_CODTA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Código'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Código de Análise'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPT'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NPT_DESCRI'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descrição'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Descrição do Tipo de Anál'											, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

//
// Campos Tabela NPU
//
aAdd( aSX3, { ;
	{ 'NPU'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NPU_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Filial'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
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
	{ ''																	, .T. }} ) //X3_PYME
aAdd( aSX3, { ;
	{ 'NPU'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NPU_SEQVAR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Seq.Var.'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPAMIN
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Sequencia Variável'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)												, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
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
	{ ''																	, .T. }} ) //X3_PYME


aAdd( aSX3, { ;
	{ 'NPU'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NPU_CODTA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo Análise'														, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Código de Tipo de Análise'											, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NPT')"														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, .T. }, ; //X3_USADO	
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPU'																, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NPU_CODVA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Variável'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Código de Variável de Aná'										, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, .T. }, ; //X3_USADO
	{ "'UBS_' + GetSXENum('NPU','NPU_SEQVAR')"							, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPU'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NPU_DESVA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descrição'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Descrição da Variável de'											, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPU'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NPU_TIPOVA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Tipo de Variável'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ "Pertence('123')"														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Numérico;2=Texto;3=Data'											, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPU'																	, .T. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'NPU_IR'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Índice Recom'														, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Índice de recomendação'												, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ "Pertence('12')"														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '1'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Não;2=Sim'															, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ "FwFldGet('NPU_TIPOVA')='1'"											, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

//
// Campos Tabela NPV
//
aAdd( aSX3, { ;
	{ 'NPV'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NPV_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Filial'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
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
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPV'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NPV_CODIGO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Codigo'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Codigo do Layout'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPV'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NPV_DESC'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 20																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descrição'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Descrição do Layout'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(147) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPV'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NPV_LAB'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Laboratório'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Laboratório'															, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'FOR100'																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPV'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NPV_SPRDOR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Separador'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Separador de Colunas'												, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "Pertence('12')"														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Vírgula;2=Ponto e Vírgula'											, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

//
// Campos Tabela NPW
//
aAdd( aSX3, { ;
	{ 'NPW'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NPW_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Filial'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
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
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPW'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NPW_LAYOUT'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Layout'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Codigo do Layout'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NPT")'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPW'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NPW_CODTA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo Análise'														, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Código de Tipo de Análise'											, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NPU")'										, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NPT'																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPW'																, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NPW_CAMPO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Variável'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Código da Variável de Aná'										, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'AGRA920VNPU()'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .T. }, ; //X3_USADO
	{ ''											                    	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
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
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPW'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NPW_NOME'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descrição'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Descrição do Tipo Análise'											, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NPTC'																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(147) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPW'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NPW_COL'																, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Coluna'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Coluna do Arquivo'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@E 99'																, .T. }, ; //X3_PICTURE
	{ 'AGRA920VC()'															, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

//
// Campos Tabela NPX
//
aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Filial'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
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
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_SAFRA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Safra'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Safra'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_CODPRO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 15																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Produto'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Produto'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(147) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_LOTE'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Lote'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Lote'																, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(147) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '068'																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_CODTA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo Análise'														, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Código Tipo de análise'												, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_SEQ'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Sequencia'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Sequencia'															, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_CODVA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Variável'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Código de Variável de Aná'											, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_DESVA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Descrição'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Descrição da Variável de'											, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_TIPOVA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Tipo de Variável'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ "Pertence('123')"														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Numerico;2=Texto;3=Data'											, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '10'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_RESNUM'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Result. Vl'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Resultado Valor'														, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '11'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_RESTXT'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 200																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Result. Txt'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Resultado Texto'														, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '12'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_RESDTA'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Result. Dt'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Resultado Data'														, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '13'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_IR'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'IR'																	, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'IR'																	, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ "Pertence('12')"														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ "'2'"																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '14'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_ATIVO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ativo'																, .T. }, ; //X3_TITULO
	{ 'Ativo'																, .T. }, ; //X3_TITSPA
	{ 'Ativo'																, .T. }, ; //X3_TITENG
	{ 'Ativo'																, .T. }, ; //X3_DESCRIC
	{ 'Ativo'																, .T. }, ; //X3_DESCSPA
	{ 'Ativo'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ "Pertence('12')"														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ "'2'"																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '15'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_DTATU'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Dt Atual'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Data Atualizacao'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NPX'																	, .T. }, ; //X3_ARQUIVO
	{ '16'																	, .T. }, ; //X3_ORDEM
	{ 'NPX_USUATU'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 50																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Usuário'																, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Usuário Atualiz'														, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }} ) //X3_PYME

//
// Campos Tabela NKW
//
aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ; //X3_ARQUIVO
	{ '01'																	, .F. }, ; //X3_ORDEM
	{ 'NKW_FILIAL'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Filial'																, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Filial do sistema'													, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '033'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NKW_COMPON'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Componente'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Codigo do Componente'												, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .F. }, ; //X3_USADO
	{ 'SB5->B5_COD'															, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(195) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '030'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NKW_DESCOM'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 20																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Descricao'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Descricao do componente'												, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'Posicione("SB1",1,xFilial("SB1") +M->NKW_COMPON,"B1_DESC" )'			, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(218) + Chr(192)													, .F. }, ; //X3_RESERV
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
	{ 'Posicione("SB1",1,xFilial("SB1")+NKX->NKX_COMPON,"B1_DESC")'			, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NKW_DOCUME'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Documento'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Documento'															, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGRA980VD()'															, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NKX'																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(195) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '018'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .F. }, ; //X3_ORDEM
	{ 'NKW_DESDOC'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Descricao'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Descricao do documento'												, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(218) + Chr(192)													, .F. }, ; //X3_RESERV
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
	{ 'Posicione("SB1",1,xFilial("SB1")+NKX->NKX_COMPON,"B1_DESC")'			, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ; //X3_ARQUIVO
	{ '06'																	, .F. }, ; //X3_ORDEM
	{ 'NKW_IMPRIM'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Imprime Doc.'														, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Indica se imprime documen'											, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "PERTENCE('SN')"														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'IF(INCLUI,"S",NKW->NKW_IMPRIM)'										, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(160) + Chr(65)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao'															, .F. }, ; //X3_CBOX
	{ 'S=Sim;N=Nao'															, .F. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No'															, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NKX
//
aAdd( aSX3, { ;
	{ 'NKX'																	, .F. }, ; //X3_ARQUIVO
	{ '01'																	, .F. }, ; //X3_ORDEM
	{ 'NKX_FILIAL'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Filial'																, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Filial do sistema'													, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '033'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP
aAdd( aSX3, { ;
	{ 'NKX'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NKX_DOCUME'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Documento'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Codigo do documento'													, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGR980DOC()'															, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'DOCCON'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(195) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '018'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKX'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NKX_DESCRI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Descricao'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Descricao do documento'												, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(195) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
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
	{ 'NKX'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NKX_ONDEIM'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Onde Imprime'														, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Onde Imprime'														, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'PERTENCE("LSA")'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'If(INCLUI,"S",NKX->NKX_ONDEIM)'										, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(160) + Chr(65)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ 'L=Lote;S=Saida;A=Ambos'												, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela NKY
//
aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ; //X3_ARQUIVO
	{ '01'																	, .F. }, ; //X3_ORDEM
	{ 'NKY_FILIAL'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Filial'																, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Filial'																, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ ''																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '033'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NKY_DOCUME'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Documento'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Documento'															, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(195) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '018'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NKY_SEQUEN'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Sequencia'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Sequencia na impressao'												, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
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
	{ 'NKY'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NKY_CODTA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Tipo Análise'														, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Código de Tipo de Análise'											, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NPU")'										, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NPT'																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ 'S'																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ ''																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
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
	{ ''																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ; //X3_ARQUIVO
	{ '05'																	, .F. }, ; //X3_ORDEM
	{ 'NKY_NCODTA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 20																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Descricao'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Descricao da analise'												, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ 'Posicione("NPT",1,xFilial("NPT")+NKY->NKY_CODTA,"NPT_DESCRI" )'		, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(218) + Chr(192)													, .F. }, ; //X3_RESERV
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
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ; //X3_ARQUIVO
	{ '06'																	, .F. }, ; //X3_ORDEM
	{ 'NKY_CAMPO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Variável'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Código da Variável de Aná'											, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'AGRA980VNPU()'														, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'CAMTAB'																, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(85) + Chr(65)														, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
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
	{ ''																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ; //X3_ARQUIVO
	{ '07'																	, .F. }, ; //X3_ORDEM
	{ 'NKY_MACRO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 10																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Macro'																, .F. }, ; //X3_TITULO
	{ 'Macro'																, .F. }, ; //X3_TITSPA
	{ 'Macro'																, .F. }, ; //X3_TITENG
	{ 'Codigo da magro'														, .F. }, ; //X3_DESCRIC
	{ 'Codigo da magro'														, .F. }, ; //X3_DESCSPA
	{ 'Codigo da magro'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'NAOVAZIO()'															, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(218) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ '€'																	, .F. }, ; //X3_OBRIGAT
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


//
// Campos Tabela NKV
//
aAdd( aSX3, { ;
	{ 'NKV'																	, .F. }, ; //X3_ARQUIVO
	{ '01'																	, .F. }, ; //X3_ORDEM
	{ 'NKV_FILIAL'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 2																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Filial'																, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Filial'																, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ ''																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ ''																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '033'																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ ''																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKV'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'NKV_USUARI'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 6 																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Usuário'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Usuário'															, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ 'UsrExist(M->NKV_USUARI) .And. AGRA920LAY()', .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.F.}, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'USR'                 									, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(195) + Chr(128)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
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
	{ 'NKV'																	, .F. }, ; //X3_ARQUIVO
	{ '03'																	, .F. }, ; //X3_ORDEM
	{ 'NKV_NOME'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 25																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nome'															, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Nome'        												, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''																	, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .F. }, ; //X3_USADO
	{ 'UsrRetName(NKV->NKV_USUARI)'							, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ; //X3_RESERV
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
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'NKV'																	, .F. }, ; //X3_ARQUIVO
	{ '04'																	, .F. }, ; //X3_ORDEM
	{ 'NKV_LAYOUT'														, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 4																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cód. Layout'														, .F. }, ; //X3_TITULO
	{ ''																	, .F. }, ; //X3_TITSPA
	{ ''																	, .F. }, ; //X3_TITENG
	{ 'Código do Layout'											, .F. }, ; //X3_DESCRIC
	{ ''																	, .F. }, ; //X3_DESCSPA
	{ ''																	, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ''                										, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.F.}, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 0																		, .F. }, ; //X3_NIVEL
	{ Chr(160) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ ''																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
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
	{ ''																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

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
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )

			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo][1] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			If aSX3[nI][nJ][2]
				//If nJ <> nPosOrd  .or. aSX3[nI][nPosCpo][1]  = "DXN" // Ordem
					cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
					cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
					dbCommit()
					MsUnLock()
				//EndIf
			EndIf
		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  16/06/14
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SIX" + CRLF + CRLF

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela DXD
//
aAdd( aSIX, { ;
	'DXD'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DXD_FILIAL+DXD_SAFRA+DXD_CODIGO'									, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	
//
// Tabela DXM
//
aAdd( aSIX, { ;
	'DXM'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DXM_FILIAL+DXM_CODIGO'													, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DXM'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DXM_FILIAL+DXM_OP'														, ; //CHAVE
	'Ord.Produção'															, ; //DESCRICAO
	'Ord.Producc.'															, ; //DESCSPA
	'ProductionO.'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DXM'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'DXM_FILIAL+DXM_NOTA+DXM_SERIE+DXM_PRDTOR+DXM_LJPRO'							   		, ; //CHAVE
	'NF Entrada + Série NFE + Produtor + Loja'						, ; //DESCRICAO
	'Fac Entrada + Serie Fact-e + Produtor + Loja'								, ; //DESCSPA
	'Inflow Inv. + El.Inv.Serie + Produtor + Loja'								, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DXM'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'DXM_PRDTOR+DXM_LJPRO+DXM_FAZ'							   		, ; //CHAVE
	'Produtor + Loja + Fazenda'						, ; //DESCRICAO
	'Produtor + Loja + Fazenda'								, ; //DESCSPA
	'Produtor + Loja + Fazenda'								, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DXI
//
aAdd( aSIX, { ;
	'DXI'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'DXI_FILIAL+DXI_CODRES'												, ; //CHAVE
	'Reserva'																, ; //DESCRICAO
	'Reserva'																, ; //DESCSPA
	'Reservation'															, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DXI'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'DXI_FILIAL+DXI_ROMSAI'												, ; //CHAVE
	'Rom. Saída'															, ; //DESCRICAO
	'List Emb Sal'														, ; //DESCSPA
	'Outbound Bor'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ



//
// Tabela NNV
//
aAdd( aSIX, { ;
	'NNV'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NNV_FILIAL+NNV_CODIGO'												, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
//
// Tabela NP0
//
aAdd( aSIX, { ;
	'NP0'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NP0_FILIAL+NP0_CULTRA+NP0_CLASS'									, ; //CHAVE
	'NP0_FILIAL+NP0_CULTRA+NP0_CLASS'									, ; //DESCRICAO
	'NP0_FILIAL+NP0_CULTRA+NP0_CLASS'									, ; //DESCSPA
	'NP0_FILIAL+NP0_CULTRA+NP0_CLASS'									, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
//
// Tabela NP9
//
aAdd( aSIX, { ;
	'NP9'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NP9_FILIAL+NP9_PROD+NP9_LOCAL+NP9_CULTRA+NP9_CTVAR+NP9_CATEG+NP9_PENE'		, ; //CHAVE
	'Produto + Local + Cultura + Cultivar + Categoria + Penera'		, ; //DESCRICAO
	'Produto + Local + Cultura + Cultivar + Categoria + Penera'		, ; //DESCSPA
	'Produto + Local + Cultura + Cultivar + Categoria + Penera'		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NP9'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'NP9_FILIAL+NP9_CODSAF+NP9_LOTE'		, ; //CHAVE
	'Safra+Lote'		, ; //DESCRICAO
	'Safra+Lote'		, ; //DESCSPA
	'Safra+Lote'		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// TABELA NPG
//

aAdd( aSIX, { ;
	'NPG'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NPG_FILIAL+NPG_NOMORI'													, ; //CHAVE
	'Cliente de Origem'														, ; //DESCRICAO
	'Cliente de Origem'														, ; //DESCSPA
	'Cliente de Origem'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'CLI. ORI'																, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NPG'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'NPG_FILIAL+NPG_NOMDES'													, ; //CHAVE
	'Cliente Destino'														, ; //DESCRICAO
	'Cliente Destino'														, ; //DESCSPA
	'Cliente Destino'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'CLI. DEST'																, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NPG'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'NPG_FILIAL+NPG_PLACA'													, ; //CHAVE
	'Placa do veiculo'														, ; //DESCRICAO
	'Placa do veiculo'														, ; //DESCSPA
	'Placa do veiculo'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'PLACA'																	, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NPG'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'NPG_FILIAL+NPG_DESCPG'													, ; //CHAVE
	'Condicao de Pagamento'													, ; //DESCRICAO
	'Condicao de Pagamento'													, ; //DESCSPA
	'Condicao de Pagamento'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'PAGAMENTO'																, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NPG'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'NPG_FILIAL+NPG_NOMMOT'													, ; //CHAVE
	'Nome do Motorista'														, ; //DESCRICAO
	'Nome do Motorista'														, ; //DESCSPA
	'Nome do Motorista'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'MOTORISTA'																, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NPG'																	, ; //INDICE
	'7'																		, ; //ORDEM
	'NPG_FILIAL+NPG_DTAUTO'													, ; //CHAVE
	'Data de Autorizacao'													, ; //DESCRICAO
	'Data de Autorizacao'													, ; //DESCSPA
	'Data de Autorizacao'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'DATA'																	, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


//
// Tabela NPT
//
aAdd( aSIX, { ;
	'NPT'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NPT_FILIAL+NPT_CODTA'													, ; //CHAVE
	'Código de Análise'														, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NPU
//
aAdd( aSIX, { ;
	'NPU'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NPU_FILIAL+NPU_CODTA+NPU_CODVA'										, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NPV
//
aAdd( aSIX, { ;
	'NPV'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NPV_FILIAL+NPV_CODIGO'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NPW
//
aAdd( aSIX, { ;
	'NPW'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NPW_FILIAL+NPW_LAYOUT+NPW_COL+NPW_CODTA+NPW_CAMPO'						, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'NPW'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'NPW_FILIAL+NPW_LAYOUT+NPW_COL'											, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NPX
//
aAdd( aSIX, { ;
	'NPX'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NPX_FILIAL+NPX_SAFRA+NPX_CODPRO+NPX_LOTE+NPX_CODTA+NPX_CODVA+NPX_SEQ'		, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
//
// Tabela NKW
//
aAdd( aSIX, { ;
	'NKW'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NKW_FILIAL+NKW_COMPON+NKW_DOCUME'										, ; //CHAVE
	'Componente+Documento'													, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NKX
//
aAdd( aSIX, { ;
	'NKX'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NKX_FILIAL+NKX_DOCUME'													, ; //CHAVE
	'Documento'																, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela NKY
//
aAdd( aSIX, { ;
	'NKY'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'NKY_FILIAL+NKY_DOCUME+NKY_SEQUEN'										, ; //CHAVE
	'Documento+sequencia'													, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
	
//
//
// Tabela NKV
//
aAdd( aSIX, { ;
	'NKV'																	, ; //INDICE
	'1'																	, ; //ORDEM
	'NKV_FILIAL+NKV_USUARI+NKV_LAYOUT'	   				, ; //CHAVE
	'Usuário+Layout'	      									, ; //DESCRICAO
	''																		, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																	} ) //SHOWPESQ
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
		cTexto += "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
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

	oProcess:IncRegua2( "Atualizando índices..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  16/06/14
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Ínicio da Atualização" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }



//
// Campo DXQ_BLOCO
//
aAdd( aSX7, { ;
	'DXQ_BLOCO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DXD->DXD_CLACOM'														, ; //X7_REGRA
	'DXQ_TIPO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DXD'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DXD")+M->DXP_SAFRA+M->DXQ_BLOCO'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DXQ_BLOCO'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'AGRA720GQT()'															, ; //X7_REGRA
	'DXQ_QUANT'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DXD'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DXD")+M->DXP_SAFRA+M->DXQ_BLOCO'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo ADB_CODPRO
//
aAdd( aSX7, { ;
	'ADB_CODPRO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'POSICIONE("SB5",1,xFilial("ADB")+M->ADB_CODPRO,"B5_CULTRA")'	, ; //X7_REGRA
	'ADB_CULTRA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'ADB_CODPRO'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'POSICIONE("SB5",1,xFilial("ADB")+M->ADB_CODPRO,"B5_CTVAR")'	, ; //X7_REGRA
	'ADB_CTVAR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'ADB_CODPRO'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'POSICIONE("SB5",1,xFilial("ADB")+M->ADB_CODPRO,"B5_CATEG")'	, ; //X7_REGRA
	'ADB_CATEG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'ADB_CODPRO'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'POSICIONE("SB5",1,XFILIAL("SB5")+M->ADB_CODPRO,"B5_PENE")'		, ; //X7_REGRA
	'ADB_PENE'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
//
//D3_TM
//
aAdd( aSX7, { ;
	'D3_TM'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'IIF(FINDFUNCTION("A240CAT83"),A240CAT83(),"")'					, ; //X7_REGRA
	'D3_CODLAN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


//
// Campo DXD_CODVAR
//
aAdd( aSX7, { ;
	'DXD_CODVAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NNV->NNV_DESCRI'														, ; //X7_REGRA
	'DXD_DESCVR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NNV'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("NNV")+M->(DXD_CODVAR)'									, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
	
//
// Campo DXJ_CODVAR
//
aAdd( aSX7, { ;
	'DXJ_CODVAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NNV->NNV_DESCRI'														, ; //X7_REGRA
	'DXJ_DESCVR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NNV'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("NNV")+M->(DXJ_CODVAR)'									, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
//
// Campo NP9_CTVAR
//
aAdd( aSX7, { ;
	'NP9_CTVAR'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NP4->NP4_DESCRI'														, ; //X7_REGRA
	'NP9_CTVDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP4'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("NP4")+M->NP9_CTVAR'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NP9_CULTRA
//
aAdd( aSX7, { ;
	'NP9_CULTRA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NP3->NP3_DESCRI'														, ; //X7_REGRA
	'NP9_CTRDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP3'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("NP3")+M->NP9_CULTRA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NP9_PENE
//
aAdd( aSX7, { ;
	'NP9_PENE'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NP7->NP7_DESCRI'														, ; //X7_REGRA
	'NP9_PENDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP7'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("NP7")+M->NP9_PENE'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
//
// Campo NPG_CLIDES
//
aAdd( aSX7, { ;
	'NPG_CLIDES'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_LOJA'															, ; //X7_REGRA
	'NPG_LOJDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->(NPG_CLIDESI+IIF(NPG_CLIDES==SA1->A1_COD,SA1->A1_LOJA,""))', ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPG_CLIDES'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'Posicione( "SA1", 1, xFilial("SA1") + M->NPG_CLIDES + M->NPG_LOJDES, "A1_NOME" )', ; //X7_REGRA
	'NPG_NOMDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NPG_CLIORI
//
aAdd( aSX7, { ;
	'NPG_CLIORI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_LOJA'															, ; //X7_REGRA
	'NPG_LOJORI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->(NPG_CLIORI+IIF(NPG_CLIORI==SA1->A1_COD,SA1->A1_LOJA,""))', ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPG_CLIORI'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'Posicione( "SA1", 1, xFilial("SA1") + M->NPG_CLIORI + M->NPG_LOJORI, "A1_NOME" )', ; //X7_REGRA
	'NPG_NOMORI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NPG_CONDPG
//
aAdd( aSX7, { ;
	'NPG_CONDPG'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SE4->E4_DESCRI'														, ; //X7_REGRA
	'NPG_DESCPG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SE4'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SE4")+M->NPG_CONDPG'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NPG_MOTO
//
aAdd( aSX7, { ;
	'NPG_MOTO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione( "DA4", 1, xFilial("DA4") + M->NPG_MOTO, "DA4_NOME" )'		, ; //X7_REGRA
	'NPG_NOMMOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NPG_TRANSP
//
aAdd( aSX7, { ;
	'NPG_TRANSP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA4->A4_NOME'															, ; //X7_REGRA
	'NPG_NMTRAN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA4'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFILIAL("SA4")+M->NPG_TRANSP'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPG_TRANSP'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SA4->A4_END'															, ; //X7_REGRA
	'NPG_ENDTRA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA4'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFILIAL("SA4")+M->NPG_TRANSP'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPG_TRANSP'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'SA4->A4_BAIRRO'														, ; //X7_REGRA
	'NPG_BAITRA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA4'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFILIAL("SA4")+M->NPG_TRANSP'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPG_TRANSP'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'SA4->A4_EST'															, ; //X7_REGRA
	'NPG_EST'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'SA4'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFILIAL("SA4")+M->NPG_TRANSP'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPG_TRANSP'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'SA4->A4_MUN'															, ; //X7_REGRA
	'NPG_MUN'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA4'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFILIAL("SA4")+M->NPG_TRANSP'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPG_TRANSP'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'SA4->A4_CGC'															, ; //X7_REGRA
	'NPG_CGC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA4'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFILIAL("SA4")+M->NPG_TRANSP'											, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NPE_LOTE
//
aAdd( aSX7, { ;
	'NPE_LOTE'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NP9 -> NP9_QUANT'													, ; //X7_REGRA
	'NPE_QTDEL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP9'																	, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("NP9")+M->(NPE_CODSAF+NPE_LOTE)'							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPE_LOTE'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'NP9 -> NP9_CULTRA'														, ; //X7_REGRA
	'NPE_CULTRA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP9'																	, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("NP9")+M->(NPE_CODSAF+NPE_LOTE)'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPE_LOTE'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'NP9 -> NP9_CTVAR'														, ; //X7_REGRA
	'NPE_CTVAR'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP9'																	, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("NP9")+M->(NPE_CODSAF+NPE_LOTE)'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPE_LOTE'																, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'NP9 -> NP9_CATEG'														, ; //X7_REGRA
	'NPE_CATEG'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP9'																	, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("NP9")+M->(NPE_CODSAF+NPE_LOTE)'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPE_LOTE'																, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'NP9 -> NP9_PENE'														, ; //X7_REGRA
	'NPE_PENE'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP9'																	, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("NP9")+M->(NPE_CODSAF+NPE_LOTE)'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPE_LOTE'																, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'NP9 -> NP9_UM'															, ; //X7_REGRA
	'NPE_UM'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP9'																	, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("NP9")+M->(NPE_CODSAF+NPE_LOTE)'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPE_LOTE'																, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	'NP9 -> NP9_QUANT'														, ; //X7_REGRA
	'NPE_QTDEL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP9'																	, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("NP9")+M->(NPE_CODSAF+NPE_LOTE)'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'NPE_LOTE'																, ; //X7_CAMPO
	'008'																	, ; //X7_SEQUENC
	'NP9 -> NP9_2UM'														, ; //X7_REGRA
	'NPE_2UM'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NP9'																	, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("NP9")+M->(NPE_CODSAF+NPE_LOTE)'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


//
// Campo NKW_DOCUME
//
aAdd( aSX7, { ;
	'NKW_DOCUME'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NKX->NKX_DESCRI'														, ; //X7_REGRA
	'NKW_DESDOC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NKX'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFILIAL("NKW")+M->NKW_DOCUME'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo NKY_CODTA
//
aAdd( aSX7, { ;
	'NKY_CODTA'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'NPT->NPT_DESCRI'														, ; //X7_REGRA
	'NKY_NCODTA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'NPT'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("NPT")+M->NKY_CODTA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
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
			cTexto += "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi alterado o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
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

	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

RestArea( aAreaSX3 )

cTexto += CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  03/07/14
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.17.8 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }


//
// Consulta ADADXS
//
aAdd( aSXB, { ;
	'ADADXS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Contrato de Parceria'													, ; //XB_DESCRI
	'Contrato de Parceria'													, ; //XB_DESCSPA
	'Contrato de Parceria'													, ; //XB_DESCENG
	'ADA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADADXS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Contrato N.'															, ; //XB_DESCRI
	'Contrato N.'															, ; //XB_DESCSPA
	'Contrato N.'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADADXS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Numero'																, ; //XB_DESCRI
	'Numero'																, ; //XB_DESCSPA
	'Numero'																, ; //XB_DESCENG
	'ADA_NUMCTR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADADXS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cliente'																, ; //XB_DESCRI
	'Cliente'																, ; //XB_DESCSPA
	'Cliente'																, ; //XB_DESCENG
	'ADA_CODCLI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADADXS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Loja'																, ; //XB_DESCRI
	'Loja'																, ; //XB_DESCSPA
	'Loja'																	, ; //XB_DESCENG
	'ADA_LOJCLI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADADXS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Emissao'																, ; //XB_DESCRI
	'Emissao'																	, ; //XB_DESCSPA
	'Emissao'																, ; //XB_DESCENG
	'ADA_EMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADADXS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'ADA->ADA_NUMCTR'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADADXS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"M->(DXS_CLIENT+DXS_LJCLI)==ADA->(ADA_CODCLI+ADA_LOJCLI)"		} ) //XB_CONTE


//
// Consulta DXD
//
aAdd( aSXB, { ;
	'DXD'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Blocos'												, ; //XB_DESCRI
	'Cadastro de Blocos'												, ; //XB_DESCSPA
	'Cadastro de Blocos'												, ; //XB_DESCENG
	'DXD'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial+Codigo'													, ; //XB_DESCRI
	'Filial+Codigo'													, ; //XB_DESCSPA
	'Filial+Codigo'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'DXD_CODIGO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'End. XYZ'															, ; //XB_DESCRI
	'End. XYZ'															, ; //XB_DESCSPA
	'End. XYZ'															, ; //XB_DESCENG
	'DXD_ENDXYZ'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Qtd. Max.'															, ; //XB_DESCRI
	'Qtd. Max.'															, ; //XB_DESCSPA
	'Qtd. Max.'																	, ; //XB_DESCENG
	'DXD_QTDMAX'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Produtor'																, ; //XB_DESCRI
	'Produtor'																, ; //XB_DESCSPA
	'Produtor'																, ; //XB_DESCENG
	'DXD_PRDTOR'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXD'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXD_CODIGO'															} ) //XB_CONTEM	

//
// Consulta CC2DX8
//
aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios Produtor'												, ; //XB_DESCRI
	'Municipios Productor'												, ; //XB_DESCSPA
	'Manufacturer Cities'												, ; //XB_DESCENG
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+Codigo IBGE'													, ; //XB_DESCRI
	'Estado+Codigo IBGE'													, ; //XB_DESCSPA
	'State+IBGE Code'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'															, ; //XB_DESCRI
	'Municipio'															, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																, ; //XB_DESCENG
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'															, ; //XB_DESCENG
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'															, ; //XB_DESCRI
	'Municipio'															, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																, ; //XB_DESCENG
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'															, ; //XB_DESCENG
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Município'															, ; //XB_DESCRI
	'Municipio'															, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CC2->CC2_EST==M->DX8_EST'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXL'																, ; //XB_ALIAS
	'4'																	, ; //XB_TIPO
	'01'																, ; //XB_SEQ
	'09'																, ; //XB_COLUNA
	'Status'															, ; //XB_DESCRI
	'Status'															, ; //XB_DESCSPA
	'Status'															, ; //XB_DESCENG
	'X3CBOXDESC("DXL_STATUS",DXL_STATUS)'							} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'DXL'																, ; //XB_ALIAS
	'6'																	, ; //XB_TIPO
	'01'																, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																	, ; //XB_DESCRI
	''																	, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	"IF(IsInCallStack('UBAC006') , DXL->(DXL_SAFRA+DXL_PRDTOR+DXL_LJPRO+DXL_FAZ) = alltrim(mv_par01+mv_par02+mv_par03+mv_par04), .t.)"} ) //XB_CONTEM
//
// Consulta DXLBEN
//
aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fardoes Disponiveis'													, ; //XB_DESCRI
	'Fardoes Disponiveis'													, ; //XB_DESCSPA
	'Fardoes Disponiveis'													, ; //XB_DESCENG
	'DXL'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código + Safra + Pro'													, ; //XB_DESCRI
	'Codigo + Cosecha + P'													, ; //XB_DESCSPA
	'Code + Crop + Produc'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'DXL_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Produtor'																, ; //XB_DESCRI
	'Productor'																, ; //XB_DESCSPA
	'Producer'																, ; //XB_DESCENG
	'DXL_PRDTOR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Fazenda'																, ; //XB_DESCRI
	'Hacienda'																, ; //XB_DESCSPA
	'Farm'																	, ; //XB_DESCENG
	'DXL_FAZ'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Talhão'																, ; //XB_DESCRI
	'Talon'																	, ; //XB_DESCSPA
	'Cult.Land'																, ; //XB_DESCENG
	'DXL_TALHAO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Variedade'																, ; //XB_DESCRI
	'Variedad'																, ; //XB_DESCSPA
	'Variety'																, ; //XB_DESCENG
	'DXL_CODVAR'															} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'4'																	, ; //XB_TIPO
	'01'																, ; //XB_SEQ
	'06'																, ; //XB_COLUNA
	'Status'															, ; //XB_DESCRI
	'Status'															, ; //XB_DESCSPA
	'Status'															, ; //XB_DESCENG
	'X3CBOXDESC("DXL_STATUS",DXL_STATUS)'							} ) //XB_CONTEM	

aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXL->DXL_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXLBEN'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"(DXL->DXL_PSLIQU > 0 ) .and. (DXL->DXL_STATUS  $ '2|3|4') .And. (DXL->(DXL_SAFRA+DXL_PRDTOR+DXL_LJPRO+DXL_FAZ) == Alltrim(cSafra+cProdutor+cLjPro+cCodFaz)) .And. (Empty(cCodVar) .or. Alltrim(cCodVar) == DXL->DXL_CODVAR)"} ) //XB_CONTEM


//
// Consulta DXM
//
aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Controle de Pesagem'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXM'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Placa+Status'															, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastrar Novo'														, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"01#FwExecView('I','ARMA230',3,,,,10)"									} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXM_CODIGO'															} ) //XB_CONTEM


aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Placa'																	, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXM_PLACA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Status'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXM_STATUS'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXM_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Placa'																	, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXM_PLACA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Status'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXM_STATUS'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DXM'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DXM->DXM_CODIGO'														} ) //XB_CONTEM
														

//
// Consulta NN4
//
aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Variedades no talhao'													, ; //XB_DESCRI
	'Variedades en haza'													, ; //XB_DESCSPA
	'Variedades no talhao'													, ; //XB_DESCENG
	'NN4'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Safra+Fazenda+Talhao'													, ; //XB_DESCRI
	'Cosech+Hacienda+Haza'													, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Safra'																	, ; //XB_DESCRI
	'Cosecha'																, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4_SAFRA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Fazenda'																, ; //XB_DESCRI
	'Hacienda'																, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4_FAZ'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Talhao'																, ; //XB_DESCRI
	'Haza'																	, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4_TALHAO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Variedade'																, ; //XB_DESCRI
	'Variedad'																, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4_CODVAR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Desc. Variedade'														, ; //XB_DESCRI
	'Desc. Variedad'														, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4_DESVAR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Hectares'																, ; //XB_DESCRI
	'Hectareas'																, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4_HECTAR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4_CODVAR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4->NN4_FILIAL+NN4->NN4_SAFRA+NN4->NN4_FAZ+NN4->NN4_TALHAO== xFilial("NN4")+M->DXL_SAFRA+M->DXL_FAZ+M->DXL_TALHAO'} ) //XB_CONTEM

//
// Consulta NN2DXJ
//
aAdd( aSXB, { ;
	'NN2DXJ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fazendas'																, ; //XB_DESCRI
	'Estancias'																, ; //XB_DESCSPA
	'Farms'																	, ; //XB_DESCENG
	'NN2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXJ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NN2_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'NN2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	'NN2_NOMFIL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXJ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN2->NN2_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXJ'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN2->NN2_PRDTOR = M->DXJ_PRDTOR .AND. NN2->NN2_LJPRO = M->DXJ_LJPRO'		} ) //XB_CONTEM
//
// Consulta NN2DXD
//
aAdd( aSXB, { ;
	'NN2DXD'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fazendas'																, ; //XB_DESCRI
	'Estancias'																, ; //XB_DESCSPA
	'Farms'																	, ; //XB_DESCENG
	'NN2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NN2_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'NN2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	'NN2_NOMFIL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXD'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN2->NN2_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2DXD'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN2->NN2_PRDTOR = M->DXD_PRDTOR .AND. NN2->NN2_LJPRO = M->DXD_LJPRO'		} ) //XB_CONTEM
//
// Consulta NN2BEN
//
aAdd( aSXB, { ;
	'NN2BEN'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fazendas'																, ; //XB_DESCRI
	'Estancias'																, ; //XB_DESCSPA
	'Farms'																	, ; //XB_DESCENG
	'NN2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2BEN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2BEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NN2_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2BEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'NN2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2BEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	'NN2_NOMFIL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2BEN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN2->NN2_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2BEN'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN2->NN2_PRDTOR = cProdutor .AND. NN2->NN2_LJPRO = cLjPro'		} ) //XB_CONTEM


//
// Consulta NN2FIL
//
aAdd( aSXB, { ;
	'NN2FIL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fazendas'																, ; //XB_DESCRI
	'Estancias'																, ; //XB_DESCSPA
	'Farms'																	, ; //XB_DESCENG
	'NN2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2FIL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NN2_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'NN2_NOME'																} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NN2FIL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN2->NN2_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN2FIL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'IIF (IsIncallStack("Pergunte"), NN2->NN2_PRDTOR = mv_par02 .AND. NN2->NN2_LJPRO = mv_par03, NN2->NN2_PRDTOR = M->DXL_PRDTOR .AND. NN2->NN2_LJPRO = M->DXL_LJPRO)'		} ) //XB_CONTEM

//
// Consulta NN3FIL
//
aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Talhoes'													, ; //XB_DESCRI
	'Archivo de Terr.cult'													, ; //XB_DESCSPA
	'Plot of land file'														, ; //XB_DESCENG
	'NN3'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Fazenda+talhao'														, ; //XB_DESCRI
	'Estancia+terreno'														, ; //XB_DESCSPA
	'Farm + Plot of land'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Safra+fazenda+talhao'													, ; //XB_DESCRI
	'Cosecha+est.+terreno'													, ; //XB_DESCSPA
	'Crop + farm + plot'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Safra'																	, ; //XB_DESCRI
	'Cosecha'																, ; //XB_DESCSPA
	'Crop'																	, ; //XB_DESCENG
	'NN3_SAFRA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Fazenda'																, ; //XB_DESCRI
	'Estancia'																, ; //XB_DESCSPA
	'Farm'																	, ; //XB_DESCENG
	'NN3_FAZ'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Talhao'																, ; //XB_DESCRI
	'Terreno'																, ; //XB_DESCSPA
	'Plot of land'															, ; //XB_DESCENG
	'NN3_TALHAO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'NN3_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Safra'																	, ; //XB_DESCRI
	'Cosecha'																, ; //XB_DESCSPA
	'Crop'																	, ; //XB_DESCENG
	'NN3_SAFRA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Fazenda'																, ; //XB_DESCRI
	'Estancia'																, ; //XB_DESCSPA
	'Farm'																	, ; //XB_DESCENG
	'NN3_FAZ'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Talhao'																, ; //XB_DESCRI
	'Terreno'																, ; //XB_DESCSPA
	'Plot of land'															, ; //XB_DESCENG
	'NN3_TALHAO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'NN3_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN3->NN3_TALHAO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN3FIL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN3->NN3_FAZ = M->DXL_FAZ .AND. NN3->NN3_SAFRA = M->DXL_SAFRA'			} ) //XB_CONTEM
	
	
	
//
// Consulta NN4FIL
//
aAdd( aSXB, { ;
	'NN4FIL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Variedades'															, ; //XB_DESCRI
	'Variedades'															, ; //XB_DESCSPA
	'Miscellan.'															, ; //XB_DESCENG
	'NN4'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4FIL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NN4FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																	, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'NN4_CODVAR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4FIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'NN4_DESVAR'															} ) //XB_CONTEM


aAdd( aSXB, { ;
	'NN4FIL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NN4->NN4_CODVAR'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NN4FIL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'IIF(IsIncallStack("Pergunte"),NN4->NN4_SAFRA  = mv_par01 .AND. NN4->NN4_FAZ = mv_par04 .AND. NN4->NN4_TALHAO = mv_par05 ,NN4->NN4_SAFRA  = M->DXL_SAFRA .AND. NN4->NN4_FAZ = M->DXL_FAZ .AND. NN4->NN4_TALHAO = M->DXL_TALHAO)'			} ) //XB_CONTEM	
	

//
// Consulta NPG
//
aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Aut. De Carregamento'													, ; //XB_DESCRI
	'Aut. de cargamento'													, ; //XB_DESCSPA
	'Load Author.'															, ; //XB_DESCENG
	'NPG'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cliente de Origem'														, ; //XB_DESCRI
	'Cliente de Origem'														, ; //XB_DESCSPA
	'Cliente de Origem'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cliente destino'														, ; //XB_DESCRI
	'Cliente destino'														, ; //XB_DESCSPA
	'Cliente destino'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'04'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Placa do Veiculo'														, ; //XB_DESCRI
	'Placa do Veiculo'														, ; //XB_DESCSPA
	'Placa do Veiculo'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'05'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Condicao de Pagament'													, ; //XB_DESCRI
	'Condicao de Pagament'													, ; //XB_DESCSPA
	'Condicao de Pagament'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'06'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Nome do Motorista'														, ; //XB_DESCRI
	'Nome do Motorista'														, ; //XB_DESCSPA
	'Nome do Motorista'														, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM
    
aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'07'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Data de Autorizacao'													, ; //XB_DESCRI
	'Data de Autorizacao'													, ; //XB_DESCSPA
	'Data de Autorizacao'													, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
    'NPG_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cliente Origem'														, ; //XB_DESCRI
	'Cliente origen'														, ; //XB_DESCSPA
	'Source Custm.'															, ; //XB_DESCENG
    'NPG_NOMORI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cliente Destino'														, ; //XB_DESCRI
	'Cliente destino'														, ; //XB_DESCSPA
	'Target Custm.'															, ; //XB_DESCENG
    'NPG_NOMDES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Data'																	, ; //XB_DESCRI
	'Data'																	, ; //XB_DESCSPA
	'Data'																	, ; //XB_DESCENG
    'NPG_DTAUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Placa'																	, ; //XB_DESCRI
	'Placa'																	, ; //XB_DESCSPA
	'Placa'																	, ; //XB_DESCENG
    'NPG_PLACA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Motorista'																, ; //XB_DESCRI
	'Motorista'																, ; //XB_DESCSPA
	'Motorista'																, ; //XB_DESCENG
    'NPG_NOMMOT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Qntde'																	, ; //XB_DESCRI
	'Qntde'																	, ; //XB_DESCSPA
	'Qntde'																	, ; //XB_DESCENG
    'NPG_QTDTOT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Total'																	, ; //XB_DESCRI
	'Total'																	, ; //XB_DESCSPA
	'Total'																	, ; //XB_DESCENG
    'NPG_VLRTOT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome Cliente'															, ; //XB_DESCRI
	'Nome Cliente'															, ; //XB_DESCSPA
	'Nome Cliente'															, ; //XB_DESCENG
    'NPG_NOMORI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome Cliente'															, ; //XB_DESCRI
	'Nome Cliente'															, ; //XB_DESCSPA
	'Nome Cliente'															, ; //XB_DESCENG
    'NPG_NOMDES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'04'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Placa'																	, ; //XB_DESCRI
	'Placa'																	, ; //XB_DESCSPA
	'Placa'																	, ; //XB_DESCENG
    'NPG_PLACA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'05'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'C. Pagamento'															, ; //XB_DESCRI
	'C. Pagamento'															, ; //XB_DESCSPA
	'C. Pagamento'															, ; //XB_DESCENG
    'NPG_DESCPG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'06'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome Motoris'															, ; //XB_DESCRI
	'Nome Motoris'															, ; //XB_DESCSPA
	'Nome Motoris'															, ; //XB_DESCENG
    'NPG_NOMMOT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'07'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Data'																	, ; //XB_DESCRI
	'Data'																	, ; //XB_DESCSPA
	'Data'																	, ; //XB_DESCENG
    'NPG_DTAUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
    'NPG_CODIGO'															} ) //XB_CONTEM

//
// Consulta NPGORD
//
aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Aut. De Carregamento'													, ; //XB_DESCRI
	'Aut. de cargamento'													, ; //XB_DESCSPA
	'Load Author.'															, ; //XB_DESCENG
    'NPG'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cliente de Origem'														, ; //XB_DESCRI
	'Cliente de Origem'														, ; //XB_DESCSPA
	'Cliente de Origem'														, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cliente destino'														, ; //XB_DESCRI
	'Cliente destino'														, ; //XB_DESCSPA
	'Cliente destino'														, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'04'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Placa do Veiculo'														, ; //XB_DESCRI
	'Placa do Veiculo'														, ; //XB_DESCSPA
	'Placa do Veiculo'														, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'05'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Condicao de Pagament'													, ; //XB_DESCRI
	'Condicao de Pagament'													, ; //XB_DESCSPA
	'Condicao de Pagament'													, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'06'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Nome do Motorista'														, ; //XB_DESCRI
	'Nome do Motorista'														, ; //XB_DESCSPA
	'Nome do Motorista'														, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'07'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Data de Autorizacao'													, ; //XB_DESCRI
	'Data de Autorizacao'													, ; //XB_DESCSPA
	'Data de Autorizacao'													, ; //XB_DESCENG
    ''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
    'NPG_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cliente Origem'														, ; //XB_DESCRI
	'Cliente origen'														, ; //XB_DESCSPA
	'Source Custm.'															, ; //XB_DESCENG
    'NPG_NOMORI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cliente Destino'														, ; //XB_DESCRI
	'Cliente destino'														, ; //XB_DESCSPA
	'Target Custm.'															, ; //XB_DESCENG
    'NPG_NOMDES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Data'																	, ; //XB_DESCRI
	'Data'																	, ; //XB_DESCSPA
	'Data'																	, ; //XB_DESCENG
    'NPG_DTAUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Placa'																	, ; //XB_DESCRI
	'Placa'																	, ; //XB_DESCSPA
	'Placa'																	, ; //XB_DESCENG
    'NPG_PLACA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Motorista'																, ; //XB_DESCRI
	'Motorista'																, ; //XB_DESCSPA
	'Motorista'																, ; //XB_DESCENG
    'NPG_NOMMOT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Qntde'																	, ; //XB_DESCRI
	'Qntde'																	, ; //XB_DESCSPA
	'Qntde'																	, ; //XB_DESCENG
    'NPG_QTDTOT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Total'																	, ; //XB_DESCRI
	'Total'																	, ; //XB_DESCSPA
	'Total'																	, ; //XB_DESCENG
    'NPG_VLRTOT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome Cliente'															, ; //XB_DESCRI
	'Nome Cliente'															, ; //XB_DESCSPA
	'Nome Cliente'															, ; //XB_DESCENG
    'NPG_NOMORI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome Cliente'															, ; //XB_DESCRI
	'Nome Cliente'															, ; //XB_DESCSPA
	'Nome Cliente'															, ; //XB_DESCENG
    'NPG_NOMDES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'04'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Placa'																	, ; //XB_DESCRI
	'Placa'																	, ; //XB_DESCSPA
	'Placa'																	, ; //XB_DESCENG
    'NPG_PLACA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'05'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'C. Pagamento'															, ; //XB_DESCRI
	'C. Pagamento'															, ; //XB_DESCSPA
	'C. Pagamento'															, ; //XB_DESCENG
    'NPG_DESCPG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'06'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome Motoris'															, ; //XB_DESCRI
	'Nome Motoris'															, ; //XB_DESCSPA
	'Nome Motoris'															, ; //XB_DESCENG
    'NPG_NOMMOT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'07'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Data'																	, ; //XB_DESCRI
	'Data'																	, ; //XB_DESCSPA
	'Data'																	, ; //XB_DESCENG
    'NPG_DTAUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
    'NPG_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPGORD'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
    "NPG->NPG_STATUS='1'"													} ) //XB_CONTEM
//
// Consulta NPT
//
aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipo de Analise'														, ; //XB_DESCRI
	'Tipo de Analise'														, ; //XB_DESCSPA
	'Tipo de Analise'														, ; //XB_DESCENG
	'NPT'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código de Análise'														, ; //XB_DESCRI
	'Código de Análise'														, ; //XB_DESCSPA
	'Código de Análise'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Código'																, ; //XB_DESCSPA
	'Código'																, ; //XB_DESCENG
	'NPT_CODTA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descrição'																, ; //XB_DESCSPA
	'Descrição'																, ; //XB_DESCENG
	'NPT_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NPT->NPT_CODTA'														} ) //XB_CONTEM


//
// Consulta NPV
//
aAdd( aSXB, { ;
	'NPV'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Layout'														, ; //XB_DESCRI
	'Cadastro de Layout'														, ; //XB_DESCSPA
	'Cadastro de Layout'														, ; //XB_DESCENG
	'NPV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPV'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código de Layout'														, ; //XB_DESCRI
	'Código de Layout'														, ; //XB_DESCSPA
	'Código de Layout'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPV'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPV'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Código'																, ; //XB_DESCSPA
	'Código'																, ; //XB_DESCENG
	'NPV_CODIGO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPV'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descrição'																, ; //XB_DESCSPA
	'Descrição'																, ; //XB_DESCENG
	'NPV_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPV'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NPV->NPV_CODIGO'														} ) //XB_CONTEM


//
// Consulta NPTC
//
// Função para substituir o gatilho NPTC - Alexandre José Cuchi
FindNPTC()
aAdd( aSXB, { ;
	'NPTC'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos'																, ; //XB_DESCRI
	'Campos'																, ; //XB_DESCSPA
	'Campos'																, ; //XB_DESCENG
	'NPW'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPTC'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'teste'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AGRA920F3()'															} ) //XB_CONTEM
aAdd( aSXB, { ;
	'NPTC'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'__CAMPOT2'																} ) //XB_CONTEM

//
// Consulta CAMTAB
//
aAdd( aSXB, { ;
	'CAMTAB'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos da tabela'														, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SX5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAMTAB'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AGRCONTAB()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAMTAB'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'M->NKY_CAMPO'															} ) //XB_CONTEM

//
// Consulta DOCCON
//
aAdd( aSXB, { ;
	'DOCCON'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Consulta documento'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SX5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DOCCON'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AGRCF3DOC()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DOCCON'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'M->NKX_DOCUME'															} ) //XB_CONTEM

//
// Consulta NKX
//
aAdd( aSXB, { ;
	'NKX'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Documentos'															, ; //XB_DESCRI
	'Documentos'															, ; //XB_DESCSPA
	"Document's"															, ; //XB_DESCENG
	'NKX'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NKX'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NKX'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Cadastra Novo'															, ; //XB_DESCSPA
	'Cadastra Novo'															, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NKX'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Documento'																, ; //XB_DESCRI
	'Documento'																, ; //XB_DESCSPA
	'Document'																, ; //XB_DESCENG
	'NKX_DOCUME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NKX'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Nome'																	, ; //XB_DESCSPA
	'Nome'																	, ; //XB_DESCENG
	'NKX_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NKX'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NKX->NKX_DOCUME'														} ) //XB_CONTEM

//
// Consulta NPT
//
aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipo de Analise'														, ; //XB_DESCRI
	'Tipo de Analise'														, ; //XB_DESCSPA
	'Tipo de Analise'														, ; //XB_DESCENG
	'NPT'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código de Análise'														, ; //XB_DESCRI
	'Código de Análise'														, ; //XB_DESCSPA
	'Código de Análise'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Código'																, ; //XB_DESCSPA
	'Código'																, ; //XB_DESCENG
	'NPT_CODTA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descrição'																, ; //XB_DESCSPA
	'Descrição'																, ; //XB_DESCENG
	'NPT_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NPT'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'NPT->NPT_CODTA'														} ) //XB_CONTEM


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
				cTexto += "Foi incluída a consulta padrão " + aSXB[nI][1] + CRLF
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

				RecLock( "SXB", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				dbCommit()
				MsUnLock()

				If !( aSXB[nI][1] $ cAlias )
					cAlias += aSXB[nI][1] + "/"
					cTexto += "Foi alterada a consulta padrão " + aSXB[nI][1] + CRLF
				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Pastas

@author TOTVS Protheus
@since  16/06/14
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SXA" + CRLF + CRLF

aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", ;
             "XA_DESCENG", "XA_PROPRI" }
//
// Tabela DX5
//
aAdd( aSXA, { ;
	'DX5'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Principl'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	''																		} ) //XA_PROPRI
		
aAdd( aSXA, { ;
	'DX5'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Conexão'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	''																		} ) //XA_PROPRI

//
// Tabela DX6
//
aAdd( aSXA, { ;
	'DX6'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Principal'															, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	''																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'DX6'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Conexão'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	''																		} ) //XA_PROPRI
//
// Tabela NPF
//
aAdd( aSXA, { ;
	'NPF'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Dados do Lote'															, ; //XA_DESCRIC
	'Datos del lote'														, ; //XA_DESCSPA
	'Batch Data'															, ; //XA_DESCENG
	''																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'NPF'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Analise Interna'														, ; //XA_DESCRIC
	'Analisis interno'														, ; //XA_DESCSPA
	'Internal Analysis'														, ; //XA_DESCENG
	''																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'NPF'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'Analise Externa'														, ; //XA_DESCRIC
	'Analisis externo'														, ; //XA_DESCSPA
	'External Analysis'														, ; //XA_DESCENG
	''																		} ) //XA_PROPRI
	
//
// Tabela NPT
//
aAdd( aSXA, { ;
	'NPT'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Principal'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

//
// Tabela NPU
//
aAdd( aSXA, { ;
	'NPU'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Principal'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

//
// Tabela NPV
//
aAdd( aSXA, { ;
	'NPV'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Principal'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

//
// Tabela NPW
//
aAdd( aSXA, { ;
	'NPW'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Principal'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

//
// Tabela NPX
//
aAdd( aSXA, { ;
	'NPX'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Principal'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( "SXA" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If !SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )

		If !( aSXA[nI][1] $ cAlias )
			cAlias += aSXA[nI][1] + "/"
		EndIf

		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		cTexto += "Foi incluída a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SXA)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  16/06/14
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9( cTexto )
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

cTexto  += "Ínicio da Atualização" + " SX9" + CRLF + CRLF

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }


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

		cTexto += "Foi incluído o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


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

oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos"   Message  Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando máscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando máscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Seleção"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Seleção" Enable Of oDlg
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
@since  16/06/14
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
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
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen
/*/{Protheus.doc}FindNPTC
Função para apagar, caso exista, a consulta padrão NPTC
@Author Alexandre Cuchi
@Since 20/08/2014
@Version 1.0
/*/
Static Function FindNPTC()
	Local AreaSXB := GetArea("SXB")
	dbSelectArea("SXB")
	SXB->( dbSetOrder(1) )
	If SXB->( dbSeek("NPTC") )
		While !SXB->( Eof() ) .And. AllTrim(SXB->XB_ALIAS) == "NPTC"
			RecLock("SXB")
				dbDelete()
			SXB->( MsUnlock() )
			SXB->( dbSkip() )
		EndDo  
	EndIf
	RestArea(AreaSXB)
Return
/////////////////////////////////////////////////////////////////////////////
