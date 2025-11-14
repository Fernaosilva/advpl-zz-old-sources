#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDCTBFOR.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDCTBFOR
Função de update de dicionários para compatibilização
FORMULACION DE ASIENTOS ESTANDAR PROYECTO M_CTR003 Ver 11.8

@author TOTVS Protheus
@since  06/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//------------------------------------------------------------------------
//Programador	| fecha	| llamado	| Obs.
//------------------------------------------------------------------------
// m.camargo	| 29/04/15	| TSFZM8	|Se modifica consulta CWJ001			|
//				|			|			|se modifican validaciones de usuario	|
//				|			|			|a validaciones de sistema tabla CWN	|
// Alf.Medrano| 01/07/15	| TSTUVF	|El campo CWK_CONASI se cambia a C=120	|
//				|			|			|y pict= @S60 el campo  CWK_DESC C=60	|
// M. Camargo   |21/10/2015	| TTQYRH	|Validacion y consuta std de campo  	|
//				|			|			|CWK_VALOR y actualice aun si existe   	|
//				|			|			|el campo en la SX3					  	|
//------------------------------------------------------------------------
main Function UPDCTBFOR ( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001  //"ACTUALIZACION DE DICCIONARIO Y TABLAS"
Local   cDesc1    := STR0002  //"Esta rutina tiene como función hacer  la actualización  del dicionário del Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003  //"Este proceso debe ser ejecutado en modo EXCLUSIVO."
Local   cDesc3    := STR0004  //"Es EXTREMADAMENTE recomendable  que  se  haga un"
Local   cDesc4    := STR0005  //"BACKUP  del DICCIONARIO  y de la  BASE DE DATOS antes de esta actualización,  en caso "
Local   cDesc5    := STR0006  //" que ocurra eventuales fallas, ese backup pueda  ser restaurado."
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.
Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

Private oMainWnd  := NIL
Private oProcess  := NIL
Private nTodoCT51:=0
Private nTodoCT52:=0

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
		If lAuto .OR. MsgNoYes( STR0007 , cTitulo ) //"Confirma la actualización del dicionario ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008 ,STR0009  , .F. ) // "Actualizando" "Aguarde, Actualizando ..."
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( STR0010  , "UPDCTBFOR" ) //"Actualización Realizada."
				Else
					MsgStop( STR0011  , "UPDCTBFOR" ) //"Actualización no Realizada."
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( STR0012  )//"Actualización Concluída."
				Else
					Final( STR0013 ) //"Actualización no Realizada."
				EndIf
			EndIf

		Else
			MsgStop(STR0011, "UPDCTBFOR" )

		EndIf

	Else
		MsgStop(STR0011, "UPDCTBFOR" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  06/05/2014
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
Local   cMask     := STR0014  // "Archivo Texto" + "(*.TXT)|*.txt|" //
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
				MsgStop(STR0015 + aRecnoSM0[nI][2] +STR0016  ) // "Actualización de la empresa "  " no efectuada." 
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0085  + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1(STR0017   + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Diccionario de archivos"
			FSAtuSX2( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1(STR0018   + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) // "Diccionario de índices"
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( STR0019  + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Diccionario de datos"
			oProcess:IncRegua2(STR0020  )//"Actualizando campos/índices"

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
					MsgStop( STR0021  , STR0022  ) //"Ocurrio un error desconocido durante la actualización de la tabla : " + aArqUpd[nX] + ". Verifique la integridad del dicionario y de la tabla." "ATENCION"
					cTexto += STR0023  + aArqUpd[nX] + CRLF //"Ocurrio un error desconocido durante la actualización de la estructura de la tabla : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( STR0024  + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Diccionario de parámetros"
			FSAtuSX6( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SX7
			//------------------------------------
			oProcess:IncRegua1(STR0025    + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )//"Diccionario de gatillos"
			FSAtuSX7( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1(STR0026  + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Diccionario de consultas estandar"
			FSAtuSXB( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SX5
			//------------------------------------
			oProcess:IncRegua1( STR0027  + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )//"Diccionario de tablas sistema"
			FSAtuSX5( @cTexto )
			
		
			//------------------------------------
			// Agrega la informacion de la empresa
			//------------------------------------		
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0028  + CRLF //"LOG DE LA ACTUALIZACION DE LOS DICCIONARIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0029  + CRLF  //" Datos Ambiente" 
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
			

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)
	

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
			cTexto += STR0030  + DtoC( Date() ) + " / " + Time()  + CRLF //" Fecha / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0012 From 3, 0 to 340, 417 Pixel // "Actualización concluida."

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
@since  06/05/2014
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

cTexto  += STR0031  + " SX2" + CRLF + CRLF //"Inicio de la Actualización"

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
// Tabela CWH
//
aAdd( aSX2, { ;
	'CWH'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWH'+cEmpr															, ; //X2_ARQUIVO
	'TABELAS PARA MNEMÔNICOS'											, ; //X2_NOME
	'TABLAS PARA MNEMONICOS'												, ; //X2_NOMESPA
	'MNEMONIC TABLES'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWH_FILIAL+CWH_TABLA'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CWI
//
aAdd( aSX2, { ;
	'CWI'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWI'+cEmpr															, ; //X2_ARQUIVO
	'CAMPOS PARA UTILIZAR MNÊMONICO'									, ; //X2_NOME
	'CAMPOS PARA UTILIZAR MNEMONICO'									, ; //X2_NOMESPA
	'FIELDS TO USE MNEMONIC'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWI_FILIAL+CWI_TABLA+CWI_CAMPO'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CWJ
//
aAdd( aSX2, { ;
	'CWJ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWJ'+cEmpr															, ; //X2_ARQUIVO
	'MNEMÔNICOS'															, ; //X2_NOME
	'MNEMONICOS'															, ; //X2_NOMESPA
	'MNEMONIC'																, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWJ_FILIAL+CWJ_CODMNE'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CWK
//
aAdd( aSX2, { ;
	'CWK'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWK'+cEmpr															, ; //X2_ARQUIVO
	'FÓRMULAS'																, ; //X2_NOME
	'FORMULAS'																, ; //X2_NOMESPA
	'FORMULAS'																, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWK_FILIAL+CWK_CODFOR'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CWL
//
aAdd( aSX2, { ;
	'CWL'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWL'+cEmpr															, ; //X2_ARQUIVO
	'ITENS DA FORMULAÇÃO'												, ; //X2_NOME
	'ITEMS DE LA FORMULACIÒN'											, ; //X2_NOMESPA
	'FORMULATION ITEMS'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWL_FILIAL+CWL_CODFOR+CWL_SEC'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CWM
//
aAdd( aSX2, { ;
	'CWM'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWM'+cEmpr															, ; //X2_ARQUIVO
	'FÓRMULAS USADAS POR LANÇAMENTO'									, ; //X2_NOME
	'FOMULAS UTILIZADAS POR ASIENTO'									, ; //X2_NOMESPA
	'FORMULAS USED BY TRANSACTION'										, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWM_FILIAL+CWM_CODFOR+CWM_LANPAD+CWM_SEQUEN'						, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CWN
//
aAdd( aSX2, { ;
	'CWN'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWN'+cEmpr															, ; //X2_ARQUIVO
	'Funções'																, ; //X2_NOME
	'Funciones'															, ; //X2_NOMESPA
	'Função'																, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWN_FILIAL+CWN_CODFUN'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CWO
//
aAdd( aSX2, { ;
	'CWO'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWO'+cEmpr															, ; //X2_ARQUIVO
	'Tabela de Pontos Lançamentos'										, ; //X2_NOME
	'Tabla de Puntos Asientos'											, ; //X2_NOMESPA
	'Entry Points Table'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWO_FILIAL+CWO_CODPTO+CWO_TABLA'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CWQ
//
aAdd( aSX2, { ;
	'CWQ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CWQ'+cEmpr															, ; //X2_ARQUIVO
	'TABELAS VS FÓRMULAS'												, ; //X2_NOME
	'TABLAS VS FORMULAS'													, ; //X2_NOMESPA
	'TABLES x FORMULAS'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CWQ_FILIAL+CWQ_CODFOR+CWQ_TABLA'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO


//
// Actualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2(STR0096  ) // "Actualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0095 + aSX2[nI][1] + CRLF //"Foi incluída a tabela " 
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

			cTexto += STR0086  + aSX2[nI][1] + CRLF //"Fue modificada la llave única de la tabla "
		EndIf

	EndIf

Next nI

cTexto += CRLF +STR0056  + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final de la actualización "

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  06/05/2014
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
Local lTodosNao := .F.
Local lTodosSim := .F.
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
Local nHace:=0

cTexto  += STR0057  + " SX3" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'CT5_DEBITO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cta Debito'															, ; //X3_TITULO
	'Cta. Cargo'															, ; //X3_TITSPA
	'Debit Acct.'															, ; //X3_TITENG
	'Conta Debito'														, ; //X3_DESCRIC
	'Cuenta Cargo'														, ; //X3_DESCSPA
	'Debit Account'														, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKESP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'CT5_CREDIT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cta Credito'															, ; //X3_TITULO
	'Cta Abono'															, ; //X3_TITSPA
	'Credit Acct.'														, ; //X3_TITENG
	'Conta Credito'														, ; //X3_DESCRIC
	'Cuenta Abono'														, ; //X3_DESCSPA
	'Credit Account'														, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKESP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'CT5_VLR01'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vlr Moeda 1'															, ; //X3_TITULO
	'Vlr Moneda 1'														, ; //X3_TITSPA
	'Vl.Curr. 1'															, ; //X3_TITENG
	'Valor na Moeda 1'													, ; //X3_DESCRIC
	'Valor en la Moneda 1'												, ; //X3_DESCSPA
	'Currency 1 Value'													, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTB931'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'CT5_VLR02'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vlr Moeda 2'															, ; //X3_TITULO
	'Vlr Moneda 2'														, ; //X3_TITSPA
	'Curr. 2 Val.'														, ; //X3_TITENG
	'Valor na Moeda 2'													, ; //X3_DESCRIC
	'Valor en la Moneda 2'												, ; //X3_DESCSPA
	'Currency 2 Value'													, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTB931'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'CT5_VLR03'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vlr Moeda 3'															, ; //X3_TITULO
	'Vlr Moneda 3'														, ; //X3_TITSPA
	'Curr. 3 Val.'														, ; //X3_TITENG
	'Valor na Moeda 3'													, ; //X3_DESCRIC
	'Valor en la Moneda 3'												, ; //X3_DESCSPA
	'Currency 3 Value'													, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTB931'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'CT5_VLR04'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vlr Moeda 4'															, ; //X3_TITULO
	'Vlr Moneda 4'														, ; //X3_TITSPA
	'Curr. 4 Val.'														, ; //X3_TITENG
	'Valor na Moeda 4'													, ; //X3_DESCRIC
	'Valor en la Moneda 4'												, ; //X3_DESCSPA
	'Currency 4 Value'													, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTB931'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'CT5_VLR05'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vlr Moeda 5'															, ; //X3_TITULO
	'Vlr Moneda 5'														, ; //X3_TITSPA
	'Curr. 5 Val.'														, ; //X3_TITENG
	'Valor na Moeda 5'													, ; //X3_DESCRIC
	'Valor en la Moneda 5'												, ; //X3_DESCSPA
	'Currency 5 Value'													, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTB931'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'3'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'CT5_CCD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C Custo Deb'															, ; //X3_TITULO
	'C.Costo Crg'															, ; //X3_TITSPA
	'Deb Cost Cen'														, ; //X3_TITENG
	'Centro de Custo Debito'												, ; //X3_DESCRIC
	'Centro de Costo Cargo'												, ; //X3_DESCSPA
	'Debit Cost Center'													, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. (Ctb080Form() .And. Ctb080CC()) .And. CTB93VCA()', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKESP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'CT5_CCC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C Custo Crd'															, ; //X3_TITULO
	'C.Costo Abn'															, ; //X3_TITSPA
	'Crd Cost Cen'														, ; //X3_TITENG
	'Centro de Custo Credito'											, ; //X3_DESCRIC
	'Centro Costo Abono'													, ; //X3_DESCSPA
	'Credit Cost Center'													, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. (Ctb080Form() .And. Ctb080CC()) .And. CTB93VCA()', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKESP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'CT5_ITEMD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Debito'															, ; //X3_TITULO
	'Item Cargo'															, ; //X3_TITSPA
	'Debit Item'															, ; //X3_TITENG
	'Item Debito'															, ; //X3_DESCRIC
	'Item Cargo'															, ; //X3_DESCSPA
	'Debit Item'															, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKESP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'CT5_ITEMC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Credito'														, ; //X3_TITULO
	'Item Abono'															, ; //X3_TITSPA
	'Credit Item'															, ; //X3_TITENG
	'Item Credito'														, ; //X3_DESCRIC
	'Item Abono'															, ; //X3_DESCSPA
	'Credit Item'															, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKESP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'CT5_CLVLDB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cl Vlr Deb'															, ; //X3_TITULO
	'Cl.Vlr.Crg'															, ; //X3_TITSPA
	'Deb Vl Categ'														, ; //X3_TITENG
	'Classe Valor Debito'												, ; //X3_DESCRIC
	'Clase Valor Cargo'													, ; //X3_DESCSPA
	'Debit Value Category'												, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKESP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CT5'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'CT5_CLVLCR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cl Vlr Crd'															, ; //X3_TITULO
	'Cl Vlr Abn'															, ; //X3_TITSPA
	'Crd Vl Categ'														, ; //X3_TITENG
	'Classe Valor Credito'												, ; //X3_DESCRIC
	'Clase Valor Abono'													, ; //X3_DESCSPA
	'Credit Value Category'												, ; //X3_DESCENG
	'@S40'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb080Form() .And. CTB93VCA()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKESP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela CWH
//
aAdd( aSX3, { ;
	'CWH'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CWH_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal del Sistema'												, ; //X3_DESCSPA
	'System Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWH'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CWH_TABLA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tabela'																, ; //X3_TITULO
	'Tabla'																, ; //X3_TITSPA
	'Table'																, ; //X3_TITENG
	'Tabelas para formulação'											, ; //X3_DESCRIC
	'Tablas para formulacion'											, ; //X3_DESCSPA
	'Formulation Tables'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWH'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CWH_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'															, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição'															, ; //X3_DESCRIC
	'Descripcion'															, ; //X3_DESCSPA
	'Description'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWH'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CWH_GRUPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo'																, ; //X3_TITULO
	'Grupo'																, ; //X3_TITSPA
	'Group'																, ; //X3_TITENG
	'Grupo ou módulo'														, ; //X3_DESCRIC
	'Grupo o modulo'														, ; //X3_DESCSPA
	'Group or module'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela CWI
//
aAdd( aSX3, { ;
	'CWI'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CWI_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal del Sistema'												, ; //X3_DESCSPA
	'Branch System'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWI'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CWI_TABLA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tabela'																, ; //X3_TITULO
	'Tabla'																, ; //X3_TITSPA
	'Table'																, ; //X3_TITENG
	'Tabelas para formulação'											, ; //X3_DESCRIC
	'Tablas para formulacion'											, ; //X3_DESCSPA
	'Formulation tables'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWI'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CWI_CAMPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Campo'																, ; //X3_TITULO
	'Campo'																, ; //X3_TITSPA
	'Field'																, ; //X3_TITENG
	'Campo'																, ; //X3_DESCRIC
	'Campo'																, ; //X3_DESCSPA
	'Field'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWI'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CWI_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	25																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'															, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição'															, ; //X3_DESCRIC
	'Descripcion'															, ; //X3_DESCSPA
	'Description'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela CWJ
//
aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CWJ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal de Sistema'												, ; //X3_DESCSPA
	'System Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CWJ_CODMNE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Mnemôn'															, ; //X3_TITULO
	'Cod. Mnemon'															, ; //X3_TITSPA
	'Mnemon Code'															, ; //X3_TITENG
	'Codigo do Mnemônico'												, ; //X3_DESCRIC
	'Codigo de Mnemonico'												, ; //X3_DESCSPA
	'Mnemonic Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("CWJ")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	'CwjMnemoPVar()'														, ; //X3_PICTVAR
	'iif(!INCLUI,.F.,.T.)'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CWJ_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Cadas.'															, ; //X3_TITULO
	'Tipo Archivo'														, ; //X3_TITSPA
	'Regist Type'															, ; //X3_TITENG
	'Tipo de Cadastro'													, ; //X3_DESCRIC
	'Tipo de Archivo'														, ; //X3_DESCSPA
	'Register Type'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'"U"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CTBA091AB()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CWJ_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'															, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição Mnemônico'												, ; //X3_DESCRIC
	'Descripcion Mnemonico'												, ; //X3_DESCSPA
	'Mnemonic Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'CWJ_GRUPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo'																, ; //X3_TITULO
	'Grupo'																, ; //X3_TITSPA
	'Group'																, ; //X3_TITENG
	'Grupo ou módulo'														, ; //X3_DESCRIC
	'Grupo o modulo'														, ; //X3_DESCSPA
	'Group or module'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'IF(!EMPTY(M->CWJ_GRUPO),ExistCpo("SX5","CZ"+M->CWJ_GRUPO), .T.)'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CZ'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CTBA091GPO()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'CWJ_TIPDAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																	, ; //X3_TITULO
	'Tipo'																	, ; //X3_TITSPA
	'Type'																	, ; //X3_TITENG
	'Tipo de Mnemônico'													, ; //X3_DESCRIC
	'Tipo de Mnemonico'													, ; //X3_DESCSPA
	'Mnemonic Type'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("123456")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Campo de BD;2=Tabela;3=Fórmula;4=Função;5=Função de usuário;6=Valor'		, ; //X3_CBOX
	'1=Campo de BD;2=Tabla;3=Fomula;4=Funcion;5=Funcion de usuario;6=Valor'		, ; //X3_CBOXSPA
	'1=BD Field;2=Table;3=Formula;4=Function;5=User Function;6=Value'		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CTBA091AB()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'CWJ_DATVIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dado Relação'														, ; //X3_TITULO
	'Dato Relac.'															, ; //X3_TITSPA
	'Related Data'														, ; //X3_TITENG
	'Dado Relacionado'													, ; //X3_DESCRIC
	'Dato Relacionado'													, ; //X3_DESCSPA
	'Related Data'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'IF (!EMPTY(M->CWJ_DATVIN),CTB91VLDVIN(),.T.)'					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTB911'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->cwj_tipdat $ '3|4'.AND. CTBA091AB()"							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'CWJ_FUNRPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Função RPO'															, ; //X3_TITULO
	'Funcion RPO'															, ; //X3_TITSPA
	'RPO Function'														, ; //X3_TITENG
	'Função RPO'															, ; //X3_DESCRIC
	'Funcion RPO'															, ; //X3_DESCSPA
	'RPO Function'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'FindFunction(M->CWJ_FUNRPO)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->cwj_tipdat=='5' .AND. CTBA091AB()"								, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'CWJ_VALOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Valor Fixo'															, ; //X3_TITULO
	'Valor Fijo'															, ; //X3_TITSPA
	'Fixed Value'															, ; //X3_TITENG
	'Valor Fixo'															, ; //X3_DESCRIC
	'Valor Fijo'															, ; //X3_DESCSPA
	'Fixed Value'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTB911'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->cwj_tipdat=='6' .AND. CTBA091AB()"								, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'CWJ_TODAS1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Todas?'																, ; //X3_TITULO
	'Todas'																, ; //X3_TITSPA
	'All?'																	, ; //X3_TITENG
	'Todas?'																, ; //X3_DESCRIC
	'Todas'																, ; //X3_DESCSPA
	'All?'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'x2CboxMnemo()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Si;2=No'															, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->cwj_tipdat $ '1|2' .AND. CTBA091AB()"							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'CWJ_TABLA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tabela'																, ; //X3_TITULO
	'Tabla'																, ; //X3_TITSPA
	'Table'																, ; //X3_TITENG
	'Alias disponíveis'													, ; //X3_DESCRIC
	'Alias disponibles'													, ; //X3_DESCSPA
	'Available Alias'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'CWJIniBoxF() .And. x3CboxMnemo()'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->cwj_tipdat $ '1|2'"												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'CWJ_TODAS2'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Todas?'																, ; //X3_TITULO
	'Todas'																, ; //X3_TITSPA
	'All?'																	, ; //X3_TITENG
	'Todos?'																, ; //X3_DESCRIC
	'Todos'																, ; //X3_DESCSPA
	'All?'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'x3CboxMnemo()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Si;2=No'															, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->cwj_tipdat == '1' .AND. CTBA091AB()"							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'CWJ_CAMPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Campo'																, ; //X3_TITULO
	'Campo'																, ; //X3_TITSPA
	'Field'																, ; //X3_TITENG
	'Campos disponíveis'													, ; //X3_DESCRIC
	'Campos disponibles'													, ; //X3_DESCSPA
	'Available Fields'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'HelpFieldM()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->cwj_tipdat == '1'"												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWJ'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'CWJ_HELP'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ajuda'																, ; //X3_TITULO
	'Ayuda'																, ; //X3_TITSPA
	'Help'																	, ; //X3_TITENG
	'Ajda de Campo'														, ; //X3_DESCRIC
	'Ayuda de campo'														, ; //X3_DESCSPA
	'Field Help'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela CWK
//
aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CWK_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal del Sistema'												, ; //X3_DESCSPA
	'Branch System'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CWK_CODFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cód. Fórmula'														, ; //X3_TITULO
	'Cod.Formula'															, ; //X3_TITSPA
	'Formula Cd'															, ; //X3_TITENG
	'Código da Fórmula'													, ; //X3_DESCRIC
	'Codigo de Formula'													, ; //X3_DESCSPA
	'Formula Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'EXISTCHAV("CWK")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'iif(!INCLUI,.F.,.T.)'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CWK_DESC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	60																	, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'															, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição'															, ; //X3_DESCRIC
	'Descripcion'															, ; //X3_DESCSPA
	'Description'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CWK_GRUPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo'																, ; //X3_TITULO
	'Grupo'																, ; //X3_TITSPA
	'Group'																, ; //X3_TITENG
	'Grupo ou módulo'														, ; //X3_DESCRIC
	'Grupo o modulo'														, ; //X3_DESCSPA
	'Group or model'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5","CZ"+M->CWK_GRUPO)'								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CZ'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'CWK_DESGPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Grupo'															, ; //X3_TITULO
	'Desc. Grupo'															, ; //X3_TITSPA
	'Group Desc.'															, ; //X3_TITENG
	'Descrição de grupo'													, ; //X3_DESCRIC
	'Descripcion de grupo'												, ; //X3_DESCSPA
	'Group Description'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+ "CZ"+M->CWK_GRUPO,"X5DESCRI()"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'CWK_ADVPL'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Traduç ADVPL'														, ; //X3_TITULO
	'Traduc ADVPL'														, ; //X3_TITSPA
	'ADVPL Trans'															, ; //X3_TITENG
	'Fórmula em ADVPL'													, ; //X3_DESCRIC
	'Formula en ADVPL'													, ; //X3_DESCSPA
	'ADVPL Formula'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'CWK_HELP'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ajuda'																, ; //X3_TITULO
	'Ayuda'																, ; //X3_TITSPA
	'Help'																	, ; //X3_TITENG
	'Ajuda'																, ; //X3_DESCRIC
	'Ayuda'																, ; //X3_DESCSPA
	'Help'																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'CWK_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																	, ; //X3_TITULO
	'Tipo'																	, ; //X3_TITSPA
	'Type'																	, ; //X3_TITENG
	'Tipo de fórmula'														, ; //X3_DESCRIC
	'Tipo de formula'														, ; //X3_DESCSPA
	'Formula Type'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Conta;2=Centro de Custo;3=Ítem contável;4=Cl. Valor;5=Valor Fixo'	, ; //X3_CBOX
	'1=Cuenta;2=Centro de Costo;3=Item contable;4=Cl. Valor;5=Valor Fijo;6=Formula', ; //X3_CBOXSPA
	'1=Account;2=Cost Center;3=Accounting Item;4=Cl. Value;5=Fixed Value'		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'CWK_TIPDAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo de dado'														, ; //X3_TITULO
	'Tipo de dato'														, ; //X3_TITSPA
	'Type Data'															, ; //X3_TITENG
	'Tipo de dado do resultado'											, ; //X3_DESCRIC
	'Tipo de dato de resultado'											, ; //X3_DESCSPA
	'Result type data'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Numérico;2=Caracter;3=Data'										, ; //X3_CBOX
	'1=Numerico;2=Caracter;3=Fecha'										, ; //X3_CBOXSPA
	'1=Numeric;2=Character;3=Date'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'CWK_VALOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Valor'																, ; //X3_TITULO
	'Valor'																, ; //X3_TITSPA
	'Value'																, ; //X3_TITENG
	'Valor a ser aplicado'												, ; //X3_DESCRIC
	'Valor a aplicar'														, ; //X3_DESCSPA
	'Value to be applied'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"iif(M->CWK_TIPO=='5', !Empty(M->CWK_VALOR),.T.)  .AND. CTB93FORM(,,.F.)"	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWJFOR'																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->CWK_TIPO=='5'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'CWK_CONASI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	120																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cond. Lançam'														, ; //X3_TITULO
	'Cond. regis'															, ; //X3_TITSPA
	'Cond. Launch'														, ; //X3_TITENG
	'Condição para o lançament'											, ; //X3_DESCRIC
	'Condic. para el registro'											, ; //X3_DESCSPA
	'Condition for Launch'												, ; //X3_DESCENG
	'@S60'																	, ; //X3_PICTURE
	"iif(M->CWK_TIPO=='5', !Empty(M->CWK_VALOR),.T.)  .AND. CTB93FORM(,,.T.)"	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->CWK_TIPO=='5'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'CWK_CUENTA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conta cont.'															, ; //X3_TITULO
	'Cta. Contab.'														, ; //X3_TITSPA
	'Ledg Act'																, ; //X3_TITENG
	'Conta contábil'														, ; //X3_DESCRIC
	'Cuenta contable'														, ; //X3_DESCSPA
	'Legder Account'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"iif(M->CWK_TIPO=='1', !Empty(M->CWK_CUENTA) .and. CTB93VALID(M->CWK_CUENTA,1),.T.)", ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKTIP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->CWK_TIPO=='1'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'CWK_CC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C. de custo'															, ; //X3_TITULO
	'C. de costo'															, ; //X3_TITSPA
	'Cost C.'																, ; //X3_TITENG
	'Centro  custo'														, ; //X3_DESCRIC
	'Centro  costo'														, ; //X3_DESCSPA
	'Cost Center'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"iif(M->CWK_TIPO=='2', !Empty(M->CWK_CC) .and. CTB93VALID(M->CWK_CC,2),.T.)", ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKTIP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->CWK_TIPO=='2'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'004'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'CWK_ITECTB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Contab.'														, ; //X3_TITULO
	'Item Contab.'														, ; //X3_TITSPA
	'Acct Item'															, ; //X3_TITENG
	'Item contábil'														, ; //X3_DESCRIC
	'Item contable'														, ; //X3_DESCSPA
	'Accounting Item'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"iif(M->CWK_TIPO=='3', !Empty(M->CWK_ITECTB) .and. CTB93VALID(M->CWK_ITECTB,3),.T.)", ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKTIP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->CWK_TIPO=='3'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'005'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'CWK_CLVALO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cl. Valor'															, ; //X3_TITULO
	'Cl. Valor'															, ; //X3_TITSPA
	'Value Cl.'															, ; //X3_TITENG
	'Classe valor'														, ; //X3_DESCRIC
	'Clase valor'															, ; //X3_DESCSPA
	'Value Class'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"iif(M->CWK_TIPO=='4', !Empty(M->CWK_CLVALO) .and. CTB93VALID(M->CWK_CLVALO,4),.T.)", ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWKTIP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->CWK_TIPO=='4'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'006'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWK'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'CWK_FOREJE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Executável'															, ; //X3_TITULO
	'Ejecutable'															, ; //X3_TITSPA
	'Executable'															, ; //X3_TITENG
	'Fórmula executável'													, ; //X3_DESCRIC
	'Formula ejecutable'													, ; //X3_DESCSPA
	'Execut Formula'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela CWL
//
aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CWL_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal del sistema'												, ; //X3_DESCSPA
	'System Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CWL_CODFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Código'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Código da Fórmula'													, ; //X3_DESCRIC
	'Codigo de la formula'												, ; //X3_DESCSPA
	'Formula Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'IIF(!INCLUI,CWK->CWK_CODFOR,"0")'									, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CWL_SEC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq.'																	, ; //X3_TITULO
	'Sec.'																	, ; //X3_TITSPA
	'Seq'																	, ; //X3_TITENG
	'Número da Sequência'												, ; //X3_DESCRIC
	'Numero de la secuencia'												, ; //X3_DESCSPA
	'Sequence Number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CWL_OPER'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Operador'																, ; //X3_TITULO
	'Operador'																, ; //X3_TITSPA
	'Operator'																, ; //X3_TITENG
	'Operador'																, ; //X3_DESCRIC
	'Operador'																, ; //X3_DESCSPA
	'Operator'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'#CTB93LBOX()'														, ; //X3_CBOX
	'#CTB93LBOX()'														, ; //X3_CBOXSPA
	'#CTB93LBOX()'														, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'CWL_OPER1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	37																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Operador 1'															, ; //X3_TITULO
	'Operador 1'															, ; //X3_TITSPA
	'Operator 1'															, ; //X3_TITENG
	'Operador 1'															, ; //X3_DESCRIC
	'Operador 1'															, ; //X3_DESCSPA
	'Operator 1'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'CTB93VOP()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWJFOR'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CTB93CWLEX()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'CWL_OPER2'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	37																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Operador 2'															, ; //X3_TITULO
	'Operador 2'															, ; //X3_TITSPA
	'Operator 2'															, ; //X3_TITENG
	'Operador 2'															, ; //X3_DESCRIC
	'Operador 2'															, ; //X3_DESCSPA
	'Operator 2'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'CTB93VOP()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CWJFOR'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CTB93CWLEX()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'CWL_CONJUN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conjunção'															, ; //X3_TITULO
	'Conjuncion'															, ; //X3_TITSPA
	'Conjunction'															, ; //X3_TITENG
	'Conjunção'															, ; //X3_DESCRIC
	'Conjuncion'															, ; //X3_DESCSPA
	'Conjunction'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Y;2=O'																, ; //X3_CBOX
	'1=Y;2=O'																, ; //X3_CBOXSPA
	'1=Y;2=O'																, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CTB93CWLEX()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'CWL_SELSEC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Quebra Seq.'															, ; //X3_TITULO
	'Salta Sec.'															, ; //X3_TITSPA
	'Seq Break'															, ; //X3_TITENG
	'Quebra a Sequência'													, ; //X3_DESCRIC
	'Salta la secuencia'													, ; //X3_DESCSPA
	'Sequence Break'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CTB93CWLEX()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWL'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'CWL_EXPRES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Expr. ADVPL'															, ; //X3_TITULO
	'Expr. ADVPL'															, ; //X3_TITSPA
	'ADVPL Expr'															, ; //X3_TITENG
	'Expressão ADVPL'														, ; //X3_DESCRIC
	'Expresion ADVPL'														, ; //X3_DESCSPA
	'ADVPL Expression'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'CTB93FORM()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTB932'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CTB93CWLEX()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela CWM
//
aAdd( aSX3, { ;
	'CWM'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CWM_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal del sistema'												, ; //X3_DESCSPA
	'Sistem Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWM'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CWM_LANPAD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lançamento p'														, ; //X3_TITULO
	'Asiento est'															, ; //X3_TITSPA
	'St Trans'																, ; //X3_TITENG
	'Código do lançamento padr'											, ; //X3_DESCRIC
	'Codigo del asiento est'												, ; //X3_DESCSPA
	'Standard transaction code'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWM'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CWM_SEQUEN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sequência'															, ; //X3_TITULO
	'Secuencia'															, ; //X3_TITSPA
	'Sequence'																, ; //X3_TITENG
	'Sequência do lançamento p'											, ; //X3_DESCRIC
	'Secuencia del asiento est'											, ; //X3_DESCSPA
	'Transaction Sequence'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWM'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CWM_CODFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cód. fórmula'														, ; //X3_TITULO
	'Cod. formula'														, ; //X3_TITSPA
	'Formula Code'														, ; //X3_TITENG
	'Código de fórmula'													, ; //X3_DESCRIC
	'Codigo de formula'													, ; //X3_DESCSPA
	'Formula Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela CWN
//

aAdd( aSX3, { ;
	'CWN'																	, ; //X3_ARQUIVO
	'01'																	  , ; //X3_ORDEM
	'CWN_FILIAL'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	10																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Filial'																  , ; //X3_TITULO
	'Sucursal'															  , ; //X3_TITSPA
	'Branch'																  , ; //X3_TITENG
	'Filial do Sistema'													  , ; //X3_DESCRIC
	'Sucursal'															  , ; //X3_DESCSPA
	'Branch of the System'												  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	 ''																	  , ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	''																	  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	 ''																	  , ; //X3_CHECK
	 ''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'N'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	''																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	''																	,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	'033'																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'02'																	  , ; //X3_ORDEM
	'CWN_CODFUN'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	15																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Codigo'																  , ; //X3_TITULO
	'Codigo'																  , ; //X3_TITSPA
	'Codigo'																  , ; //X3_TITENG
	'Codigo'																  , ; //X3_DESCRIC
	'Codigo'																  , ; //X3_DESCSPA
	'Codigo'																  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	'ExistChav("CWN")'													  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	''																	  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	'iif(!INCLUI,.F.,.T.)'												,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'03'																	  , ; //X3_ORDEM
	'CWN_DESCRI'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	40																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Descripcao'															  , ; //X3_TITULO
	'Descripcion'															  , ; //X3_TITSPA
	'Decription'															  , ; //X3_TITENG
	'Descripcion'															  , ; //X3_DESCRIC
	'Descripcion'															  , ; //X3_DESCSPA
	'Descripcion'															  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	''																	  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	''																	  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	''																	,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'04'																	  , ; //X3_ORDEM
	'CWN_HELP'															  , ; //X3_CAMPO
	'M'																	  , ; //X3_TIPO
	10																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Ayuda'																  , ; //X3_TITULO
	'Ayuda'																  , ; //X3_TITSPA
	'Help'																  , ; //X3_TITENG
	'Ayuda'																  , ; //X3_DESCRIC
	'Ayuda'																  , ; //X3_DESCSPA
	'Help'																  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	''																	  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	''																	  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'N'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	''																	,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  }) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'05'																	  , ; //X3_ORDEM
	'CWN_TIPO'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	1																		  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Tipo'																  , ; //X3_TITULO
	'Tipo'																  , ; //X3_TITSPA
	'Tipo'																  , ; //X3_TITENG
	'Tipo de funcion'														  , ; //X3_DESCRIC
	'Tipo de funcion'														  , ; //X3_DESCSPA
	'Tipo de funcion'														  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	'Pertence("12") .AND. CBT92CL()'										  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	"'1'"																	  , ; //X3_RELACAO
	''																	  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	'#CTB92LBOX()'														  , ; //X3_CBOX
	'CTB92LBOX()'														  , ; //X3_CBOXSPA
	'#CTB92LBOX()'														  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	'iif(!INCLUI,.F.,.T.)'												,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'06'																	  , ; //X3_ORDEM
	'CWN_TIPDAT'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	1																		  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Tp Resultado'														  , ; //X3_TITULO
	'Tp Resultado'														  , ; //X3_TITSPA
	'Tp Resultado'														  , ; //X3_TITENG
	'Tipo Datos del Resultado'											  , ; //X3_DESCRIC
	'Tipo Datos del Resultado'											  , ; //X3_DESCSPA
	'Tipo Datos del Resultado'											  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	"Pertence('123')"														  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	"'1'"																	  , ; //X3_RELACAO
	''																	  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	'1=Numerico;2=Caracter;3=Fecha'										  , ; //X3_CBOX
	'1=Numerico;2=Caracter;3=Fecha'										  , ; //X3_CBOXSPA
	'1=Numerico;2=Caracter;3=Fecha'										  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	'CTB92TIPDAT()'														,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'07'																	  , ; //X3_ORDEM
	'CWN_PAR1'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	30																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Parametro 1'															  , ; //X3_TITULO
	'Parametro 1'															  , ; //X3_TITSPA
	'Parametro 1'															  , ; //X3_TITENG
	'Parametro 1'															  , ; //X3_DESCRIC
	'Parametro 1'															  , ; //X3_DESCSPA
	'Parametro 1'															  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	'IIF(M->CWN_TIPO=="1",CTB92T1T(),CTB92T21())'							  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	'CTB921'																  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	'CTB92M()'															,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'08'																	  , ; //X3_ORDEM
	'CWN_PAR2'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	30																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Parametro 2'															  , ; //X3_TITULO
	'Parametro 2'															  , ; //X3_TITSPA
	'Parametro 2'															  , ; //X3_TITENG
	'Parametro 2'															  , ; //X3_DESCRIC
	'Parametro 2'															  , ; //X3_DESCSPA
	'Parametro 2'															  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	'IIF(M->CWN_TIPO=="1",CTB92T1T(),CTB92T22())'							  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	'CTB921'																  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	'CTB92M()'															,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'09'																	  , ; //X3_ORDEM
	'CWN_PAR3'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	30																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Parametro 3'															  , ; //X3_TITULO
	'Parametro 3'															  , ; //X3_TITSPA
	'Parametro 3'															  , ; //X3_TITENG
	'Parametro 3'															  , ; //X3_DESCRIC
	'Parametro 3'															  , ; //X3_DESCSPA
	'Parametro 3'															  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	'IIF(M->CWN_TIPO=="1",CTB92T1T(),CTB92T23())'							  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	'CTB921'																  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	'CTB92M()'															,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'10'																	  , ; //X3_ORDEM
	'CWN_PAR4'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	30																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Parametro 4'															  , ; //X3_TITULO
	'Parametro 4'															  , ; //X3_TITSPA
	'Parametro 4'															  , ; //X3_TITENG
	'Parametro 4'															  , ; //X3_DESCRIC
	'Parametro 4'															  , ; //X3_DESCSPA
	'Parametro 4'															  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	'IIF(M->CWN_TIPO=="1",CTB92T1T(),CTB92T21())'							  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	'CTB921'																  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	'€'																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	'CTB92M()'															,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'11'																	  , ; //X3_ORDEM
	'CWN_PAR5'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	30																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Parametro 5'															  , ; //X3_TITULO
	'Parametro 5'															  , ; //X3_TITSPA
	'Parametro 5'															  , ; //X3_TITENG
	'Parametro 5'															  , ; //X3_DESCRIC
	'Parametro 5'															  , ; //X3_DESCSPA
	'Parametro 5'															  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	'IIF(M->CWN_TIPO=="1",CTB92T1T(),.T.)'								  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	'CTB921'																  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'S'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	''																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	"IIF(M->CWN_TIPO=='2',.F.,CTB92M())"									,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'12'																	  , ; //X3_ORDEM
	'CWN_ADVPL'															  , ; //X3_CAMPO
	'M'																	  , ; //X3_TIPO
	10																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Cod. ADVPL'															  , ; //X3_TITULO
	'Cod. ADVPL'															  , ; //X3_TITSPA
	'Cod. ADVPL'															  , ; //X3_TITENG
	'Codigo ADVPL'														  , ; //X3_DESCRIC
	'Codigo ADVPL'														  , ; //X3_DESCSPA
	'Codigo ADVPL'														  , ; //X3_DESCENG
	'@!'																	  , ; //X3_PICTURE
	''																	  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	''																	  , ; //X3_F3
	1																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'N'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	''																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	''																	,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'13'																	  , ; //X3_ORDEM
	'CWN_PAR6'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	30																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Parametro 6'															  , ; //X3_TITULO
	'Parametro 6'															  , ; //X3_TITSPA
	'Parametro 6'															  , ; //X3_TITENG
	'Parametro 6'															  , ; //X3_DESCRIC
	'Parametro 6'															  , ; //X3_DESCSPA
	'Parametro 6'															  , ; //X3_DESCENG
	''																	  , ; //X3_PICTURE
	'IIF(M->CWN_TIPO=="1",CTB92T1T(),CTB92T21())'							  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	'CTB921'																  , ; //X3_F3
	0																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'N'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	''																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	"IIF(M->CWN_TIPO=='2',.F.,CTB92M())"									,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

aAdd( aSX3, { ;
	'CWN'																	  , ; //X3_ARQUIVO
	'14'																	  , ; //X3_ORDEM
	'CWN_PAR7'															  , ; //X3_CAMPO
	'C'																	  , ; //X3_TIPO
	30																	  , ; //X3_TAMANHO
	0																		  , ; //X3_DECIMAL
	'Parametro 7'															  , ; //X3_TITULO
	'Parametro 7'															  , ; //X3_TITSPA
	'Parametro 7'															  , ; //X3_TITENG
	'Parametro 7'															  , ; //X3_DESCRIC
	'Parametro 7'															  , ; //X3_DESCSPA
	'Parametro 7'															  , ; //X3_DESCENG
	''																	  , ; //X3_PICTURE
	'IIF(M->CWN_TIPO=="1",CTB92T1T(),CTB92T21())'							  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					  , ; //X3_USADO
	''																	  , ; //X3_RELACAO
	'CTB921'																  , ; //X3_F3
	0																		  , ; //X3_NIVEL
	Chr(254) + Chr(192)													  , ; //X3_RESERV
	''																	  , ; //X3_CHECK
	''																	  , ; //X3_TRIGGER
	'U'																	  , ; //X3_PROPRI
	'N'																	  , ; //X3_BROWSE
	'A'																	  , ; //X3_VISUAL
	'R'																	  , ; //X3_CONTEXT
	''																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	  , ; //X3_CBOX
	''																	  , ; //X3_CBOXSPA
	''																	  , ; //X3_CBOXENG
	''																	  , ; //X3_PICTVAR
	"IIF(M->CWN_TIPO=='2',.F.,CTB92M())"									,; //X3_WHEN
	''																	  , ; //X3_INIBRW
	''																	  , ; //X3_GRPSXG
	''																	  , ; //X3_FOLDER
	''																	  , ; //X3_CONDSQL
	''																	  , ; //X3_CHKSQL
	''																	  , ; //X3_IDXSRV
	'N'																	  , ; //X3_ORTOGRA
	''																	  , ; //X3_TELA
	''																	  , ; //X3_POSLGT
	'N'																	  , ; //X3_IDXFLD
	''																	  , ; //X3_AGRUP
	''																	  } ) //X3_PYME

//
// Campos Tabela CWO
//
aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CWO_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Cod. Filial'															, ; //X3_DESCRIC
	'Cod. Sucursal'															, ; //X3_DESCSPA
	'Branch Code'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CWO_CODPTO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Código'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Código do ponto do lançam'												, ; //X3_DESCRIC
	'Codigo de punto de asient'												, ; //X3_DESCSPA
	'Transac Point Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'CVA->CVA_CODIGO'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CWO_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																	, ; //X3_TITULO
	'Tipo'																	, ; //X3_TITSPA
	'Type'																	, ; //X3_TITENG
	'Tipo'																	, ; //X3_DESCRIC
	'Tipo'																	, ; //X3_DESCSPA
	'Type'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('US')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"U"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'U=User;S=System'														, ; //X3_CBOX
	'U=User;S=System'														, ; //X3_CBOXSPA
	'U=User;S=System'														, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CWO_TABLA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tabela'																, ; //X3_TITULO
	'Tabla'																	, ; //X3_TITSPA
	'Table'																	, ; //X3_TITENG
	'Tabela'																, ; //X3_DESCRIC
	'Tabla'																	, ; //X3_DESCSPA
	'Table'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'CTB94VLDT()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'HSPSX2'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'CWO_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição'																, ; //X3_DESCRIC
	'Descripcion'															, ; //X3_DESCSPA
	'Description'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"IIF(CWO->CWO_TABLA<>'SM0', &(CTBA94DESC()),CTBA94DESC())"				, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'CWO_INDICE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Índice'																, ; //X3_TITULO
	'Indice'																, ; //X3_TITSPA
	'Index'																	, ; //X3_TITENG
	'Indice relacionado'													, ; //X3_DESCRIC
	'Indice relacionado'													, ; //X3_DESCSPA
	'Related Index'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'CTBA94VLDI()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SIXFUN'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'CWO_LLAVE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave'																	, ; //X3_TITULO
	'Clave'																	, ; //X3_TITSPA
	'Key'																	, ; //X3_TITENG
	'Chave para DbSeek'														, ; //X3_DESCRIC
	'Clave para DbSeek'														, ; //X3_DESCSPA
	'DbSeek Key'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'CTB93FORM(,,.T.)'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'CWO_INDVAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Valor Indice'															, ; //X3_TITULO
	'Valor Indice'															, ; //X3_TITSPA
	'Index Value'															, ; //X3_TITENG
	'Valor indice'															, ; //X3_DESCRIC
	'Valor indice'															, ; //X3_DESCSPA
	'Index Value'															, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWO'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'CWO_CACHE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cache'																	, ; //X3_TITULO
	'Cache'																	, ; //X3_TITSPA
	'Cache'																	, ; //X3_TITENG
	'Cache'																	, ; //X3_DESCRIC
	'Cache'																	, ; //X3_DESCSPA
	'Cache'																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela CWQ
//
aAdd( aSX3, { ;
	'CWQ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CWQ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWQ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CWQ_CODFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Código'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Código da Fórmula'														, ; //X3_DESCRIC
	'Codigo de Formula'														, ; //X3_DESCSPA
	'Formula Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'CWQ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CWQ_TABLA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias Tabela'															, ; //X3_TITULO
	'Alias Tabla'															, ; //X3_TITSPA
	'Table Alias'															, ; //X3_TITENG
	'Alias da Tabela'														, ; //X3_DESCRIC
	'Alias de Tabla'														, ; //X3_DESCSPA
	'Table Alias'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP
// Actualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )
   
	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				cTexto +=STR0087   + aSX3[nI][nPosCpo] + STR0088   // "O tamanho do campo " " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0089  + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq]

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

			ElseIf nJ <= Len(aEstrut) .And. aEstrut[nJ][2] > 0  //protegido para nao ocorrer error.log
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += STR0050  + aSX3[nI][nPosCpo] + CRLF //"Creando el campo "
    else
    	if  aSX3[nI][1] =='CT5' .or. (aSX3[nI][1] =='CWK' .and. aSX3[nI][1] $ "CWK_VALOR" )
			RecLock( "SX3", .f. )
			For nJ := 1 To Len( aSX3[nI] )
				If     nJ == 14  // Valid
						nHace:=0
				       IF nTodoCT51==0
				           nSelCT5 := Aviso( STR0072  ,  STR0051+aSX3[nI][3] +"?", { STR0073 ,STR0074, STR0075, STR0076  }, 3, aSX3[nI][3] ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS" "Sim"  "Não" "Sim p/Todos" "Não p/Todos" STR0051+aSX3[nI][3] +"?"
				       	if nSelCT5 ==3//si a todos
				       		nTodoCT51:=1 
				       	    nHace:=1
				       	endif 
				       	if nSelCT5 ==1 //Si
				       		 nHace:=1
				       	endif
				       	if nSelCT5 ==4 //No a todos
				       		 nTodoCT51:=2
				       		 nHace:=0
				       	endif
				       	
						ELSE 	
							if nTodoCT51 <>2
								nHace:=1
							endif
				       ENDIF	    
				       
				       IF nHace==1
				          cValAnt:=SX3->X3_VALID
							SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )
							cTexto += CRLF + STR0052  + aSX3[nI][3] + CRLF //"Se modifico el contenido de la validacion del campo " 
							cTexto += STR0090   + cValAnt + CRLF //"Contenido anterior "
							cTexto +=  STR0091   + aSX3[nI][nJ] + CRLF //"Nuevo contenido : "
						else
						    cTexto += STR0092  + aSX3[nI][3] +STR0093  +aSX3[nI][nJ] +CRLF 	 // " Modifique la validación del campo "   " con "
						endif	
	
				EndIf
				If  nJ == 17  // x3_f3
						nHace:=0
				       IF nTodoCT52==0

				       	nSelCT5 := Aviso( STR0072  , STR0053 +aSX3[nI][3] +"?", { STR0073 ,STR0074, STR0075, STR0076  }, 3,  aSX3[nI][3]  ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS" "Sim"  "Não" "Sim p/Todos" "Não p/Todos" //"Modificar el contenido de la consulta estandar del campo "
				       	if nSelCT5==3
				       	    nHace:=1
				       	    nTodoCT52:=1
				       	endif
				       	if nSelCT5==1
				       	    nHace:=1
				       	    
				       	endif
				       	if nSelCT5 ==4 //No a todos
				       		 nTodoCT52:=2
				       		 nHace:=0
				       	endif
						ELSE 	
							if nTodoCT52 <>2
								nHace:=1
							endif	
				       ENDIF	    
					if nHace==1
						cValAnt:=SX3->X3_F3 
						SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )
						cTexto += CRLF + STR0054 + aSX3[nI][3] + CRLF //"Se modifico el contenido de la consulta estandar del campo "
						cTexto += STR0090   + cValAnt + CRLF //"Contenido anterior "
						cTexto += STR0091   + aSX3[nI][nJ] + CRLF // "Nuevo contenido : "
						
					else	
						cTexto += STR0094 + aSX3[nI][3] + STR0093 + aSX3[nI][nJ] + CRLF //" Modifique la consulta del campo "
					endif	
	
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
			
    	    
    	endif
   
   
    
	EndIf

	oProcess:IncRegua2( STR0055  ) //"Actualizando Campos de Tablas (SX3)..."

Next nI

cTexto += CRLF + STR0056  + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  06/05/2014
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

cTexto  += STR0057  + " SIX" + CRLF + CRLF //"Ínicio de la Actualización"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela CWH
//
aAdd( aSIX, { ;
	'CWH'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWH_FILIAL+CWH_TABLA'													, ; //CHAVE
	'Tabela'																, ; //DESCRICAO
	'Tabla'																	, ; //DESCSPA
	'Table'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CWI
//
aAdd( aSIX, { ;
	'CWI'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWI_FILIAL+CWI_TABLA+CWI_CAMPO'										, ; //CHAVE
	'Tabela + Campo'														, ; //DESCRICAO
	'Tabla + Campo'															, ; //DESCSPA
	'Table + Field'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CWJ
//
aAdd( aSIX, { ;
	'CWJ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWJ_FILIAL+CWJ_CODMNE'													, ; //CHAVE
	'Cod. Mnemôn'															, ; //DESCRICAO
	'Cod. Mnemon'															, ; //DESCSPA
	'Mnemon Code'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CWJ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'CWJ_FILIAL+CWJ_TIPDAT+CWJ_DATVIN'										, ; //CHAVE
	'Tipo + Dado Relação'													, ; //DESCRICAO
	'Tipo + Dato Relac.'													, ; //DESCSPA
	'Type + Related Data'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CWJ'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'CWJ_FILIAL+CWJ_DESCRI'													, ; //CHAVE
	'Descrição'																, ; //DESCRICAO
	'Descripcion'															, ; //DESCSPA
	'Description'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CWK
//
aAdd( aSIX, { ;
	'CWK'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWK_FILIAL+CWK_CODFOR'													, ; //CHAVE
	'Cód. Fórmula'															, ; //DESCRICAO
	'Cod.Formula'															, ; //DESCSPA
	'Formula Cd'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CWL
//
aAdd( aSIX, { ;
	'CWL'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWL_FILIAL+CWL_CODFOR+CWL_SEC'											, ; //CHAVE
	'Código + Seq.'															, ; //DESCRICAO
	'Codigo + Sec.'															, ; //DESCSPA
	'Code + Seq'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CWL'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'CWL_FILIAL+CWL_OPER1'													, ; //CHAVE
	'Operador 1'															, ; //DESCRICAO
	'Operador 1'															, ; //DESCSPA
	'Operator 1'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CWL'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'CWL_FILIAL+CWL_OPER2'													, ; //CHAVE
	'Operador 2'															, ; //DESCRICAO
	'Operador 2'															, ; //DESCSPA
	'Operator 2'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CWM
//
aAdd( aSIX, { ;
	'CWM'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWM_FILIAL+CWM_LANPAD+CWM_SEQUEN+CWM_CODFOR'							, ; //CHAVE
	'Lançamento p + Sequência + Cód. fórmula'								, ; //DESCRICAO
	'Asiento est + Secuencia + Cod. formula'								, ; //DESCSPA
	'St Trans + Sequence + Formula Code'									, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CWM'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'CWM_FILIAL+CWM_CODFOR+CWM_LANPAD+CWM_SEQUEN'							, ; //CHAVE
	'Cód. fórmula + Lançamento p + Sequência'								, ; //DESCRICAO
	'Cod. formula + Asiento est + Secuencia'								, ; //DESCSPA
	'Formula Code + St Trans + Sequence'									, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CWN
//
aAdd( aSIX, { ;
	'CWN'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWN_FILIAL+CWN_CODFUN'													, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'CWN'																	, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CWO
//
aAdd( aSIX, { ;
	'CWO'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWO_FILIAL+CWO_TIPO+CWO_CODPTO+CWO_TABLA'								, ; //CHAVE
	'Tipo + Código + Tabela'												, ; //DESCRICAO
	'Tipo + Codigo + Tabla'													, ; //DESCSPA
	'Type + Code + Table'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CWO'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'CWO_FILIAL+CWO_CODPTO+CWO_TABLA'										, ; //CHAVE
	'Código + Tabela'														, ; //DESCRICAO
	'Codigo + Tabla'														, ; //DESCSPA
	'Code + Table'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CWO'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'CWO_FILIAL+CWO_CODPTO+CWO_TIPO'										, ; //CHAVE
	'Código + Tipo'															, ; //DESCRICAO
	'Codigo + Tipo'															, ; //DESCSPA
	'Code + Type'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CWQ
//
aAdd( aSIX, { ;
	'CWQ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CWQ_FILIAL+CWQ_CODFOR+CWQ_TABLA'										, ; //CHAVE
	'Código + Alias Tabela'													, ; //DESCRICAO
	'Codigo + Alias Tabla'													, ; //DESCSPA
	'Code + Table Alias'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CWQ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'CWQ_FILIAL+CWQ_TABLA+CWQ_CODFOR'										, ; //CHAVE
	'Alias Tabela + Código'													, ; //DESCRICAO
	'Alias Tabla + Codigo'													, ; //DESCSPA
	'Table Alias + Code'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Actualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0059  + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"indice creado " 
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0060 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Llave de índice modificada "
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

	oProcess:IncRegua2( STR0058 ) //"Actualizando índices..."

Next nI

cTexto += CRLF + STR0056  + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  06/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""

Local lContinua := .T.
Local lReclock  := .T.


Local nI        := 0
Local nJ        := 0

Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += STR0057  + " SX6" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_GENMNE'																, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'True indica se as tabelas que são mnemônicos'							, ; //X6_DESCRIC
	'True indica si las tablas de mnemonicos que son de'					, ; //X6_DSCSPA
	'True indicates whether tables that are mnemonic'						, ; //X6_DSCENG
	'sistema deve ser cobrado para entrar na rotina'						, ; //X6_DESC1
	'sistema, deben ser cargadas al ingresar a la rutin'					, ; //X6_DSCSPA1
	'system must be charged to enter in the routine'						, ; //X6_DSCENG1
	'CTBA091'																, ; //X6_DESC2
	'a CTBA091'																, ; //X6_DSCSPA2
	'CTBA091'																, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.T.'																	, ; //X6_CONTSPA
	'.T.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_GENTAB'																, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'True indica se os pontos de tabelas ponto de lança'					, ; //X6_DESCRIC
	'True indica si las tablas por puntos de asiento'						, ; //X6_DSCSPA
	'True indicates whether the points of table points'						, ; //X6_DSCENG
	'mento que são sistema deve ser cobrado para entrar'					, ; //X6_DESC1
	'que son de sistema, deben ser cargadas al ingresar'					, ; //X6_DSCSPA1
	'of entry that are system must be charged to enter'						, ; //X6_DSCENG1
	'o rotina CTB094'														, ; //X6_DESC2
	'a la rutina CTB094.'													, ; //X6_DSCSPA2
	'routine CTB094'														, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

//
// Actualizando dicionário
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
		cTexto += STR0061  + aSX6[nI][1] + aSX6[nI][2] + STR0062 + AllTrim( aSX6[nI][13] ) + "]"+ CRLF //"Foi incluído o parâmetro " " Conteúdo [" 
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

	oProcess:IncRegua2( STR0063   ) // "Actualizando Archivos (SX6)..." 

Next nI

cTexto += CRLF + STR0056  + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  06/05/2014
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

cTexto  += STR0057  + " SX7" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo CWK_GRUPO
//
aAdd( aSX7, { ;
	'CWK_GRUPO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'X5DESCRI()'															, ; //X7_REGRA
	'CWK_DESGPO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX5'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SX5")+"CZ"+M->CWK_GRUPO'										, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''				})
//
// Actualizando dicionário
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
			cTexto += STR0064 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF // "Foi incluído o gatilho "
		EndIf

		RecLock( "SX7", .T. )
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

	EndIf
	oProcess:IncRegua2( STR0065 )// "Actualizando Arquivos (SX7)..."

Next nI

RestArea( aAreaSX3 )

cTexto += CRLF +STR0056   + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  06/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

cTexto  += STR0057 + " SXB" + CRLF + CRLF //"Ínicio da Atualização" 

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta CTB911
//
aAdd( aSXB, { ;
	'CTB911'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Especial'																, ; //XB_DESCRI
	'Especial'																, ; //XB_DESCSPA
	'Special'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTB911'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB91CESP()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTB911'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB91CRET()'															} ) //XB_CONTEM

//
// Consulta CTB921
//
aAdd( aSXB, { ;
	'CTB921'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Tabela'																, ; //XB_DESCRI
	'Tabla'																	, ; //XB_DESCSPA
	'Table'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTB921'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB92CESP()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTB921'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB92CRET()'															} ) //XB_CONTEM

//
// Consulta CTB931
//
aAdd( aSXB, { ;
	'CTB931'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Consulta da Fórmulas'													, ; //XB_DESCRI
	'Consulta da Formulas'													, ; //XB_DESCSPA
	'Formula Query'															, ; //XB_DESCENG
	'CWK'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTB931'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTBA080FOR()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTB931'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cCWKCFor'																} ) //XB_CONTEM

//
// Consulta CTB932
//
aAdd( aSXB, { ;
	'CTB932'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Editor de expressões'													, ; //XB_DESCRI
	'Editor de expresione'													, ; //XB_DESCSPA
	'Expression Editor'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTB932'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB93EXPR()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTB932'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'__cExp'																} ) //XB_CONTEM

//
// Consulta CWJ
//
aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mnemóncos'																, ; //XB_DESCRI
	'Mnemonicos'															, ; //XB_DESCSPA
	'Mnemonics'																, ; //XB_DESCENG
	'CWJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Mnemónicos'															, ; //XB_DESCRI
	'Mnemonicos'															, ; //XB_DESCSPA
	'Mnemonics'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Mnemonico'																, ; //XB_DESCRI
	'Mnemonico'																, ; //XB_DESCSPA
	'Mnemonics'																, ; //XB_DESCENG
	'CWJ_CODMNE'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CWJ_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Type'																	, ; //XB_DESCENG
	'CWJ_TIPDAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Group'																	, ; //XB_DESCENG
	'CWJ_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Tabela'																, ; //XB_DESCRI
	'Tabla'																	, ; //XB_DESCSPA
	'Table'																	, ; //XB_DESCENG
	'CWJ_TABLA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Campo'																	, ; //XB_DESCRI
	'Campo'																	, ; //XB_DESCSPA
	'Field'																	, ; //XB_DESCENG
	'CWJ_CAMPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Dado Relação'															, ; //XB_DESCRI
	'Dato Relacion'															, ; //XB_DESCSPA
	'Relation Data'															, ; //XB_DESCENG
	'CWJ_DATVIN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Função RPO'															, ; //XB_DESCRI
	'Funcion RPO'															, ; //XB_DESCSPA
	'RPO Function'															, ; //XB_DESCENG
	'CWJ_FUNRPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Valor'																	, ; //XB_DESCRI
	'Valor'																	, ; //XB_DESCSPA
	'Value'																	, ; //XB_DESCENG
	'CWJ_VALOR'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CWJ->CWJ_CODMNE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'#CTB92CWJFUN()'														} ) //XB_CONTEM

//
// Consulta CWJ001
//
aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mnemónicos'															, ; //XB_DESCRI
	'Mnemónicos'															, ; //XB_DESCSPA
	'Mnemónicos'															, ; //XB_DESCENG
	'CWJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Mnemôn'															, ; //XB_DESCRI
	'Cod. Mnemon'															, ; //XB_DESCSPA
	'Mnemon Code'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Filial+descripcion'													, ; //XB_DESCRI
	'Filial+descripcion'													, ; //XB_DESCSPA
	'Filial+descripcion'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Mnemon'															, ; //XB_DESCRI
	'Cod Mnemon'															, ; //XB_DESCSPA
	'Cod Mnemon'															, ; //XB_DESCENG
	'CWJ_CODMNECWJ_CODMNE'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descripcion'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Descripcion'															, ; //XB_DESCENG
	'CWJ_DESCRICWJ_DESCRI'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo de Reg.'															, ; //XB_DESCRI
	'Tipo de Reg.'															, ; //XB_DESCSPA
	'Tipo de Reg.'															, ; //XB_DESCENG
	'CWJ_TIPOCWJ_TIPO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Grupo'																	, ; //XB_DESCENG
	'CWJ_GRUPOCWJ_GRUPO'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Tipo'																	, ; //XB_DESCENG
	'CWJ_TIPDATCWJ_TIPDAT'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Mnemon'															, ; //XB_DESCRI
	'Cod Mnemon'															, ; //XB_DESCSPA
	'Cod Mnemon'															, ; //XB_DESCENG
	'CWJ_CODMNE'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descripcion'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Descripcion'															, ; //XB_DESCENG
	'CWJ_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo de Reg.'															, ; //XB_DESCRI
	'Tipo de Reg.'															, ; //XB_DESCSPA
	'Tipo de Reg.'															, ; //XB_DESCENG
	'CWJ_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Grupo'																	, ; //XB_DESCENG
	'CWJ_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Tipo'																	, ; //XB_DESCENG
	'CWJ_TIPDAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJ001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CWJ_CODMNE'															} ) //XB_CONTEM


//
// Consulta CWJFIL
//
aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mnemónicos do Campos'													, ; //XB_DESCRI
	'Mnemonicos de Campos'													, ; //XB_DESCSPA
	'Field Mnemonics'														, ; //XB_DESCENG
	'CWJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Campos'																, ; //XB_DESCRI
	'Campos'																, ; //XB_DESCSPA
	'Fields'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Mne'																, ; //XB_DESCRI
	'Cod. Mne'																, ; //XB_DESCSPA
	'Mnem. Cd.'																, ; //XB_DESCENG
	'CWJ_CODMNE'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CWJ_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Type'																	, ; //XB_DESCENG
	'CWJ_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Group'																	, ; //XB_DESCENG
	'CWJ_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Tabela'																, ; //XB_DESCRI
	'Tabla'																	, ; //XB_DESCSPA
	'Table'																	, ; //XB_DESCENG
	'CWJ_TABLA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Campo'																	, ; //XB_DESCRI
	'Campo'																	, ; //XB_DESCSPA
	'Field'																	, ; //XB_DESCENG
	'CWJ_CAMPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CWJ->CWJ_CODMNE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFIL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"(CWJ_TIPDAT=='1')"														} ) //XB_CONTEM

//
// Consulta CWJFOR
//
aAdd( aSXB, { ;
	'CWJFOR'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Mnemônicos'															, ; //XB_DESCRI
	'Mnemonicos'															, ; //XB_DESCSPA
	'Mnemonic'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFOR'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB93CWJFIL()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJFOR'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'__cCodMne'																} ) //XB_CONTEM

//
// Consulta CWJTAB
//
aAdd( aSXB, { ;
	'CWJTAB'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mnemonicos tabela'														, ; //XB_DESCRI
	'Mnemonicos tabla'														, ; //XB_DESCSPA
	'Table Mnemonics'														, ; //XB_DESCENG
	'CWJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJTAB'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tabelas'																, ; //XB_DESCRI
	'Tablas'																, ; //XB_DESCSPA
	'Tables'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJTAB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Mnemonico'																, ; //XB_DESCRI
	'Mnemonico'																, ; //XB_DESCSPA
	'Mnemonic'																, ; //XB_DESCENG
	'CWJ_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJTAB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Type'																	, ; //XB_DESCENG
	'CWJ_TIPDAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJTAB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tabela'																, ; //XB_DESCRI
	'Tabla'																	, ; //XB_DESCSPA
	'Table'																	, ; //XB_DESCENG
	'CWJ_TABLA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJTAB'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CWJ->CWJ_CODMNE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWJTAB'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"CWJ->CWJ_TIPDAT=='2'"													} ) //XB_CONTEM

//
// Consulta CWKESP
//
aAdd( aSXB, { ;
	'CWKESP'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Fórmulas'																, ; //XB_DESCRI
	'Formulas'																, ; //XB_DESCSPA
	'Formulas'																, ; //XB_DESCENG
	'CWK'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWKESP'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB93CWK()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWKESP'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cConCWK'																} ) //XB_CONTEM

//
// Consulta CWKTIP
//
aAdd( aSXB, { ;
	'CWKTIP'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Selecione dado'														, ; //XB_DESCRI
	'Seleccione dato'														, ; //XB_DESCSPA
	'Select data'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWKTIP'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB93CESP()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWKTIP'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'__cCTB93'																} ) //XB_CONTEM

//
// Consulta SIXFUN
//
aAdd( aSXB, { ;
	'SIXFUN'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Índices'																, ; //XB_DESCRI
	'Indices'																, ; //XB_DESCSPA
	'Indexes'																, ; //XB_DESCENG
	'CWJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SIXFUN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB92SIX()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SIXFUN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTB92RET()'															} ) //XB_CONTEM


//
// Consulta CWN
//
aAdd( aSXB, { ;
	'CWN'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'CWN'																	, ; //XB_DESCRI
	'CWN'																	, ; //XB_DESCSPA
	'CWN'																	, ; //XB_DESCENG
	'CWN'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWN'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Funciones'																, ; //XB_DESCRI
	'Funciones'																, ; //XB_DESCSPA
	'Funciones'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWN'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'CWN_CODFUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWN'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descripcao'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Decription'															, ; //XB_DESCENG
	'CWN_DSCRI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWN'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CWN->CWN_CODFUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CWN'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'M->CWN_TIPO'															} ) //XB_CONTEM

//
// Consulta HSPSX2
//
aAdd( aSXB, { ;
	'HSPSX2'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tabelas do Sistema'													, ; //XB_DESCRI
	'Tablas del Sistema'													, ; //XB_DESCSPA
	'System Tables'															, ; //XB_DESCENG
	'SX2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'HSPSX2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'HSPSX2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Chave'																	, ; //XB_DESCRI
	'Clave'																	, ; //XB_DESCSPA
	'Key'																	, ; //XB_DESCENG
	'X2_CHAVE'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'HSPSX2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Portugues'													, ; //XB_DESCRI
	'DescripcionPortugues'													, ; //XB_DESCSPA
	'Portuguese Descript.'													, ; //XB_DESCENG
	'X2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'HSPSX2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SX2->X2_CHAVE'															} ) //XB_CONTEM


//
// Actualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += STR0066  + aSXB[nI][1] + CRLF //"Foi incluída a consulta padrão "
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

					cMsg := STR0067  + aSXB[nI][1] + STR0068  + SXB->( FieldName( nJ ) ) + ; //"A consulta padrão "
					STR0069 + CRLF + ;  // " com o conteúdo"
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0070 + CRLF + ; //", e este é diferente do conteúdo"
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					STR0071  //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0072  , cMsg, { STR0073 ,STR0074, STR0075, STR0076  }, 3, STR0077  ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS" "Sim"  "Não" "Sim p/Todos" "Não p/Todos" "Diferença de conteúdo - SXB"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes(STR0078  + CRLF + STR0079  ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso." "Confirma a ação [Sim p/Todos] ?" 
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0080  + CRLF + STR0081 ) // "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."  "Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							cTexto += STR0082  + aSXB[nI][1] + CRLF //"Foi alterada a consulta padrão " 
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0083 ) //"Actualizando Consultas Padrões (SXB)..." 
Next nI

cTexto += CRLF + STR0056  + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX5
Função de processamento da gravação do SX5 - Indices

@author TOTVS Protheus
@since  06/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX5( cTexto )
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX5->X5_FILIAL )

cTexto  += STR0084  + CRLF + CRLF //"Ínicio da Atualização SX5"

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

// Tabela 00
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'CZ'																	, ; //X5_CHAVE
	'Grupo ou módulo'														, ; //X5_DESCRI
	'Grupo o modulo'														, ; //X5_DESCSPA
	'Group or module'														} ) //X5_DESCENG

//
// Tabela CZ
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000001'																, ; //X5_CHAVE
	'SIGACTB'																, ; //X5_DESCRI
	'SIGACTB'																, ; //X5_DESCSPA
	'SIGACTB'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000002'																, ; //X5_CHAVE
	'SIGAFAT'																, ; //X5_DESCRI
	'SIGAFAT'																, ; //X5_DESCSPA
	'SIGAFAT'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000003'																, ; //X5_CHAVE
	'SIGACOM'																, ; //X5_DESCRI
	'SIGACOM'																, ; //X5_DESCSPA
	'SIGACOM'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000004'																, ; //X5_CHAVE
	'SIGAPCP'																, ; //X5_DESCRI
	'SIGAPCP'																, ; //X5_DESCSPA
	'SIGAPCP'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000005'																, ; //X5_CHAVE
	'SIGAGPE'																, ; //X5_DESCRI
	'SIGAGPE'																, ; //X5_DESCSPA
	'SIGAGPE'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000006'																, ; //X5_CHAVE
	'SIGAEST'																, ; //X5_DESCRI
	'SIGAEST'																, ; //X5_DESCSPA
	'SIGAEST'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000007'																, ; //X5_CHAVE
	'SIGAFIN'																, ; //X5_DESCRI
	'SIGAFIN'																, ; //X5_DESCSPA
	'SIGAFIN'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000008'																, ; //X5_CHAVE
	'SIGAATF'																, ; //X5_DESCRI
	'SIGAATF'																, ; //X5_DESCSPA
	'SIGAATF'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'CZ'																	, ; //X5_TABELA
	'000009'																, ; //X5_CHAVE
	'SIGAFIS'																, ; //X5_DESCRI
	'SIGAFIS'																, ; //X5_DESCSPA
	'SIGAFIS'																} ) //X5_DESCENG


//
// Actualizando dicionário
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( STR0049 ) //"Actualizando tablas..."

	If !SX5->( dbSeek( PadR( aSX5[nI][1], nTamFil ) + aSX5[nI][2] + aSX5[nI][3] ) )
		cTexto += STR0048   + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF // "Item de la tabla creado. Tabla " 
		RecLock( "SX5", .T. )
	Else
		cTexto += STR0047  + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF //"Item de la tabla modificado. Tabla "
		RecLock( "SX5", .F. )
	EndIf

	For nJ := 1 To Len( aSX5[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
		EndIf
	Next nJ

	MsUnLock()

	aAdd( aArqUpd, aSX5[nI][1] )

	If !( aSX5[nI][1] $ cAlias )
		cAlias += aSX5[nI][1] + "/"
	EndIf

Next nI

cTexto += CRLF + STR0046 + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final de Actualización"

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

oDlg:cToolTip := STR0035 // "Pantalla de Múltiples Seleccion de Empresas/Filiales"

oDlg:cTitle   := STR0036 //"Selecione la(s) Empresa(s) para Actualización"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0037   Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0038   Message  Size 40, 007 Pixel Of oDlg; //"Todos" 
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0045   Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Invertir"
Message STR0042  Of oDlg //"Invierte Selección"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0037   Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0039  Of oDlg //"Máscara Empresa ( ?? )" 
@ 123, 50 Button oButMarc Prompt STR0043   Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; // "&Marcar"  
Message STR0040     Of oDlg //"Marcar usando máscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0044  Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0041  Of oDlg  //"Desmarcar usando máscara ( ?? )"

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
@since  06/05/2014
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
	MsgStop( STR0032  + ; //"No fue posible abrir la tabla "
	IIf( lShared,STR0033  , STR0034  ), STR0022   ) // "de empresas (SM0)."  "de empresas (SM0) de forma exclusiva." "ATENCION"
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
