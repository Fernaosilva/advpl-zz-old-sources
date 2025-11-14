#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDFST
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDTEC15( cEmpAmb, cFilAmb )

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
					MsgStop( "Atualização Realizada.", "UPDFST" )
				Else
					MsgStop( "Atualização não Realizada.", "UPDFST" )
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
			MsgStop( "Atualização não Realizada.", "UPDFST" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPDFST" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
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
Local 	 lAtu		:= .F.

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
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )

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
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			
			dDtBase  := dDataBase
			cUsrID   := __cUserId
			cUsrName := cUserName																
		
			RpcClearEnv()
			
			lAtu := .T.
		
		Next nI
		 
		If lAtu

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += " Dados Ambiente" + CRLF
			cAux += " --------------------"  + CRLF
			cAux += " DataBase...........: " + DtoC( dDtBase )  + CRLF
			cAux += " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time()  + CRLF
			cAux += " Environment........: " + GetEnvServer()  + CRLF
			cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
			cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
			cAux += " Versão.............: " + GetVersao(.T.)  + CRLF
			cAux += " Usuário TOTVS .....: " + cUsrID + " " +  cUsrName + CRLF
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
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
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
// Tabela ABQ
//
aAdd( aSX2, { ;
	'ABQ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'ABQ'+cEmpr																, ; //X2_ARQUIVO
	'Conf. de Alocação de Recursos'											, ; //X2_NOME
	'Verif. de Asignacion de Recurs'										, ; //X2_NOMESPA
	'Resource Allocation Conf.'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'ABQ_FILIAL+ABQ_CONTRT+ABQ_ITEM+ABQ_ORIGEM'								, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	28																		} ) //X2_MODULO

//
// Tabela TCV
//
aAdd( aSX2, { ;
	'TCV'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TCV'+cEmpr																, ; //X2_ARQUIVO
	'PEDIDOS FORA DO CONTRATO'												, ; //X2_NOME
	'PEDIDOS FORA DO CONTRATO'												, ; //X2_NOMESPA
	'PEDIDOS FORA DO CONTRATO'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'TCV_FILIAL+TCV_NUMAPU+TCV_NUMPED'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela TFF
//
aAdd( aSX2, { ;
	'TFF'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TFF'+cEmpr																, ; //X2_ARQUIVO
	'RECURSOS HUMANOS'														, ; //X2_NOME
	'RECURSOS HUMANOS'														, ; //X2_NOMESPA
	'HUMAN RESOURCES'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'TFF_FILIAL+TFF_COD'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	28																		} ) //X2_MODULO

//
// Tabela TFG
//
aAdd( aSX2, { ;
	'TFG'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TFG'+cEmpr																, ; //X2_ARQUIVO
	'MATERIAIS DE IMPLANTAÇÃO'												, ; //X2_NOME
	'MATERIALES DE IMPLEMENTACION'											, ; //X2_NOMESPA
	'IMPLEMENTATION MATERIALS'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'TFG_FILIAL+TFG_COD'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	28																		} ) //X2_MODULO

//
// Tabela TFH
//
aAdd( aSX2, { ;
	'TFH'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TFH'+cEmpr																, ; //X2_ARQUIVO
	'MATERIAIS DE CONSUMO'													, ; //X2_NOME
	'MATERIALES DE CONSUMO'													, ; //X2_NOMESPA
	'CONSUMPTION GOODS'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'TFH_FILIAL+TFH_COD'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	28																		} ) //X2_MODULO

//
// Tabela TFL
//
aAdd( aSX2, { ;
	'TFL'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TFL'+cEmpr																, ; //X2_ARQUIVO
	'Orçamento Serviços x Proposta'											, ; //X2_NOME
	'Presupuesto Servicios vs. Prop'										, ; //X2_NOMESPA
	'Serv.Quotation x Proposal'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'TFL_FILIAL+TFL_CODIGO'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	28																		} ) //X2_MODULO

//
// Tabela TFQ
//
aAdd( aSX2, { ;
	'TFQ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TFQ'+cEmpr																, ; //X2_ARQUIVO
	'Movimentação'															, ; //X2_NOME
	'Movimiento'															, ; //X2_NOMESPA
	'Operation'																, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'TFQ_FILIAL+TFQ_CODIGO'													, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	28																		} ) //X2_MODULO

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
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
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

cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//

//
// Campos Tabela ABQ
//

aAdd( aSX3, { ;
	{ 'ABQ'																	, .T. }, ; //X3_ARQUIVO
	{ '28'																	, .T. }, ; //X3_ORDEM
	{ 'ABQ_HRNCOB'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 14																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Hrs nao Cob.'														, .T. }, ; //X3_TITULO
	{ 'Hrs nao Cob.'														, .T. }, ; //X3_TITSPA
	{ 'Hrs nao Cob.'														, .T. }, ; //X3_TITENG
	{ 'Horas Sem Cobranca'													, .T. }, ; //X3_DESCRIC
	{ 'Horas Sem Cobranca'													, .T. }, ; //X3_DESCSPA
	{ 'Horas Sem Cobranca'													, .T. }, ; //X3_DESCENG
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
	{ 'U'																	, .T. }, ; //X3_PROPRI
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
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'ABQ'																	, .T. }, ; //X3_ARQUIVO
	{ '29'																	, .T. }, ; //X3_ORDEM
	{ 'ABQ_FILTFF'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial RH'														, .T. }, ; //X3_TITULO
	{ 'Filial RH'														, .T. }, ; //X3_TITSPA
	{ 'Filial RH'														, .T. }, ; //X3_TITENG
	{ 'Filial Recursos Humanos'													, .T. }, ; //X3_DESCRIC
	{ 'Filial Recursos Humanos'													, .T. }, ; //X3_DESCSPA
	{ 'Filial Recursos Humanos'													, .T. }, ; //X3_DESCENG
	{ '@!'												, .T. }, ; //X3_PICTURE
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
	{ 'U'																	, .T. }, ; //X3_PROPRI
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
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

//
// Campos Tabela TCV
//
aAdd( aSX3, { ;
	{ 'TCV'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'TCV_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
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
	{ 'U'																	, .T. }, ; //X3_PROPRI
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
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TCV'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'TCV_NUMAPU'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod. Apurac.'														, .T. }, ; //X3_TITULO
	{ 'Cod. Apurac.'														, .T. }, ; //X3_TITSPA
	{ 'Cod. Apurac.'														, .T. }, ; //X3_TITENG
	{ 'Codigo Apuracao'														, .T. }, ; //X3_DESCRIC
	{ 'Codigo Apuracao'														, .T. }, ; //X3_DESCSPA
	{ 'Codigo Apuracao'														, .T. }, ; //X3_DESCENG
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
	{ 'U'																	, .T. }, ; //X3_PROPRI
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
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TCV'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'TCV_NUMPED'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Numero'																, .T. }, ; //X3_TITULO
	{ 'Numero'																, .T. }, ; //X3_TITSPA
	{ 'Numero'																, .T. }, ; //X3_TITENG
	{ 'Numero do Pedido'													, .T. }, ; //X3_DESCRIC
	{ 'Numero do Pedido'													, .T. }, ; //X3_DESCSPA
	{ 'Numero do Pedido'													, .T. }, ; //X3_DESCENG
	{ '@X'																	, .T. }, ; //X3_PICTURE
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
	{ 'U'																	, .T. }, ; //X3_PROPRI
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
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

//
// Campos Tabela TFF
//
aAdd( aSX3, { ;
	{ 'TFF'																	, .T. }, ; //X3_ARQUIVO
	{ '35'																	, .T. }, ; //X3_ORDEM
	{ 'TFF_COBCTR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITULO
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITSPA
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITENG
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCRIC
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCSPA
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"1"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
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
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

//
// Campos Tabela TFG
//
aAdd( aSX3, { ;
	{ 'TFG'																	, .T. }, ; //X3_ARQUIVO
	{ '19'																	, .T. }, ; //X3_ORDEM
	{ 'TFG_COBCTR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITULO
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITSPA
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITENG
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCRIC
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCSPA
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"1"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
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
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

//
// Campos Tabela TFH
//
aAdd( aSX3, { ;
	{ 'TFH'																	, .T. }, ; //X3_ARQUIVO
	{ '19'																	, .T. }, ; //X3_ORDEM
	{ 'TFH_COBCTR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITULO
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITSPA
	{ 'Cob.Contrato'														, .T. }, ; //X3_TITENG
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCRIC
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCSPA
	{ 'Cobra Contrato?'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"1"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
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
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

//
// Campos Tabela TFQ
//
aAdd( aSX3, { ;
	{ 'TFQ'																	, .T. }, ; //X3_ARQUIVO
	{ '33'																	, .T. }, ; //X3_ORDEM
	{ 'TFQ_MOTMNT'															, .T. }, ; //X3_CAMPO
	{ 'M'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Motivo Manut'														, .T. }, ; //X3_TITULO
	{ 'Motivo mant.'														, .T. }, ; //X3_TITSPA
	{ 'Maint.Reason'														, .T. }, ; //X3_TITENG
	{ 'Motivo da Manutenção'												, .T. }, ; //X3_DESCRIC
	{ 'Motivo del mantenimiento'											, .T. }, ; //X3_DESCSPA
	{ 'Maintenance Reason'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'At880WMnt()'															, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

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
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += " por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF + CRLF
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

			//
			// Se o campo estiver diferente da estrutura
			//
			If aSX3[nI][nJ][2]
				If  aEstrut[nJ][2] > 0 .AND. ;
					PadR( StrTran( AllToChar( SX3->( FieldGet( aEstrut[nJ][2] ) ) ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1]                     ), " ", "" ), 250 ) .AND. ;
					!AllTrim( aEstrut[nJ][1] ) == "X3_ORDEM"

					cMsg := "O campo " + aSX3[nI][nPosCpo][1] + " está com o " + SX3->( FieldName( aEstrut[nJ][2] ) ) + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) )   + "]" + CRLF + ;
					"que será substituído pelo NOVO conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) )           + "]" + CRLF + ;
					"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SX3" )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
						EndIf

					EndIf

					If nOpcA == 1
						cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
						cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
						cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF

						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
						dbCommit()
						MsUnLock()
					EndIf

				EndIf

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
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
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
// Tabela ABQ
//
aAdd( aSIX, { ;
	'ABQ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'ABQ_FILIAL+ABQ_CONTRT+ABQ_ITEM+ABQ_ORIGEM'								, ; //CHAVE
	'No.Contrato + Item + Origem'											, ; //DESCRICAO
	'Nº Contrato + Item + Origen'											, ; //DESCSPA
	'Contract N. + Item + Source'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'ABQ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'ABQ_FILIAL+ABQ_CONTRT+ABQ_ORIGEM'										, ; //CHAVE
	'No.Contrato + Origem'													, ; //DESCRICAO
	'Nº Contrato + Origen'													, ; //DESCSPA
	'Contract N. + Source'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'ABQ'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'ABQ_FILIAL+ABQ_CODTFF+ABQ_FILTFF'									, ; //CHAVE
	'Cod.Rec.Hum'															, ; //DESCRICAO
	'Cod.Rec.Hum'															, ; //DESCSPA
	'Hum Res Cod'															, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela TCV
//
aAdd( aSIX, { ;
	'TCV'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TCV_FILIAL+TCV_NUMAPU'													, ; //CHAVE
	'Cod. Apurac.'															, ; //DESCRICAO
	'Cod. Apurac.'															, ; //DESCSPA
	'Cod. Apurac.'															, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela TFF
//
aAdd( aSIX, { ;
	'TFF'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TFF_FILIAL+TFF_COD'													, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFF'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TFF_FILIAL+TFF_LOCAL'													, ; //CHAVE
	'Local'																	, ; //DESCRICAO
	'Lugar'																	, ; //DESCSPA
	'Location'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+ABS'																, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFF'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'TFF_FILIAL+TFF_CODPAI'													, ; //CHAVE
	'Cod Local'																, ; //DESCRICAO
	'Cod.Lugar'																, ; //DESCSPA
	'Loc. Code'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFF'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'TFF_FILIAL+TFF_PRODUT'													, ; //CHAVE
	'Produto'																, ; //DESCRICAO
	'Producto'																, ; //DESCSPA
	'Product'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+SB5TFF'															, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFF'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'TFF_FILIAL+TFF_FUNCAO'													, ; //CHAVE
	'Função'																, ; //DESCRICAO
	'Funcion'																, ; //DESCSPA
	'Function'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+SRJ'																, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFF'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'TFF_FILIAL+TFF_TURNO'													, ; //CHAVE
	'Turno'																	, ; //DESCRICAO
	'Turno'																	, ; //DESCSPA
	'Shift'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+SR6'																, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFF'																	, ; //INDICE
	'7'																		, ; //ORDEM
	'TFF_FILIAL+TFF_CARGO'													, ; //CHAVE
	'Cargo'																	, ; //DESCRICAO
	'Cargo'																	, ; //DESCSPA
	'Load'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+SQ3ABO'															, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFF'																	, ; //INDICE
	'8'																		, ; //ORDEM
	'TFF_FILIAL+DTOS(TFF_PERINI)+DTOS(TFF_PERFIM)'							, ; //CHAVE
	'Per. Inicio + Per. Final'												, ; //DESCRICAO
	'Per. Inicio + Per. Final'												, ; //DESCSPA
	'Start Period + End Period'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela TFG
//
aAdd( aSIX, { ;
	'TFG'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TFG_FILIAL+TFG_COD'													, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFG'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TFG_FILIAL+TFG_LOCAL'													, ; //CHAVE
	'Local'																	, ; //DESCRICAO
	'Lugar'																	, ; //DESCSPA
	'Location'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFG'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'TFG_FILIAL+TFG_CODPAI'													, ; //CHAVE
	'Codigo Pai'															, ; //DESCRICAO
	'Codigo Pai'															, ; //DESCSPA
	'Parent Code'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFG'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'TFG_FILIAL+TFG_PRODUT'													, ; //CHAVE
	'Produto'																, ; //DESCRICAO
	'Producto'																, ; //DESCSPA
	'Product'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela TFH
//
aAdd( aSIX, { ;
	'TFH'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TFH_FILIAL+TFH_COD'													, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFH'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TFH_FILIAL+TFH_LOCAL'													, ; //CHAVE
	'Local'																	, ; //DESCRICAO
	'Lugar'																	, ; //DESCSPA
	'Location'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+ABS'																, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFH'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'TFH_FILIAL+TFH_CODPAI'													, ; //CHAVE
	'Codigo Pai'															, ; //DESCRICAO
	'Cod.Princ.'															, ; //DESCSPA
	'Parent Code'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFH'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'TFH_FILIAL+TFH_PRODUT'													, ; //CHAVE
	'Produto'																, ; //DESCRICAO
	'Producto'																, ; //DESCSPA
	'Product'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+SB5TFH'															, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela TFL
//
aAdd( aSIX, { ;
	'TFL'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TFL_FILIAL+TFL_CODIGO'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFL'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TFL_FILIAL+TFL_CODPAI'													, ; //CHAVE
	'Orcamento'																, ; //DESCRICAO
	'Presupuesto'															, ; //DESCSPA
	'Quotation'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFL'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'TFL_FILIAL+TFL_LOCAL'													, ; //CHAVE
	'Local Atend.'															, ; //DESCRICAO
	'Lugar atenc.'															, ; //DESCSPA
	'Service Loc.'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFL'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'TFL_FILIAL+TFL_CONTRT+TFL_CONREV'										, ; //CHAVE
	'Nr. Contrato + Revisao'												, ; //DESCRICAO
	'No. Contrato + Revision'												, ; //DESCSPA
	'Contract No. + Review'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela TFQ
//
aAdd( aSIX, { ;
	'TFQ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TFQ_FILIAL+TFQ_CODIGO'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TFQ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TFQ_FILIAL+TFQ_ITMOV+TFQ_ITARMA+TFQ_STATUS'							, ; //CHAVE
	'Item Mov. + Armamento + Status'										, ; //DESCRICAO
	'Item mov. + Armamento + Estatus'										, ; //DESCSPA
	'Mvt. Item + Weapon + Status'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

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
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += "Ínicio da Atualização" + " SX6" + CRLF + CRLF

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'FS_GCTCOT'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Tipo Contrato para cotacao'											, ; //X6_DESCRIC
	'Tipo Contrato para cotizacion'											, ; //X6_DSCSPA
	'Contract type for quotation'											, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'001'																	, ; //X6_CONTEUD
	'001'																	, ; //X6_CONTSPA
	'001'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'FT_OCOOS'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Codigo da ocorrencia da OS gerada automaticamente'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'pela NF.'																, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'FT_TESFROT'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Codigo da TES que obriga a informacao do numero da'					, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'OS na entrada de NF.'													, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'FT_TPOSCT'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Tipo da ordem de servico gerado pelo Wizard de'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'implantacao de Contratos. Este parametro sera'							, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'responsavel por alimentar o campo tipo de OS'							, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'04'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'FT_USRTEC'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Codigo do usuario responsavel pela alocacao dos'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'tecnicos de manutencao/instalacao.'									, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'000000'																, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'FT_USRVIG'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Codigo do usuario responsavel pela alocacao dos'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'postos de trabalho.'													, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'000000'																, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_DREWORD'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Caminho onde estao localizados os arquivos .dot de'					, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'impressao de propostas e outros integrados com o'						, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'word - Todos especificos.'												, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'\dot\'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_FINATFN'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'"1" = Fluxo Caixa On-Line,"2" = Fluxo Caixa Off-Li'					, ; //X6_DESCRIC
	'"1" = Flujo Caja On-Line,"2" = Flujo Caja Off-Line'					, ; //X6_DSCSPA
	'"1" = On-Line Cash Flow, "2" = Off-Line Cash'							, ; //X6_DSCENG
	'ne'																	, ; //X6_DESC1
	'.'																		, ; //X6_DSCSPA1
	'Flow'																	, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	'1'																		, ; //X6_CONTSPA
	'1'																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0102'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0102'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0102'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'17'																	, ; //X6_CONTEUD
	'17'																	, ; //X6_CONTSPA
	'17'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0103'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0103'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0103'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'17'																	, ; //X6_CONTEUD
	'17'																	, ; //X6_CONTSPA
	'17'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0104'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'PR'																	, ; //X6_CONTEUD
	'PR'																	, ; //X6_CONTSPA
	'PR'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0104'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'PR'																	, ; //X6_CONTEUD
	'PR'																	, ; //X6_CONTSPA
	'PR'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0104'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'18'																	, ; //X6_CONTEUD
	'18'																	, ; //X6_CONTSPA
	'18'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0201'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0201'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0201'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'17'																	, ; //X6_CONTEUD
	'17'																	, ; //X6_CONTSPA
	'17'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0202'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'PR'																	, ; //X6_CONTEUD
	'PR'																	, ; //X6_CONTSPA
	'PR'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0202'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'PR'																	, ; //X6_CONTEUD
	'PR'																	, ; //X6_CONTSPA
	'PR'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0202'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'18'																	, ; //X6_CONTEUD
	'18'																	, ; //X6_CONTSPA
	'18'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0203'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0203'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0203'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'17'																	, ; //X6_CONTEUD
	'17'																	, ; //X6_CONTSPA
	'17'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0301'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0301'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0301'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'17'																	, ; //X6_CONTEUD
	'17'																	, ; //X6_CONTSPA
	'17'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0302'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0302'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0302'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'17'																	, ; //X6_CONTEUD
	'17'																	, ; //X6_CONTSPA
	'17'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0303'																	, ; //X6_FIL
	'MV_ESTADO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do estado da empresa usuaria do Sistema, pa-'					, ; //X6_DESCRIC
	'Abreviatura de la estado de la empresa usuaria'						, ; //X6_DSCSPA
	'State abbreviation referring to the system user'						, ; //X6_DSCENG
	'ra efeito de calculo de ICMS (7, 12 ou 18%).'							, ; //X6_DESC1
	'del sistema a efectos de calculo del ICMS'								, ; //X6_DSCSPA1
	'code, for the purpose of calculating the'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	'(7, 12 o 18%).'														, ; //X6_DSCSPA2
	'ICMS (7,12 OR 18%).'													, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0303'																	, ; //X6_FIL
	'MV_ESTATU'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Sigla do Estado para a qual a empresa efetua ven-'						, ; //X6_DESCRIC
	'Siglas de Provincias p/las cuales la empresa  vend'					, ; //X6_DSCSPA
	'Abbreviation of the state to which the company is'						, ; //X6_DSCENG
	']as. As siglas devem ser separadas por "#".'							, ; //X6_DESC1
	'efectua ventas, separadas por "#".'									, ; //X6_DSCSPA1
	'selling. Those must be separated by "#".'								, ; //X6_DSCENG1
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DESC2
	'Utlizado na validacao do Estado do Cliente.'							, ; //X6_DSCSPA2
	'Used to validate the Customer"s State.'								, ; //X6_DSCENG2
	'SC'																	, ; //X6_CONTEUD
	'SC'																	, ; //X6_CONTSPA
	'SC'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'0303'																	, ; //X6_FIL
	'MV_ICMPAD'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a aliquota de ICMS aplicada em  operacoes'					, ; //X6_DESCRIC
	'Informar la alicuota de ICMS aplicada en operacio-'					, ; //X6_DSCSPA
	'Inform the value added tax rate, applied in the'						, ; //X6_DSCENG
	'dentro do estado onde a empresa esta localizada.'						, ; //X6_DESC1
	'nes dentro de la provincia donde se localiza la'						, ; //X6_DSCSPA1
	'operation within the states, in which the company'						, ; //X6_DSCENG1
	'(17 ou 18) %'															, ; //X6_DESC2
	'empresa. (17 o 18) %'													, ; //X6_DSCSPA2
	'is localized (17 or 18%).'												, ; //X6_DSCENG2
	'17'																	, ; //X6_CONTEUD
	'17'																	, ; //X6_CONTSPA
	'17'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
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
		cTexto += "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [" + AllTrim( aSX6[nI][13] ) + "]"+ CRLF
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

	oProcess:IncRegua2( "Atualizando Arquivos (SX6)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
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
// Campo TFF_CARGO
//
aAdd( aSX7, { ;
	'TFF_CARGO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SQ3", 1, xFilial("SQ3")+M->TFF_CARGO, "Q3_DESCSUM")'		, ; //X7_REGRA
	'TFF_DCARGO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFF_DESCON
//
aAdd( aSX7, { ;
	'TFF_DESCON'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'(FwFldGet("TFF_QTDVEN")*FwFldGet("TFF_PRCVEN"))*(FwFldGet("TFF_DESCON")/100)', ; //X7_REGRA
	'TFF_VALDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFF_ESCALA
//
aAdd( aSX7, { ;
	'TFF_ESCALA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("TDW",1,xFilial("TDW")+M->TFF_ESCALA,"TDW_DESC")'			, ; //X7_REGRA
	'TFF_NOMESC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFF_FUNCAO
//
aAdd( aSX7, { ;
	'TFF_FUNCAO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SRJ", 1, xFilial("SRJ")+M->TFF_FUNCAO, "RJ_DESC")'			, ; //X7_REGRA
	'TFF_DFUNC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFF_PRCVEN
//
aAdd( aSX7, { ;
	'TFF_PRCVEN'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"(FwFldGet('TFF_QTDVEN')*FwFldGet('TFF_PRCVEN'))*(1-(FwFldGet('TFF_DESCON')/100))", ; //X7_REGRA
	'TFF_SUBTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFF_PRODUT
//
aAdd( aSX7, { ;
	'TFF_PRODUT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFF_PRODUT, "B1_DESC")'			, ; //X7_REGRA
	'TFF_DESCRI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFF_PRODUT)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'TFF_PRODUT'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFF_PRODUT, "B1_UM")'			, ; //X7_REGRA
	'TFF_UM'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFF_PRODUT)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'TFF_PRODUT'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFF_PRODUT, "B1_PRV1")'			, ; //X7_REGRA
	'TFF_PRCVEN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFF_PRODUT)'													} ) //X7_CONDIC

//
// Campo TFF_QTDVEN
//
aAdd( aSX7, { ;
	'TFF_QTDVEN'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"(FwFldGet('TFF_QTDVEN')*FwFldGet('TFF_PRCVEN'))*(1-(FwFldGet('TFF_DESCON')/100))", ; //X7_REGRA
	'TFF_SUBTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFF_SUBTOT
//
aAdd( aSX7, { ;
	'TFF_SUBTOT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'(FwFldGet(' + SIMPLES + 'TFF_QTDVEN' + SIMPLES + ')*FwFldGet(' + SIMPLES + 'TFF_PRCVEN' + SIMPLES + '))*(FwFldGet(' + DUPLAS  + 'TFF_DESCON' + DUPLAS  + ')/100)', ; //X7_REGRA
	'TFF_VALDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFF_TURNO
//
aAdd( aSX7, { ;
	'TFF_TURNO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"Posicione( 'SR6', 1, xFilial('SR6')+M->TFF_TURNO, 'R6_DESC' )"			, ; //X7_REGRA
	'TFF_DTURNO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFG_DESCON
//
aAdd( aSX7, { ;
	'TFG_DESCON'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'(FwFldGet(' + SIMPLES + 'TFG_QTDVEN' + SIMPLES + ')*FwFldGet(' + SIMPLES + 'TFG_PRCVEN' + SIMPLES + '))*(FwFldGet(' + DUPLAS  + 'TFG_DESCON' + DUPLAS  + ')/100)', ; //X7_REGRA
	'TFG_VALDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFG_PRCVEN
//
aAdd( aSX7, { ;
	'TFG_PRCVEN'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"(FwFldGet('TFG_QTDVEN')*FwFldGet('TFG_PRCVEN'))*(1-(FwFldGet('TFG_DESCON')/100))", ; //X7_REGRA
	'TFG_TOTAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFG_PRODUT
//
aAdd( aSX7, { ;
	'TFG_PRODUT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFG_PRODUT, "B1_DESC")'			, ; //X7_REGRA
	'TFG_DESCRI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFG_PRODUT)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'TFG_PRODUT'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFG_PRODUT, "B1_UM")'			, ; //X7_REGRA
	'TFG_UM'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFG_PRODUT)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'TFG_PRODUT'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFG_PRODUT, "B1_PRV1")'			, ; //X7_REGRA
	'TFG_PRCVEN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFG_PRODUT)'													} ) //X7_CONDIC

//
// Campo TFG_QTDVEN
//
aAdd( aSX7, { ;
	'TFG_QTDVEN'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"(FwFldGet('TFG_QTDVEN')*FwFldGet('TFG_PRCVEN'))*(1-(FwFldGet('TFG_DESCON')/100))", ; //X7_REGRA
	'TFG_TOTAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFG_TOTAL
//
aAdd( aSX7, { ;
	'TFG_TOTAL'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'(FwFldGet(' + SIMPLES + 'TFG_QTDVEN' + SIMPLES + ')*FwFldGet(' + SIMPLES + 'TFG_PRCVEN' + SIMPLES + '))*(FwFldGet(' + DUPLAS  + 'TFG_DESCON' + DUPLAS  + ')/100)', ; //X7_REGRA
	'TFG_VALDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFH_DESCON
//
aAdd( aSX7, { ;
	'TFH_DESCON'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'(FwFldGet(' + SIMPLES + 'TFH_QTDVEN' + SIMPLES + ')*FwFldGet(' + SIMPLES + 'TFH_PRCVEN' + SIMPLES + '))*(FwFldGet(' + DUPLAS  + 'TFH_DESCON' + DUPLAS  + ')/100)', ; //X7_REGRA
	'TFH_VALDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFH_PRCVEN
//
aAdd( aSX7, { ;
	'TFH_PRCVEN'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"(FwFldGet('TFH_QTDVEN')*FwFldGet('TFH_PRCVEN'))*(1-(FwFldGet('TFH_DESCON')/100))", ; //X7_REGRA
	'TFH_TOTAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFH_PRODUT
//
aAdd( aSX7, { ;
	'TFH_PRODUT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFH_PRODUT, "B1_DESC")'			, ; //X7_REGRA
	'TFH_DESCRI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->TFH_PRODUT)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'TFH_PRODUT'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFH_PRODUT, "B1_UM")'			, ; //X7_REGRA
	'TFH_UM'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->TFH_PRODUT)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'TFH_PRODUT'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'Posicione("SB1", 1, xFilial("SB1")+M->TFH_PRODUT, "B1_PRV1")'			, ; //X7_REGRA
	'TFH_PRCVEN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->TFH_PRODUT)'													} ) //X7_CONDIC

//
// Campo TFH_QTDVEN
//
aAdd( aSX7, { ;
	'TFH_QTDVEN'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"(FwFldGet('TFH_QTDVEN')*FwFldGet('TFH_PRCVEN'))*(1-(FwFldGet('TFH_DESCON')/100))", ; //X7_REGRA
	'TFH_TOTAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFH_TOTAL
//
aAdd( aSX7, { ;
	'TFH_TOTAL'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'(FwFldGet(' + SIMPLES + 'TFH_QTDVEN' + SIMPLES + ')*FwFldGet(' + SIMPLES + 'TFH_PRCVEN' + SIMPLES + '))*(FwFldGet(' + DUPLAS  + 'TFH_DESCON' + DUPLAS  + ')/100)', ; //X7_REGRA
	'TFH_VALDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFL_LOCAL
//
aAdd( aSX7, { ;
	'TFL_LOCAL'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("ABS", 1, xFilial("ABS")+M->TFL_LOCAL, "ABS_DESCRI")'		, ; //X7_REGRA
	'TFL_DESLOC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFL_LOCAL)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'TFL_LOCAL'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'Posicione("ABS", 1, xFilial("ABS")+M->TFL_LOCAL, "ABS_MUNIC")'			, ; //X7_REGRA
	'TFL_MUNIC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFL_LOCAL)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'TFL_LOCAL'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'Posicione("ABS", 1, xFilial("ABS")+M->TFL_LOCAL, "ABS_ESTADO")'		, ; //X7_REGRA
	'TFL_ESTADO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!EMPTY(M->TFL_LOCAL)'													} ) //X7_CONDIC

//
// Campo TFL_TOTLE
//
aAdd( aSX7, { ;
	'TFL_TOTLE'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'FwFldGet("TFL_TOTRH")+FwFldGet("TFL_TOTMI")+FwFldGet("TFL_TOTMC")+FwFldGet("TFL_TOTLE")', ; //X7_REGRA
	'TFL_TOTAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFL_TOTMC
//
aAdd( aSX7, { ;
	'TFL_TOTMC'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'FwFldGet("TFL_TOTRH")+FwFldGet("TFL_TOTMI")+FwFldGet("TFL_TOTMC")+FwFldGet("TFL_TOTLE")', ; //X7_REGRA
	'TFL_TOTAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFL_TOTMI
//
aAdd( aSX7, { ;
	'TFL_TOTMI'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'FwFldGet("TFL_TOTRH")+FwFldGet("TFL_TOTMI")+FwFldGet("TFL_TOTMC")+FwFldGet("TFL_TOTLE")', ; //X7_REGRA
	'TFL_TOTAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'2'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TFL_TOTRH
//
aAdd( aSX7, { ;
	'TFL_TOTRH'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'FwFldGet("TFL_TOTRH")+FwFldGet("TFL_TOTMI")+FwFldGet("TFL_TOTMC")+FwFldGet("TFL_TOTLE")', ; //X7_REGRA
	'TFL_TOTAL'																, ; //X7_CDOMIN
	''																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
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
	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

RestArea( aAreaSX3 )

cTexto += CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Pastas

@author TOTVS Protheus
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local lAlterou  := .F.

cTexto  += "Ínicio da Atualização" + " SXA" + CRLF + CRLF

aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", ;
             "XA_DESCENG", "XA_PROPRI" , "XA_AGRUP"  , "XA_TIPO"     }

//
// Tabela TFQ
//
aAdd( aSXA, { ;
	'TFQ'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Cadastral'																, ; //XA_DESCRIC
	'De registro'															, ; //XA_DESCSPA
	'Files'																	, ; //XA_DESCENG
	'S'																		, ; //XA_PROPRI
	''																		, ; //XA_AGRUP
	''																		} ) //XA_TIPO

aAdd( aSXA, { ;
	'TFQ'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Manutenção'															, ; //XA_DESCRIC
	'Mantenimiento'															, ; //XA_DESCSPA
	'Maintenance'															, ; //XA_DESCENG
	'S'																		, ; //XA_PROPRI
	''																		, ; //XA_AGRUP
	''																		} ) //XA_TIPO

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

		lAlterou := .F.

		While !SXA->( EOF() ).AND.  SXA->( XA_ALIAS + XA_ORDEM ) == aSXA[nI][1] + aSXA[nI][2]

			If 	SXA->XA_AGRUP == aSXA[nI][7]
				lAlterou := .T.
				RecLock( "SXA", .T. )
				For nJ := 1 To Len( aSXA[nI] )
					If FieldPos( aEstrut[nJ] ) > 0
						FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()
			EndIf

			SXA->( dbSkip() )

		End

		If lAlterou
			cTexto += "Foi incluída a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] + CRLF
		EndIf

		oProcess:IncRegua2( "Atualizando Arquivos (SXA)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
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
// Domínio TFF
//
aAdd( aSX9, { ;
	'TFF'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'ABP'																	, ; //X9_CDOM
	'TFF_COD'																, ; //X9_EXPDOM
	'ABP_ITRH'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'TFF'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'TFG'																	, ; //X9_CDOM
	'TFF_COD'																, ; //X9_EXPDOM
	'TFG_CODPAI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'TFF'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'TFH'																	, ; //X9_CDOM
	'TFF_COD'																, ; //X9_EXPDOM
	'TFH_CODPAI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Domínio TFL
//
aAdd( aSX9, { ;
	'TFL'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'TFF'																	, ; //X9_CDOM
	'TFL_CODIGO'															, ; //X9_EXPDOM
	'TFF_CODPAI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'TFL'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'TFI'																	, ; //X9_CDOM
	'TFL_CODIGO'															, ; //X9_EXPDOM
	'TFI_CODPAI'															, ; //X9_EXPCDOM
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

		cTexto += "Foi incluído o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela ABQ
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'System Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema.' )

PutHelp( "PABQ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do Contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Contract Number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del Contrato.' )

PutHelp( "PABQ_CONTRT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_CONTRT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Item.' )
aHlpEng := {}
aAdd( aHlpEng, 'Item.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Item.' )

PutHelp( "PABQ_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_ITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Produto utilizado para alocação deste' )
aAdd( aHlpPor, 'recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Product used to allocate this resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Producto utilizado para asignacion de' )
aAdd( aHlpSpa, 'este recurso.' )

PutHelp( "PABQ_PRODUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_PRODUT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se o produto será enviado ao' )
aAdd( aHlpPor, 'cliente uma única vez (Material' )
aAdd( aHlpPor, 'Operacional), periodicamente (Mensal),' )
aAdd( aHlpPor, 'ou conforme a demanda do cliente' )
aAdd( aHlpPor, '(Demanda).' )
aHlpEng := {}
aAdd( aHlpEng, 'Defines if the product is sent to the' )
aAdd( aHlpEng, 'customer only once (Operating Material),' )
aAdd( aHlpEng, 'periodically (Monthly), or according to' )
aAdd( aHlpEng, 'the customer demand (Demand).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Define si el producto se enviara al' )
aAdd( aHlpSpa, 'cliente una unica vez (Material' )
aAdd( aHlpSpa, 'Operativo), periodicamente (Mensual) o' )
aAdd( aHlpSpa, 'segun la demanda del cliente (Demanda).' )

PutHelp( "PABQ_TPPROD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_TPPROD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define qual o tipo de recurso (Humano)' )
aAdd( aHlpPor, 'que será utilizado na alocação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Defines the resource type (Human) to be' )
aAdd( aHlpEng, 'used in the allocation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Define que tipo de recurso (Humano) que' )
aAdd( aHlpSpa, 'sera utilizado en la asignacion.' )

PutHelp( "PABQ_TPREC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_TPREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cargo que será utilizado para alocação' )
aAdd( aHlpPor, 'do recurso humano.' )
aHlpEng := {}
aAdd( aHlpEng, 'Position to be used to allocate the' )
aAdd( aHlpEng, 'human resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cargo que sera utilizado para asignacion' )
aAdd( aHlpSpa, 'del recurso humano.' )

PutHelp( "PABQ_CARGO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_CARGO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do cargo que será utilizado' )
aAdd( aHlpPor, 'para alocação do recurso humano.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of position to be used to' )
aAdd( aHlpEng, 'allocation the human resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del cargo que sera utilizado' )
aAdd( aHlpSpa, 'para asignacion del recurso humano.' )

PutHelp( "PABQ_DCARGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_DCARGO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Função que será utilizada para alocação' )
aAdd( aHlpPor, 'do recurso humano.' )
aHlpEng := {}
aAdd( aHlpEng, 'Function to be used to allocate the' )
aAdd( aHlpEng, 'human resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Funcion que sera utilizada para' )
aAdd( aHlpSpa, 'asignacion del recurso humano.' )

PutHelp( "PABQ_FUNCAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_FUNCAO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da função que será utilizada' )
aAdd( aHlpPor, 'para alocação do recurso humano.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of function to be used to' )
aAdd( aHlpEng, 'allocate the human resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la funcion que sera' )
aAdd( aHlpSpa, 'utilizada para asignacion del recurso' )
aAdd( aHlpSpa, 'humano.' )

PutHelp( "PABQ_DFUNC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_DFUNC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Período inicial da alocação deste' )
aAdd( aHlpPor, 'recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Initial period to allocate this' )
aAdd( aHlpEng, 'resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Periodo inicial de asignacion de este' )
aAdd( aHlpSpa, 'recurso.' )

PutHelp( "PABQ_PERINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_PERINI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Período final da alocação deste recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Final period to allocate this resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Periodo final de asignacion de este' )
aAdd( aHlpSpa, 'recurso.' )

PutHelp( "PABQ_PERFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_PERFIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Turno de trabalho que será utilizado' )
aAdd( aHlpPor, 'para alocação deste recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Work shift to be used to allocate this' )
aAdd( aHlpEng, 'resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Turno de trabajo que sera utilizado para' )
aAdd( aHlpSpa, 'asignacion de este recurso.' )

PutHelp( "PABQ_TURNO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_TURNO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do turno de trabalho que será' )
aAdd( aHlpPor, 'utilizado para alocação deste recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of work shift to be used to' )
aAdd( aHlpEng, 'allocate this resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del turno de trabajo que' )
aAdd( aHlpSpa, 'sera utilizado para asignacion de este' )
aAdd( aHlpSpa, 'recurso.' )

PutHelp( "PABQ_DTURNO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_DTURNO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horas estimada para alocação deste' )
aAdd( aHlpPor, 'recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Estimated hours to allocate this' )
aAdd( aHlpEng, 'resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horas estimadas para asignacion de este' )
aAdd( aHlpSpa, 'recurso.' )

PutHelp( "PABQ_HRSEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_HRSEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Fator de multiplicação pelo total de' )
aAdd( aHlpPor, 'horas estimada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Factor of multiplication by total of' )
aAdd( aHlpEng, 'estimated hours.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Factor de multiplicacion por el total de' )
aAdd( aHlpSpa, 'horas estimada.' )

PutHelp( "PABQ_FATOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_FATOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Total de horas que será alocada para' )
aAdd( aHlpPor, 'este recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Total of hours to be allocated for this' )
aAdd( aHlpEng, 'resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Total de horas no sera asignada para' )
aAdd( aHlpSpa, 'este recurso.' )

PutHelp( "PABQ_TOTAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_TOTAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo de horas para alocar este recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Balance of hours to allocate for this' )
aAdd( aHlpEng, 'resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Saldo de horas para asignar este' )
aAdd( aHlpSpa, 'recurso.' )

PutHelp( "PABQ_SALDO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_SALDO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Origem do registro de configuração de' )
aAdd( aHlpPor, 'alocação' )
aHlpEng := {}
aAdd( aHlpEng, 'Registration Origin from Allocation' )
aAdd( aHlpEng, 'Configuration' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Origen del registro de configuracion de' )
aAdd( aHlpSpa, 'asignacion' )

PutHelp( "PABQ_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Relacionamento com Recursos Humanos' )
aHlpEng := {}
aAdd( aHlpEng, 'Relationship with Human Resources' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Relacion con Recursos Humanos' )

PutHelp( "PABQ_CODTFF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_CODTFF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Relacionamento com Local de Atendimento' )
aHlpEng := {}
aAdd( aHlpEng, 'Relationship with Service Location' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Relacionar con Lugar de Atencion' )

PutHelp( "PABQ_LOCAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_LOCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define o número de horas que' )
aAdd( aHlpPor, 'não será cobrado das alocações' )
aAdd( aHlpPor, 'relacionadas com este item.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PABQ_HRNCOB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_HRNCOB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial da Configuração' )
aAdd( aHlpPor, 'do Recursos Humanos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PABQ_FILTFF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "ABQ_FILTFF" + CRLF

//
// Helps Tabela TCV
//
aHlpPor := {}
aAdd( aHlpPor, 'Código da Apuração' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PTCV_NUMAPU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TCV_NUMAPU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do pedido' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PTCV_NUMPED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TCV_NUMPED" + CRLF

//
// Helps Tabela TFF
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'System Branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PTFF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código de recursos humanos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Human Resources Code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de recursos humanos.' )

PutHelp( "PTFF_COD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_COD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do Item do produto de recursos' )
aAdd( aHlpPor, 'humanos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Item number of human resources product.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del item del producto de recursos' )
aAdd( aHlpSpa, 'humanos.' )

PutHelp( "PTFF_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_ITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Produto.' )
aHlpEng := {}
aAdd( aHlpEng, 'Product Code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del producto.' )

PutHelp( "PTFF_PRODUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_PRODUT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Produto.' )
aHlpEng := {}
aAdd( aHlpEng, 'Product Description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del producto.' )

PutHelp( "PTFF_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_DESCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com Unidade de Medida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the unit of measurement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con unidad de medida.' )

PutHelp( "PTFF_UM    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_UM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a quantidade de venda.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the sales amount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la cantidad de venta.' )

PutHelp( "PTFF_QTDVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_QTDVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com Valor Unitário do Recurso' )
aAdd( aHlpPor, 'para Venda.' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete with unit value of sales' )
aAdd( aHlpEng, 'resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el Valor unitario del' )
aAdd( aHlpSpa, 'recurso para venta.' )

PutHelp( "PTFF_PRCVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_PRCVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Multiplicação de Preço Unitário x' )
aAdd( aHlpPor, 'Quantidade de Recursos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Unit Price x Amount of Resources' )
aAdd( aHlpEng, 'Multiplication.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Multiplicacion de Precio Unitario vs' )
aAdd( aHlpSpa, 'Cantidad de Recursos.' )

PutHelp( "PTFF_SUBTOT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_SUBTOT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Soma dos valores de Material de' )
aAdd( aHlpPor, 'implantação vinculado a este item de RH.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sum of values of Material' )
aAdd( aHlpEng, 'implementation linked to this HR item.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Suma de los valores de Material de' )
aAdd( aHlpSpa, 'implementacion vinculado a este item de' )
aAdd( aHlpSpa, 'RRHH.' )

PutHelp( "PTFF_TOTMI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_TOTMI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Soma dos valores de Material de consumo' )
aAdd( aHlpPor, 'vinculado a este item de RH.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sum of values of Material consumption' )
aAdd( aHlpEng, 'linked to this HR item.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Suma de los valores de Material de' )
aAdd( aHlpSpa, 'consumo vinculado a este item de RRHH.' )

PutHelp( "PTFF_TOTMC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_TOTMC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Soma dos materiais (Implantação e' )
aAdd( aHlpPor, 'Consumo) com a multiplicação da' )
aAdd( aHlpPor, 'quantidade pelo valor unitário do' )
aAdd( aHlpPor, 'recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sum of materials (implementation and' )
aAdd( aHlpEng, 'Consumption) with the multiplication of' )
aAdd( aHlpEng, 'quantity by resource unit value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Suma de los materiales (Implementacion' )
aAdd( aHlpSpa, 'y Consumo) con la multiplicacion de la' )
aAdd( aHlpSpa, 'cantidad por el valor unitario del' )
aAdd( aHlpSpa, 'recurso.' )

PutHelp( "PTFF_TOTAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_TOTAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do local de atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of service location.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del lugar de atencion.' )

PutHelp( "PTFF_LOCAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_LOCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o período inicial da' )
aAdd( aHlpPor, 'alocação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the allocation start period.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el periodo inicial de la' )
aAdd( aHlpSpa, 'asignacion.' )

PutHelp( "PTFF_PERINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_PERINI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o período final da' )
aAdd( aHlpPor, 'alocação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the allocation end period.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el periodo final de la' )
aAdd( aHlpSpa, 'asignacion.' )

PutHelp( "PTFF_PERFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_PERFIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a hora inicial da alocação' )
aAdd( aHlpPor, 'do recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out start time resource allocation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la hora inicial de la' )
aAdd( aHlpSpa, 'asignacion del recurso.' )

PutHelp( "PTFF_HORAIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_HORAIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a hora final da alocação' )
aAdd( aHlpPor, 'do recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out end time resource allocation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la hora final de la' )
aAdd( aHlpSpa, 'asignacion del recurso.' )

PutHelp( "PTFF_HORAFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_HORAFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o código da função do' )
aAdd( aHlpPor, 'recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out resource function code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el codigo de la funcion del' )
aAdd( aHlpSpa, 'recurso.' )

PutHelp( "PTFF_FUNCAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_FUNCAO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com descrição da função do' )
aAdd( aHlpPor, 'recurso.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out resource function description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la descripcion de la' )
aAdd( aHlpSpa, 'funcion del recurso.' )

PutHelp( "PTFF_DFUNC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_DFUNC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o Código do Turno.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out shift code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el codigo del turno.' )

PutHelp( "PTFF_TURNO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_TURNO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com descrição do turno.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out shift description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la descripcion del turno.' )

PutHelp( "PTFF_DTURNO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_DTURNO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do cargo a ser utilizado para' )
aAdd( aHlpPor, 'alocação dos recursos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Position code to be used for resource' )
aAdd( aHlpEng, 'allocation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del cargo que se utilizara para' )
aAdd( aHlpSpa, 'asignacion de los recursos.' )

PutHelp( "PTFF_CARGO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_CARGO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do cargo' )
aHlpEng := {}
aAdd( aHlpEng, 'Position description' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del cargo' )

PutHelp( "PTFF_DCARGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_DCARGO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de desconto para o valor de' )
aAdd( aHlpPor, 'RH (Preço Unitário x Quantidade de' )
aAdd( aHlpPor, 'Recursos).' )
aHlpEng := {}
aAdd( aHlpEng, 'Discount percentage for HR value (Unit' )
aAdd( aHlpEng, 'Price x Amount Resources).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de descuento para el valor' )
aAdd( aHlpSpa, 'de RRHH (Precio unitario vs. Cantidad de' )
aAdd( aHlpSpa, 'recursos).' )

PutHelp( "PTFF_DESCON", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_DESCON" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Desconto do Recurso com Base no' )
aAdd( aHlpPor, 'Percentual Informado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Resource discount value based on entered' )
aAdd( aHlpEng, 'percentage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del descuento del recurso con base' )
aAdd( aHlpSpa, 'en el porcentaje informado.' )

PutHelp( "PTFF_VALDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_VALDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Chave do relacionamento com orçamento e' )
aAdd( aHlpPor, 'local de atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Relationship key with budget and service' )
aAdd( aHlpEng, 'location.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clave de la relacion con presupuesto y' )
aAdd( aHlpSpa, 'local de atención.' )

PutHelp( "PTFF_CODPAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_CODPAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do contrato' )
aHlpEng := {}
aAdd( aHlpEng, 'Contract number' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del contrato.' )

PutHelp( "PTFF_CONTRT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_CONTRT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Seuqencia da Revisao' )
aHlpEng := {}
aAdd( aHlpEng, 'Review Sequence' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia de la Revision' )

PutHelp( "PTFF_CONREV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_CONREV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Memória de cálculo da planilha.' )
aHlpEng := {}
aAdd( aHlpEng, 'Spreadsheet calculation memory.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Memoria de calculo de la planilla.' )

PutHelp( "PTFF_CALCMD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_CALCMD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código registro substituto' )
aHlpEng := {}
aAdd( aHlpEng, 'Replacement registration code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo registro sustituto' )

PutHelp( "PTFF_CODSUB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_CODSUB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se a cobrança ao cliente ocorrerá' )
aAdd( aHlpPor, 'pelo contrato e portanto na' )
aAdd( aHlpPor, 'apuração/medição ou por fora.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PTFF_COBCTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFF_COBCTR" + CRLF

//
// Helps Tabela TFG
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'System Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema.' )

PutHelp( "PTFG_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código dos recursos de materiais de' )
aAdd( aHlpPor, 'implantação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of material implementation' )
aAdd( aHlpEng, 'resources.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de los recursos de materiales de' )
aAdd( aHlpSpa, 'implantacion.' )

PutHelp( "PTFG_COD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_COD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Local de Atendimento para' )
aAdd( aHlpPor, 'envio/utilização dos materiais de' )
aAdd( aHlpPor, 'implantação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Service Location for sending/usage of' )
aAdd( aHlpEng, 'implementation materials.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Local de atencion para' )
aAdd( aHlpSpa, 'envio/utilizacion de los materiales de' )
aAdd( aHlpSpa, 'implantacion.' )

PutHelp( "PTFG_LOCAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_LOCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do Item do produto do material de' )
aAdd( aHlpPor, 'implantação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Item number of implementation material' )
aAdd( aHlpEng, 'product.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del item del producto del' )
aAdd( aHlpSpa, 'material de implantacion.' )

PutHelp( "PTFG_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_ITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Produto para utilização na forma de' )
aAdd( aHlpPor, 'material de implantação. Necessário' )
aAdd( aHlpPor, 'realizar a configuração na tabela SB5.' )
aHlpEng := {}
aAdd( aHlpEng, 'Product for usage as implementation' )
aAdd( aHlpEng, 'material. It is necessary setup on table' )
aAdd( aHlpEng, 'SB5.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Producto para utilizacion en la forma' )
aAdd( aHlpSpa, 'de material de implantacion. Es' )
aAdd( aHlpSpa, 'necesario realizar la configuracion en' )
aAdd( aHlpSpa, 'la tabla SB5.' )

PutHelp( "PTFG_PRODUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_PRODUT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do produto para uso como' )
aAdd( aHlpPor, 'material de implantação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Product description for usage as' )
aAdd( aHlpEng, 'implementation material.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del producto para uso como' )
aAdd( aHlpSpa, 'material de implantacion.' )

PutHelp( "PTFG_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_DESCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com unidade de medida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the unit of measurement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la unidad de medida.' )

PutHelp( "PTFG_UM    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_UM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a quantidade de venda.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the sales amount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la cantidad de venta.' )

PutHelp( "PTFG_QTDVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_QTDVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com Valor Unitário do Recurso' )
aAdd( aHlpPor, 'para Venda.' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete with unit value of sales' )
aAdd( aHlpEng, 'resource.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el Valor unitario del' )
aAdd( aHlpSpa, 'recurso para venta.' )

PutHelp( "PTFG_PRCVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_PRCVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com Período Inicial de' )
aAdd( aHlpPor, 'Alocação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the allocation start period.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el Periodo inicial de' )
aAdd( aHlpSpa, 'asignacion.' )

PutHelp( "PTFG_PERINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_PERINI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o período final de' )
aAdd( aHlpPor, 'alocação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the allocation end period.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el periodo final de la' )
aAdd( aHlpSpa, 'asignacion.' )

PutHelp( "PTFG_PERFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_PERFIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Multiplicação entre o valor unitário e a' )
aAdd( aHlpPor, 'quantidade.' )
aHlpEng := {}
aAdd( aHlpEng, 'Multiplication between unit value and' )
aAdd( aHlpEng, 'quantity.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Multiplicacion entre el valor unitario y' )
aAdd( aHlpSpa, 'la cantidad.' )

PutHelp( "PTFG_TOTAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_TOTAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o Percentual de Desconto' )
aAdd( aHlpPor, 'Padrão.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out standard discount percentage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el porcentaje de descuento' )
aAdd( aHlpSpa, 'estandar.' )

PutHelp( "PTFG_DESCON", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_DESCON" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Desconto do Recurso com Base no' )
aAdd( aHlpPor, 'Percentual Informado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Resource discount value based on entered' )
aAdd( aHlpEng, 'percentage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del descuento del recurso con base' )
aAdd( aHlpSpa, 'en el porcentaje informado.' )

PutHelp( "PTFG_VALDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_VALDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de saída do material de' )
aAdd( aHlpPor, 'implantação (será utilizado na NF de' )
aAdd( aHlpPor, 'saída dos materiais).' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of material exit from' )
aAdd( aHlpEng, 'implementation (will be used on outbound' )
aAdd( aHlpEng, 'material invoice).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de salida del material de' )
aAdd( aHlpSpa, 'implementacion (se utilizara en la' )
aAdd( aHlpSpa, 'Factura de salida de los materiales).' )

PutHelp( "PTFG_TES   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_TES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do item de RH associado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Associated HR item code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del item de RH asociado.' )

PutHelp( "PTFG_CODPAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_CODPAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo do item de material de' )
aAdd( aHlpPor, 'implantação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Balance of material item implementation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Saldo del item de material de' )
aAdd( aHlpSpa, 'implementacion.' )

PutHelp( "PTFG_SLD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_SLD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código registro substituto' )
aHlpEng := {}
aAdd( aHlpEng, 'Replacement registration code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo registro sustituto' )

PutHelp( "PTFG_CODSUB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_CODSUB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se a cobrança ao cliente ocorrerá' )
aAdd( aHlpPor, 'pelo contrato e portanto na' )
aAdd( aHlpPor, 'apuração/medição ou por fora.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PTFG_COBCTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFG_COBCTR" + CRLF

//
// Helps Tabela TFH
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'System Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema.' )

PutHelp( "PTFH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do material de consumo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of consumption material.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del material de consumo.' )

PutHelp( "PTFH_COD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_COD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o Código do Local de' )
aAdd( aHlpPor, 'Atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates Service Location Code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el Codigo del lugar de' )
aAdd( aHlpSpa, 'atencion.' )

PutHelp( "PTFH_LOCAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_LOCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do Item do produto do material de' )
aAdd( aHlpPor, 'consumo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Item number of consumption material' )
aAdd( aHlpEng, 'product.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del item del producto del' )
aAdd( aHlpSpa, 'material de consumo.' )

PutHelp( "PTFH_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_ITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do produto para uso como' )
aAdd( aHlpPor, 'material de consumo na alocação de' )
aAdd( aHlpPor, 'recurso humano. Necessário a' )
aAdd( aHlpPor, 'configuração no complemento de produtos' )
aAdd( aHlpPor, '(SB5).' )
aHlpEng := {}
aAdd( aHlpEng, 'Product code for usage as consumption' )
aAdd( aHlpEng, 'material on the allocation of human' )
aAdd( aHlpEng, 'resources. Necessary configuration on' )
aAdd( aHlpEng, 'product complement (SB5).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del producto para uso como' )
aAdd( aHlpSpa, 'material de consumo en la asignacion de' )
aAdd( aHlpSpa, 'recurso humano. Es necesaria la' )
aAdd( aHlpSpa, 'configuracion en el complemento de' )
aAdd( aHlpSpa, 'productos (SB5).' )

PutHelp( "PTFH_PRODUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_PRODUT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a Descrição do Produto.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out product description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la descripcion del' )
aAdd( aHlpSpa, 'producto.' )

PutHelp( "PTFH_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_DESCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a unidade de medida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the unit of measurement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la unidad de medida.' )

PutHelp( "PTFH_UM    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_UM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a Quantidade de Venda.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out the sales amount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con la cantidad de venta.' )

PutHelp( "PTFH_QTDVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_QTDVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com Valor Unitário do Recurso' )
aAdd( aHlpPor, 'para Venda' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete with unit value of sales' )
aAdd( aHlpEng, 'resource' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el Valor unitario del' )
aAdd( aHlpSpa, 'recurso para venta.' )

PutHelp( "PTFH_PRCVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_PRCVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de início do envio/cobrança do' )
aAdd( aHlpPor, 'material.' )
aHlpEng := {}
aAdd( aHlpEng, 'Start date for goods sending/charging.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha inicial del envio/cobranza del' )
aAdd( aHlpSpa, 'material.' )

PutHelp( "PTFH_PERINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_PERINI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de final de envio/cobrança de' )
aAdd( aHlpPor, 'material.' )
aHlpEng := {}
aAdd( aHlpEng, 'End date for goods sending/charging.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de final de envio/cobranza de' )
aAdd( aHlpSpa, 'material.' )

PutHelp( "PTFH_PERFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_PERFIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor total do item de material de' )
aAdd( aHlpPor, 'consumo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Total material item consumption.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor total del item de material de' )
aAdd( aHlpSpa, 'consumo.' )

PutHelp( "PTFH_TOTAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_TOTAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o Percentual de Desconto' )
aAdd( aHlpPor, 'Padrão.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out standard discount percentage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Complete con el porcentaje de descuento' )
aAdd( aHlpSpa, 'estandar.' )

PutHelp( "PTFH_DESCON", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_DESCON" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Desconto do Recurso com Base no' )
aAdd( aHlpPor, 'Percentual Informado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Resource discount value based on entered' )
aAdd( aHlpEng, 'percentage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del descuento del recurso con base' )
aAdd( aHlpSpa, 'en el porcentaje informado.' )

PutHelp( "PTFH_VALDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_VALDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Saída para utilização no item da' )
aAdd( aHlpPor, 'Nota Fiscal de envio dos produtos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of exit for item usage on invoice' )
aAdd( aHlpEng, 'item for sending products.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de Salida para utilizacion en el' )
aAdd( aHlpSpa, 'item de la Factura de envio de los' )
aAdd( aHlpSpa, 'productos.' )

PutHelp( "PTFH_TES   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_TES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Item de RH com o qual está' )
aAdd( aHlpPor, 'vinculado este material de consumo.' )
aHlpEng := {}
aAdd( aHlpEng, 'HR item code with which the consumption' )
aAdd( aHlpEng, 'material is linked to.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Item de RRHH con el cual' )
aAdd( aHlpSpa, 'esta vinculado este material de consumo.' )

PutHelp( "PTFH_CODPAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_CODPAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo do item de material de consumo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Balance of material item consumption.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Saldo del item de material de consumo.' )

PutHelp( "PTFH_SLD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_SLD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código registro substituto' )
aHlpEng := {}
aAdd( aHlpEng, 'Replacement registration code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo registro sustituto' )

PutHelp( "PTFH_CODSUB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_CODSUB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se a cobrança ao cliente ocorrerá' )
aAdd( aHlpPor, 'pelo contrato e portanto na' )
aAdd( aHlpPor, 'apuração/medição ou por fora.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PTFH_COBCTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFH_COBCTR" + CRLF

//
// Helps Tabela TFL
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'System Branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del Sistema' )

PutHelp( "PTFL_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código de Amarração do Orçamento x Local' )
aAdd( aHlpPor, 'de Atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Budget collection code X service' )
aAdd( aHlpEng, 'Location.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de Vinculacion del Presupuesto vs' )
aAdd( aHlpSpa, 'Local de Atencion.' )

PutHelp( "PTFL_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_CODIGO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Local de Atendimento onde será realizada' )
aAdd( aHlpPor, 'a Prestação de Serviços.' )
aHlpEng := {}
aAdd( aHlpEng, 'Service location where service Providing' )
aAdd( aHlpEng, 'will take place.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Local de Atencion donde se realizara la' )
aAdd( aHlpSpa, 'Prestacion de Servicios.' )

PutHelp( "PTFL_LOCAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_LOCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Local de Atendimento onde' )
aAdd( aHlpPor, 'será realizada a Prestação de Serviços.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of the service location' )
aAdd( aHlpEng, 'where service Providing will take place.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Local de Atencion donde' )
aAdd( aHlpSpa, 'se realizara la Prestacion de Servicios.' )

PutHelp( "PTFL_DESLOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_DESLOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o Município do Local de' )
aAdd( aHlpPor, 'Atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete with the city of service' )
aAdd( aHlpEng, 'location..' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Completar el Municipio del Local de' )
aAdd( aHlpSpa, 'Atencion.' )

PutHelp( "PTFL_MUNIC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_MUNIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com o Estado do Local de' )
aAdd( aHlpPor, 'Atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete with the state of service' )
aAdd( aHlpEng, 'location.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Completar con el Estado del Local de' )
aAdd( aHlpSpa, 'Atencion.' )

PutHelp( "PTFL_ESTADO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_ESTADO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a Data de Inicio da' )
aAdd( aHlpPor, 'Vigência do Contrato para o Local de' )
aAdd( aHlpPor, 'Atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete with the start validity date of' )
aAdd( aHlpEng, 'the Contract for Local Service.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Completar con la Fecha de Inicio de la' )
aAdd( aHlpSpa, 'Vigencia del Contrato para el Local de' )
aAdd( aHlpSpa, 'Atencion.' )

PutHelp( "PTFL_DTINI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_DTINI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com a Data Final da Vigência' )
aAdd( aHlpPor, 'do Contrato para o Local de Atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete with the end validity date of' )
aAdd( aHlpEng, 'the Contract for Local Service.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Completar con la Fecha Final de la' )
aAdd( aHlpSpa, 'Vigencia del Contrato para el Local de' )
aAdd( aHlpSpa, 'Atencion.' )

PutHelp( "PTFL_DTFIM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_DTFIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor total dos itens considerando os' )
aAdd( aHlpPor, 'Recursos Humanos. Considera somente' )
aAdd( aHlpPor, 'pessoas.' )
aHlpEng := {}
aAdd( aHlpEng, 'Total value of items considering Human' )
aAdd( aHlpEng, 'Resources. Consider only people.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor total de los items considerando' )
aAdd( aHlpSpa, 'losRecursos Humanos. Considera' )
aAdd( aHlpSpa, 'solamentepersonas.' )

PutHelp( "PTFL_TOTRH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_TOTRH" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Total dos itens de material de' )
aAdd( aHlpPor, 'implantação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Total material items implementation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Total de los items de material de' )
aAdd( aHlpSpa, 'implementacion.' )

PutHelp( "PTFL_TOTMI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_TOTMI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Total dos itens de material de consumo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Total material items consumption.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Total de los items de material de' )
aAdd( aHlpSpa, 'consumo.' )

PutHelp( "PTFL_TOTMC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_TOTMC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Total dos itens de locação de' )
aAdd( aHlpPor, 'Equipamento' )
aHlpEng := {}
aAdd( aHlpEng, 'Total items Equipment Rent' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Total de los items de arrendamiento de' )
aAdd( aHlpSpa, 'Equipo' )

PutHelp( "PTFL_TOTLE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_TOTLE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Orçamento para o local de' )
aAdd( aHlpPor, 'atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Budget Value for service location.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del Presupuesto para el local de' )
aAdd( aHlpSpa, 'atencion.' )

PutHelp( "PTFL_TOTAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_TOTAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do orçamento para relacionamento' )
aAdd( aHlpPor, 'com o local de atendimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Budget Number for relationship with the' )
aAdd( aHlpEng, 'service location.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del presupuesto para relacion el' )
aAdd( aHlpSpa, 'local de atencion.' )

PutHelp( "PTFL_CODPAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_CODPAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da Planilha.' )
aHlpEng := {}
aAdd( aHlpEng, 'Worksheet Number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la Planilla.' )

PutHelp( "PTFL_PLAN  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_PLAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Item de Recurso Humano na planilha.' )
aHlpEng := {}
aAdd( aHlpEng, 'Human Resource Item in the spreadsheet.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Item de Recurso Humano en la planilla.' )

PutHelp( "PTFL_ITPLRH", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_ITPLRH" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Item da planilha do Material' )
aAdd( aHlpPor, 'Operacional.' )
aHlpEng := {}
aAdd( aHlpEng, 'Operational Material spreadsheet item.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Item de la planilla del Material' )
aAdd( aHlpSpa, 'Operativo.' )

PutHelp( "PTFL_ITPLMI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_ITPLMI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do item de Material de Consumo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Item Number of Consumption Material.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del item de Material de Consumo.' )

PutHelp( "PTFL_ITPLMC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_ITPLMC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do item de Locação de' )
aAdd( aHlpPor, 'Equipamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Item Number of Rent Equipment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del item de Asignacion de Equipo.' )

PutHelp( "PTFL_ITPLLE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_ITPLLE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código registro substituto' )
aHlpEng := {}
aAdd( aHlpEng, 'Replacement registration code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo registro sustituto' )

PutHelp( "PTFL_CODSUB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_CODSUB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do contrato do GCT.' )
aHlpEng := {}
aAdd( aHlpEng, 'GCT contract number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del contrato del GCT.' )

PutHelp( "PTFL_CONTRT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_CONTRT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia da Revisao do Contrato do GCT.' )
aHlpEng := {}
aAdd( aHlpEng, 'GCT Contract Revision Sequence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia de la Revision del Contrato' )
aAdd( aHlpSpa, 'del GCT.' )

PutHelp( "PTFL_CONREV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_CONREV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nota Fiscal ou Titulo?' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PTFL_PEDTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFL_PEDTIT" + CRLF

//
// Helps Tabela TFQ
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'System Branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PTFQ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transaction Code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del movimiento' )

PutHelp( "PTFQ_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_CODIGO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de armamento que será' )
aAdd( aHlpPor, 'movimentado' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicate the weapon type in the' )
aAdd( aHlpEng, 'transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de armamento que' )
aAdd( aHlpSpa, 'semovera' )

PutHelp( "PTFQ_ITMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_ITMOV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Armamento que será feito a' )
aAdd( aHlpPor, 'movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of the Weapon in the transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del armamento que realizara el' )
aAdd( aHlpSpa, 'movimiento' )

PutHelp( "PTFQ_ITARMA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_ITARMA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Armamento escolhido para a' )
aAdd( aHlpPor, 'movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of the Weapon chosen for the' )
aAdd( aHlpEng, 'transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del armamento seleccionado' )
aAdd( aHlpSpa, 'para elmovimiento' )

PutHelp( "PTFQ_DITEM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Lote da Munição' )
aHlpEng := {}
aAdd( aHlpEng, 'Ammunition Lot' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Lote de la municion' )

PutHelp( "PTFQ_LOTE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_LOTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Localização atual do armamento para' )
aAdd( aHlpPor, 'realização da movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Current location of the weapon for the' )
aAdd( aHlpEng, 'transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Ubicacion actual del armamento' )
aAdd( aHlpSpa, 'pararealizacion del movimiento' )

PutHelp( "PTFQ_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Local de Origem' )
aHlpEng := {}
aAdd( aHlpEng, 'Origin Location Description' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del local de origen' )

PutHelp( "PTFQ_DSCLOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DSCLOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Entidade de Origem da Munição' )
aHlpEng := {}
aAdd( aHlpEng, 'Ammunition Origin Entity' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad de origen de la municion' )

PutHelp( "PTFQ_ENTORI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_ENTORI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Origem da Munição para a movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Origin of Ammunition for transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Origen de la municion para el movimiento' )

PutHelp( "PTFQ_ORIMUN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_ORIMUN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do local de origem da munição' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ammunition origin' )
aAdd( aHlpEng, 'location.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del local de origen de la' )
aAdd( aHlpSpa, 'municion' )

PutHelp( "PTFQ_DSCMUN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DSCMUN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de Munições que serão' )
aAdd( aHlpPor, 'movimentadas' )
aHlpEng := {}
aAdd( aHlpEng, 'Amount of ammunition in the transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de municiones que se moveran' )

PutHelp( "PTFQ_QTDMUN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_QTDMUN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo da Movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transaction Reason' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo del movimiento' )

PutHelp( "PTFQ_MOTIVO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_MOTIVO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Entidade de Destino da Movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transaction Target Entity' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad de destino del movimiento' )

PutHelp( "PTFQ_ENTDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_ENTDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Destino da Movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transaction target code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del destino da movimiento' )

PutHelp( "PTFQ_DESTIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DESTIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Local de Destino' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Destination Location' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del local de destino' )

PutHelp( "PTFQ_DDESTI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DDESTI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Emite guia de trafego para movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Issues traffic form for transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Emite guia de transito para movimiento' )

PutHelp( "PTFQ_GUIA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_GUIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero da guia de trafego da' )
aAdd( aHlpPor, 'movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of traffic form of the' )
aAdd( aHlpEng, 'transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la guia de transito para' )
aAdd( aHlpSpa, 'movimiento' )

PutHelp( "PTFQ_NGUIA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_NGUIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Justificativa da movimentação sem guia' )
aAdd( aHlpPor, 'de trafego' )
aHlpEng := {}
aAdd( aHlpEng, 'Justification for transaction without' )
aAdd( aHlpEng, 'traffic form' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Justificacion del movimiento sin guia de' )
aAdd( aHlpSpa, 'transito' )

PutHelp( "PTFQ_JUSTIF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_JUSTIF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Existe Previsão de Retorno pra o' )
aAdd( aHlpPor, 'Armamento?' )
aHlpEng := {}
aAdd( aHlpEng, 'Is the weapon expected to return?' )
aHlpSpa := {}
aAdd( aHlpSpa, '¿Existe prevision de devolucion para el' )
aAdd( aHlpSpa, 'armamento?' )

PutHelp( "PTFQ_PRVRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_PRVRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Retorno do Armamento' )
aHlpEng := {}
aAdd( aHlpEng, 'Weapon return date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de devolución del armamento.' )

PutHelp( "PTFQ_DTRETO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DTRETO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da Movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transaction Date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha del movimiento' )

PutHelp( "PTFQ_DMOVIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DMOVIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Responsavel pelo Transporte' )
aHlpEng := {}
aAdd( aHlpEng, 'Person Responsible for the Carrier' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Responsable por el transporte' )

PutHelp( "PTFQ_RESTRA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_RESTRA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Responsavel pelo transporte' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of person responsible for the' )
aAdd( aHlpEng, 'carrier' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del responsable por el transporte' )

PutHelp( "PTFQ_DRESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DRESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Status da Movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transaction Status' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Estatus del movimiento' )

PutHelp( "PTFQ_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_STATUS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuario da movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transaction user' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario del movimiento' )

PutHelp( "PTFQ_USUAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_USUAR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Inclusão da movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transcation inclusion date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de inclusion del movimiento' )

PutHelp( "PTFQ_DATA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_DATA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Inclusão da movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Transaction inclusion time' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de inclusion del movimiento' )

PutHelp( "PTFQ_HORA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_HORA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Entidade da Movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Trasaction Entity' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad del movimiento' )

PutHelp( "PTFQ_ENTIDA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_ENTIDA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Irá armazenar o Ultimo Status do' )
aAdd( aHlpPor, 'Armamento para retornar quando a' )
aAdd( aHlpPor, 'manutenção for finalizada' )
aHlpEng := {}
aAdd( aHlpEng, 'It will store the Last Weapon Status' )
aAdd( aHlpEng, 'Armaments to return when maintenance is' )
aAdd( aHlpEng, 'finished' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Almacenara el ultimo estatus' )
aAdd( aHlpSpa, 'delarmamento para devolver cuando' )
aAdd( aHlpSpa, 'finalice elmantenimiento' )

PutHelp( "PTFQ_ULTSTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_ULTSTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Responsavel pela Manutenção' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of the Responsible for the' )
aAdd( aHlpEng, 'Maintenance' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del responsable por el' )
aAdd( aHlpSpa, 'mantenimiento' )

PutHelp( "PTFQ_CDRESP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_CDRESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo da Manutenção' )
aHlpEng := {}
aAdd( aHlpEng, 'Maintenance Type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo del mantenimiento' )

PutHelp( "PTFQ_TPMNT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_TPMNT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo da Manutenção' )
aHlpEng := {}
aAdd( aHlpEng, 'Maintenance Reasons' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo del mantenimiento' )

PutHelp( "PTFQ_MOTMNT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TFQ_MOTMNT" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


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
@since  26/09/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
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


/////////////////////////////////////////////////////////////////////////////
