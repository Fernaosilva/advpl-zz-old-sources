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
/*/{Protheus.doc} UPDRHCHI
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/ //Se hace un borrado de las consultas estandar antes de ingresralas al ambiente . Solicitado por conchita 12/02/15
//--------------------------------------------------------------------
Function UPDRHCHI( cEmpAmb, cFilAmb )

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
					MsgStop( "Atualização Realizada.", "UPDRHCHI" )
				Else
					MsgStop( "Atualização não Realizada.", "UPDRHCHI" )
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
			MsgStop( "Atualização não Realizada.", "UPDRHCHI" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPDRHCHI" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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
Local 	  aSX3      := {}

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
			cTexto:=""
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
			AutoGrLog( " Empresa / Filial...: " + SM0->M0_CODIGO + "/" +  SM0->M0_CODFIL )
			AutoGrLog( " Nome Empresa.......: " +  SM0->M0_NOMECOM )
			AutoGrLog( " Nome Filial........: " +  SM0->M0_NOME )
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

			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2(@CTEXTO)

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			UPDRHCH2(@CTEXTO)


			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX(@cTexto)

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

			//------------------------------------
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6(@cTexto)

			//------------------------------------
			// Atualiza o dicionário SX7
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7(@cTexto)

			//------------------------------------
			// Atualiza o dicionário SXA
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de pastas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA(@cTexto)

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB(@cTexto)
                    


			//------------------------------------
			// Atualiza o dicionário SX5, SX1, SX9 Y helps
			//------------------------------------

			UPDRHCH1(@cTexto)

			AutoGrLog(cTexto)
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

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2(CTEXTO)
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cCpoUpd   := " X2_NOMESPA "
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0


cTexto += "Ínicio da Atualização" + " SX2" + CRLF 

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
             "X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
             "X2_POSLGT" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }


dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )


//
// Tabela RG8
//
aAdd( aSX2, { ;
	'RG8'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'RG8'+cEmpr																, ; //X2_ARQUIVO
	'CORRESPONDÊNCIA DE PERÍODOS'											, ; //X2_NOME
	'CORRESPONDENCIA DE PERIODOS'											, ; //X2_NOMESPA
	'PERIOD CORRESPONDENCE'													, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	7																		} ) //X2_MODULO

//
// Tabela RGB
//
aAdd( aSX2, { ;
	'RGB'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'RGB'+cEmpr																, ; //X2_ARQUIVO
	'Incidências'															, ; //X2_NOME
	'Incidencias'															, ; //X2_NOMESPA
	'Incidences'															, ; //X2_NOMEENG
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'RGB_FILIAL+RGB_PROCES+RGB_MAT+RGB_PERIOD+RGB_SEMANA+RGB_ROTEIR+RGB_PD+RGB_CC+RGB_ITEM+RGB_CLVL+RGB_SEQ+RGB_DTREF', ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	7																		} ) //X2_MODULO

//
// Tabela RGC
//
aAdd( aSX2, { ;
	'RGC'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'RGC'+cEmpr																, ; //X2_ARQUIVO
	'Lugar de Pagamento'													, ; //X2_NOME
	'Lugar de Pago'															, ; //X2_NOMESPA
	'Payment Location'														, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'RGC_FILIAL+RGC_KEYLOC'													, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	7																		} ) //X2_MODULO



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
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + SM0->M0_CODIGO +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		MsUnLock()

	Else

		RecLock( "SX2", .F. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf

			EndIf
		Next nJ
		MsUnLock()

	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF 

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX(CTEXTO)
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0


cTexto += "Ínicio da Atualização" + " SIX" + CRLF 

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela RCO
//
aAdd( aSIX, { ;
	'RCO'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'RCO_FILIAL+RCO_CODIGO+RCO_NREPAT+RCO_ATIVID'							, ; //CHAVE
	'Cve Instituc+RUT'														, ; //DESCRICAO
	'Cve Instituc+RUT'														, ; //DESCSPA
	'Cve Instituc+RUT'														, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RCO'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'RCO_FILIAL+RCO_NREPAT'													, ; //CHAVE
	'RUT'																	, ; //DESCRICAO
	'RUT'																	, ; //DESCSPA
	'RUT'																	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RCO'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'RCO_FILIAL+RCO_NOME+RCO_CODIGO'										, ; //CHAVE
	'Institucion+Cve Instituc'												, ; //DESCRICAO
	'Institucion+Cve Instituc'												, ; //DESCSPA
	'Institucion+Cve Instituc'												, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RCO'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'RCO_FILIAL+RCO_ATIVID+RCO_CODIGO'										, ; //CHAVE
	'Tpo Instituc+RUT+Cve Instituc'											, ; //DESCRICAO
	'Tpo Instituc+RUT+Cve Instituc'											, ; //DESCSPA
	'Tpo Instituc+RUT+Cve Instituc'											, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


//
// Tabela SRA
//
aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'RA_FILIAL+RA_MAT'														, ; //CHAVE
	'Matricula'																, ; //DESCRICAO
	'Matricula'																, ; //DESCSPA
	'Registration'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'RA_FILIAL+RA_CC+RA_MAT'												, ; //CHAVE
	'Centro Custo + Matricula'												, ; //DESCRICAO
	'Centro Costo + Matricula'												, ; //DESCSPA
	'Cost Center + Registration'											, ; //DESCENG
	'S'																		, ; //PROPRI
	'SI3'																	, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'RA_FILIAL+RA_NOME+RA_MAT'												, ; //CHAVE
	'Nome + Matricula'														, ; //DESCRICAO
	'Nombre + Matricula'													, ; //DESCSPA
	'Name + Registration'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'RA_FILIAL+RA_TNOTRAB+RA_SEQTURN+RA_REGRA+RA_MAT'						, ; //CHAVE
	'Turno Trab. + Seq.Ini.Turn + Regra Apont. + Matricula'					, ; //DESCRICAO
	'Turno Trab. + Sec Ini.Turn + Regla Apunte + Matricula'					, ; //DESCSPA
	'Work Shift + Shi.Sta.Seq. + Annot. Rule + Registration'				, ; //DESCENG
	'S'																		, ; //PROPRI
	'SR6'																	, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'RA_FILIAL+RA_CIC'														, ; //CHAVE
	'RUT'																	, ; //DESCRICAO
	'RUT'																	, ; //DESCSPA
	'RUT'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'RA_FILIAL+RA_PIS'														, ; //CHAVE
	'P.I.S.'																, ; //DESCRICAO
	'P.I.S'																	, ; //DESCSPA
	'PIS'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'7'																		, ; //ORDEM
	'RA_FILIAL+RA_CODFUNC'													, ; //CHAVE
	'Cod. Funcao'															, ; //DESCRICAO
	'Cod. Funcion'															, ; //DESCSPA
	'Funct. Cd'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'SRJ'																	, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'8'																		, ; //ORDEM
	'RA_FILIAL+RA_CC+RA_NOME'												, ; //CHAVE
	'Centro Custo + Nome'													, ; //DESCRICAO
	'Centro Costo + Nombre'													, ; //DESCSPA
	'Cost Center + Name'													, ; //DESCENG
	'S'																		, ; //PROPRI
	'SI3'																	, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'9'																		, ; //ORDEM
	'RA_CRACHA+RA_FILIAL'													, ; //CHAVE
	'Nr. Cracha + Filial'													, ; //DESCRICAO
	'Nr. Credenc. + Sucursal'												, ; //DESCSPA
	'Badge number + Branch'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'A'																		, ; //ORDEM
	'RA_APELIDO+RA_FILIAL'													, ; //CHAVE
	'Apelido + Filial'														, ; //DESCRICAO
	'Apodo + Sucursal'														, ; //DESCSPA
	'Nickname + Branch'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'B'																		, ; //ORDEM
	'RA_FILIAL+RA_CODIGO'													, ; //CHAVE
	'Cod Profiss'															, ; //DESCRICAO
	'Cod Profes.'															, ; //DESCSPA
	'Prof.Code'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'C'																		, ; //ORDEM
	'RA_FILIAL+RA_CARGO'													, ; //CHAVE
	'Cargo'																	, ; //DESCRICAO
	'Cargo'																	, ; //DESCSPA
	'Position'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'SQ3'																	, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'D'																		, ; //ORDEM
	'RA_MAT+RA_FILIAL'														, ; //CHAVE
	'Matricula + Filial'													, ; //DESCRICAO
	'Matricula + Sucursal'													, ; //DESCSPA
	'Registration + Branch'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'E'																		, ; //ORDEM
	'RA_NOME+RA_FILIAL'														, ; //CHAVE
	'Nome + Filial'															, ; //DESCRICAO
	'Nombre + Sucursal'														, ; //DESCSPA
	'Name + Branch'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'F'																		, ; //ORDEM
	'RA_FILIAL+RA_MAT+RA_PROCES'											, ; //CHAVE
	'Matricula + Cod Processo'												, ; //DESCRICAO
	'Matricula + Cod.Proceso'												, ; //DESCSPA
	'Registration + ProcessCode'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'G'																		, ; //ORDEM
	'RA_FILIAL+RA_PROCES+RA_MAT'											, ; //CHAVE
	'Cod Processo + Matricula'												, ; //DESCRICAO
	'Cod.Proceso + Matricula'												, ; //DESCSPA
	'ProcessCode + Registration'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'H'																		, ; //ORDEM
	'RA_FILIAL+RA_PROCES+RA_CC+RA_MAT'										, ; //CHAVE
	'Cod Processo + Centro Custo + Matricula'								, ; //DESCRICAO
	'Cod.Proceso + Centro Costo + Matricula'								, ; //DESCSPA
	'ProcessCode + Cost Center + Registration'								, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'I'																		, ; //ORDEM
	'RA_FILIAL+RA_PROCES+RA_CODFUNC'										, ; //CHAVE
	'Cod Processo + Cod. Funcao'											, ; //DESCRICAO
	'Cod.Proceso + Cod. Funcion'											, ; //DESCSPA
	'ProcessCode + Funct. Cd'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'L'																		, ; //ORDEM
	'RA_CIC+RA_FILIAL+RA_MAT'												, ; //CHAVE
	'RUT + Filial + Matricula'												, ; //DESCRICAO
	'RUT + Sucursal + Matricula'											, ; //DESCSPA
	'RUT + Branch + Registration'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'N'																		, ; //ORDEM
	'RA_FILIAL+RA_DEPTO+RA_MAT'												, ; //CHAVE
	'Cod. Depto. + Matricula'												, ; //DESCRICAO
	'Cod. Depto. + Matricula'												, ; //DESCSPA
	'Dep. Code + Registration'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'O'																		, ; //ORDEM
	'RA_FILIAL+RA_DEPTO+RA_NOME'											, ; //CHAVE
	'Cod. Depto. + Nome'													, ; //DESCRICAO
	'Cod. Depto. + Nombre'													, ; //DESCSPA
	'Dep. Code + Name'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'P'																		, ; //ORDEM
	'RA_FILIAL+RA_PROCES+RA_DEPTO+RA_MAT'									, ; //CHAVE
	'Cod Processo + Cod. Depto. + Matricula'								, ; //DESCRICAO
	'Cod.Proceso + Cod. Depto. + Matricula'									, ; //DESCSPA
	'ProcessCode + Dep. Code + Registration'								, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'Q'																		, ; //ORDEM
	'RA_CODUNIC+RA_FILIAL'													, ; //CHAVE
	'Cód.Único + Filial'													, ; //DESCRICAO
	'Cod. Unico + Sucursal'													, ; //DESCSPA
	'Sgl.Code + Branch'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SRA'																	, ; //INDICE
	'R'																		, ; //ORDEM
	'RA_FILIAL+RA_PROCES+RA_TNOTRAB+RA_SEQTURN+RA_REGRA+RA_MAT'				, ; //CHAVE
	'Cod Processo + Turno Trab. + Seq.Ini.Turn + Regra Apont. + Matricula'		, ; //DESCRICAO
	'Cod.Proceso + Turno Trab. + Sec Ini.Turn + Regla Apunte + Matricula'		, ; //DESCSPA
	'ProcessCode + Work Shift + Shi.Sta.Seq. + Annot. Rule + Registration'		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ





//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )


SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF 
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !Empty(aSIX[nI][3])
		//!StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
		  //  StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" ) 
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

cTexto += CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF 

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6(CTEXTO)
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local lContinua := .T.
Local lReclock  := .T.
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto += "Ínicio da Atualização" + " SX6" + CRLF 

aEstrut := { "X6_FIL"    , "X6_VAR"    , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , ;
             "X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2"  , "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", ;
             "X6_CONTENG", "X6_PROPRI" , "X6_VALID"  , "X6_INIT"   , "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" , ;
             "X6_PYME"   }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_REPEMP'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Nome do diretor ou representante da empresa'							, ; //X6_DESCRIC
	'Nombre del director o representante de la empresa'						, ; //X6_DSCSPA
	'Name of company director or representative'							, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	'HUGO'																	, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	'N'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_REPPUE'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Descrição do posto de representante'									, ; //X6_DESCRIC
	'Descripción del puesto de representate'								, ; //X6_DSCSPA
	'Description of representative station'									, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	'GTE'																	, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	'N'																		} ) //X6_PYME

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
	''																		, ; //X6_VALID
	'.T.'																	, ; //X6_INIT
	'.T.'																	, ; //X6_DEFPOR
	'.T.'																	, ; //X6_DEFSPA
	'.T.'																	, ; //X6_DEFENG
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
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	'.T.'																	, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	'S'																		} ) //X6_PYME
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
		cTexto += "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [" + AllTrim( aSX6[nI][13] ) + "]" + CRLF 
	Else
		lContinua := .T.
		lReclock  := .F.
		cTexto += "Foi alterado o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " de [" + ;
		AllTrim( SX6->X6_CONTEUD ) + "]" + " para [" + AllTrim( aSX6[nI][13] ) + "]"  + CRLF 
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

cTexto += CRLF + "Final da Atualização" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF 

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7(CTEXTO)
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto += "Ínicio da Atualização" + " SX7" + CRLF 

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }


//
// Campo RCJ_CCAF
//
aAdd( aSX7, { ;
	'RCJ_CCAF'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("RCO",4,xFilial("RCO")+"5"+M->RCJ_CCAF,"RCO_NOME")'	, ; //X7_REGRA
	'RCJ_DESCAF'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RCJ_MUTUAL
//
aAdd( aSX7, { ;
	'RCJ_MUTUAL'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("RCO",4,xFilial("RCO")+"4"+M->RCJ_MUTUAL,"RCO_NOME")', ; //X7_REGRA
	'RCJ_DESMUT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo R8_CONTINU
//
aAdd( aSX7, { ;
	'R8_CONTINU'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'gp240DiasEmp()'														, ; //X7_REGRA
	'R8_DIASEMP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo R8_DATAFIM
//
aAdd( aSX7, { ;
	'R8_DATAFIM'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'gp240DiasEmp()'														, ; //X7_REGRA
	'R8_DIASEMP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'R8_DATAFIM'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'gp240CalcNumDias()'													, ; //X7_REGRA
	'R8_DURACAO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo R8_DATAINI
//
aAdd( aSX7, { ;
	'R8_DATAINI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'gp240CalcDtFim()'														, ; //X7_REGRA
	'R8_DATAFIM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'R8_DATAINI'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'gp240DiasEmp()'														, ; //X7_REGRA
	'R8_DIASEMP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo R8_DURACAO
//
aAdd( aSX7, { ;
	'R8_DURACAO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'gp240DiasEmp()'														, ; //X7_REGRA
	'R8_DIASEMP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'R8_DURACAO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'gp240CalcDtFim()'														, ; //X7_REGRA
	'R8_DATAFIM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo R8_TIPOAFA
//
aAdd( aSX7, { ;
	'R8_TIPOAFA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'RCM->RCM_DESCRI'														, ; //X7_REGRA
	'R8_DESCTP'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'RCM'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("RCM")+M->R8_TIPOAFA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'R8_TIPOAFA'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'RCM->RCM_PD'															, ; //X7_REGRA
	'R8_PD'																	, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'RCM'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("RCM")+M->R8_TIPOAFA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'R8_TIPOAFA'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'gp240CalcDtFim()'														, ; //X7_REGRA
	'R8_DATAFIM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'R8_TIPOAFA'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'gp240DiasEmp()'														, ; //X7_REGRA
	'R8_DIASEMP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
aAdd( aSX7, { ;
	'R8_TIPOAFA'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'fTpAfa()'																, ; //X7_REGRA
	'R8_INSTPAG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'RCM'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("RCM")+SR8->R8_TIPOAFA'										, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
//
// Campo RA_ADMISSA
//
aAdd( aSX7, { ;
	'RA_ADMISSA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RA_OPCAO := M->RA_ADMISSA'											, ; //X7_REGRA
	'RA_OPCAO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_CARGO
//
aAdd( aSX7, { ;
	'RA_CARGO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'RaCargoX7Regra()'														, ; //X7_REGRA
	'RA_DCARGO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SQ3'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SQ3")+M->RA_CARGO'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->RA_CARGO)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CARGO'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'GPEA010FUNVLD("C")'													, ; //X7_REGRA
	'RA_SALARIO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_CC
//
aAdd( aSX7, { ;
	'RA_CC'																	, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RA_DESCCC := CTT->CTT_DESC01'										, ; //X7_REGRA
	'RA_DESCCC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'CTT'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("CTT")+M->RA_CC'												, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_CIC
//
aAdd( aSX7, { ;
	'RA_CIC'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'N12->N12_NOME'															, ; //X7_REGRA
	'RA_NOME'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'N12'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'XFILIAL("N12")+M->RA_CIC'												, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'GETNEWPAR("MV_SIGAGSP","0") == "1"'									} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CIC'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'N12->N12_END'															, ; //X7_REGRA
	'RA_ENDEREC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'GETNEWPAR("MV_SIGAGSP","0") == "1"'									} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CIC'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'N12->N12_BAIRRO'														, ; //X7_REGRA
	'RA_BAIRRO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'GETNEWPAR("MV_SIGAGSP","0") == "1"'									} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CIC'																, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'N12->N12_MUN'															, ; //X7_REGRA
	'RA_MUNICIP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'GETNEWPAR("MV_SIGAGSP","0") == "1"'									} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CIC'																, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'N12->N12_EST'															, ; //X7_REGRA
	'RA_ESTADO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'GETNEWPAR("MV_SIGAGSP","0") == "1"'									} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CIC'																, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'N12->N12_CEP'															, ; //X7_REGRA
	'RA_CEP'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'GETNEWPAR("MV_SIGAGSP","0") == "1"'									} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CIC'																, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	'N12->N12_EMAIL'														, ; //X7_REGRA
	'RA_EMAIL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'GETNEWPAR("MV_SIGAGSP","0") == "1"'									} ) //X7_CONDIC

//
// Campo RA_CODFUNC
//
aAdd( aSX7, { ;
	'RA_CODFUNC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Gpea010Gat01()'														, ; //X7_REGRA
	'RA_SALARIO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRJ'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRJ")+M->RA_CODFUNC'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Left(cModulo,1)<>"Q"'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CODFUNC'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RA_DESCFUN := SRJ->RJ_DESC'											, ; //X7_REGRA
	'RA_DESCFUN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRJ'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRJ")+M->RA_CODFUNC'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CODFUNC'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'Iif( Inclui,M->RA_CARGO := SRJ->RJ_CARGO,M->RA_CARGO)'					, ; //X7_REGRA
	'RA_CARGO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRJ'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRJ")+M->RA_CODFUNC'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Left(cModulo,1)<>"Q"'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RA_CODFUNC'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'Iif( Inclui,M->RA_CARGO := SRJ->RJ_CARGO,M->RA_CARGO)'					, ; //X7_REGRA
	'RA_CARGO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRJ'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRJ")+M->RA_CODFUNC'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Left(cModulo,1)<>"Q"'													} ) //X7_CONDIC

//
// Campo RA_DEPTO
//
aAdd( aSX7, { ;
	'RA_DEPTO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SQB->QB_DESCRIC'														, ; //X7_REGRA
	'RA_DDEPTO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SQB'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SQB")+M->RA_DEPTO'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_GRINRAI
//
aAdd( aSX7, { ;
	'RA_GRINRAI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RA_DESCGIN := SUBS(SX5->X5_DESCRI,1,50)'							, ; //X7_REGRA
	'RA_DESCGIN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX5'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SX5")+"26"+M->RA_GRINRAI'										, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_HRSMES
//
aAdd( aSX7, { ;
	'RA_HRSMES'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RA_HRSMES / 5'														, ; //X7_REGRA
	'RA_HRSEMAN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_NACIONA
//
aAdd( aSX7, { ;
	'RA_NACIONA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'If(M->RA_NACIONA="10","00",Right(Str(Year(dDataBase),4),2))'			, ; //X7_REGRA
	'RA_ANOCHEG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_PRINOME
//
aAdd( aSX7, { ;
	'RA_PRINOME'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'ALLTRIM(RA_PRISOBR)+ " "+ALLTRIM(RA_SECSOBR) +" "+ALLTRIM(RA_PRINOME)'		, ; //X7_REGRA
	'RA_NOME'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_PRINOME
//
aAdd( aSX7, { ;
	'RA_PRINOME'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'ALLTRIM(RA_PRISOBR)+ " "+ALLTRIM(RA_SECSOBR) +" "+ALLTRIM(RA_PRINOME)'		, ; //X7_REGRA
	'RA_NOMECMP'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_PRISOBR
//
aAdd( aSX7, { ;
	'RA_PRISOBR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'ALLTRIM(RA_PRISOBR)+ " "+ALLTRIM(RA_SECSOBR) +" "+ALLTRIM(RA_PRINOME)'		, ; //X7_REGRA
	'RA_NOME'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_PRISOBR
//
aAdd( aSX7, { ;
	'RA_PRISOBR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'ALLTRIM(RA_PRISOBR)+ " "+ALLTRIM(RA_SECSOBR) +" "+ALLTRIM(RA_PRINOME)'		, ; //X7_REGRA
	'RA_NOMECMP'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_SECSOBR
//
aAdd( aSX7, { ;
	'RA_SECSOBR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'ALLTRIM(RA_PRISOBR)+ " "+ALLTRIM(RA_SECSOBR) +" "+ALLTRIM(RA_PRINOME)'		, ; //X7_REGRA
	'RA_NOME'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


//
// Campo RA_SECSOBR
//
aAdd( aSX7, { ;
	'RA_SECSOBR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'ALLTRIM(RA_PRISOBR)+ " "+ALLTRIM(RA_SECSOBR) +" "+ALLTRIM(RA_PRINOME)'		, ; //X7_REGRA
	'RA_NOMECMP'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_SINDICA
//
aAdd( aSX7, { ;
	'RA_SINDICA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RA_DESCSIN := RCE->RCE_DESCRI'										, ; //X7_REGRA
	'RA_DESCSIN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'RCE'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("RCE")+M->RA_SINDICA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RA_FECAUM
//
aAdd( aSX7, { ;
	'RA_FECAUM'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RA_FECAUM'	              									, ; //X7_REGRA
	'RA_DATAALT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''															    		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''									                         		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
//
// Campo RA_AFP
//
aAdd( aSX7, { ;
	'RA_AFP'														    	, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'fDesc("RCO","1"+M->RA_AFP,"RCO_NOME",,RCJ->RCJ_FILIAL,4)'							, ; //X7_REGRA
	'RA_DESAFP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''															    		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''									                         		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
//
// Campo RA_OBRASOC
//
aAdd( aSX7, { ;
	'RA_OBRASOC'													    	, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'fDesc("RCO","2"+M->RA_OBRASOC,"RCO_NOME",,RCJ->RCJ_FILIAL,4)'						, ; //X7_REGRA
	'RA_DESCOBR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''															    		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''									                         		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


//
// Campo RA_TNOTRAB
//
aAdd( aSX7, { ;
	'RA_TNOTRAB'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RA_DESCTUR := SR6->R6_DESC'											, ; //X7_REGRA
	'RA_DESCTUR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SR6'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SR6")+M->RA_TNOTRAB'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RCH_MES
//
aAdd( aSX7, { ;
	'RCH_MES'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RCH_MES'													, ; //X7_REGRA
	'RCH_SEQUE'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RCK_PARCPG
//
aAdd( aSX7, { ;
	'RCK_PARCPG'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'gp415QtdePg()'															, ; //X7_REGRA
	'RCK_QTDEPG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RCK_STATUS
//
aAdd( aSX7, { ;
	'RCK_STATUS'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'gp415QtdePg()'															, ; //X7_REGRA
	'RCK_QTDEPG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RCK_STATUS'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'If(M->RCK_STATUS = "5", CTOD("//"), gp415Inic("RK_DTVENC"))'			, ; //X7_REGRA
	'RCK_PXVCTO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RCM_TIPOAF
//
aAdd( aSX7, { ;
	'RCM_TIPOAF'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'If(M->RCM_TIPOAF == "2", 999, if(M->RCM_TIPOAF == "3", 0, M->RCM_DIASEM))'	, ; //X7_REGRA
	'RCM_DIASEM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RC_MAT
//
aAdd( aSX7, { ;
	'RC_MAT'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'If(M->RC_TIPO1 == " " , M->RC_TIPO1 := SRV->RV_TIPO , M->RC_TIPO1)'	, ; //X7_REGRA
	'RC_TIPO1'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RC_PD
//
aAdd( aSX7, { ;
	'RC_PD'																	, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'If(M->RC_TIPO1 == " " , M->RC_TIPO1 := SRV->RV_TIPO , M->RC_TIPO1)'	, ; //X7_REGRA
	'RC_TIPO1'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRV") + M->RC_PD'												, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RC_QTDSEM
//
aAdd( aSX7, { ;
	'RC_QTDSEM'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'MIN(ROUND(M->RC_QTDSEM * fParProf("RCE_NROSEM"), 2), 999.99)'			, ; //X7_REGRA
	'RC_HORAS'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RD_HORINFO
//
aAdd( aSX7, { ;
	'RD_HORINFO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'RD_HORINFO'															, ; //X7_REGRA
	'RD_HORAS'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RD_PERIODO
//
aAdd( aSX7, { ;
	'RD_PERIODO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'If(!Empty(M->RD_PERIODO), gp120RetDtRef(M->RD_PERIODO), CTOD("//"))'		, ; //X7_REGRA
	'RD_DTREF'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RD_PERIODO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'gp240RetCont("RCF", 1, xFilial("RCF") + SRA->RA_PROCES + M->RD_PERIODO, "RCF_ROTEIR")', ; //X7_REGRA
	'RD_ROTEIR'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RD_QTDSEM
//
aAdd( aSX7, { ;
	'RD_QTDSEM'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'MIN(ROUND(M->RD_QTDSEM * fParProf("RCE_NROSEM"), 2), 999.99)'			, ; //X7_REGRA
	'RD_HORAS'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RD_VALINFO
//
aAdd( aSX7, { ;
	'RD_VALINFO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'RD_VALINFO'															, ; //X7_REGRA
	'RD_VALOR'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_ENTRA1
//
aAdd( aSX7, { ;
	'RF3_ENTRA1'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA1'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA1'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA1'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA1'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_ENTRA2
//
aAdd( aSX7, { ;
	'RF3_ENTRA2'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA2'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA2'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA2'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA2'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT1:= fHrsTrabGat("I","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRINT1'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA2'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_ENTRA3
//
aAdd( aSX7, { ;
	'RF3_ENTRA3'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA3'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA3'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA3'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA3'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT2:= fHrsTrabGat("I","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRINT2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA3'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_ENTRA4
//
aAdd( aSX7, { ;
	'RF3_ENTRA4'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA4'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA4'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA4'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA4'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT3:= fHrsTrabGat("I","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRINT3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_ENTRA4'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_INTER1
//
aAdd( aSX7, { ;
	'RF3_INTER1'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRINT1:= fHrsTrabGat("I","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRINT1'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_INTER1'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_INTER2
//
aAdd( aSX7, { ;
	'RF3_INTER2'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRINT2:= fHrsTrabGat("I","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRINT2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_INTER2'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_INTER3
//
aAdd( aSX7, { ;
	'RF3_INTER3'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRINT3:= fHrsTrabGat("I","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRINT3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_INTER3'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_JND1CO
//
aAdd( aSX7, { ;
	'RF3_JND1CO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND1CO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND1CO'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND1CO'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND1CO'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT1:= fHrsTrabGat("I","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRINT1'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND1CO'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_JND2CO
//
aAdd( aSX7, { ;
	'RF3_JND2CO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND2CO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND2CO'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND2CO'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND2CO'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT1:= fHrsTrabGat("I","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRINT1'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND2CO'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_JND3CO
//
aAdd( aSX7, { ;
	'RF3_JND3CO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND3CO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND3CO'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND3CO'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND3CO'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT1:= fHrsTrabGat("I","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRINT1'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND3CO'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_JND4CO
//
aAdd( aSX7, { ;
	'RF3_JND4CO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND4CO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND4CO'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND4CO'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND4CO'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT1:= fHrsTrabGat("I","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRINT1'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_JND4CO'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_SAIDA1
//
aAdd( aSX7, { ;
	'RF3_SAIDA1'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA1'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA1'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA1'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA1'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT1:= fHrsTrabGat("I","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRINT1'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA1'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_SAIDA2
//
aAdd( aSX7, { ;
	'RF3_SAIDA2'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA2'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA2'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA2'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA2'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT2:= fHrsTrabGat("I","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRINT2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA2'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_SAIDA3
//
aAdd( aSX7, { ;
	'RF3_SAIDA3'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA3'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA3'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA3'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA3'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRINT3:= fHrsTrabGat("I","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRINT3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA3'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RF3_SAIDA4
//
aAdd( aSX7, { ;
	'RF3_SAIDA4'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RF3_HRTRAB:= fHrsTrabGat("H","RF3","MB","1")'						, ; //X7_REGRA
	'RF3_HRTRAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA4'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA2:= fHrsTrabGat("H","RF3","MB","2")'						, ; //X7_REGRA
	'RF3_HRTRA2'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA4'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA3:= fHrsTrabGat("H","RF3","MB","3")'						, ; //X7_REGRA
	'RF3_HRTRA3'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA4'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'M->RF3_HRTRA4:= fHrsTrabGat("H","RF3","MB","4")'						, ; //X7_REGRA
	'RF3_HRTRA4'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RF3_SAIDA4'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'M->RF3_HRSTOT:= fHrsTrabGat("T","RF3","MB")'							, ; //X7_REGRA
	'RF3_HRSTOT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RG1_CODTAB
//
aAdd( aSX7, { ;
	'RG1_CODTAB'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'RCB->RCB_DESC'															, ; //X7_REGRA
	'RG1_DESTAB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'RCB'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'XFILIAL("RCB")+M->RG1_CODTAB'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RG1_PD
//
aAdd( aSX7, { ;
	'RG1_PD'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SRV->RV_DESC'															, ; //X7_REGRA
	'RG1_DESCPD'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'XFILIAL("SRV")+M->RG1_PD'												, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RGA_CALCUL
//
aAdd( aSX7, { ;
	'RGA_CALCUL'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SRY->RY_DESC'															, ; //X7_REGRA
	'RG7_DESCPD'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRY'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("RGA")+M->RGA_CALCUL'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RGA_PROCES
//
aAdd( aSX7, { ;
	'RGA_PROCES'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"fDesc('RCJ', M->RGA_PROCES, 'RCJ_DESCRI')"								, ; //X7_REGRA
	'RGA_DESPRO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RK_JUROANO
//
aAdd( aSX7, { ;
	'RK_JUROANO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'fJrAnotoMes(M->RK_JUROANO)'											, ; //X7_REGRA
	'RK_JUROMES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RK_JUROMES
//
aAdd( aSX7, { ;
	'RK_JUROMES'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'0'																		, ; //X7_REGRA
	'RK_JUROANO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RK_PARCELA
//
aAdd( aSX7, { ;
	'RK_PARCELA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'(M->RK_VALORPA * M->RK_PARCELA) - M->RK_VLRPAGO'						, ; //X7_REGRA
	'RK_VLSALDO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RK_VALORPA
//
aAdd( aSX7, { ;
	'RK_VALORPA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'(M->RK_VALORPA * M->RK_PARCELA) - M->RK_VLRPAGO'						, ; //X7_REGRA
	'RK_VLSALDO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RK_VALORTO
//
aAdd( aSX7, { ;
	'RK_VALORTO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->RK_VALORTO - M->RK_VLRPAGO'											, ; //X7_REGRA
	'RK_VLSALDO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RM_CODFOR
//
aAdd( aSX7, { ;
	'RM_CODFOR'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'RC2->RC2_DESC'															, ; //X7_REGRA
	'RM_DESCFOR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'RC2'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("RC2")+M->RM_CODFOR'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RM_LEEACU
//
aAdd( aSX7, { ;
	'RM_LEEACU'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'"2"'																	, ; //X7_REGRA
	'RM_LEEAUS'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'M->RM_LEEACU == "1"'													} ) //X7_CONDIC

//
// Campo RM_LEEAUS
//
aAdd( aSX7, { ;
	'RM_LEEAUS'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Gp160ValidSelect()'													, ; //X7_REGRA
	'RM_LEEAUS'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RM_LEEBEN
//
aAdd( aSX7, { ;
	'RM_LEEBEN'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Gp160ValidSelect()'													, ; //X7_REGRA
	'RM_LEEBEN'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RM_LEEFIX
//
aAdd( aSX7, { ;
	'RM_LEEFIX'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'gp160ValidSelect()'													, ; //X7_REGRA
	'RM_LEEFIX'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RM_LEEINC
//
aAdd( aSX7, { ;
	'RM_LEEINC'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Gp160ValidSelect()'													, ; //X7_REGRA
	'RM_LEEINC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RM_LEEPRE
//
aAdd( aSX7, { ;
	'RM_LEEPRE'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Gp160ValidSelect()'													, ; //X7_REGRA
	'RM_LEEPRE'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo RM_VERBA
//
aAdd( aSX7, { ;
	'RM_VERBA'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SRV->RV_DESC'															, ; //X7_REGRA
	'RM_DESCPD'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRV")+M->RM_VERBA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RM_VERBA'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SRV->RV_LEEPRE'														, ; //X7_REGRA
	'RM_LEEPRE'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRV")+M->RM_VERBA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RM_VERBA'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'SRV->RV_LEEAUS'														, ; //X7_REGRA
	'RM_LEEAUS'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRV")+M->RM_VERBA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RM_VERBA'																, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'SRV->RV_LEEACU'														, ; //X7_REGRA
	'RM_LEEACU'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRV")+M->RM_VERBA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RM_VERBA'																, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'SRV->RV_LEEINC'														, ; //X7_REGRA
	'RM_LEEINC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRV")+M->RM_VERBA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RM_VERBA'																, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'SRV->RV_CODFOR'														, ; //X7_REGRA
	'RM_CODFOR'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRV")+M->RM_VERBA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RM_VERBA'																, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	'RC2->RC2_DESC'															, ; //X7_REGRA
	'RM_DESCFOR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'RC2'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("RC2")+SRV->RV_CODFOR'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'RM_VERBA'																, ; //X7_CAMPO
	'008'																	, ; //X7_SEQUENC
	'SRV->RV_LEEFIX'														, ; //X7_REGRA
	'RM_LEEFIX'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SRV'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SRV")+M->RM_VERBA'											, ; //X7_CHAVE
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

cTexto += CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF 

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Pastas

@author TOTVS Protheus
@since  30/01/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA(CTEXTO)
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nPosAgr   := 0
Local lAlterou  := .F.

cTexto += "Ínicio da Atualização" + " SXA" + CRLF 
aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_AGRUP"  , "XA_TIPO"   , ;
             "XA_PROPRI" }


//
// Tabela CC2
//
aAdd( aSXA, { ;
	'CC2'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Cadastrais'															, ; //XA_DESCRIC
	'Registrales'															, ; //XA_DESCSPA
	'Register'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'CC2'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Fiscal'																, ; //XA_DESCRIC
	'Fiscal'																, ; //XA_DESCSPA
	'Fiscal'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

//
// Tabela RF3
//
aAdd( aSXA, { ;
	'RF3'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Geral'																	, ; //XA_DESCRIC
	'General'																, ; //XA_DESCSPA
	'General'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RF3'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Horários'																, ; //XA_DESCRIC
	'Horarios'																, ; //XA_DESCSPA
	'Schedules'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RF3'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'Intervalos'															, ; //XA_DESCRIC
	'Intervalos'															, ; //XA_DESCSPA
	'Intervals'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RF3'																	, ; //XA_ALIAS
	'4'																		, ; //XA_ORDEM
	'Limites'																, ; //XA_DESCRIC
	'Limites'																, ; //XA_DESCSPA
	'Limits'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RF3'																	, ; //XA_ALIAS
	'5'																		, ; //XA_ORDEM
	'Jornada Continua'														, ; //XA_DESCRIC
	'Jornada Continua'														, ; //XA_DESCSPA
	'Continuous Working Day'												, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RF3'																	, ; //XA_ALIAS
	'6'																		, ; //XA_ORDEM
	'Totais'																, ; //XA_DESCRIC
	'Totales'																, ; //XA_DESCSPA
	'Totals'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

//
// Tabela SRA
//
aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Cadastrais'															, ; //XA_DESCRIC
	'De Registro'															, ; //XA_DESCSPA
	'Records'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Funcionais'															, ; //XA_DESCRIC
	'Funcionales'															, ; //XA_DESCSPA
	'Registration'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'No.Documentos'															, ; //XA_DESCRIC
	'Nro. Documentos'														, ; //XA_DESCSPA
	'Document No.'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'4'																		, ; //XA_ORDEM
	'Beneficios'															, ; //XA_DESCRIC
	'Beneficios'															, ; //XA_DESCSPA
	'Benefits'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'5'																		, ; //XA_ORDEM
	'Controle de Ponto'														, ; //XA_DESCRIC
	'Control de reloj registrador'											, ; //XA_DESCSPA
	'Time Book Control'														, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'6'																		, ; //XA_ORDEM
	'Outras Informacoes'													, ; //XA_DESCRIC
	'Otra informacion'														, ; //XA_DESCSPA
	'Other Information'														, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'7'																		, ; //XA_ORDEM
	'Cargos e Salarios'														, ; //XA_DESCRIC
	'Cargos y Salarios'														, ; //XA_DESCSPA
	'Jobs and Salaries'														, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'8'																		, ; //XA_ORDEM
	'Previsionales'															, ; //XA_DESCRIC
	'Previsionales'															, ; //XA_DESCSPA
	'Preventive'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'9'																		, ; //XA_ORDEM
	'Contrato'																, ; //XA_DESCRIC
	'Contrato'																, ; //XA_DESCSPA
	'Contract'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'A'																		, ; //XA_ORDEM
	'Entidades'																, ; //XA_DESCRIC
	'Entidades'																	, ; //XA_DESCSPA
	'Entities'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRA'																	, ; //XA_ALIAS
	'B'																		, ; //XA_ORDEM
	'PrePaga'																, ; //XA_DESCRIC
	'Prepaga'																, ; //XA_DESCSPA
	'Prepaid'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

//
// Tabela SRV
//
aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'0'																		, ; //XA_ORDEM
	'Geral'																	, ; //XA_DESCRIC
	'General'																, ; //XA_DESCSPA
	'General'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Incidencias'															, ; //XA_DESCRIC
	'Incidencias'															, ; //XA_DESCSPA
	'Incidences'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Contabilizacao'														, ; //XA_DESCRIC
	'Contabilizacion'														, ; //XA_DESCSPA
	'Recording'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'Medias'																, ; //XA_DESCRIC
	'Promedios'																, ; //XA_DESCSPA
	'Averages'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'4'																		, ; //XA_ORDEM
	'Anuais'																, ; //XA_DESCRIC
	'Anuales'																, ; //XA_DESCSPA
	'Annualy'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'5'																		, ; //XA_ORDEM
	'Dissidio Retroativo'													, ; //XA_DESCRIC
	'Pacto Salarial Retroactivo'											, ; //XA_DESCSPA
	'Retroactive Labour Agreement'											, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'6'																		, ; //XA_ORDEM
	'Outras Informações'													, ; //XA_DESCRIC
	'Otra informacion'														, ; //XA_DESCSPA
	'Other Information'														, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'7'																		, ; //XA_ORDEM
	'Integrações'															, ; //XA_DESCRIC
	'Integraciones'															, ; //XA_DESCSPA
	'Integrations'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'8'																		, ; //XA_ORDEM
	'Controle de Ponto'														, ; //XA_DESCRIC
	'Control de Reloj R. E.'												, ; //XA_DESCSPA
	'Time and Attendance Control'											, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'9'																		, ; //XA_ORDEM
	'Sicoss'																, ; //XA_DESCRIC
	'Sicoss'																, ; //XA_DESCSPA
	'Sicoss'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'A'																		, ; //XA_ORDEM
	'Férias'																, ; //XA_DESCRIC
	'Vacaciones'															, ; //XA_DESCSPA
	'Vacations'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'B'																		, ; //XA_ORDEM
	'13Salário'																, ; //XA_DESCRIC
	'SAC'																	, ; //XA_DESCSPA
	'Year End Bonus'														, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SRV'																	, ; //XA_ALIAS
	'C'																		, ; //XA_ORDEM
	'ImpRenda'																, ; //XA_DESCRIC
	'Ganancias'																, ; //XA_DESCSPA
	'Income Tax'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

//
// Tabela RCE
//
aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Cadastrais'															, ; //XA_DESCRIC
	'De registro'															, ; //XA_DESCSPA
	'Record Data'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Dissidio'																, ; //XA_DESCRIC
	'Pacto salarial'														, ; //XA_DESCSPA
	'Labor Agreement'														, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'Media'																	, ; //XA_DESCRIC
	'Promedio'																, ; //XA_DESCSPA
	'Average'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'4'																		, ; //XA_ORDEM
	'Professor'																, ; //XA_DESCRIC
	'Profesor'																, ; //XA_DESCSPA
	'Teacher'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'5'																		, ; //XA_ORDEM
	'Comissao'																, ; //XA_DESCRIC
	'Comision'																, ; //XA_DESCSPA
	'Commission'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'6'																		, ; //XA_ORDEM
	'Calculos'																, ; //XA_DESCRIC
	'Calculos'																, ; //XA_DESCSPA
	'Calculation'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'7'																		, ; //XA_ORDEM
	'Ferias'																, ; //XA_DESCRIC
	'Vacaciones'															, ; //XA_DESCSPA
	'Vacation'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'8'																		, ; //XA_ORDEM
	'Assistencial'															, ; //XA_DESCRIC
	'Asistencial'															, ; //XA_DESCSPA
	'Supportive'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'9'																		, ; //XA_ORDEM
	'Confederativa'															, ; //XA_DESCRIC
	'Confederativa'															, ; //XA_DESCSPA
	'Confederation'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'A'																		, ; //XA_ORDEM
	'Mens Sindical'															, ; //XA_DESCRIC
	'Mens Sindical'															, ; //XA_DESCSPA
	'Union tuition fees'													, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'RCE'																	, ; //XA_ALIAS
	'B'																		, ; //XA_ORDEM
	'Auxilio Creche'														, ; //XA_DESCRIC
	'Auxilio Guarderia'														, ; //XA_DESCSPA
	'Day-care Assistance'													, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( "SXA" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )

		lAlterou := .F.

		While !SXA->( EOF() ).AND.  SXA->( XA_ALIAS + XA_ORDEM ) == aSXA[nI][1] + aSXA[nI][2]

			//If SXA->XA_AGRUP == aSXA[nI][nPosAgr]
				RecLock( "SXA", .F. )
				For nJ := 1 To Len( aSXA[nI] )
					If FieldPos( aEstrut[nJ] ) > 0 
					//.AND. Alltrim(AllToChar(SXA->( FieldGet( nJ ) ))) <> Alltrim(AllToChar(aSXA[nI][nJ]))
						FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
						lAlterou := .T.
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()
			//EndIf

			SXA->( dbSkip() )

		End

		If lAlterou
			cTexto += "Foi alterada a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] + CRLF 
		EndIf

	Else

		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

	cTexto += "Foi incluída a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] + CRLF 

	EndIf

oProcess:IncRegua2( "Atualizando Arquivos (SXA)..." ) //"Atualizando Arquivos (SXA)..."

Next nI

cTexto += CRLF + "Final da Atualização" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF 

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB(CTEXTO)
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

cTexto += "Ínicio da Atualização" + " SXB" + CRLF 

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }


//
// Consulta RCHRY
//
aAdd( aSXB, { ;
	'SM002'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Sucursales'															, ; //XB_DESCRI
	'Sucursales'															, ; //XB_DESCSPA
	'Sucursales'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SM0'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM002'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Código'																, ; //XB_DESCSPA
	'Código'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM
aAdd( aSXB, { ;
	'SM002'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Código'															, ; //XB_DESCRI
	'Código'															, ; //XB_DESCSPA
	'Código'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'M0_CODFIL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM002'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Filial'															, ; //XB_DESCRI
	'Filial'															, ; //XB_DESCSPA
	'Filial'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'M0_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM002'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'RUT'															, ; //XB_DESCRI
	'RUT'															, ; //XB_DESCSPA
	'RUT'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'M0_CGC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM002'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'M0_CGC'															} ) //XB_CONTEM

//
// Consulta RCHRY
//
aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Periodo de Calculo'													, ; //XB_DESCRI
	'Periodo de Calculo'													, ; //XB_DESCSPA
	'Periodo de Calculo'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cod. Peri'													, ; //XB_DESCRI
	'Proceso + Cod. Perio'													, ; //XB_DESCSPA
	'Process + Period Cod'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Periodo'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Nbr.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro Calc'															, ; //XB_DESCRI
	'Proced Calc'															, ; //XB_DESCSPA
	'ItineraryCal'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Inicial'															, ; //XB_DESCRI
	'Fcha Inicial'															, ; //XB_DESCSPA
	'Initial Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTINI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Data Final'															, ; //XB_DESCRI
	'Fcha Final'															, ; //XB_DESCSPA
	'Final Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFIM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_PER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRY'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#RCHFIL01()'															} ) //XB_CONTEM


//
// Consulta RCE
//
aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Sindicato'																, ; //XB_DESCRI
	'Sindicato'																, ; //XB_DESCSPA
	'Union'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCE'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao Sindicato'													, ; //XB_DESCRI
	'Descripc. Sindicato'													, ; //XB_DESCSPA
	'Union Descriptio'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo Sindicato'														, ; //XB_DESCRI
	'Codigo Sindicato'														, ; //XB_DESCSPA
	'Union Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCE->RCE_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descr.Sindicato'														, ; //XB_DESCRI
	'Descripc.Sindicato'													, ; //XB_DESCSPA
	'Union Descriptio'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCE->RCE_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Codigo Sindicato'														, ; //XB_DESCRI
	'Codigo Sindicato'														, ; //XB_DESCSPA
	'Union Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCE->RCE_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descr.Sindicato'														, ; //XB_DESCRI
	'Descripc.Sindicato'													, ; //XB_DESCSPA
	'Union Descriptio'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCE->RCE_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCE'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCE->RCE_CODIGO'														} ) //XB_CONTEM

//
// Consulta BZRPLS
//
aAdd( aSXB, { ;
	'BZRPLS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BZRPLS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'PLSAGMTFU()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BZRPLS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BZRPLS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_FILIAL'														} ) //XB_CONTEM

//
// Consulta CAD
//
aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionário'															, ; //XB_DESCRI
	'Funcionario'															, ; //XB_DESCSPA
	'Employee'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome Funcionário'														, ; //XB_DESCRI
	'Nombre Funcionario'													, ; //XB_DESCSPA
	'Employee Name'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Nome Funcionário'														, ; //XB_DESCRI
	'Nombre Funcionario'													, ; //XB_DESCSPA
	'Employee Name'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'fChkAcesso()'															} ) //XB_CONTEM

//
// Consulta CAD01
//
aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcs Por Processos'													, ; //XB_DESCRI
	'Funcs Por Procesos'													, ; //XB_DESCSPA
	'Employee per Process'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CAD01'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_PROCES == cProcesso'											} ) //XB_CONTEM

//
// Consulta CBO
//
aAdd( aSXB, { ;
	'CBO'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'C.B.O.'																, ; //XB_DESCRI
	'C.B.O.'																, ; //XB_DESCSPA
	'C.B.O.'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CBO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'C.B.O.'																, ; //XB_DESCRI
	'C.B.O.'																, ; //XB_DESCSPA
	'C.B.O.'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CBO'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CBO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'C.B.O.'																, ; //XB_DESCRI
	'C.B.O.'																, ; //XB_DESCSPA
	'C.B.O.'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RJ_CBO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CBO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Código Função'															, ; //XB_DESCRI
	'Codigo Função'															, ; //XB_DESCSPA
	'Function Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RJ_FUNCAO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CBO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição Função'														, ; //XB_DESCRI
	'Descripcion Funcion'													, ; //XB_DESCSPA
	'Function Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RJ_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CBO'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_CBO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CBO'																	, ; //XB_ALIAS
	'9'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'AC'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GPEA370'																} ) //XB_CONTEM

//
// Consulta CC2
//
aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

//
// Consulta CC2AGA
//
aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios contatos'													, ; //XB_DESCRI
	'Municipios contatos'													, ; //XB_DESCSPA
	'Contact Cities'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+cod.Municipio'													, ; //XB_DESCRI
	'Estado+cod.Municipio'													, ; //XB_DESCSPA
	'State + City Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cod.Municipio'															, ; //XB_DESCRI
	'Cod.Municipio'															, ; //XB_DESCSPA
	'City Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Cod.IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2AGA'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'A70CC2Fil()'															} ) //XB_CONTEM

//
// Consulta CC2DAR
//
aAdd( aSXB, { ;
	'CC2DAR'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Municipios Referenci'													, ; //XB_DESCRI
	'Municipios Referenci'													, ; //XB_DESCSPA
	'Reference Cities'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DAR'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'TMSAO15CC2()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DAR'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta CC2DDQ
//
aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mun.Responsaveis'														, ; //XB_DESCRI
	'Mun.Responsables'														, ; //XB_DESCSPA
	'Resp.P. Cities'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+Cod.IBGE'														, ; //XB_DESCRI
	'Estado+Cod.IBGE'														, ; //XB_DESCSPA
	'State+IBGE Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cod.IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Cod.IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DDQ'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->DDQ_EST'												} ) //XB_CONTEM

//
// Consulta CC2DL1
//
aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios clientes'													, ; //XB_DESCRI
	'Municipios clientes'													, ; //XB_DESCSPA
	'Customer City'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+Cod.IBGE'														, ; //XB_DESCRI
	'Est/Prov/Re+Cod.IBGE'													, ; //XB_DESCSPA
	'State_IBGECode'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg.'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cod.IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'BGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg.'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Cod.IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL1'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->DUE_EST'												} ) //XB_CONTEM

//
// Consulta CC2DL2
//
aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios clientes'													, ; //XB_DESCRI
	'Municipios clientes'													, ; //XB_DESCSPA
	'Customer Cities'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+Cod.IBGE'														, ; //XB_DESCRI
	'Estado+Cod.IBGE'														, ; //XB_DESCSPA
	'State+IBGE Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cod.IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Cod.IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DL2'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->DUL_EST'												} ) //XB_CONTEM

//
// Consulta CC2DX8
//
aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios Produtor'													, ; //XB_DESCRI
	'Municipios Productor'													, ; //XB_DESCSPA
	'Manufacturer Cities'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+Codigo IBGE'													, ; //XB_DESCRI
	'Estado+Codigo IBGE'													, ; //XB_DESCSPA
	'State+IBGE Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DX8'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->DX8_EST'												} ) //XB_CONTEM

//
// Consulta CC2NAT
//
aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipio Naturalida'													, ; //XB_DESCRI
	'Municipio naturalid.'													, ; //XB_DESCSPA
	'Birth place City'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado + Codigo Ibge'													, ; //XB_DESCRI
	'E/P/R + Codigo IBGE'													, ; //XB_DESCSPA
	'State + Ibge Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NAT'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST == M->DDQ_ESTNAT'											} ) //XB_CONTEM

//
// Consulta CC2NS7
//
aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municípios'															, ; //XB_DESCRI
	'Municipios'															, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado + Codigo Ibge'													, ; //XB_DESCRI
	'Estado + Cod. IBGE'													, ; //XB_DESCSPA
	'State + IBGE Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'MunicIpio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NS7'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->NS7_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2NSZ
//
aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios Processos'													, ; //XB_DESCRI
	'Municipios procesos'													, ; //XB_DESCSPA
	'Process Cities'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cod IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cod IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Cod IBGE'																, ; //XB_DESCRI
	'Cod.IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NSZ'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->NSZ_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2NT9
//
aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios Envolvido'													, ; //XB_DESCRI
	'Municipios Involucra'													, ; //XB_DESCSPA
	'Involved Cities'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Estado + Município'													, ; //XB_DESCRI
	'Estado + Municipio'													, ; //XB_DESCSPA
	'State + City'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Código IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado/Provincia/Reg'													, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Código IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado/Provincia/Reg'													, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NT9'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST == M->NT9_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2NUQ
//
aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municípios Unidades'													, ; //XB_DESCRI
	'Municipios unidades'													, ; //XB_DESCSPA
	'Unit Cities'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cod IBGE'																, ; //XB_DESCRI
	'Cod. IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Código ibge'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Cod IBGE'																, ; //XB_DESCRI
	'Cod. IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NUQ'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->NUQ_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2NWU
//
aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios'															, ; //XB_DESCRI
	'Municipios'															, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado + Codigo Ibge'													, ; //XB_DESCRI
	'Estado + Codigo Ibge'													, ; //XB_DESCSPA
	'State + IBGE Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipío'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NWU'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->NWU_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2NXH
//
aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municípios Protocolo'													, ; //XB_DESCRI
	'Municipios Comproban'													, ; //XB_DESCSPA
	'Protocol Cities'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado + Código Ibge'													, ; //XB_DESCRI
	'E/P/R + Codigo IBGE'													, ; //XB_DESCSPA
	'State + IBGE Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado/Prov/Reg'														, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Código IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado/Prov/Reg'														, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Código IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NXH'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->NXH_UF'												} ) //XB_CONTEM

//
// Consulta CC2NYJ
//
aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Município Unidades'													, ; //XB_DESCRI
	'Municipio Unidades'													, ; //XB_DESCSPA
	'City Units'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cód IBGE'																, ; //XB_DESCRI
	'Cod IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Código IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Código IBGE'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NYJ'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->NYJ_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2NZ2
//
aAdd( aSXB, { ;
	'CC2NZ2'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios Parte Con'													, ; //XB_DESCRI
	'Municipios Parte Con'													, ; //XB_DESCSPA
	'Cities Con Part'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NZ2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+Codigo IBGE'													, ; //XB_DESCRI
	'EST/PR/REG+Cod IBGE'													, ; //XB_DESCSPA
	'State+IBGE Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NZ2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado/Provincia/Reg'													, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NZ2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Município'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NZ2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2NZ2'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->NZ2_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2RCE
//
aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cidades'																, ; //XB_DESCRI
	'Ciudades'																, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado + Municipio'													, ; //XB_DESCRI
	'E/P/R + Municipio'														, ; //XB_DESCSPA
	'State + City'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RCE'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->RCE_UF'												} ) //XB_CONTEM

//
// Consulta CC2RGC
//
aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municípios para Cent'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'estado+municipio'														, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Muncipio'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2RGC'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->RGC_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2SRA
//
aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cidades'																, ; //XB_DESCRI
	'Ciudades'																, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado+Municipio'														, ; //XB_DESCRI
	'E/P/R+Municipio'														, ; //XB_DESCSPA
	'State+City'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descripcion'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Descripcion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Est/Prov/Reg'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Desc.Mun.'																, ; //XB_DESCRI
	'Desc.Mun.'																, ; //XB_DESCSPA
	'City Desc'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Departamento'															, ; //XB_DESCRI
	'Seccion'																, ; //XB_DESCSPA
	'Department'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Descripcion'															, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Descripcion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Departamento'															, ; //XB_DESCRI
	'Departamento'															, ; //XB_DESCSPA
	'Department'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Desc. Mun.'															, ; //XB_DESCRI
	'Descr. Municipal'														, ; //XB_DESCSPA
	'City Desc'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SRA'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->RA_ESTADO'											} ) //XB_CONTEM

//
// Consulta CC2SYT
//
aAdd( aSXB, { ;
	'CC2SYT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios Importado'													, ; //XB_DESCRI
	'Municipios Importado'													, ; //XB_DESCSPA
	'Imported Cities'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SYT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SYT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SYT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cod. IBGE'																, ; //XB_DESCRI
	'Cod. IBGE'																, ; //XB_DESCSPA
	'IBGE Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SYT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SYT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SYT'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->YT_ESTADO'											} ) //XB_CONTEM

//
// Consulta CODMUN
//
aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Codigo Municipio'														, ; //XB_DESCRI
	'Codigo municipio'														, ; //XB_DESCSPA
	'City Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Código Ibge'															, ; //XB_DESCRI
	'Codigo IBGE'															, ; //XB_DESCSPA
	'Ibge Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CODMUN'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->A1_ESTE'												} ) //XB_CONTEM

//
// Consulta FUNCIO
//
aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Situacao'																, ; //XB_DESCRI
	'Situacion'																, ; //XB_DESCSPA
	'Status'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_SITFOLH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Situacao'																, ; //XB_DESCRI
	'Situacion'																, ; //XB_DESCSPA
	'Status'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_SITFOLH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_FILIAL'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP100F3()'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'  ','  ')"														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'FUNCIO'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'ZZ','ZZ')"														} ) //XB_CONTEM

//
// Consulta J09
//
aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Enrollment'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Enrollment'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Enrollment'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'J09'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'#AcSXBFil("SRA", "J09")'												} ) //XB_CONTEM

//
// Consulta JBW
//
aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Professores'															, ; //XB_DESCRI
	'Profesores'															, ; //XB_DESCSPA
	'Teachers'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Enrollment'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Enrollment'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Enrollment'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'JBW'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'#AcSXBFil("SRA", "JBW")'												} ) //XB_CONTEM

//
// Consulta MDTSRA
//
aAdd( aSXB, { ;
	'MDTSRA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionários'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDTSRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDTSRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDTSRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDTSRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDTSRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDTSRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDTSRA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

//
// Consulta MED
//
aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Profissionais'															, ; //XB_DESCRI
	'Profesionales'															, ; //XB_DESCSPA
	'Professionals'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'11'																	, ; //XB_COLUNA
	'CRM do Profissional'													, ; //XB_DESCRI
	'CRM del Profesional'													, ; //XB_DESCSPA
	'Professional CRM No.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome do Profissional'													, ; //XB_DESCRI
	'Nombre del Prof.'														, ; //XB_DESCSPA
	'Professional Name'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CRM do Profissional'													, ; //XB_DESCRI
	'CRM del Profesional'													, ; //XB_DESCSPA
	'Professional CRM No.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_CODIGO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome do Profissional'													, ; //XB_DESCRI
	'Nombre del Prof.'														, ; //XB_DESCSPA
	'Professional Name'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome do Profissional'													, ; //XB_DESCRI
	'Nombre del Prof.'														, ; //XB_DESCSPA
	'Professional Name'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'CRM do Profissional'													, ; //XB_DESCRI
	'CRM del Profesional'													, ; //XB_DESCSPA
	'Professional CRM No.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_CODIGO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MED'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'#HS_FilGbj()'															} ) //XB_CONTEM

//
// Consulta NGC
//
aAdd( aSXB, { ;
	'NGC'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Dependentes'															, ; //XB_DESCRI
	'Dependientes'															, ; //XB_DESCSPA
	'Dependents'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGC'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGC'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGC'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGC'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGC'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGC'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRB->RB_COD'															} ) //XB_CONTEM

//
// Consulta NGCC2
//
aAdd( aSXB, { ;
	'NGCC2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Municipios'															, ; //XB_DESCRI
	'Municipios'															, ; //XB_DESCSPA
	'Cities'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGCC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGCC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGCC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGCC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGCC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Estado'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGCC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Municipio'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGCC2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_MUN'															} ) //XB_CONTEM

//
// Consulta NGO
//
aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionários'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Register'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Record'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGO'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"SRA->RA_FILIAL == M->TNO_FILMAT .And. !(SRA->RA_SITFOLH == 'D' .Or. !Empt(RA_DEMISSA) )"} ) //XB_CONTEM

//
// Consulta NGQ
//
aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionários'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGQ'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_FILIAL == M->TNQ_FILMAT'										} ) //XB_CONTEM

//
// Consulta NGSRA
//
aAdd( aSXB, { ;
	'NGSRA'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Funcionários'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGSRA'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MNTA855SRA()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGSRA'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MNTA855RET()'															} ) //XB_CONTEM

//
// Consulta NGSRAF
//
aAdd( aSXB, { ;
	'NGSRAF'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Funcion. da Filial'													, ; //XB_DESCRI
	'Funcion. de Sucursal'													, ; //XB_DESCSPA
	'Branch Employee'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGSRAF'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MNTA755SRA()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'NGSRAF'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MNTA755RET()'															} ) //XB_CONTEM

//
// Consulta PMSSRA
//
aAdd( aSXB, { ;
	'PMSSRA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionários'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employeese'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PMSSRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PMSSRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PMSSRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PMSSRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PMSSRA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PMSSRA'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(PmsAe8Comp(),'  ',xFilial('SRA'))"									} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PMSSRA'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If( PmsAe8Comp(),'zz',xFilial('SRA'))"									} ) //XB_CONTEM

//
// Consulta RC2
//
aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Formula'																, ; //XB_DESCRI
	'Formula'																, ; //XB_DESCSPA
	'Formula'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Indice Origem/Codigo'													, ; //XB_DESCRI
	'Indice Origen/Codigo'													, ; //XB_DESCSPA
	'Origem/Code Index'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Indice Codigo'															, ; //XB_DESCRI
	'Indice Codigo'															, ; //XB_DESCSPA
	'Code Index'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Indice Descricao'														, ; //XB_DESCRI
	'Indice Descripcion'													, ; //XB_DESCSPA
	'Description Index'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Origem da Formula'														, ; //XB_DESCRI
	'Orige de la Formula'													, ; //XB_DESCSPA
	'Formula Origin'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Rc2DescOrigem( RC2->RC2_ORIGEM )'										} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo da Formula'														, ; //XB_DESCRI
	'Codigo de la Formula'													, ; //XB_DESCSPA
	'Formula Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2->RC2_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descricao da Formula'													, ; //XB_DESCRI
	'Descripc. de Formula'													, ; //XB_DESCSPA
	'Formula Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2->RC2_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Codigo da Formula'														, ; //XB_DESCRI
	'Codigo de la Formula'													, ; //XB_DESCSPA
	'Formula Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2->RC2_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Origem da Fomula'														, ; //XB_DESCRI
	'Origen de Formula'														, ; //XB_DESCSPA
	'Formula Origin'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Rc2DescOrigem( RC2->RC2_ORIGEM )'										} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Descricao da Formula'													, ; //XB_DESCRI
	'Descripc.de Formula'													, ; //XB_DESCSPA
	'Formula Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2->RC2_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Descricao da Formula'													, ; //XB_DESCRI
	'Descripc. de Formula'													, ; //XB_DESCSPA
	'Formula Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2->RC2_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Origem da Formula'														, ; //XB_DESCRI
	'Origen de Formula'														, ; //XB_DESCSPA
	'Formula Origin'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Rc2DescOrigem( RC2->RC2_ORIGEM )'										} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Codigo da Formula'														, ; //XB_DESCRI
	'Codigo de Formula'														, ; //XB_DESCSPA
	'Formula Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2->RC2_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'AllTrim(RC2->(RC2_ORIGEM+RC2_CODIGO)) + "()"'							} ) //XB_CONTEM

//
// Consulta RC201
//
aAdd( aSXB, { ;
	'RC201'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Consulta de Formulas'													, ; //XB_DESCRI
	'Consulta de Formulas'													, ; //XB_DESCSPA
	'Formula Query'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC201'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo da Formula'														, ; //XB_DESCRI
	'Codigo da Formula'														, ; //XB_DESCSPA
	'Formula Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC201'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Desc Formula'															, ; //XB_DESCRI
	'Desc Formula'															, ; //XB_DESCSPA
	'Formula Desc.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC201'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC201'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC201'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC201'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RC201'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RC2->RC2_CODIGO'														} ) //XB_CONTEM

//
// Consulta RCA
//
aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mnemonicos'															, ; //XB_DESCRI
	'Mnemónico'																, ; //XB_DESCSPA
	'Mnemonic'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código Mnemonico'														, ; //XB_DESCRI
	'Código Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Mnemonico'													, ; //XB_DESCRI
	'Descrip.Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Desc.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo do Mnemonico'														, ; //XB_DESCRI
	'Tipo de Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"01#Gpea300Inc('RCA',,3)#Gpea300Vis('RCA',,2)"							} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código Mnemonico'														, ; //XB_DESCRI
	'Código Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMON'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Mnemonico'													, ; //XB_DESCRI
	'Descrip.Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Desc.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo do Mnemonico'														, ; //XB_DESCRI
	'Tipo de Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricäo Mnemonico'													, ; //XB_DESCRI
	'Descrip.Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Desc.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Código Mnemonico'														, ; //XB_DESCRI
	'Código Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMON'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Tipo do Mnemonico'														, ; //XB_DESCRI
	'Tipo de Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Tipo do Mnemonico'														, ; //XB_DESCRI
	'Tipo de Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Código Mnemonico'														, ; //XB_DESCRI
	'Código Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMON'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Descrição Mnemmonico'													, ; //XB_DESCRI
	'Descrip.Mnemónico'														, ; //XB_DESCSPA
	'Mnemonic Desc.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMON'														} ) //XB_CONTEM

//
// Consulta RCA01
//
aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mnemonicos'															, ; //XB_DESCRI
	'Mnemonicos'															, ; //XB_DESCSPA
	'Mnemonic'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código Mnemônico'														, ; //XB_DESCRI
	'Codigo Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Mnemônico'													, ; //XB_DESCRI
	'Descripc. Mnemonico'													, ; //XB_DESCSPA
	'Mnemonic Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo de Mnemonico'														, ; //XB_DESCRI
	'Tipo de Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01#Gpea300Inc()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código Mnemonico'														, ; //XB_DESCRI
	'Codigo Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMONIC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Mnemonico'													, ; //XB_DESCRI
	'Descripc.  Mnemonico'													, ; //XB_DESCSPA
	'Mnemonic Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo de Mnemonico'														, ; //XB_DESCRI
	'Tipo de Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição Mnemonico'													, ; //XB_DESCRI
	'Descripc. Mnemonico'													, ; //XB_DESCSPA
	'Mnemonic Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Código Mnemonico'														, ; //XB_DESCRI
	'Codigo Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA_MNEMON'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Tipo de Mnemonico'														, ; //XB_DESCRI
	'Tipo de Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Tipo do mnemonico'														, ; //XB_DESCRI
	'Tipo do mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Código mnemonico'														, ; //XB_DESCRI
	'Codigo mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA_MNEMON'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Descrição mnemonico'													, ; //XB_DESCRI
	'Descripc. mnemonico'													, ; //XB_DESCSPA
	'Mnemonic Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMON'														} ) //XB_CONTEM

//
// Consulta RCA02
//
aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mnemônicos - Mod. 2'													, ; //XB_DESCRI
	'Mnemonicos - Mod. 2'													, ; //XB_DESCSPA
	'Mnemonic - Model 2'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código Mnemônico'														, ; //XB_DESCRI
	'Codigo Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Mnemônico'													, ; //XB_DESCRI
	'Descripc. Mnemonico'													, ; //XB_DESCSPA
	'Mnemonic Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo de Mnemônico'														, ; //XB_DESCRI
	'Tipo de Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"01#Gpea300Inc('RCA',,3)#Gpea300Vis('RCA',,2)"							} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código Mnemônico'														, ; //XB_DESCRI
	'Codigo Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMONIC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Mnemônico'													, ; //XB_DESCRI
	'Descripc. Mnemonico'													, ; //XB_DESCSPA
	'Mnemonic Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo do Mnemônico'														, ; //XB_DESCRI
	'Tipo do Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tabela'																, ; //XB_DESCRI
	'Tabla'																	, ; //XB_DESCSPA
	'Table'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_ALIAS'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Campo'																	, ; //XB_DESCRI
	'Campo'																	, ; //XB_DESCSPA
	'Field'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_CAMPO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Descrição Mnemônico'													, ; //XB_DESCRI
	'Descripc. Mnemonico'													, ; //XB_DESCSPA
	'Mnemonic Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Código Mnemônico'														, ; //XB_DESCRI
	'Codigo Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMON'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Tipo do Mnemônico'														, ; //XB_DESCRI
	'Tipo do Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Tabela'																, ; //XB_DESCRI
	'Tabla'																	, ; //XB_DESCSPA
	'Table'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_ALIAS'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Campo'																	, ; //XB_DESCRI
	'Campo'																	, ; //XB_DESCSPA
	'Field'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_CAMPO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'11'																	, ; //XB_COLUNA
	'Tipo de Mnemônico'														, ; //XB_DESCRI
	'Tipo de Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'12'																	, ; //XB_COLUNA
	'Tabela'																, ; //XB_DESCRI
	'Tabla'																	, ; //XB_DESCSPA
	'Table'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_ALIAS'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'13'																	, ; //XB_COLUNA
	'Campo'																	, ; //XB_DESCRI
	'Campo'																	, ; //XB_DESCSPA
	'Field'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_CAMPO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'14'																	, ; //XB_COLUNA
	'Código Mnemônico'														, ; //XB_DESCRI
	'Codigo Mnemonico'														, ; //XB_DESCSPA
	'Mnemonic Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMON'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'15'																	, ; //XB_COLUNA
	'Descrição Mnemônico'													, ; //XB_DESCRI
	'Descripc. Mnemonico'													, ; //XB_DESCSPA
	'Mnemonic Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA->RCA_MNEMON'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCA02'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gpRCAFiltro()'														} ) //XB_CONTEM

//
// Consulta RCAFIE
//
aAdd( aSXB, { ;
	'RCAFIE'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Consulta de Campos'													, ; //XB_DESCRI
	'Consulta de Campos'													, ; //XB_DESCSPA
	'Field Query'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCAFIE'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'fListaField()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCAFIE'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'M->RCA_CAMPO'															} ) //XB_CONTEM

//
// Consulta RCB
//
aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Definição de Tabelas'													, ; //XB_DESCRI
	'Definicion de Tablas'													, ; //XB_DESCSPA
	'Tables Definition'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código + Descrição'													, ; //XB_DESCRI
	'Codigo + Descripc.'													, ; //XB_DESCSPA
	'Code + Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição + Código'													, ; //XB_DESCRI
	'Descripc. + Codigo'													, ; //XB_DESCSPA
	'Description + Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB->RCB_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCB'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB->RCB_ORDEM = "01"'													} ) //XB_CONTEM

//
// Consulta RCBFOR
//
aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Definição de Tabelas'													, ; //XB_DESCRI
	'Definic.Tablas'														, ; //XB_DESCSPA
	'Tables Definition'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código + Descrição'													, ; //XB_DESCRI
	'Codigo + Descrip.'														, ; //XB_DESCSPA
	'Code + Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição + Código'													, ; //XB_DESCRI
	'Descrip. + Codigo'														, ; //XB_DESCSPA
	'Description + Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + ' + RCB->RCB_CODIGO + ' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + ''} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCBFOR'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCB->RCB_ORDEM = "01"'													} ) //XB_CONTEM

//
// Consulta RCH
//
aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Periodo de Calculo'													, ; //XB_DESCRI
	'Periodo de Calculo'													, ; //XB_DESCSPA
	'Calculation Period'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Proc.+Periodo+NºPago'													, ; //XB_DESCRI
	'Proc.+Period+NºPagad'													, ; //XB_DESCSPA
	'Proc.+Period+Paym.No'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Periodo+Num.Pag+Proc'													, ; //XB_DESCRI
	'Periodo+Num.Pag+Proc'													, ; //XB_DESCSPA
	'Period+Paym. No+Proc'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Script'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fecha Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Script'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'11'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Paym.Date'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'12'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fecha Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("NUMPAGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GPRCHRetorno("PROCES")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'04'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GPRCHRetorno("ROTEIR")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'05'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GPRCHRetorno("MES")'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'06'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GPRCHRetorno("ANO")'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gpRCHFiltro()'														} ) //XB_CONTEM

//
// Consulta RCH01
//
aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Numero de Pagamento'													, ; //XB_DESCRI
	'Numero de Pago'														, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Período+Num.Pag+Proc'													, ; //XB_DESCRI
	'Periodo+Num.Pag+Proc'													, ; //XB_DESCSPA
	'Period+Paym No+Proc'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Script'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fecha Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Script'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'11'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Paym.Date'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'12'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fecha Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("NUMPAGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH01'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gpRCHFiltro("NUMPAGO")'												} ) //XB_CONTEM

//
// Consulta RCH02
//
aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'PROCESSO / PERIODO'													, ; //XB_DESCRI
	'PROCESO / PERIODO'														, ; //XB_DESCSPA
	'PROCESS / PERIOD'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Procedim.+Calc'														, ; //XB_DESCRI
	'Procedim.+Calc'														, ; //XB_DESCSPA
	'Procedure+Calculat.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Procedim.Cal'															, ; //XB_DESCRI
	'Procedim.Cal'															, ; //XB_DESCSPA
	'Calc.Procedure'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cod. Periodo'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pagto'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Inicial'															, ; //XB_DESCRI
	'Fecha Inicial'															, ; //XB_DESCSPA
	'Initial Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTINI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gp520Retorno("PROCESSO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH02'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gp520Filtro("PROCESSO")'												} ) //XB_CONTEM

//
// Consulta RCH03
//
aAdd( aSXB, { ;
	'RCH03'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Roteiro / Periodo'														, ; //XB_DESCRI
	'Procedim. / Periodo'													, ; //XB_DESCSPA
	'Procedure / Period'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH03'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cod. Peri'													, ; //XB_DESCRI
	'Proceso + Cod. Peri'													, ; //XB_DESCSPA
	'Process + Per. Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Procedim. Cal'															, ; //XB_DESCRI
	'Procedim. Cal'															, ; //XB_DESCSPA
	'Calc. Proced.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cod. Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Data Inicial'															, ; //XB_DESCRI
	'Fecha Inicial'															, ; //XB_DESCSPA
	'Initial Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTINI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH03'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gp520Retorno("ROTEIRO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH03'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gp520Filtro("ROTEIRO")'												} ) //XB_CONTEM

//
// Consulta RCH04
//
aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Consulta de Periodo'													, ; //XB_DESCRI
	'Consulta de Periodo'													, ; //XB_DESCSPA
	'Period Query'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cod Perio'													, ; //XB_DESCRI
	'Proceso + Cod Perio'													, ; //XB_DESCSPA
	'Process + Per. Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Periodo'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Procedim. Cal'															, ; //XB_DESCRI
	'Procedim. Cal'															, ; //XB_DESCSPA
	'Calc. Proced.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Paym. Number'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Inicial'															, ; //XB_DESCRI
	'Fecha Inicial'															, ; //XB_DESCSPA
	'Initial Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTINI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gp520Retorno("PERIODO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH04'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gp520Filtro("ROTEIRO")'												} ) //XB_CONTEM

//
// Consulta RCH05
//
aAdd( aSXB, { ;
	'RCH05'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Num Pag / Periodo'														, ; //XB_DESCRI
	'Nº Pag / Periodo'														, ; //XB_DESCSPA
	'Paym. Nbr./ Period'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH05'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cod Perio'													, ; //XB_DESCRI
	'Proceso + Cod Perio'													, ; //XB_DESCSPA
	'Process + Per. Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH05'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Num Pagto'																, ; //XB_DESCRI
	'Nº Pago'																, ; //XB_DESCSPA
	'Paym. Number'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH05'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH05'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Procedim.Cal'															, ; //XB_DESCRI
	'Procedim.Cal'															, ; //XB_DESCSPA
	'Calc. Proced.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH05'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Cod Periodo'															, ; //XB_DESCRI
	'Cod Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH05'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_NUMPAG'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH05'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gp520Filtro("NUMPAG")'												} ) //XB_CONTEM

//
// Consulta RCH06
//
aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Periodo/Roteiro/NPag'													, ; //XB_DESCRI
	'Periodo/Proced/NPag'													, ; //XB_DESCSPA
	'Period/Script/PNo'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo+Periodo'														, ; //XB_DESCRI
	'Proceso+Periodo'														, ; //XB_DESCSPA
	'Process+Period'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Script'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Número Pagamento'														, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_PER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_ROTEIR'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_NUMPAG'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH06'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#PnRCHFiltro()'														} ) //XB_CONTEM

//
// Consulta RCH07
//
aAdd( aSXB, { ;
	'RCH07'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Roteiro / Periodo'														, ; //XB_DESCRI
	'Proced. / Periodo'														, ; //XB_DESCSPA
	'Script / Period'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH07'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cod. Peri'													, ; //XB_DESCRI
	'Proceso + Cod. Perio'													, ; //XB_DESCSPA
	'Process + Per. Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH07'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Procedimento Calculo'													, ; //XB_DESCRI
	'Procedimiento Calcul'													, ; //XB_DESCSPA
	'Calc. Procedure'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH07'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH07'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH07'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Num. Pagto'															, ; //XB_DESCRI
	'Num. Pago'																, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH07'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_ROTEIR'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH07'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gpm760Filtro()'														} ) //XB_CONTEM

//
// Consulta RCH10
//
aAdd( aSXB, { ;
	'RCH10'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Per/N.Pag/Roter'														, ; //XB_DESCRI
	'Per/N.Pag/Procd'														, ; //XB_DESCSPA
	'Per/PNo/Script'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH10'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo + Cod. Peri'													, ; //XB_DESCRI
	'Proceso + Cod. Perio'													, ; //XB_DESCSPA
	'Process + Per. Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH10'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Periodo'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH10'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pgto.'															, ; //XB_DESCRI
	'Numero Pago.'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH10'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Roteiro Calc.'															, ; //XB_DESCRI
	'Proced. Calculo'														, ; //XB_DESCSPA
	'Calc. Script'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH10'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH10'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_PER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH10'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gp120Filtro()'														} ) //XB_CONTEM

//
// Consulta RCH11
//
aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Per Calc x Tp Proced'													, ; //XB_DESCRI
	'Por Calc vs Tp Proce'													, ; //XB_DESCSPA
	'Per Calc x Tp Proced'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Proc.+Periodo+NºPago'													, ; //XB_DESCRI
	'Proc.+Periodo+NºPago'													, ; //XB_DESCSPA
	'Proc.+Period+Paymt N'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Periodo+Num.Pag+Proc'													, ; //XB_DESCRI
	'Periodo+Num.Pag+Proc'													, ; //XB_DESCSPA
	'Period+Paym.Nr+Proc'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Paymt Number'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Procedimento'															, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Procedure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Paymt Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fecha Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Procedimento'															, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Procedure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'11'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'12'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fecha Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("NUMPAGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCH11'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_PROCES=MV_PAR08 .AND. RCH->RCH_ROTEIR=MV_PAR09 .AND. RCH->RCH_PER=MV_PAR12'} ) //XB_CONTEM

//
// Consulta RCHA1
//
aAdd( aSXB, { ;
	'RCHA1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Período de Calculo'													, ; //XB_DESCRI
	'Periodo de Calculo'													, ; //XB_DESCSPA
	'Calculation Period'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHA1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Cod. Periodo + Numer'													, ; //XB_DESCRI
	'Cod. Periodo + Numer'													, ; //XB_DESCSPA
	'Period Code + No.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHA1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHA1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHA1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Data Inicial'															, ; //XB_DESCRI
	'Fecha Inicial'															, ; //XB_DESCSPA
	'Initial Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTINI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHA1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gp110Retorno()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHA1'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gp110Filtro()'														} ) //XB_CONTEM

//
// Consulta RCHAC1
//
aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Período Atual'															, ; //XB_DESCRI
	'Periodo Actual'														, ; //XB_DESCSPA
	'Current Period'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cód. Per.'													, ; //XB_DESCRI
	'Proceso + Cod Period'													, ; //XB_DESCSPA
	'Process +  Per Code.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Cód. Período + No.'													, ; //XB_DESCRI
	'Cod. Periodo + Numer'													, ; //XB_DESCSPA
	'Period Code + No.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cód. Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'No. Pagamento'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro Cálculo'														, ; //XB_DESCRI
	'Proced. Calc'															, ; //XB_DESCSPA
	'Calc Script'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagamento'														, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment Dt'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fch. Cierre'															, ; //XB_DESCSPA
	'Closing Dt'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Cód. Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'No. Pagamento'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Roteiro Cálculo'														, ; //XB_DESCRI
	'Proced Calc'															, ; //XB_DESCSPA
	'Calculation Script'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'11'																	, ; //XB_COLUNA
	'Data Pagamento'														, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment Dt'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'12'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fch. Cierre'															, ; //XB_DESCSPA
	'Closing Dt'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_PER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC1'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"EMPTY(RCH->RCH_DTFECH) .AND. (RCH->RCH_PROCES == MV_PAR01) .AND.(RCH->RCH_ROTEIR == MV_PAR02) .AND.(RCH->RCH_PERSEL == '1')"} ) //XB_CONTEM

//
// Consulta RCHAC2
//
aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'No. Pagto Atual'														, ; //XB_DESCRI
	'Num. Pag Actual'														, ; //XB_DESCSPA
	'Current Pay Number'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cód. Per.'													, ; //XB_DESCRI
	'Proceso + Cod. Perio'													, ; //XB_DESCSPA
	'Process + Per. Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Cód. Período + No.'													, ; //XB_DESCRI
	'Cod. Periodo + Numer'													, ; //XB_DESCSPA
	'Period Code + No.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cód. Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'No. Pagamento'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro Cálculo'														, ; //XB_DESCRI
	'Proced Cal'															, ; //XB_DESCSPA
	'Calc Script'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagamento'														, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fch. Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Cód. Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Term Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'No.Pagamento'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment No.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Roteiro Cálculo'														, ; //XB_DESCRI
	'Proced Calc'															, ; //XB_DESCSPA
	'Calculation Proced.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'11'																	, ; //XB_COLUNA
	'Data Pagamento'														, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'12'																	, ; //XB_COLUNA
	'Data Fechamento'														, ; //XB_DESCRI
	'Fch. Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_NUMPAG'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAC2'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"EMPTY(RCH->RCH_DTFECH) .AND. (RCH->RCH_PROCES == MV_PAR01) .AND.(RCH->RCH_ROTEIR == MV_PAR02) .AND.(RCH->RCH_PERSEL == '1')"} ) //XB_CONTEM

//
// Consulta RCHAUS
//
aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Período de Cálculo'													, ; //XB_DESCRI
	'Periodo de Calculo'													, ; //XB_DESCSPA
	'Calculation Period'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Proc.+Periodo+NºPago'													, ; //XB_DESCRI
	'Proc.+Periodo+NºPago'													, ; //XB_DESCSPA
	'Proc.+Period+#Paid'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Periodo+Num.Pag+Proc'													, ; //XB_DESCRI
	'Periodo+No.Pago+Proc'													, ; //XB_DESCSPA
	'Period+#Paid+Proc.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Período'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Número Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Itinerary'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Período'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Número Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Itinerary'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("NUMPAGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHAUS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gpRCHFiltro()'														} ) //XB_CONTEM

//
// Consulta RCHCE2
//
aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'No. Pagto Fechado'														, ; //XB_DESCRI
	'Num. Pag. Cerrado'														, ; //XB_DESCSPA
	'Closed Payment No.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cód. Per.'													, ; //XB_DESCRI
	'Proceso + Cod. Perio'													, ; //XB_DESCSPA
	'Process + Term Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Cód.Período + Número'													, ; //XB_DESCRI
	'Cod. Periodo + Numer'													, ; //XB_DESCSPA
	'Term Code+Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cód. Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Term Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'No. Pagamento'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment No.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro cálculo'														, ; //XB_DESCRI
	'Proced Calc'															, ; //XB_DESCSPA
	'Calculation Proced.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data pagamento'														, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Data fechamento'														, ; //XB_DESCRI
	'Fch. Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Cód.Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Term Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'No. Pagamento'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment No.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Roteiro cálculo'														, ; //XB_DESCRI
	'Proced Calc'															, ; //XB_DESCSPA
	'Calculation Proced.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'11'																	, ; //XB_COLUNA
	'Data pagamento'														, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'12'																	, ; //XB_COLUNA
	'Data fechamento'														, ; //XB_DESCRI
	'Fch. Cierre'															, ; //XB_DESCSPA
	'Closing Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFECH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_NUMPAG'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHCE2'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'!EMPTY(RCH->RCH_DTFECH)  .AND. RCH_PROCES==MV_PAR01 .AND. RCH_ROTEIR==MV_PAR02 .AND. RCH_PER==MV_PAR05'} ) //XB_CONTEM

//
// Consulta RCHFER
//
aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'FILIAL + PROCESSO +'													, ; //XB_DESCRI
	'SUCURSAL + PROCESO +'													, ; //XB_DESCSPA
	'BRANCH + PROCESS +'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Período'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Script'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Num. Pagto'															, ; //XB_DESCRI
	'Num. Pago'																, ; //XB_DESCSPA
	'Paym. Nr.'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_PER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_NUMPAG'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHFER'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpFerFiltro()'															} ) //XB_CONTEM

//
// Consulta RCHP01
//
aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Periodo de Calculo'													, ; //XB_DESCRI
	'Periodo de Calculo'													, ; //XB_DESCSPA
	'Calculation Period'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'PERIODO'																, ; //XB_DESCRI
	'PERIODO'																, ; //XB_DESCSPA
	'PERIOD'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Script'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP01'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gpRCHFilPon("MV_PAR21","")'											} ) //XB_CONTEM

//
// Consulta RCHP02
//
aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Periodo de Calculo'													, ; //XB_DESCRI
	'Periodo de Calculo'													, ; //XB_DESCSPA
	'Calculation Period'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Script'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHP02'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#gpRCHFilPon("MV_PAR21","MV_PAR22")'									} ) //XB_CONTEM

//
// Consulta RCHPAG
//
aAdd( aSXB, { ;
	'RCHPAG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Número do Pagamento'													, ; //XB_DESCRI
	'Numero de Pago'														, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPAG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cód.Perío'													, ; //XB_DESCRI
	'Proceso + Cod. Perio'													, ; //XB_DESCSPA
	'Procedure + PeriodCd'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPAG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Número do Pagamento'													, ; //XB_DESCRI
	'Numero de Pago'														, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPAG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Procedure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPAG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo Planilha'															, ; //XB_DESCRI
	'Tipo Planill'															, ; //XB_DESCSPA
	'Worksheet Type'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPAG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Cód.Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Period Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPAG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH->RCH_NUMPAG'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPAG'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES=MV_PAR01 .AND. RCH_ROTEIR=MV_PAR02 .AND. RCH_PER=MV_PAR03'		} ) //XB_CONTEM

//
// Consulta RCHPER
//
aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Período de Cálculo'													, ; //XB_DESCRI
	'Periodo de Calculo'													, ; //XB_DESCSPA
	'Calculation Term'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Processo + Cód. Per.'													, ; //XB_DESCRI
	'Proceso + Cod. Perio'													, ; //XB_DESCSPA
	'Process + Cód. Per.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cód.Período'															, ; //XB_DESCRI
	'Cod. Periodo'															, ; //XB_DESCSPA
	'Term Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'No. Pagamento'															, ; //XB_DESCRI
	'Numero de Pago'														, ; //XB_DESCSPA
	'Payment No.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tipo planilha'															, ; //XB_DESCRI
	'Tipo Planill'															, ; //XB_DESCSPA
	'Worksheet Type'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data inicial'															, ; //XB_DESCRI
	'Fecha Inicial'															, ; //XB_DESCSPA
	'Start date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTINI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Data final'															, ; //XB_DESCRI
	'Fecha Final'															, ; //XB_DESCSPA
	'End date'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTFIM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("NUMPAGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("PROCES")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'04'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("ROTEIR")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'05'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("MES")'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'06'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("ANO")'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHPER'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES=MV_PAR01 .AND. RCH_ROTEIR=MV_PAR02'							} ) //XB_CONTEM

//
// Consulta RCHRE1
//
aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Número de Pagamento'													, ; //XB_DESCRI
	'Numero de Pago'														, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Proc.+Periodo+Nr.Pag'													, ; //XB_DESCRI
	'Proc.+Periodo+No.Pag'													, ; //XB_DESCSPA
	'Proc.+Period+Paymt.#'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Período+Nr.Pagto+Per'													, ; //XB_DESCRI
	'Periodo+No.Pago+Per'													, ; //XB_DESCSPA
	'Period+Paymt.#+Per'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Período'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Número Pagto'															, ; //XB_DESCRI
	'Numero pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Itinerary'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Período'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Número Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Payment Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Itinerary'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha pago'															, ; //XB_DESCSPA
	'Payment Date'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("NUMPAGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRE1'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'EMPTY(RCH->RCH_DTFECH) .AND.  (RCH->RCH_PROCES == M->RG_PROCES) .AND.  (RCH->RCH_ROTEIR == M->RG_ROTEIR) .AND.  (RCH->RCH_PER ==  M->RG_PERIODO)'} ) //XB_CONTEM

//
// Consulta RCHRES
//
aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Período de Cálculo'													, ; //XB_DESCRI
	'Periodo de Calculo'													, ; //XB_DESCSPA
	'Calc.Period'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Proc.+Periodo+NºPago'													, ; //XB_DESCRI
	'Proc.+Periodo+NºPago'													, ; //XB_DESCSPA
	'Proc.+Period+Paid#'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Periodo+Num.Pag+Proc'													, ; //XB_DESCRI
	'Periodo+Num.Pag+Proc'													, ; //XB_DESCSPA
	'Period+Paid#+Proc'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Paym.Number'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Route'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Paym.Date'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Numero Pagto'															, ; //XB_DESCRI
	'Numero Pago'															, ; //XB_DESCSPA
	'Paym.Number'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Route'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Paym.Date'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("NUMPAGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHRES'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'EMPTY(RCH->RCH_DTFECH) .AND.  (RCH->RCH_PROCES == M->RG_PROCES) .AND.  (RCH->RCH_ROTEIR == M->RG_ROTEIR)'} ) //XB_CONTEM

//
// Consulta RCHVAC
//
aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Período de cálculo'													, ; //XB_DESCRI
	'Periodo de calculo'													, ; //XB_DESCSPA
	'Calcul.Period'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Período+NºPago+DtPag'													, ; //XB_DESCRI
	'Periodo+NºPago+FcPag'													, ; //XB_DESCSPA
	'Period+Paid#+PmtDate'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Periodo'																, ; //XB_DESCRI
	'Periodo'																, ; //XB_DESCSPA
	'Period'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PER'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nº Pago'																, ; //XB_DESCRI
	'Nº Pago'																, ; //XB_DESCSPA
	'Paid #'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_NUMPAG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Data Pagto'															, ; //XB_DESCRI
	'Fecha Pago'															, ; //XB_DESCSPA
	'Paym.Date'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_DTPAGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Route'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_ROTEIR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Processo'																, ; //XB_DESCRI
	'Proceso'																, ; //XB_DESCSPA
	'Process'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCH_PROCES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gpRCHRetorno("NUMPAGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCHVAC'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'EMPTY(RCH->RCH_DTFECH) .AND.  (RCH->RCH_PROCES == M->RHI_PROCES) .AND.  (RCH->RCH_ROTEIR == M->RHI_ROTEIR)'} ) //XB_CONTEM

//
// Consulta RCJ
//
aAdd( aSXB, { ;
	'RCJ'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Processo'													, ; //XB_DESCRI
	'Archivo de proceso'													, ; //XB_DESCSPA
	'Process Record'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion '														, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ->RCJ_CODIGO'														} ) //XB_CONTEM

//
// Consulta RCJ1
//
aAdd( aSXB, { ;
	'RCJ1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Processo'													, ; //XB_DESCRI
	'Archivo de Proceso'													, ; //XB_DESCSPA
	'Process Register'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCJ1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCJ->RCJ_CODIGO'														} ) //XB_CONTEM

//
// Consulta RCM
//
aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipos Ausencias'														, ; //XB_DESCRI
	'Tipos Ausencias'														, ; //XB_DESCSPA
	'Absence Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo Ausencia'															, ; //XB_DESCRI
	'Tipo Ausencia'															, ; //XB_DESCSPA
	'Absence Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo Ausencia'															, ; //XB_DESCRI
	'Tipo Ausencia'															, ; //XB_DESCSPA
	'Absence Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM->RCM_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM->RCM_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tipo Ausencia'															, ; //XB_DESCRI
	'Tipo Ausencia'															, ; //XB_DESCSPA
	'Absence Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM->RCM_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM->RCM_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM->RCM_PD'															} ) //XB_CONTEM

//
// Consulta RCM01
//
aAdd( aSXB, { ;
	'RCM01'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Afastamento Ferias'													, ; //XB_DESCRI
	'Licenc. Vacaciones'													, ; //XB_DESCSPA
	'Absence Vacations'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo de Afastamento'													, ; //XB_DESCRI
	'Tipo de Licencia'														, ; //XB_DESCSPA
	'Types of Absence'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo de Afastamento'													, ; //XB_DESCRI
	'Tipo de Licencia'														, ; //XB_DESCSPA
	'Type of Abscense'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM->RCM_TIPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCM->RCM_PD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCM01'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"RCM->RCM_TIPOAF == '4'"												} ) //XB_CONTEM

//
// Consulta RF2
//
aAdd( aSXB, { ;
	'RF2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Semana'																, ; //XB_DESCRI
	'Semana'																, ; //XB_DESCSPA
	'Week'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Turno + Semana'													, ; //XB_DESCRI
	'Cod. Turno + Semana'													, ; //XB_DESCSPA
	'Shift Code+Week'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Turno'																	, ; //XB_DESCRI
	'Turno'																	, ; //XB_DESCSPA
	'Work Shift'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF2_TURNO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Sequencia'																, ; //XB_DESCRI
	'Secuencia'																, ; //XB_DESCSPA
	'Sequence'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF2_SEMANA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF2->RF2_SEMANA'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF2'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#RF2FilConPad()'														} ) //XB_CONTEM

//
// Consulta RF3
//
aAdd( aSXB, { ;
	'RF3'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Jornada'																, ; //XB_DESCRI
	'Jornada'																, ; //XB_DESCSPA
	'Working Day'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF3'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF3'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Jornada'																, ; //XB_DESCRI
	'Jornada'																, ; //XB_DESCSPA
	'Working Day'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF3'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01#PONA390INC("RF3")'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Jornada'																, ; //XB_DESCRI
	'Jornada'																, ; //XB_DESCSPA
	'Working Day'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF3_JORN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF3_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF3'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF3->RF3_JORN'															} ) //XB_CONTEM

//
// Consulta RF8
//
aAdd( aSXB, { ;
	'RF8'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Código de Horário'														, ; //XB_DESCRI
	'Codigo de Horario'														, ; //XB_DESCSPA
	'Time Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF8'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF8'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Horário'																, ; //XB_DESCRI
	'Horario'																, ; //XB_DESCSPA
	'Time'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF8'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01#PONA400INC("RF8")'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Horário'																, ; //XB_DESCRI
	'Horario'																, ; //XB_DESCSPA
	'Time'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF8_HOR'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF8_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF8'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF8->RF8_HOR'															} ) //XB_CONTEM

//
// Consulta RF9
//
aAdd( aSXB, { ;
	'RF9'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipo de Dia'															, ; //XB_DESCRI
	'Tipo de Dia'															, ; //XB_DESCSPA
	'Day Type'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF9'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF9'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo de Dia'															, ; //XB_DESCRI
	'Tipo de Dia'															, ; //XB_DESCSPA
	'Day Type'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF9'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01#PONA410INC("RF9")'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF9'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo Dia'																, ; //XB_DESCRI
	'Tipo Dia'																, ; //XB_DESCSPA
	'Day Type'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF9_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF9'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF9_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RF9'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RF9->RF9_TIPO'															} ) //XB_CONTEM

//
// Consulta RG1ENT
//
aAdd( aSXB, { ;
	'RG1ENT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Entidade'																, ; //XB_DESCRI
	'Entidad'																, ; //XB_DESCSPA
	'Entity'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RG1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RG1ENT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Rg1ENT()'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RG1ENT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'cRetCons'																} ) //XB_CONTEM

//
// Consulta RGC
//
aAdd( aSXB, { ;
	'RGC'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Consulta Loc Pagto'													, ; //XB_DESCRI
	'Consulta Loc Pago'														, ; //XB_DESCSPA
	'Query Paym.Loc'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RGC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RGC'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Loc. Pagamento'														, ; //XB_DESCRI
	'Loc. Pago'																, ; //XB_DESCSPA
	'Payment Loc.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RGC'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RGC'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Loc Pagto'																, ; //XB_DESCRI
	'Loc Pago'																, ; //XB_DESCSPA
	'Payment Loc.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RGC_KEYLOC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RGC'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RGC_DESLOC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RGC'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RGC_DESLOC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RGC'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Loc. Pagamento'														, ; //XB_DESCRI
	'Loc. Pago'																, ; //XB_DESCSPA
	'Payment Loc.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RGC_KEYLOC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RGC'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RGC->RGC_KEYLOC'														} ) //XB_CONTEM

//
// Consulta RHODAG
//
aAdd( aSXB, { ;
	'RHODAG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Dependentes/Agregado'													, ; //XB_DESCRI
	'Dependient/Agregado'													, ; //XB_DESCSPA
	'Dependents/Hous. Mem'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RHODAG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GPE_DEPAGR()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RHODAG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S008
//
aAdd( aSXB, { ;
	'S008'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Asist Médica e Odont'													, ; //XB_DESCRI
	'Asist Medica y Odont'													, ; //XB_DESCSPA
	'Med. Den. Assist.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S008'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GpA_MedOdo()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S008'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S018
//
aAdd( aSXB, { ;
	'S018'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fornecedores'															, ; //XB_DESCRI
	'Proveedores'															, ; //XB_DESCSPA
	'Suppliers'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S018'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S018'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S018'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEUD,1,3)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S018'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEUD,4,30)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S018'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEUD,1,3)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S018'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO = "S018" .AND. EMPTY(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S020
//
aAdd( aSXB, { ;
	'S020'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Declaracao Anual'														, ; //XB_DESCRI
	'Declaracion Anual'														, ; //XB_DESCSPA
	'Annual Statement'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S020'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo + Filial + Me'													, ; //XB_DESCRI
	'Codigo + Sucurs +Me'													, ; //XB_DESCSPA
	'Code + Branch + Me'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S020'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Chave'																	, ; //XB_DESCRI
	'Clave'																	, ; //XB_DESCSPA
	'Key'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,4)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S020'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,5,100)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S020'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,4)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S020'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"RCC->RCC_CODIGO == 'S020' .And. Empty(RCC->RCC_CHAVE)"					} ) //XB_CONTEM

//
// Consulta S021
//
aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mensagem Rodapé Reci'													, ; //XB_DESCRI
	'Mensaje Pie Pag. Rec'													, ; //XB_DESCSPA
	'Msg Rec. Footnote'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEUD,1,4)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEUD,5,40)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Referência'															, ; //XB_DESCRI
	'Referencia'															, ; //XB_DESCSPA
	'Reference'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CHAVE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEUD,5,40)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEUD,1,4)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Referência'															, ; //XB_DESCRI
	'Referencia'															, ; //XB_DESCSPA
	'Reference'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CHAVE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEUD,1,4)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S021'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO = "S021"'												} ) //XB_CONTEM

//
// Consulta S023
//
aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Crit.Acum.Imp.Est.'													, ; //XB_DESCRI
	'Crit.Acum.Imp.Est.'													, ; //XB_DESCSPA
	'Stat. Accr. Tax. Cri'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo + Descricao'													, ; //XB_DESCRI
	'Codigo + Descripcion'													, ; //XB_DESCSPA
	'Code + Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao + Codigo'													, ; //XB_DESCRI
	'Descripcion + Codigo'													, ; //XB_DESCSPA
	'Description + Code'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,3)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,4,100)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Referencia'															, ; //XB_DESCRI
	'Referencia'															, ; //XB_DESCSPA
	'Reference'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC_CHAVE'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,4,100)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,3)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Referencia'															, ; //XB_DESCRI
	'Referencia'															, ; //XB_DESCSPA
	'Reference'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC_CHAVE'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,3)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S023'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"RCC->RCC_CODIGO == 'S023' .And. Empty(RCC->RCC_CHAVE)"					} ) //XB_CONTEM

//
// Consulta S02ANG
//
aAdd( aSXB, { ;
	'S02ANG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Formação Acadêmica'													, ; //XB_DESCRI
	'Formacion Academica'													, ; //XB_DESCSPA
	'Academic Background'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S02ANG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo + Filial + Me'													, ; //XB_DESCRI
	'Cod + Suc + Me'														, ; //XB_DESCSPA
	'Code + Branch + Me'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S02ANG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S02ANG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,3,30)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S02ANG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Detalhes'																, ; //XB_DESCRI
	'Detalles'																, ; //XB_DESCSPA
	'Details'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,34,30)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S02ANG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S02ANG'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"RCC->RCC_CODIGO=='S002'"												} ) //XB_CONTEM

//
// Consulta S03CHI
//
aAdd( aSXB, { ;
	'S03CHI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Inst. Previdência'														, ; //XB_DESCRI
	'Inst Previsionales'													, ; //XB_DESCSPA
	'Social Security Inst'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S03CHI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S003","CODIGOAFP")'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S03CHI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S04CHI
//
aAdd( aSXB, { ;
	'S04CHI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Inst. Previdência'														, ; //XB_DESCRI
	'Inst Previsionales'													, ; //XB_DESCSPA
	'Social Security Inst'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S04CHI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S004","CODIGOISA")'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S04CHI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S10CHI
//
aAdd( aSXB, { ;
	'S10CHI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Caixas'																, ; //XB_DESCRI
	'Cajas'																	, ; //XB_DESCSPA
	'Cashes'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S10CHI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S010","CODIGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S10CHI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S11BRA
//
aAdd( aSXB, { ;
	'S11BRA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Tipos de Beneficios'													, ; //XB_DESCRI
	'Tipos de Beneficios'													, ; //XB_DESCSPA
	'Benefit Types'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S11BRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S011","BRA_S01101")'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S11BRA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S11CHI
//
aAdd( aSXB, { ;
	'S11CHI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Mutuais'																, ; //XB_DESCRI
	'Mutuales'																, ; //XB_DESCSPA
	'Mutual'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S11CHI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S011","CODIGO")'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S11CHI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S12BRA
//
aAdd( aSXB, { ;
	'S12BRA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Redes de Recarga'														, ; //XB_DESCRI
	'Redes de Recarga'														, ; //XB_DESCSPA
	'Recharge Networks'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12BRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S012","BRA_S01201")'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12BRA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S12CHI
//
aAdd( aSXB, { ;
	'S12CHI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipos de rescisão'														, ; //XB_DESCRI
	'Tipos de Rescision'													, ; //XB_DESCSPA
	'Termination Types'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12CHI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12CHI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12CHI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,3,25)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12CHI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12CHI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,3,25)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12CHI'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO = "S012"'												} ) //XB_CONTEM

//
// Consulta S12URU
//
aAdd( aSXB, { ;
	'S12URU'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'CONTRUCAO CIVIL'														, ; //XB_DESCRI
	'CONTRUCC.CIVIL'														, ; //XB_DESCSPA
	'CIVIL CONSTRUCTION'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12URU'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S012", "CODCAT")'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S12URU'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S18BRA
//
aAdd( aSXB, { ;
	'S18BRA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Fornec.de Benefícios'													, ; //XB_DESCRI
	'Prov. de Beneficios'													, ; //XB_DESCSPA
	'Benefit Supplier'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18BRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S018","BRA_S01801")'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18BRA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta S18EQU
//
aAdd( aSXB, { ;
	'S18EQU'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipos de Rescisão'														, ; //XB_DESCRI
	'Tipos de Rescision'													, ; //XB_DESCSPA
	'Types of Termination'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18EQU'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código + Descrição'													, ; //XB_DESCRI
	'Codigo + Descripcion'													, ; //XB_DESCSPA
	'Code + Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18EQU'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18EQU'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,3,50)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18EQU'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18EQU'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"RCC->RCC_CODIGO == 'S018' .And. Empty(RCC->RCC_CHAVE)"					} ) //XB_CONTEM

//
// Consulta S18PTG
//
aAdd( aSXB, { ;
	'S18PTG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipos Coberturas'														, ; //XB_DESCRI
	'Tipos Coberturas'														, ; //XB_DESCSPA
	'Coverage Type'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18PTG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo + Filial + Me'													, ; //XB_DESCRI
	'Cod + Suc + Me'														, ; //XB_DESCSPA
	'Code + Branch + Me'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18PTG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Conteudo'																, ; //XB_DESCRI
	'Contenido'																, ; //XB_DESCSPA
	'Content'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,3,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18PTG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,5,50)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18PTG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,3,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S18PTG'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO == "S018"  .And. Empty(RCC->RCC_CHAVE) .and. substr(rcc_conteu,1,2) == M->RGI_TIPCOB'} ) //XB_CONTEM

//
// Consulta S21PTG
//
aAdd( aSXB, { ;
	'S21PTG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipos de Rescisao'														, ; //XB_DESCRI
	'Tipos de Rescision'													, ; //XB_DESCSPA
	'Termination Types'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S21PTG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo + Filial + Me'													, ; //XB_DESCRI
	'Cod + Suc + Me'														, ; //XB_DESCSPA
	'Code + Branch + Me'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S21PTG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S21PTG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,3,100)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S21PTG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S21PTG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,3,100)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S21PTG'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO == "S021" .AND. EMPTY(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S22VEN
//
aAdd( aSXB, { ;
	'S22VEN'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'REDUÇÃO DE BASE'														, ; //XB_DESCRI
	'REDUCCION DE BASE'														, ; //XB_DESCSPA
	'BASE REDUCTION'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S22VEN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo+Filial+Mes'														, ; //XB_DESCRI
	'Cod+Suc+Mes'															, ; //XB_DESCSPA
	'Code+Branch+Month'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S22VEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S22VEN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S22VEN'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO == "S022" .AND. EMPTY(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S23COS
//
aAdd( aSXB, { ;
	'S23COS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Mês/Dia Sal.Min.'														, ; //XB_DESCRI
	'Mes/Dia Sal.Min.'														, ; //XB_DESCSPA
	'Min.Sal Month/Day'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S23COS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Type'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S23COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Type'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,1)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S23COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,2,10)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S23COS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,1)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S23COS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO=="S023" .and. Empty(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S24COS
//
aAdd( aSXB, { ;
	'S24COS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Sim ou Não'															, ; //XB_DESCRI
	'Si o No'																, ; //XB_DESCSPA
	'Yes or NO'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S24COS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S24COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Opção'																	, ; //XB_DESCRI
	'Opcion'																, ; //XB_DESCSPA
	'Option'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,1)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S24COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,2,3)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S24COS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,1)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S24COS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO=="S024" .and. Empty(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S25COS
//
aAdd( aSXB, { ;
	'S25COS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipo ISR'																, ; //XB_DESCRI
	'Tipo ISR'																, ; //XB_DESCSPA
	'ISR Type'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S25COS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo ISR'																, ; //XB_DESCRI
	'Tipo ISR'																, ; //XB_DESCSPA
	'ISR Type'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S25COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Tipo ISR'																, ; //XB_DESCRI
	'Tipo ISR'																, ; //XB_DESCSPA
	'ISR Type'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,1)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S25COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,2,15)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S25COS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,1)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S25COS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO=="S025" .and. Empty(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S26COS
//
aAdd( aSXB, { ;
	'S26COS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Configura Filial'														, ; //XB_DESCRI
	'Configura Sucursal'													, ; //XB_DESCSPA
	'Configure Branch'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S26COS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Configura'																, ; //XB_DESCRI
	'Configura'																, ; //XB_DESCSPA
	'Configure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S26COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Configura'																, ; //XB_DESCRI
	'Configura'																, ; //XB_DESCSPA
	'Configure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,1)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S26COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,2,85)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S26COS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,1)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S26COS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO=="S026" .and. Empty(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S27COS
//
aAdd( aSXB, { ;
	'S27COS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Jornadas MTSS'															, ; //XB_DESCRI
	'Jornadas MTSS'															, ; //XB_DESCSPA
	'MTSS Journeys'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27COS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Jornada MTSS'															, ; //XB_DESCRI
	'Jornada MTSS'															, ; //XB_DESCSPA
	'MTSS Journey'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Jornada MTSS'															, ; //XB_DESCRI
	'Jornada MTSS'															, ; //XB_DESCSPA
	'MTSS Journey'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,3,15)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27COS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27COS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO=="S027" .and. Empty(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S27PTG
//
aAdd( aSXB, { ;
	'S27PTG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipos Rend. de IRS'													, ; //XB_DESCRI
	'Tipos Rend. de IRS'													, ; //XB_DESCSPA
	'Types IRS Income'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27PTG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial + Codigo'														, ; //XB_DESCRI
	'Suc + Cod'																, ; //XB_DESCSPA
	'Branch + Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27PTG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27PTG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Substr(RCC_CONTEU,3,120)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27PTG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Substr(RCC->RCC_CONTEU,1,2)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27PTG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Substr(RCC->RCC_CONTEU,3,120)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S27PTG'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO == "S027"  .And. Empty(RCC->RCC_CHAVE)'				} ) //XB_CONTEM

//
// Consulta S28COS
//
aAdd( aSXB, { ;
	'S28COS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Jornadas CCSS'															, ; //XB_DESCRI
	'Jornadas CCSS'															, ; //XB_DESCSPA
	'CCSS Journeys'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S28COS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Jornada CCSS'															, ; //XB_DESCRI
	'Jornada CCSS'															, ; //XB_DESCSPA
	'CCSS Journeys'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S28COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Jornada CCSS'															, ; //XB_DESCRI
	'Jornada CCSS'															, ; //XB_DESCSPA
	'CCSS Journeys'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,3)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S28COS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,4,10)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S28COS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC->RCC_CONTEU,1,3)'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S28COS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO=="S028" .and. Empty(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S38PER
//
aAdd( aSXB, { ;
	'S38PER'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Categ. Const. Civil'													, ; //XB_DESCRI
	'Categ. Const. Civil'													, ; //XB_DESCSPA
	'Civil Const. Categ.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S38PER'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código + Descrição'													, ; //XB_DESCRI
	'Codigo + Descripcion'													, ; //XB_DESCSPA
	'Code + Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S38PER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S38PER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,3,50)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S38PER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S38PER'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO = "S038" .and. Empty(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S41PER
//
aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Subs. Transporte'														, ; //XB_DESCRI
	'Subs. Transporte'														, ; //XB_DESCSPA
	'Transportation Subs.'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo+Porc.+Teto'														, ; //XB_DESCRI
	'Codigo+Porc.+Lim.'														, ; //XB_DESCSPA
	'Code+Perc.+Ceiling'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo+Valor+Quant.'													, ; //XB_DESCRI
	'Codigo+Valor+Cant.'													, ; //XB_DESCSPA
	'Code+Value+Amt.'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Porcentagem'															, ; //XB_DESCRI
	'Porcentaje'															, ; //XB_DESCSPA
	'Percentage'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,3,5)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'UITs Teto'																, ; //XB_DESCRI
	'UITs Limite'															, ; //XB_DESCSPA
	'Ceiling UITs'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,8,3)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Valor Pasagem'															, ; //XB_DESCRI
	'Valor Pasaje'															, ; //XB_DESCSPA
	'Ticket Value'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,11,12)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Quantidade Pasagem'													, ; //XB_DESCRI
	'Cantidad Pasaje'														, ; //XB_DESCSPA
	'Amt Ticket'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,23,3)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SUBSTR(RCC_CONTEU,1,2)'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S41PER'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC->RCC_CODIGO = "S041" .and. Empty(RCC->RCC_CHAVE)'					} ) //XB_CONTEM

//
// Consulta S52BRA
//
aAdd( aSXB, { ;
	'S52BRA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Parâm.CNAB/SISPAG'														, ; //XB_DESCRI
	'Parám.CNAB/SISPAG'														, ; //XB_DESCSPA
	'CNAB/SISPAG Parametr'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S52BRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S052","BRA_S05202")'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S52BRA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta SRA
//
aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionários'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Iif(Left(cModulo,1)=="Q",Empty(SRA->RA_SITFOLH),.T.) .AND. fChkAcesso()'	} ) //XB_CONTEM

//
// Consulta SRA01
//
aAdd( aSXB, { ;
	'SRA01'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'TESTE'																	, ; //XB_DESCRI
	'PRUEBA'																, ; //XB_DESCSPA
	'TEST'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT+RA_FILIAL'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA01'																	, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"IF(.T.,'  ','  ')"														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA01'																	, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'ZZ','ZZ')"														} ) //XB_CONTEM

//
// Consulta SRA02
//
aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Funcionarios'															, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT+RA_FILIAL'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'  ','  ')"														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA02'																	, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'ZZ','ZZ')"														} ) //XB_CONTEM

//
// Consulta SRA03
//
aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcs. por Processo'													, ; //XB_DESCRI
	'Funcs. por Proceso'													, ; //XB_DESCSPA
	'Employee per Process'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Situacao'																, ; //XB_DESCRI
	'Situacion'																, ; //XB_DESCSPA
	'Status'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_SITFOLH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_PROCES == @#cProcesso .and. RA_MAT == @#GP100MAT()'					} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'  ','  ')"														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA03'																	, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'ZZ','ZZ')"														} ) //XB_CONTEM

//
// Consulta SRA04
//
aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Situacao'																, ; //XB_DESCRI
	'Situacion'																, ; //XB_DESCSPA
	'Status'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_SITFOLH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Situacao'																, ; //XB_DESCRI
	'Situacion'																, ; //XB_DESCSPA
	'Status'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_SITFOLH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA04'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'@#GP100F3()'															} ) //XB_CONTEM

//
// Consulta SRA05
//
aAdd( aSXB, { ;
	'SRA05'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Func / Processo'														, ; //XB_DESCRI
	'Func / Proceso'														, ; //XB_DESCSPA
	'Employee / Process'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA05'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA05'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome + Matrícula'														, ; //XB_DESCRI
	'Nombre + Matricula'													, ; //XB_DESCSPA
	'Name + Registration'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA05'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA05'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA05'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA05'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA05'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

//
// Consulta SRA06
//
aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Func. / Proc.'															, ; //XB_DESCRI
	'Func. / Proc.'															, ; //XB_DESCSPA
	'Func./Proc.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome + Matricula'														, ; //XB_DESCRI
	'Nombre + Matricula'													, ; //XB_DESCSPA
	'Name + Registration'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Sit. Folha'															, ; //XB_DESCRI
	'Sit. Planilla'															, ; //XB_DESCSPA
	'Payroll Status'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_SITFOLH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Dt. Demissao'															, ; //XB_DESCRI
	'Fc. Despido'															, ; //XB_DESCSPA
	'Dismissal Dt.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_DEMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Sit. Folha'															, ; //XB_DESCRI
	'Sit. Planilla'															, ; //XB_DESCSPA
	'Payroll Status'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_SITFOLH'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Dt. Demissao'															, ; //XB_DESCRI
	'Fc. Despido'															, ; //XB_DESCSPA
	'Dismissal Dt.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_DEMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRA06'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Gp100F3()'																} ) //XB_CONTEM

//
// Consulta SRAAPT
//
aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Demissão'																, ; //XB_DESCRI
	'Despido'																, ; //XB_DESCSPA
	'Dismissal'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_DEMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Rescisao'																, ; //XB_DESCRI
	'Rescision'																, ; //XB_DESCSPA
	'Termination'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_DEMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAAPT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

//
// Consulta SRAFIL
//
aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'MATRICULA POR FILIAL'													, ; //XB_DESCRI
	'Matricula POR FILIAL'													, ; //XB_DESCSPA
	'REGISTR. PER BRANCH'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GPEA240VLD(3) .AND. !(SRA->RA_SITFOLH $ "D")'							} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'  ','  ')"														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAFIL'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"If(.T.,'ZZ','ZZ')"														} ) //XB_CONTEM

//
// Consulta SRAORG
//
aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Iif(Left(cModulo,1)=="Q",Empty(SRA->RA_SITFOLH),.T.) .AND. fChkAcesso()'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SraSetFil()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAORG'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SraSetFil()'															} ) //XB_CONTEM

//
// Consulta SRAPT2
//
aAdd( aSXB, { ;
	'SRAPT2'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Integ. Folha Pagto.'													, ; //XB_DESCRI
	'Integ. Plan. Hab.'														, ; //XB_DESCSPA
	'Inte Payroll'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Funcionarios'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_FILIAL'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_FILIAL'														} ) //XB_CONTEM

//
// Consulta SRAPT3
//
aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Func. + Filial'														, ; //XB_DESCRI
	'Empl + Sucursal'														, ; //XB_DESCSPA
	'Empl. + Branch'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_FILIAL'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_FILIAL'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_FILIAL'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"SRA->RA_MSBLQL = '2' .and. SRA->RA_SITFOLH  $  ' F'"					} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"IF(.T.,'  ','  ')"														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAPT3'																, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"IF(.T.,'ZZ','ZZ')"														} ) //XB_CONTEM

//
// Consulta SRARDZ
//
aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionários'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRARDZ'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRARDZFilter()'														} ) //XB_CONTEM

//
// Consulta SRATMS
//
aAdd( aSXB, { ;
	'SRATMS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Funcionários'															, ; //XB_DESCRI
	'Empleados'																, ; //XB_DESCSPA
	'Employees'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRATMS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'OMS040MAT()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRATMS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

//
// Consulta SRAVAC
//
aAdd( aSXB, { ;
	'SRAVAC'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionário por sexo'													, ; //XB_DESCRI
	'Empleado por sexo'														, ; //XB_DESCSPA
	'Employee by gender'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAVAC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAVAC'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRAVAC'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"SRA->RA_SEXO $ If(M->TL6_SEXO=='1','M',If(M->TL6_SEXO=='2','F','MF'))"		} ) //XB_CONTEM

//
// Consulta SRB
//
aAdd( aSXB, { ;
	'SRB'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Dependentes na folha'													, ; //XB_DESCRI
	'Dependientes planill'													, ; //XB_DESCSPA
	'Payroll Dependents'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula+Codigo+Nom'													, ; //XB_DESCRI
	'Matricula+Codigo+Nom'													, ; //XB_DESCSPA
	'Registr.+Code+Name'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Seq. Dep.'																, ; //XB_DESCRI
	'Sec. Dep.'																, ; //XB_DESCSPA
	'Dep. Seq.'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRB->RB_FILIAL+SRB->RB_MAT == SRA->RA_FILIAL+SRA->RA_MAT'				} ) //XB_CONTEM

//
// Consulta SRB01
//
aAdd( aSXB, { ;
	'SRB01'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Dependentes'															, ; //XB_DESCRI
	'Dependientes'															, ; //XB_DESCSPA
	'Dependents'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRB'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula+Codigo+Nom'													, ; //XB_DESCRI
	'Matricula+Codigo+Nom'													, ; //XB_DESCSPA
	'Registr.+Code+Name'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matricula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Seq. Dep.'																, ; //XB_DESCRI
	'Sec. Dep.'																, ; //XB_DESCSPA
	'Dep. Seq.'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RB_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB01'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRB->RB_MAT == SRA->RA_MAT'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRB01'																	, ; //XB_ALIAS
	'9'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'AC'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GPEA020'																} ) //XB_CONTEM

//
// Consulta SRJ
//
aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Função'																, ; //XB_DESCRI
	'Funcion'																, ; //XB_DESCSPA
	'Role'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código Função'															, ; //XB_DESCRI
	'Codigo Funcion'														, ; //XB_DESCSPA
	'Role Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_FUNCAO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Função'														, ; //XB_DESCRI
	'Descripcion Funcion'													, ; //XB_DESCSPA
	'Role Description'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição Função'														, ; //XB_DESCRI
	'Descripcion Funcion'													, ; //XB_DESCSPA
	'Role Description'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Código Função'															, ; //XB_DESCRI
	'Codigo Funcion'														, ; //XB_DESCSPA
	'Role Code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_FUNCAO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_FUNCAO'														} ) //XB_CONTEM

//
// Consulta SRJ_01
//
aAdd( aSXB, { ;
	'SRJ_01'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcao'																, ; //XB_DESCRI
	'Funcion'																, ; //XB_DESCSPA
	'Function'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ_01'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ_01'																, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ_01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_FUNCAO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ_01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ_01'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_FUNCAO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRJ_01'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRJ->RJ_DESC'															} ) //XB_CONTEM

//
// Consulta SRV
//
aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Verba'																	, ; //XB_DESCRI
	'Recurso'																, ; //XB_DESCSPA
	'Payment'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'fChkAcesso()'															} ) //XB_CONTEM

//
// Consulta SRV-RM
//
aAdd( aSXB, { ;
	'SRV-RM'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Verbas / Roteiro'														, ; //XB_DESCRI
	'Concepto/Procedimien'													, ; //XB_DESCSPA
	'Budget / Schedule'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV-RM'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'gp520SelItemListBox( cCodRoteiro, cCodProcesso, aIndexSRV )'			} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRV-RM'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'M->RGB_PD := SRV->RV_COD'												} ) //XB_CONTEM

//
// Consulta SRVAUS
//
aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Verbas'													, ; //XB_DESCRI
	'Archivo de conceptos'													, ; //XB_DESCSPA
	'Funds Register'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cód.'																	, ; //XB_DESCRI
	'Cod.'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cód.'																	, ; //XB_DESCRI
	'Cod.'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVAUS'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'IsLeeAus()'															} ) //XB_CONTEM

//
// Consulta SRVBEN
//
aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Verbas'													, ; //XB_DESCRI
	'Archivo de Conceptos'													, ; //XB_DESCSPA
	'Funds Register'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cód.'																	, ; //XB_DESCRI
	'Cod.'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cód.'																	, ; //XB_DESCRI
	'Cod.'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVBEN'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'IsLeeBen()'															} ) //XB_CONTEM

//
// Consulta SRVLFX
//
aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Verbas'													, ; //XB_DESCRI
	'Archivo de conceptos'													, ; //XB_DESCSPA
	'Funds File'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cód'																	, ; //XB_DESCRI
	'Cod'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cód.'																	, ; //XB_DESCRI
	'Cod.'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVLFX'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'IsLeeAsFx()'															} ) //XB_CONTEM

//
// Consulta SRVSRF
//
aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Consulta padrao verb'													, ; //XB_DESCRI
	'Cons. est. concep.'													, ; //XB_DESCSPA
	'Standard Paym. Query'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVSRF'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'fChkAcesso() .AND. PdIsAbsence( SRV->RV_COD )'							} ) //XB_CONTEM

//
// Consulta SRVVLF
//
aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Verbas'													, ; //XB_DESCRI
	'Archivo Conceptos'														, ; //XB_DESCSPA
	'Payment Register'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cód.'																	, ; //XB_DESCRI
	'Cod.'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cód.'																	, ; //XB_DESCRI
	'Cod.'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RV_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRVVLF'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'IsLeePrest()'															} ) //XB_CONTEM

//
// Consulta SRY
//
aAdd( aSXB, { ;
	'SRY'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Roteiros de Cálculo'													, ; //XB_DESCRI
	'Procedimiento calcul'													, ; //XB_DESCSPA
	'Calculation Scripts'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código do Roteiro'														, ; //XB_DESCRI
	'Codigo del procedimi'													, ; //XB_DESCSPA
	'Script Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY->RY_CALCULO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRY'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição do Roteiro'													, ; //XB_DESCRI
	'Descripcion procedim'													, ; //XB_DESCSPA
	'Script Description'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY->RY_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRY'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY->RY_CALCULO'														} ) //XB_CONTEM

//
// Consulta SRYNOM
//
aAdd( aSXB, { ;
	'SRYNOM'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipo de Folha de Pag'													, ; //XB_DESCRI
	'Tipo de Nomina'														, ; //XB_DESCSPA
	'Type Payroll Item'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYNOM'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Procedimento'															, ; //XB_DESCRI
	'Procedimiento'															, ; //XB_DESCSPA
	'Procedure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYNOM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Procedimento'															, ; //XB_DESCRI
	'Procedimient'															, ; //XB_DESCSPA
	'Procedure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_CALCULO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYNOM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc. Proc.'															, ; //XB_DESCRI
	'Desc. Proc.'															, ; //XB_DESCSPA
	'Proc Desc'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYNOM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo Proced.'															, ; //XB_DESCRI
	'Tipo Proced.'															, ; //XB_DESCSPA
	'Type Procedure'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYNOM'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY->RY_CALCULO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYNOM'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"RY_TIPO='R'"															} ) //XB_CONTEM
          
//
// Consulta SRYPAG
//
aAdd( aSXB, { ;
	'SRYPAG'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'TPO NOMINA <> 00'														, ; //XB_DESCRI
	'TPO NOMINA <> 00'														, ; //XB_DESCSPA
	'TPO NOMINA <> 00'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYPAG'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimient'															, ; //XB_DESCSPA
	'Procedure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYPAG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Roteiro'																, ; //XB_DESCRI
	'Procedimient'															, ; //XB_DESCSPA
	'Procedure'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY->RY_CALCULO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYPAG'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc.Rot.'																, ; //XB_DESCRI
	'Desc.Proc.'															, ; //XB_DESCSPA
	'Proced.Desc.'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY->RY_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYPAG'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY->RY_CALCULO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYPAG'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"SRY->RY_TPOPAGO <> '00' .AND. !EMPTY(SRY->RY_TPOPAGO)"					} ) //XB_CONTEM


//
// Consulta SRYRES
//
aAdd( aSXB, { ;
	'SRYRES'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'ROTEIRO DE CALCULO'													, ; //XB_DESCRI
	'GUION DE CALCULO'														, ; //XB_DESCSPA
	'CALCULATION ROUTE'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYRES'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo Roteiro'														, ; //XB_DESCRI
	'Codigo Guion'															, ; //XB_DESCSPA
	'Route Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYRES'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo do Roteiro'														, ; //XB_DESCRI
	'Codigo del Guion'														, ; //XB_DESCSPA
	'Route Code'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_CALCULO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYRES'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao do Roteiro'													, ; //XB_DESCRI
	'Descripcion Guion'														, ; //XB_DESCSPA
	'Route Description'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYRES'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_CALCULO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYRES'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_TIPO = "4"'															} ) //XB_CONTEM

//
// Consulta SRYVAC
//
aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Roteiro de cálculo'													, ; //XB_DESCRI
	'Procedim. de calculo'													, ; //XB_DESCSPA
	'Calc.Route'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRY'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_CALCULO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_CALCULO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_CALCULO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SRYVAC'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RY_TIPO = "3"'															} ) //XB_CONTEM

//
// Consulta TK8SRA
//
aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Funcionários/Filial'													, ; //XB_DESCRI
	'Empleados/Sucursales'													, ; //XB_DESCSPA
	'Employees/Branch'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Matrícula'																, ; //XB_DESCRI
	'Matricula'																, ; //XB_DESCSPA
	'Registration'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RA_MAT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRA->RA_MAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TK8SRA'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'(Type(' + SIMPLES + 'cCliMdtPs' + SIMPLES + ')==' + SIMPLES + 'U' + SIMPLES + ' .or. cCliMdtPs=' + SIMPLES + '' + DUPLAS  + ' + Space(nTamCli+nTamLoj) + ' + DUPLAS  + '' + SIMPLES + ' .or. Substr(SRA->RA_CC,1,' + DUPLAS  + ' + Str(nTamCli+nTamLoj,2) + ' + DUPLAS  + ') == cCliMdtPs) .AND. SRA->RA_FILIAL == aCols[n,nFILRE]'} ) //XB_CONTEM

//
// Consulta VER
//
aAdd( aSXB, { ;
	'VER'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Verba'																	, ; //XB_DESCRI
	'Fondo'																	, ; //XB_DESCSPA
	'Allowance'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VER'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Código'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VER'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VER'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VER'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VER'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VER'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VER'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SRV->RV_COD'															} ) //XB_CONTEM


//
// Consulta S14CHI
//
aAdd( aSXB, { ;
	'S14CHI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Bancos para depósitos'														, ; //XB_DESCRI
	'Bancos para depósitos'													, ; //XB_DESCSPA
	'Bancos para depósitos'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCC'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S14CHI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'GP310SXB("S014","CODIGO")'											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'S14CHI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'VAR_IXB'																} ) //XB_CONTEM

//
// Consulta CC2RCO
//
aAdd( aSXB, { ;
	'CC2RCO'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Comunas'														, ; //XB_DESCRI
	'Comunas'													, ; //XB_DESCSPA
	'Comunas'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM	
	
	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Region+Municipio'																, ; //XB_DESCRI
	'Region+Comuna'																, ; //XB_DESCSPA
	'State+City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Comuna'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descripcion'																, ; //XB_DESCRI
	'Descripcion'																, ; //XB_DESCSPA
	'Descripcion'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Region'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Comuna'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Desc.Mun.'																, ; //XB_DESCRI
	'Desc Comuna'																, ; //XB_DESCSPA
	'City Desc'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Desc.Mun.'																, ; //XB_DESCRI
	'Desc Comuna'																, ; //XB_DESCSPA
	'City Desc'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Region'																, ; //XB_DESCRI
	'Region'																, ; //XB_DESCSPA
	'Region'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Region'																, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Comuna'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'																		} ) //XB_CONTEM
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Descripcion'																, ; //XB_DESCRI
	'Desc Comuna'																, ; //XB_DESCSPA
	'Descripcion'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Estado'																, ; //XB_DESCRI
	'Region'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_EST'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Comuna'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'																		} ) //XB_CONTEM	
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Municipio'																, ; //XB_DESCRI
	'Comuna'																, ; //XB_DESCSPA
	'City'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																		} ) //XB_CONTEM		

aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'																		} ) //XB_CONTEM		
aAdd( aSXB, { ;
	'CC2RCO'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	, ; //XB_COLUNA
	''																, ; //XB_DESCRI
	''																, ; //XB_DESCSPA
	''																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->RCO_UF'																		} ) //XB_CONTEM		
//
// Consulta RCO
//
aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Registro Patronal'														, ; //XB_DESCRI
	'Registro Patronal'														, ; //XB_DESCSPA
	'Patronal Record'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo+registro'														, ; //XB_DESCRI
	'Codigo+registro'														, ; //XB_DESCSPA
	'Code+record'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome+codigo'															, ; //XB_DESCRI
	'Nombre+codigo'															, ; //XB_DESCSPA
	'Name+code'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Reg.Sis'															, ; //XB_DESCRI
	'Cod. Reg.Sis'															, ; //XB_DESCSPA
	'Sis. Reg. Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nr. Reg. Pat'															, ; //XB_DESCRI
	'No. Reg. Pat'															, ; //XB_DESCSPA
	'Pat. Reg. Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Razão Social'															, ; //XB_DESCRI
	'Razon Social'															, ; //XB_DESCSPA
	'Corporate Name'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo Reg. Sistema'													, ; //XB_DESCRI
	'Codigo Reg. Sistema'													, ; //XB_DESCSPA
	'System Reg. Code'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Nr. Reg. Pat'															, ; //XB_DESCRI
	'No. Reg. Pat'															, ; //XB_DESCSPA
	'Pat. Reg. Number'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCO'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_CODIGO'														} ) //XB_CONTEM
//
// Consulta RCOAFP
//
aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Instituciones AFP'														, ; //XB_DESCRI
	'Instituciones AFP'														, ; //XB_DESCSPA
	'Instituciones AFP'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cve Instituc+rut'														, ; //XB_DESCRI
	'Cve Instituc+rut'														, ; //XB_DESCSPA
	'Cve Instituc+rut'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Institucion+cve Inst'													, ; //XB_DESCRI
	'Institucion+cve Inst'													, ; //XB_DESCSPA
	'Institucion+cve Inst'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Institucion'															, ; //XB_DESCRI
	'Institucion'															, ; //XB_DESCSPA
	'Institucion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'RUT'																	, ; //XB_DESCRI
	'RUT'																	, ; //XB_DESCSPA
	'RUT'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cve Instituc'															, ; //XB_DESCRI
	'Cve Instituc'															, ; //XB_DESCSPA
	'Cve Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tpo Instituc'															, ; //XB_DESCRI
	'Tpo Instituc'															, ; //XB_DESCSPA
	'Tpo Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_ATIVID'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cve Instituc'															, ; //XB_DESCRI
	'Cve Instituc'															, ; //XB_DESCSPA
	'Cve Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Institucion'															, ; //XB_DESCRI
	'Institucion'															, ; //XB_DESCSPA
	'Institucion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'RUT'																	, ; //XB_DESCRI
	'RUT'																	, ; //XB_DESCSPA
	'RUT'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tpo Instituc'															, ; //XB_DESCRI
	'Tpo Instituc'															, ; //XB_DESCSPA
	'Tpo Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_ATIVID'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOAFP'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_ATIVID="1"'													} ) //XB_CONTEM

//
// Consulta RCOISA
//
aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Instituciones Salud'													, ; //XB_DESCRI
	'Instituciones Salud'													, ; //XB_DESCSPA
	'Instituciones Salud'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Institucion+cve Inst'													, ; //XB_DESCRI
	'Institucion+cve Inst'													, ; //XB_DESCSPA
	'Institucion+cve Inst'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cve Instituc+rut'														, ; //XB_DESCRI
	'Cve Instituc+rut'														, ; //XB_DESCSPA
	'Cve Instituc+rut'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Institucion'															, ; //XB_DESCRI
	'Institucion'															, ; //XB_DESCSPA
	'Institucion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'RUT'																	, ; //XB_DESCRI
	'RUT'																	, ; //XB_DESCSPA
	'RUT'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cve Instituc'															, ; //XB_DESCRI
	'Cve Instituc'															, ; //XB_DESCSPA
	'Cve Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tpo Instituc'															, ; //XB_DESCRI
	'Tpo Instituc'															, ; //XB_DESCSPA
	'Tpo Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_ATIVID'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cve Instituc'															, ; //XB_DESCRI
	'Cve Instituc'															, ; //XB_DESCSPA
	'Cve Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Institucion'															, ; //XB_DESCRI
	'Institucion'															, ; //XB_DESCSPA
	'Institucion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'RUT'																	, ; //XB_DESCRI
	'RUT'																	, ; //XB_DESCSPA
	'RUT'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tpo Instituc'															, ; //XB_DESCRI
	'Tpo Instituc'															, ; //XB_DESCSPA
	'Tpo Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_ATIVID'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOISA'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_ATIVID="2"'													} ) //XB_CONTEM
//
// Consulta RCOCCA
//
aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Instituciones CCAF'													, ; //XB_DESCRI
	'Instituciones CCAF'													, ; //XB_DESCSPA
	'Instituciones CCAF'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Institucion+cve Inst'													, ; //XB_DESCRI
	'Institucion+cve Inst'													, ; //XB_DESCSPA
	'Institucion+cve Inst'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cve Instituc+rut'														, ; //XB_DESCRI
	'Cve Instituc+rut'														, ; //XB_DESCSPA
	'Cve Instituc+rut'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Institucion'															, ; //XB_DESCRI
	'Institucion'															, ; //XB_DESCSPA
	'Institucion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'RUT'																	, ; //XB_DESCRI
	'RUT'																	, ; //XB_DESCSPA
	'RUT'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cve Instituc'															, ; //XB_DESCRI
	'Cve Instituc'															, ; //XB_DESCSPA
	'Cve Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tpo Instituc'															, ; //XB_DESCRI
	'Tpo Instituc'															, ; //XB_DESCSPA
	'Tpo Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_ATIVID'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cve Instituc'															, ; //XB_DESCRI
	'Cve Instituc'															, ; //XB_DESCSPA
	'Cve Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Institucion'															, ; //XB_DESCRI
	'Institucion'															, ; //XB_DESCSPA
	'Institucion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'RUT'																	, ; //XB_DESCRI
	'RUT'																	, ; //XB_DESCSPA
	'RUT'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tpo Instituc'															, ; //XB_DESCRI
	'Tpo Instituc'															, ; //XB_DESCSPA
	'Tpo Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_ATIVID'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOCCA'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_ATIVID="5"'													} ) //XB_CONTEM

//
// Consulta RCOMUT
//
aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Instituciones Mutual'													, ; //XB_DESCRI
	'Instituciones Mutual'													, ; //XB_DESCSPA
	'Instituciones Mutual'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Institucion+cve Inst'													, ; //XB_DESCRI
	'Institucion+cve Inst'													, ; //XB_DESCSPA
	'Institucion+cve Inst'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cve Instituc+rut'														, ; //XB_DESCRI
	'Cve Instituc+rut'														, ; //XB_DESCSPA
	'Cve Instituc+rut'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Institucion'															, ; //XB_DESCRI
	'Institucion'															, ; //XB_DESCSPA
	'Institucion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'RUT'																	, ; //XB_DESCRI
	'RUT'																	, ; //XB_DESCSPA
	'RUT'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cve Instituc'															, ; //XB_DESCRI
	'Cve Instituc'															, ; //XB_DESCSPA
	'Cve Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tpo Instituc'															, ; //XB_DESCRI
	'Tpo Instituc'															, ; //XB_DESCSPA
	'Tpo Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_ATIVID'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cve Instituc'															, ; //XB_DESCRI
	'Cve Instituc'															, ; //XB_DESCSPA
	'Cve Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Institucion'															, ; //XB_DESCRI
	'Institucion'															, ; //XB_DESCSPA
	'Institucion'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'RUT'																	, ; //XB_DESCRI
	'RUT'																	, ; //XB_DESCSPA
	'RUT'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_NREPAT'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Tpo Instituc'															, ; //XB_DESCRI
	'Tpo Instituc'															, ; //XB_DESCSPA
	'Tpo Instituc'															, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO_ATIVID'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RCOMUT'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RCO->RCO_ATIVID="4"'													} ) //XB_CONTEM

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )                  
//Borra 1ero las consultas
For nI := 1 To Len( aSXB )

	If SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )
	    reclock("SXB",.F.)
	    SXB->(DBDELETE())
	    MsUnLock()       
	endif    
NEXT

//Ingresa la informacion
For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += "Foi incluída a consulta padrão " + aSXB[nI][1] + CRLF 
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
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
				If aEstrut[nJ] == SXB->( FieldName( nJ ) )
				 //.AND. !StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					// StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					RecLock( "SXB", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					dbCommit()
					MsUnLock()

					If !( aSXB[nI][1] $ cAlias )
						cAlias += aSXB[nI][1] + "/"
						cTexto += "Foi alterada a consulta padrão " + aSXB[nI][1] + CRLF 
					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF 

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas. Se não for marcada nenhuma o vetor volta vazio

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

/*
If !MyOpenSm0(.F.)
	Return aRet
EndIf
*/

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
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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

