#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} UPSFC006
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  07/08/2014
@obs    Gerado por COMPADIC - V.4.13.9.4 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPSFC006( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( "Atualização Realizada.", "COMPDIC" )
				Else
					MsgStop( "Atualização não Realizada.", "COMPDIC" )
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
			MsgStop( "Atualização não Realizada.", "COMPDIC" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "COMPDIC" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  07/08/2014
@obs    Gerado por COMPADIC - V.4.13.9.4 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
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

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog( " Dados Ambiente" )
			AutoGrLog( " --------------------" )
			AutoGrLog( " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt )
			AutoGrLog( " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( " DataBase...........: " + DtoC( dDataBase ) )
			AutoGrLog( " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time() )
			AutoGrLog( " Environment........: " + GetEnvServer()  )
			AutoGrLog( " StartPath..........: " + GetSrvProfString( "StartPath", "" ) )
			AutoGrLog( " RootPath...........: " + GetSrvProfString( "RootPath" , "" ) )
			AutoGrLog( " Versão.............: " + GetVersao(.T.) )
			AutoGrLog( " Usuário TOTVS .....: " + __cUserId + " " +  cUserName )
			AutoGrLog( " Computer Name......: " + GetComputerName() )

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLog( " " )
				AutoGrLog( " Dados Thread" )
				AutoGrLog( " --------------------" )
				AutoGrLog( " Usuário da Rede....: " + aInfo[nPos][1] )
				AutoGrLog( " Estação............: " + aInfo[nPos][2] )
				AutoGrLog( " Programa Inicial...: " + aInfo[nPos][5] )
				AutoGrLog( " Environment........: " + aInfo[nPos][6] )
				AutoGrLog( " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) )
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF )
			EndIf

			oProcess:SetRegua1( 8 )
			
			AjustaHelp()

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SIX         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX1         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXB         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )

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
					AutoGrLog( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] )
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
			AutoGrLog( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		If !lAuto

			cTexto := LeLog()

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSXB º Autor ³ TOTVS Protheus     º Data ³  20/09/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXB   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

cTexto  += "Inicio da Atualizacao" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

	
//
// Consulta CYc001
//
aAdd( aSXB, { ;
	'CYC001'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYC->CYC_CDMQ == M->CYV_CDMQ .AND. CYC->CYC_TPRC == "2"'				} ) //XB_CONTEM	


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

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					cMsg := "A consulta padrao " + aSXB[nI][1] + " está com o " + SXB->( FieldName( nJ ) ) + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					", e este é diferente do conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SXB" )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							cTexto += "Foi Alterada a consulta padrao " + aSXB[nI][1] + CRLF
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padroes (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX1 º Autor ³ TOTVS Protheus     º Data ³  20/09/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX1 - Perguntas     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX1   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto  += "Inicio Atualizacao " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }
             
aAdd( aSX1, { ;
	'SFCA310'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Exibe Disponibilidade?'												, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	'Não'																	, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Sim'																	, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'9'																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCA310A'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Calcula Produção por Medição ?'												, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	'Não'																	, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Sim'																	, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'9'																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		cTexto +=  "Pergunta Criada. Grupo/Ordem "  + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF
		RecLock( "SX1", .T. )
	Else
		cTexto +=  "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  20/09/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Inicio da Atualização" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

aAdd( aSX7, { ; 
	'CYV_NRBG'													, ; //X7_CAMPO
	'001'														, ; //X7_SEQUENC
	"SFCA314CON(M->CYV_NRBG,M->CYV_NRED)"						, ; //X7_REGRA
	'CYV_QTATRP'												, ; //X7_CDOMIN
	'P'															, ; //X7_TIPO
	'N'															, ; //X7_SEEK
	''															, ; //X7_ALIAS
	0															, ; //X7_ORDEM
	''															, ; //X7_CHAVE
	'S'															, ; //X7_PROPRI
	''															} ) //X7_CONDIC

aAdd( aSX7, { ; 
	'CYV_NRED'													, ; //X7_CAMPO
	'001'														, ; //X7_SEQUENC
	"SFCA314CON(M->CYV_NRBG,M->CYV_NRED)"						, ; //X7_REGRA
	'CYV_QTATRP'												, ; //X7_CDOMIN
	'P'															, ; //X7_TIPO
	'N'															, ; //X7_SEEK
	''															, ; //X7_ALIAS
	0															, ; //X7_ORDEM
	''															, ; //X7_CHAVE
	'S'															, ; //X7_PROPRI
	''															} ) //X7_CONDIC
		
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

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

	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSIX º Autor ³ TOTVS Protheus     º Data ³  20/09/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSIX   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += 'Inicio da Atualização' + " SIX" + CRLF + CRLF

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }
			 
/*aAdd( aSIX, {'CYV'                  , ; //INDICE
			 '5'                    , ; //ORDEM
			 'CYV_FILIAL+CYV_TPSTRP', ; //CHAVE
			 'Situação'             , ; //DESCRICAO
			 ''                     , ; //DESCSPA
			 ''                     , ; //DESCENG
			 'S'                    , ; //PROPRI
			 ''                     , ; //F3
			 ''                     , ; //NICKNAME
			 'S'                    } ) //SHOWPESQ*/

/*aAdd( aSIX, {'CYV'                           , ; //INDICE
			 '6'                             , ; //ORDEM
			 'CYV_FILIAL+CYV_CDMQ+CYV_TPSTRP', ; //CHAVE
			 'Máquina + Situação'            , ; //DESCRICAO
			 ''                              , ; //DESCSPA
			 ''                              , ; //DESCENG
			 'S'                             , ; //PROPRI
			 ''                              , ; //F3
			 ''                              , ; //NICKNAME
			 'S'                             } ) //SHOWPESQ
			 
/*aAdd( aSIX, {'CYV'                                                 , ; //INDICE
			 '2'                                                   , ; //ORDEM
			 'CYV_FILIAL+CYV_NRORPO+CYV_IDAT+CYV_IDATQO+CYV_TPSTRP', ; //CHAVE
			 'Ord Prod + Id Oper Sfc + Split + Situação'           , ; //DESCRICAO
			 ''                                                    , ; //DESCSPA
			 ''                                                    , ; //DESCENG
			 'S'                                                   , ; //PROPRI
			 ''                                                    , ; //F3
			 ''                                                    , ; //NICKNAME
			 'S'                                                   } ) //SHOWPESQ*/

			 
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
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += "Índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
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
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  07/08/2014
@obs    Gerado por COMPADIC - V.4.13.9.4 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local cX3Campo  := ""
Local cX3Dado   := ""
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
Local aAlter    := {}

AutoGrLog( "Ínicio da Atualização" + " SX3" + CRLF )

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

aAdd( aSX3, { ;
	{ 'CZ5'																	, .T. }, ; //X3_ARQUIVO
	{ '99'																	, .T. }, ; //X3_ORDEM
	{ 'CZ5_HRATPA'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 11																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Oper Padrão'															, .T. }, ; //X3_TITULO
	{ 'Oper Padrão'															, .T. }, ; //X3_TITSPA
	{ 'Oper Padrão'															, .T. }, ; //X3_TITENG
	{ 'Tempo Operação Padrão'												, .T. }, ; //X3_DESCRIC
	{ 'Tempo Operação Padrão'												, .T. }, ; //X3_DESCSPA
	{ 'Tempo Operação Padrão'												, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;              
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // ordem, tamanho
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
 
aAdd( aSX3, { ;
	{ 'CZ5'																	, .T. }, ; //X3_ARQUIVO
	{ '99'																	, .T. }, ; //X3_ORDEM
	{ 'CZ5_DSNRTN'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Desc Nr Turn'														, .T. }, ; //X3_TITULO
	{ 'Desc Nr Turn'														, .T. }, ; //X3_TITSPA
	{ 'Desc Nr Turn'														, .T. }, ; //X3_TITENG
	{ 'Descrição Número Turno'												, .T. }, ; //X3_DESCRIC
	{ 'Descrição Número Turno'												, .T. }, ; //X3_DESCSPA
	{ 'Descrição Número Turno'												, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;              
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(128)													, .T. }, ; //X3_RESERV // TAMANHO E ordem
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'CZ5'																	, .T. }, ; //X3_ARQUIVO
	{ '99'																	, .T. }, ; //X3_ORDEM
	{ 'CZ5_NRSQSP'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Seq. Parada'															, .T. }, ; //X3_TITULO
	{ 'Seq. Parada'															, .T. }, ; //X3_TITSPA
	{ 'Seq. Parada'															, .T. }, ; //X3_TITENG
	{ 'Sequencia Parada'													, .T. }, ; //X3_DESCRIC
	{ 'Sequencia Parada'													, .T. }, ; //X3_DESCSPA
	{ 'Sequencia Parada'													, .T. }, ; //X3_DESCENG
	{ '9999999999'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;              
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // ordem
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'CYY'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'CYY_HCDIRP'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 7																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Hr Dispon'															, .T. }, ; //X3_TITULO
	{ 'Hr Dispon'															, .T. }, ; //X3_TITSPA
	{ 'Avail. Time'															, .T. }, ; //X3_TITENG
	{ 'Hora Disponivel Apontam'												, .T. }, ; //X3_DESCRIC
	{ 'Hora Disponible Apunte'												, .T. }, ; //X3_DESCSPA
	{ 'Available Time Annot.'												, .T. }, ; //X3_DESCENG
	{ '@E 9,999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;              
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(222) + Chr(128)													, .T. }, ; //X3_RESERV // Deveria ser tamanho, ordem e decimal
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ 'SFCA310QTD()'														, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP 

aAdd( aSX3, { ;
	{ 'CYV'																	, .T. }, ; //X3_ARQUIVO
	{ '99'																	, .T. }, ; //X3_ORDEM
	{ 'CYV_TPSTRP'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Situação'															, .T. }, ; //X3_TITULO
	{ 'Situacion'															, .T. }, ; //X3_TITSPA
	{ 'Status'																, .T. }, ; //X3_TITENG
	{ 'Situação Apontamento'												, .T. }, ; //X3_DESCRIC
	{ 'Situacion Apunte'													, .T. }, ; //X3_DESCSPA
	{ 'Record Status'														, .T. }, ; //X3_DESCENG
	{ '9'																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("12")'														, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // DEVERIA SER ORDEM
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '1=Iniciado;2=Finalizado'												, .T. }, ; //X3_CBOX
	{ '1=Iniciado;2=Finalizado'												, .T. }, ; //X3_CBOXSPA
	{ '1=Started;2=Finished'												, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP 
	
aAdd( aSX3, { ;
	{ 'CYV'																	, .T. }, ; //X3_ARQUIVO
	{ '14'																	, .T. }, ; //X3_ORDEM
	{ 'CYV_VLPNRY'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ '% Avanço Apo'														, .T. }, ; //X3_TITULO
	{ '% Avance Apu'														, .T. }, ; //X3_TITSPA
	{ '% Annot Adv'															, .T. }, ; //X3_TITENG
	{ '% Avanço Apontamento'												, .T. }, ; //X3_DESCRIC
	{ '% Avance Apunte'														, .T. }, ; //X3_DESCSPA
	{ '% Annotation Advance'												, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ 'M->CYV_VLPNRY <= 100'												, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // deveria ser tamanho ordem e decimal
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'CZ5'																	, .T. }, ; //X3_ARQUIVO
	{ '99'																	, .T. }, ; //X3_ORDEM
	{ 'CZ5_VLPNRY'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ '% Avanço Apo'														, .T. }, ; //X3_TITULO
	{ '% Avance Apu'														, .T. }, ; //X3_TITSPA
	{ '% Annot Adv'															, .T. }, ; //X3_TITENG
	{ '% Avanço Apontamento'												, .T. }, ; //X3_DESCRIC
	{ '% Avance Apunte'														, .T. }, ; //X3_DESCSPA
	{ '% Annotation Advance'												, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // deveria ser altera tamanho ordem e decimal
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP	
	
aAdd( aSX3, { ;
	{ 'CY9'																	, .T. }, ; //X3_ARQUIVO
	{ '99'																	, .T. }, ; //X3_ORDEM
	{ 'CY9_VLPNRY'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ '% Avanço Ope'														, .T. }, ; //X3_TITULO
	{ '% Avance Ope'														, .T. }, ; //X3_TITSPA
	{ 'Oper Adv. %'															, .T. }, ; //X3_TITENG
	{ '% Avanço Operação'													, .T. }, ; //X3_DESCRIC
	{ '% Avance Operacion'													, .T. }, ; //X3_DESCSPA
	{ 'Oper. Advance %'														, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // DEVERIA PERMITIR ALTERAR TAMANHO, ORDEM E DECIMAL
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'CYY'																	, .T. }, ; //X3_ARQUIVO
	{ '9U'																	, .T. }, ; //X3_ORDEM
	{ 'CYY_VLPNRY'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ '% Avan Split'														, .T. }, ; //X3_TITULO
	{ '% Avan Split'														, .T. }, ; //X3_TITSPA
	{ 'Split Adv. %'														, .T. }, ; //X3_TITENG
	{ '% Avanço Split'														, .T. }, ; //X3_DESCRIC
	{ '% Avance Split'														, .T. }, ; //X3_DESCSPA
	{ 'Split Advance %'														, .T. }, ; //X3_DESCENG
	{ '@E 999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // DEVERIA PERMITIR ALTERAR TAMANHO, ORDEM E DECIMAL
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'CYB'																	, .T. }, ; //X3_ARQUIVO
	{ '53'																	, .T. }, ; //X3_ORDEM
	{ 'CYB_LGBGQO'															, .T. }, ; //X3_CAMPO
	{ 'L'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Inicia Split'														, .T. }, ; //X3_TITULO
	{ 'Inicia Split'														, .T. }, ; //X3_TITSPA
	{ 'Start Split'															, .T. }, ; //X3_TITENG
	{ 'Permite Iniciar Split'												, .T. }, ; //X3_DESCRIC
	{ 'Permite Iniciar Split'												, .T. }, ; //X3_DESCSPA
	{ 'Allow Starting Split'												, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // ALTERA ORDEM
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'CYB'																	, .T. }, ; //X3_ARQUIVO
	{ '56'																	, .T. }, ; //X3_ORDEM
	{ 'CYB_LGMED'															, .T. }, ; //X3_CAMPO
	{ 'L'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Por Medição'															, .T. }, ; //X3_TITULO
	{ 'Por Medicion'														, .T. }, ; //X3_TITSPA
	{ 'By Measure'															, .T. }, ; //X3_TITENG
	{ 'Apontamento por Medição'												, .T. }, ; //X3_DESCRIC
	{ 'Apunte por Medicion'													, .T. }, ; //X3_DESCSPA
	{ 'Record by Measurement'												, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // ALTERA ORDEM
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{ 'CYB'																	, .T. }, ; //X3_ARQUIVO
	{ '59'																	, .T. }, ; //X3_ORDEM
	{ 'CYB_DSFUEY'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Função Med'															, .T. }, ; //X3_TITULO
	{ 'Funcion Med'															, .T. }, ; //X3_TITSPA
	{ 'Meas Functn'															, .T. }, ; //X3_TITENG
	{ 'Função Medição' 														, .T. }, ; //X3_DESCRIC
	{ 'Funcion Medicion'													, .T. }, ; //X3_DESCSPA
	{ 'Measurement Function'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV // ALTERA ORDEM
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
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP
	
	
// corrigir sequencia de todos os campos CYV

AADD(aAlter, {'CYV_NRBG'  ,'X3_ORDEM'  ,'11'})
AADD(aAlter, {'CYV_NRED'  ,'X3_ORDEM'  ,'12'})

AADD(aAlter, {'CYV_QTATRP','X3_ORDEM'  ,'13'})
AADD(aAlter, {'CYV_QTATAP','X3_ORDEM'  ,'15'})
AADD(aAlter, {'CYV_QTATRF','X3_ORDEM'  ,'16'})
AADD(aAlter, {'CYV_QTATRT','X3_ORDEM'  ,'17'})
AADD(aAlter, {'CYV_DTBGSU','X3_ORDEM'  ,'18'})
AADD(aAlter, {'CYV_HRBGSU','X3_ORDEM'  ,'19'})
AADD(aAlter, {'CYV_HCBGSU','X3_ORDEM'  ,'20'})
AADD(aAlter, {'CYV_DTEDSU','X3_ORDEM'  ,'21'})
AADD(aAlter, {'CYV_HREDSU','X3_ORDEM'  ,'22'})
AADD(aAlter, {'CYV_HCEDSU','X3_ORDEM'  ,'23'})
AADD(aAlter, {'CYV_DTRPBG','X3_ORDEM'  ,'24'})
AADD(aAlter, {'CYV_HRRPBG','X3_ORDEM'  ,'25'})
AADD(aAlter, {'CYV_HCRPBG','X3_ORDEM'  ,'26'})
AADD(aAlter, {'CYV_DTRPED','X3_ORDEM'  ,'27'})
AADD(aAlter, {'CYV_HRRPED','X3_ORDEM'  ,'28'})
AADD(aAlter, {'CYV_HCRPED','X3_ORDEM'  ,'29'})
AADD(aAlter, {'CYV_HRTERP','X3_ORDEM'  ,'30'})
AADD(aAlter, {'CYV_QTTERP','X3_ORDEM'  ,'31'})
AADD(aAlter, {'CYV_QTTEEX','X3_ORDEM'  ,'32'})
AADD(aAlter, {'CYV_QTTESP','X3_ORDEM'  ,'33'})
AADD(aAlter, {'CYV_QTTEOE','X3_ORDEM'  ,'34'})
AADD(aAlter, {'CYV_LGRPPO','X3_ORDEM'  ,'35'})
AADD(aAlter, {'CYV_LGLBCQ','X3_ORDEM'  ,'36'})
AADD(aAlter, {'CYV_LGRP'  ,'X3_ORDEM'  ,'37'})
AADD(aAlter, {'CYV_CDTN'  ,'X3_ORDEM'  ,'38'})
AADD(aAlter, {'CYV_DSTN'  ,'X3_ORDEM'  ,'39'})
AADD(aAlter, {'CYV_NRTN'  ,'X3_ORDEM'  ,'40'})
AADD(aAlter, {'CYV_DTRP'  ,'X3_ORDEM'  ,'41'})
AADD(aAlter, {'CYV_HRRP'  ,'X3_ORDEM'  ,'42'})
AADD(aAlter, {'CYV_HCRP'  ,'X3_ORDEM'  ,'43'})
AADD(aAlter, {'CYV_NRDO'  ,'X3_ORDEM'  ,'44'})
AADD(aAlter, {'CYV_NRSR'  ,'X3_ORDEM'  ,'45'})
AADD(aAlter, {'CYV_CDDP'  ,'X3_ORDEM'  ,'46'})
AADD(aAlter, {'CYV_CDLOSR','X3_ORDEM'  ,'47'})
AADD(aAlter, {'CYV_DTVDLO','X3_ORDEM'  ,'48'})
AADD(aAlter, {'CYV_CDRE'  ,'X3_ORDEM'  ,'49'})
AADD(aAlter, {'CYV_CDLC'  ,'X3_ORDEM'  ,'50'})
AADD(aAlter, {'CYV_LGLCOT','X3_ORDEM'  ,'51'})
AADD(aAlter, {'CYV_CDLCOT','X3_ORDEM'  ,'52'})
AADD(aAlter, {'CYV_CDDPOT','X3_ORDEM'  ,'53'})
AADD(aAlter, {'CYV_NRSQRP','X3_ORDEM'  ,'54'})
AADD(aAlter, {'CYV_NRRPET','X3_ORDEM'  ,'55'})
AADD(aAlter, {'CYV_CDFEPO','X3_ORDEM'  ,'56'})
AADD(aAlter, {'CYV_DSFEPO','X3_ORDEM'  ,'57'})
AADD(aAlter, {'CYV_CDSU'  ,'X3_ORDEM'  ,'58'})
AADD(aAlter, {'CYV_DSSU'  ,'X3_ORDEM'  ,'59'})
AADD(aAlter, {'CYV_LGEDRP','X3_ORDEM'  ,'60'})
AADD(aAlter, {'CYV_CDUSRP','X3_ORDEM'  ,'61'})
AADD(aAlter, {'CYV_NMUSRP','X3_ORDEM'  ,'62'})
AADD(aAlter, {'CYV_LGRPEO','X3_ORDEM'  ,'63'})
AADD(aAlter, {'CYV_DTEO'  ,'X3_ORDEM'  ,'64'})
AADD(aAlter, {'CYV_CDUSOE','X3_ORDEM'  ,'65'})
AADD(aAlter, {'CYV_NMUSOE','X3_ORDEM'  ,'66'})
AADD(aAlter, {'CYV_CDDPRF','X3_ORDEM'  ,'67'})
AADD(aAlter, {'CYV_NRBG'  ,'X3_TRIGGER','S'})
AADD(aAlter, {'CYV_NRED'  ,'X3_TRIGGER','S'})
AADD(aAlter, {'CYV_CDSU'  ,'X3_WHEN'   ,'SFCA314EST("CDSU")'})
AADD(aAlter, {'CYV_DSSU'  ,'X3_WHEN'   ,''})
AADD(aAlter, {'CYV_HCRPBG','X3_RELACAO','IF(!INCLUI,SFCXHRTOCEN(CYV->CYV_HRRPBG),0)'})
AADD(aAlter, {'CYV_HCRPED','X3_RELACAO','IF(!INCLUI,SFCXHRTOCEN(CYV->CYV_HRRPED),0)'})	
AADD(aAlter, {'CYV_HCRP'  ,'X3_RELACAO','IF(!INCLUI,SFCXHRTOCEN(CYV->CYV_HRRP),0)'})
AADD(aAlter, {'CYV_NMUSRP','X3_RELACAO','USRRETNAME(IF(INCLUI,RETCODUSR(),CYV->CYV_CDUSRP))'})
AADD(aAlter, {'CYV_NMUSOE','X3_RELACAO','USRRETNAME(IF(INCLUI,RETCODUSR(),CYV->CYV_CDUSOE))'})
AADD(aAlter, {'CYV_DSMQ'  ,'X3_RELACAO','IF(!INCLUI,POSICIONE("CYB",1,XFILIAL("CYB")+CYV->CYV_CDMQ,"CYB_DSMQ"),"")'})
AADD(aAlter, {'CYY_DSAC'  ,'X3_RELACAO','IF(!INCLUI,POSICIONE("CZ3", 1, XFILIAL("CZ3")+CYY->CYY_CDAC, "CZ3_DSAC" ),"")'})
AADD(aAlter, {'CYY_DSAC'  ,'X3_INIBRW' ,'POSICIONE("CZ3", 1, XFILIAL("CZ3")+CYY->CYY_CDAC, "CZ3_DSAC" )'})
AADD(aAlter, {'CZ5_NRTN'  ,'X3_TAMANHO', 5})
AADD(aAlter, {'CZ5_HRSU'  ,'X3_TAMANHO', 11})
AADD(aAlter, {'CZ5_HRSU'  ,'X3_DECIMAL', 2})
AADD(aAlter, {'CZ5_HRSU'  ,'X3_PICTURE', '@E 99,999,999.99'})
AADD(aAlter, {'CZ5_HRSUAT','X3_TAMANHO', 11})
AADD(aAlter, {'CZ5_HRSUAT','X3_DECIMAL', 2})
AADD(aAlter, {'CZ5_HRSUAT','X3_PICTURE', '@E 99,999,999.99'})
AADD(aAlter, {'CZ5_HRSUPA','X3_TAMANHO', 11})
AADD(aAlter, {'CZ5_HRSUPA','X3_DECIMAL', 2})
AADD(aAlter, {'CZ5_HRSUPA','X3_PICTURE', '@E 99,999,999.99'})
AADD(aAlter, {'CZ5_HRTEAT','X3_TAMANHO', 11})
AADD(aAlter, {'CZ5_HRTEAT','X3_DECIMAL', 2})
AADD(aAlter, {'CZ5_HRTEAT','X3_PICTURE', '@E 99,999,999.99'})
AADD(aAlter, {'CZ5_HRTEEX','X3_TAMANHO', 11})
AADD(aAlter, {'CZ5_HRTEEX','X3_DECIMAL', 2})
AADD(aAlter, {'CZ5_HRTEEX','X3_PICTURE', '@E 99,999,999.99'})
AADD(aAlter, {'CZ5_HRTESP','X3_TAMANHO', 11})
AADD(aAlter, {'CZ5_HRTESP','X3_DECIMAL', 2})
AADD(aAlter, {'CZ5_HRTESP','X3_PICTURE', '@E 99,999,999.99'})
AADD(aAlter, {'CZ5_TPSTRP','X3_TAMANHO', 5})

AADD(aAlter, {'CYY_FILIAL','X3_ORDEM', '01'})
AADD(aAlter, {'CYY_TPVF'  ,'X3_ORDEM', '02'})
AADD(aAlter, {'CYY_HCDIRP','X3_ORDEM', '03'})
AADD(aAlter, {'CYY_NRORPO','X3_ORDEM', '04'})
AADD(aAlter, {'CYY_IDAT'  ,'X3_ORDEM', '05'})
AADD(aAlter, {'CYY_IDATQO','X3_ORDEM', '06'})
AADD(aAlter, {'CYY_CDAC'  ,'X3_ORDEM', '07'})
AADD(aAlter, {'CYY_DSAC'  ,'X3_ORDEM', '08'})
AADD(aAlter, {'CYY_DTBGAT','X3_ORDEM', '09'})
AADD(aAlter, {'CYY_HRBGAT','X3_ORDEM', '10'})
AADD(aAlter, {'CYY_DTEDAT','X3_ORDEM', '11'})
AADD(aAlter, {'CYY_HREDAT','X3_ORDEM', '12'})
AADD(aAlter, {'CYY_QTATAP','X3_ORDEM', '13'})
AADD(aAlter, {'CYY_QTATRF','X3_ORDEM', '14'})
AADD(aAlter, {'CYY_CDMQ'  ,'X3_ORDEM', '15'})
AADD(aAlter, {'CYY_DSMQ'  ,'X3_ORDEM', '16'})
AADD(aAlter, {'CYY_TPSTAT','X3_ORDEM', '17'})
AADD(aAlter, {'CYY_CDFE'  ,'X3_ORDEM', '18'})
AADD(aAlter, {'CYY_QTFE'  ,'X3_ORDEM', '19'})
AADD(aAlter, {'CYY_QTGRAC','X3_ORDEM', '20'})
AADD(aAlter, {'CYY_QTAT'  ,'X3_ORDEM', '21'})
AADD(aAlter, {'CYY_QTPASU','X3_ORDEM', '22'})
AADD(aAlter, {'CYY_QTPAAT','X3_ORDEM', '23'})
AADD(aAlter, {'CYY_QTPAPP','X3_ORDEM', '24'})
AADD(aAlter, {'CYY_QTPAMQ','X3_ORDEM', '25'})
AADD(aAlter, {'CYY_QTPAOE','X3_ORDEM', '26'})
AADD(aAlter, {'CYY_QTVMAT','X3_ORDEM', '27'})
AADD(aAlter, {'CYY_LGQORP','X3_ORDEM', '28'})
AADD(aAlter, {'CYY_LGQOED','X3_ORDEM', '29'})
AADD(aAlter, {'CYY_LGQO'  ,'X3_ORDEM', '30'})
AADD(aAlter, {'CYY_LGRPOR','X3_ORDEM', '31'})
AADD(aAlter, {'CYY_QTATRT','X3_ORDEM', '32'})
AADD(aAlter, {'CYY_QTATRP','X3_ORDEM', '33'})
AADD(aAlter, {'CYY_DTBGSU','X3_ORDEM', '34'})
AADD(aAlter, {'CYY_HRBGSU','X3_ORDEM', '35'})
AADD(aAlter, {'CYY_DTEDSU','X3_ORDEM', '36'})
AADD(aAlter, {'CYY_HREDSU','X3_ORDEM', '37'})
AADD(aAlter, {'CYY_DTDI'  ,'X3_ORDEM', '38'})
AADD(aAlter, {'CYY_HRDI'  ,'X3_ORDEM', '39'})
AADD(aAlter, {'CYY_QTTESU','X3_ORDEM', '40'})
AADD(aAlter, {'CYY_QTTEAT','X3_ORDEM', '41'})
AADD(aAlter, {'CYY_QTTEPP','X3_ORDEM', '42'})
AADD(aAlter, {'CYY_QTTEMQ','X3_ORDEM', '43'})
AADD(aAlter, {'CYY_QTTEOE','X3_ORDEM', '44'})
AADD(aAlter, {'CYY_QTTEEX','X3_ORDEM', '45'})
AADD(aAlter, {'CYY_QTCG'  ,'X3_ORDEM', '46'})
AADD(aAlter, {'CYY_DTIMC' ,'X3_ORDEM', '47'})
AADD(aAlter, {'CYY_HRIMC' ,'X3_ORDEM', '48'})
AADD(aAlter, {'CYY_DTFMC' ,'X3_ORDEM', '49'})
AADD(aAlter, {'CYY_HRFMC' ,'X3_ORDEM', '50'})
AADD(aAlter, {'CYY_DTIMT' ,'X3_ORDEM', '51'})
AADD(aAlter, {'CYY_HRIMT' ,'X3_ORDEM', '52'})
AADD(aAlter, {'CYY_DTFMT' ,'X3_ORDEM', '53'})
AADD(aAlter, {'CYY_HRIMT' ,'X3_ORDEM', '54'})
AADD(aAlter, {'CYY_DTIMCS','X3_ORDEM', '55'})
AADD(aAlter, {'CYY_HRIMCS','X3_ORDEM', '56'})
AADD(aAlter, {'CYY_DTIMTS','X3_ORDEM', '57'})
AADD(aAlter, {'CYY_HRIMTS','X3_ORDEM', '58'})
AADD(aAlter, {'CYY_DTPLSU','X3_ORDEM', '59'})
AADD(aAlter, {'CYY_HRPLSU','X3_ORDEM', '60'})
AADD(aAlter, {'CYY_DTBGPL','X3_ORDEM', '61'})
AADD(aAlter, {'CYY_HRBGPL','X3_ORDEM', '62'})
AADD(aAlter, {'CYY_DTEDPL','X3_ORDEM', '63'})
AADD(aAlter, {'CYY_HREDPL','X3_ORDEM', '64'})
AADD(aAlter, {'CYY_DTDIPL','X3_ORDEM', '65'})
AADD(aAlter, {'CYY_QTTEDI','X3_ORDEM', '66'})
AADD(aAlter, {'CYY_VLPNRF','X3_ORDEM', '67'})
AADD(aAlter, {'CYY_VLPNRT','X3_ORDEM', '68'})
AADD(aAlter, {'CYY_IDQOET','X3_ORDEM', '69'})
AADD(aAlter, {'CYY_CDCETR','X3_ORDEM', '70'})
AADD(aAlter, {'CYY_VLPNRY','X3_ORDEM', '71'})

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
				AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				" por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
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

		AutoGrLog( "Criado campo " + aSX3[nI][nPosCpo][1] )

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" + ;
					AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF + ;
					"   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF )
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
				cX3Campo := AllTrim( aEstrut[nJ][1] )
				cX3Dado  := SX3->( FieldGet( aEstrut[nJ][2] ) )

				If  aEstrut[nJ][2] > 0 .AND. ;
					PadR( StrTran( AllToChar( cX3Dado ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1] ), " ", "" ), 250 ) .AND. ;
					!cX3Campo == "X3_ORDEM"

					cMsg := "O campo " + aSX3[nI][nPosCpo][1] + " está com o " + cX3Campo + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( cX3Dado ) ) + "]" + CRLF + ;
					"que será substituído pelo NOVO conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) ) + "]" + CRLF + ;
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
						AutoGrLog( "Alterado campo " + aSX3[nI][nPosCpo][1] + CRLF + ;
						"   " + PadR( cX3Campo, 10 ) + " de [" + AllToChar( cX3Dado ) + "]" + CRLF + ;
						"            para [" + AllToChar( aSX3[nI][nJ][1] )           + "]" + CRLF )

						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
						MsUnLock()
					EndIf

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

SX3->( dbSetOrder( 2 ) )
For nI := 1 to Len( aAlter )

	If SX3->( dbSeek( PadR( aAlter[nI][1], nTamSeek ) ) )
		RecLock( "SX3", .F. )
		FieldPut( FieldPos( aAlter[nI][2] ), aAlter[nI][3] )
		MsUnLock()	
	Endif

Next

AutoGrLog( CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX6 º Autor ³ TOTVS Protheus     º Data ³  15/06/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX6   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX6( cTexto )
Local nTamFil := Len( SX6->X6_FIL )
Local nTamVar := Len( SX6->X6_VAR )

//
// Atualizando dicionário
//
oProcess:SetRegua2( 1 )

dbSelectArea( "SX6" )
dbSetOrder( 1 )

If SX6->( dbSeek( PadR( '', nTamFil ) + PadR( 'MV_SFCQTAP', nTamVar ) ) )
	
	DBRLock()
	DBDelete()   
	DBUnlock()
	
	cTexto += "Foi eliminado o parâmetro MV_SFCQTAP" + CRLF
EndIf

oProcess:IncRegua2( "Atualizando Arquivos (SX6)..." )


cTexto += CRLF + "Final da Atualizacao" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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
Local   aRet      := {}
Local   aSalvAmb  := GetArea()
Local   aSalvSM0  := {}
Local   aVetor    := {}
Local   cMascEmp  := "??"
Local   cVar      := ""
Local   lChk      := .F.
Local   lOk       := .F.
Local   lTeveMarc := .F.
Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
Local   oDlg, oChkMar, oLbx, oMascEmp, oSay
Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc

Local   aMarcadas := {}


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

Define MSDialog  oDlg Title "" From 0, 0 To 280, 395 Pixel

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

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos" Message "Marca / Desmarca"+ CRLF + "Todos" Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando" + CRLF + "máscara ( ?? )"    Of oDlg
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando" + CRLF + "máscara ( ?? )" Of oDlg
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt "Processar"  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ;
Message "Confirma a seleção e efetua" + CRLF + "o processamento" Of oDlg
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt "Cancelar"   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ;
Message "Cancela o processamento" + CRLF + "e abandona a aplicação" Of oDlg
oButCanc:SetCss( CSSBOTAO )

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
@since  07/08/2014
@obs    Gerado por COMPADIC - V.4.13.9.4 EFS / Upd. V.4.19.11 EFS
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


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author TOTVS Protheus
@since  07/08/2014
@obs    Gerado por COMPADIC - V.4.13.9.4 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LeLog()
Local cRet  := ""
Local cFile := NomeAutoLog()
Local cAux  := ""

FT_FUSE( cFile )
FT_FGOTOP()

While !FT_FEOF()

	cAux := FT_FREADLN()

	If Len( cRet ) + Len( cAux ) < 1048000
		cRet += cAux + CRLF
	Else
		cRet += CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		cRet += "Tamanho de exibição maxima do LOG alcançado." + CRLF
		cRet += "LOG Completo no arquivo " + cFile + CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaHelp
Incluir um novo HELP

@author 	Samantha Preima
@since 		21/03/2014
/*/
//-------------------------------------------------------------------
Static Function AjustaHelp()     
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

// SFC_APONTABEMQ
aHelpPor := {"Existe apontamento de produção em aberto", " para esta máquina"}
aHelpSpa := {"Hay apunte de produccion en abierto para", " esta maquina"}
aHelpEng := {"There is an outstanding Production ", "Annotation for the machine "}

PutHelp("PSFC_APONTABEMQ", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Finalize antes de iniciar um novo", " apontamento"}
aHelpSpa := {"Finalice antes de iniciar un nuevo", " apunte"}
aHelpEng := {"Finish before starting a new annotation"}

PutHelp("SSFC_APONTABEMQ", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFC_APONTABESP
aHelpPor := {"Existe apontamento de produção em aberto", " para este split"}
aHelpSpa := {"Hay apunte de produccion en abierto para", " este split "}
aHelpEng := {"There is an outstanding Production ", "Annotation for the split"}

PutHelp("PSFC_APONTABESP", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Finalize antes de iniciar um novo", " apontamento"}
aHelpSpa := {"Finalice antes de iniciar un nuevo", " apunte"}
aHelpEng := {"Finish before starting a new annotation"}

PutHelp("SSFC_APONTABESP", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFC_PARADAABER
aHelpPor := {"Existe apontamento de parada em aberto", " para a máquina"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFC_PARADAABER", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Utilize outra máquina"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFC_PARADAABER", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA002_FUNMED
aHelpPor := {"Somente poderá ser informada Função ", "Medição quando o parâmetro 'Por Medição'", " estiver ativo"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA002_FUNMED", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Selecione a opção 'Por Medição' antes de", " informar uma função"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA002_FUNMED", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA310_SOMINI
aHelpPor := {"Somente apontamentos iniciados podem ser", " finalizados"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA310_SOMINI", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Selecione um registro que esteja", " iniciado"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA310_SOMINI", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA319_MAQMED
aHelpPor := {"Máquina não realiza apontamento por ", "medição"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA319_MAQMED", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Selecione outra máquina"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA319_MAQMED", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA319_NAOMED
aHelpPor := {"A função de apontamento por medição não ", "está ligada"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA319_NAOMED", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Ative alterando para sim o parâmetro ", "através do botão F12"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA319_NAOMED", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA314_MEINV1
aHelpPor := {"Máquina realiza apontamento por medição ", "e não foram informados valores válidos ", " nos contadores"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA314_MEINV1", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Informe valores nos contadores ou ", "desative a função"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA314_MEINV1", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA314_MEINV2
aHelpPor := {"Contador inicial deve ser menor que o ", "contador final"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA314_MEINV2", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Verifique os valores informados nos ", "contadores"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA314_MEINV2", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA314_MAQMED
aHelpPor := {"Máquina não realiza apontamento por ", "medição"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA314_MAQMED", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Selecione outra máquina"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA314_MAQMED", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA314_NAOMED
aHelpPor := {"A função de apontamento por medição não ", "está ligada"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA314_NAOMED", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Ative alterando para sim o parâmetro ", "através do botão F12"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA314_NAOMED", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA310_ABUSER
aHelpPor := {"Somente o usuário que iniciou o ", "apontamento pode abandoná-lo"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA310_ABUSER", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Solicite ao usuário que iniciou o ", "apontamento que abandone o mesmo"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA310_ABUSER", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA313_ESTINI
aHelpPor := {"Somente apontamentos finalizados podem ", "ser estornados"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA313_ESTINI", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Selecione um registro que esteja ", "finalizado"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA313_ESTINI", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA319_INIMAQ
aHelpPor := {"Máquina não pode iniciar apontamento"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA319_INIMAQ", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Altere o parâmetro 'Inicia Split' no ", "cadastros de máquina ou selecione outra", " máquina"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA319_INIMAQ", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA310_ABAINI
aHelpPor := {"Somente apontamentos iniciados podem ser", " abandonados"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA310_ABAINI", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Selecione um apontamento de produção que", " esteja iniciado"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA310_ABAINI", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA319_INMQPR
aHelpPor := {"Máquina não pode iniciar apontamento ", "pois exige preparação"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA319_INMQPR", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Selecione outra máquina."}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA319_INMQPR", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA319_PREINI
aHelpPor := {"Existe apontamento de preparação ", "iniciado para esta máquina, portanto ", "apontamento de produção não pode ser", " iniciado"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA319_PREINI", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Selecione outra máquina."}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA319_PREINI", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA319_NAOPRE
aHelpPor := {"Não realizada preparação para este Split", ", portanto máquina que utiliza ", "preparação não pode iniciar este ", "apontamento de produção "}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA319_NAOPRE", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Realize um apontamento com preparação."}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA319_NAOPRE", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA319_ALOC
aHelpPor := {"Split já está alocado para outra máquina"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA319_ALOC", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Desaloque ou utilize a máquina do Split."}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA319_ALOC", aHelpPor, aHelpEng, aHelpSpa, .T.)

// SFCA311_APOPER
aHelpPor := {"Já existe apontamento de produção para a", " máquina e período informado"}
aHelpSpa := {}
aHelpEng := {}

PutHelp("PSFCA311_APOPER", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Altere a máquina selecionada ou as datas."}
aHelpSpa := {}
aHelpEng := {}

PutHelp("SSFCA311_APOPER", aHelpPor, aHelpEng, aHelpSpa, .T.)

Return Nil