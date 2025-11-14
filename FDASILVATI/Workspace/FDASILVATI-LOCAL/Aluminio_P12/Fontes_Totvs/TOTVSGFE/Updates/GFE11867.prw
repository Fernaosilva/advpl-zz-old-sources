#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11867
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  10/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11867( cEmpAmb, cFilAmb )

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
Private lMan      := lAuto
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
					dbCloseAll()
				Else
					Final( "Atualização não Realizada.")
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
			MsgStop( "Atualização não Realizada.", "GFE11867" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFE11867" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  10/07/2014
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11867", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX1
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )
			
			GFEUMANATU("U_GFE11867") 
			RpcClearEnv()

		Next nI

		

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  10/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto  += "Ínicio da Atualização " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//
// Perguntas GFEA050F12
//
aAdd( aSX1, { ;
	'GFEA050F12'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filtrar doc. de carga?'												, ; //X1_PERGUNT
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
	'Sim'																	, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Nao'																	, ; //X1_DEF02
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
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


//
// Atualizando dicionário
//

nPosPerg:= aScan( aEstrut, "X1_GRUPO"   )
nPosOrd := aScan( aEstrut, "X1_ORDEM"   )
nPosTam := aScan( aEstrut, "X1_TAMANHO" )
nPosSXG := aScan( aEstrut, "X1_GRPSXG"  )

oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX1[nI][nPosSXG]  )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX1[nI][nPosSXG] ) )
			If aSX1[nI][nPosTam] <> SXG->XG_SIZE
				aSX1[nI][nPosTam] := SXG->XG_SIZE
				cTexto += "O tamanho da pergunta " + aSX1[nI][nPosPerg] + " / " + aSX1[nI][nPosOrd] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF + CRLF
			EndIf
		EndIf
	EndIf

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][nPosPerg], nTam1 ) + PadR( aSX1[nI][nPosOrd], nTam2 ) ) )
		cTexto +=  "Pergunta Criada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] + CRLF
		RecLock( "SX1", .T. )
	Else
		cTexto +=  "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] + CRLF
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  10/07/2014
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
// Helps Tabela GW1
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do tipo de documento' )
aAdd( aHlpPor, 'de carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emissor do' )
aAdd( aHlpPor, 'documento de cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emissor do Documento de Cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NMEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data em que o documento foi' )
aAdd( aHlpPor, 'emitido' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'O campo Série não tem validação de série' )
aAdd( aHlpPor, 'pois o cadastro pode receber qualquer' )
aAdd( aHlpPor, 'tipo de documento para realizar cálculo' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_SERDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do documento de carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a origem do documento em' )
aAdd( aHlpPor, 'relaçao ao sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_SIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código que identifica o' )
aAdd( aHlpPor, 'remetente do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CDREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Remetente da Carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NMREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código que identifica a' )
aAdd( aHlpPor, 'região no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NRREG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRREG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código que identifica o' )
aAdd( aHlpPor, 'destinatário do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CDDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do destinatário da carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NMDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de frete realizado para' )
aAdd( aHlpPor, 'a carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_TPFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_TPFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do romaneio de cargas ao qual o' )
aAdd( aHlpPor, 'documento de cargas está vinculado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_NRROM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRROM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da implantaçao do documento de' )
aAdd( aHlpPor, 'cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de implantação do Documento de' )
aAdd( aHlpPor, 'Carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o documento de cargas foi' )
aAdd( aHlpPor, 'enviado para a transportadora via EDI' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENVEDI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENVEDI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a finalidade de uso da' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_USO   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a espécie da carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DSESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DSESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de volumes da' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_QTVOL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_QTVOL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar um número de agrupamento,' )
aAdd( aHlpPor, 'quando houver a consolidaçao de mais de' )
aAdd( aHlpPor, 'um documento de cargas em um único' )
aAdd( aHlpPor, 'carregamento para cálculo do frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CARREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CARREG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a região comercial a qual o' )
aAdd( aHlpPor, 'documento de cargas está associado, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_REGCOM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_REGCOM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o representante comercial' )
aAdd( aHlpPor, 'responsável pelo documento de cargas, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_REPRES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_REPRES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o documento de carga (e' )
aAdd( aHlpPor, 'consequentemente a mercadoria) sofre' )
aAdd( aHlpPor, 'incidencia de ICMS ou não.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ICMSDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ICMSDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do documento de' )
aAdd( aHlpPor, 'origem, se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ORINR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORINR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de origem,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ORISER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORISER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endereço de entrega, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTEND", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTEND" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o bairro do endereço de' )
aAdd( aHlpPor, 'entrega, se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTBAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTBAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CEP do endereço de entrega,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTCEP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTCEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da cidade para' )
aAdd( aHlpPor, 'entrega, se o endereço de entrega for' )
aAdd( aHlpPor, 'diferente do endereço do destinatário' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTNRC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTNRC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome da cidade para entrega,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTCID", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTCID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a UF de entrega.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_ENTUF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que realizou a implantaçao do' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de liberação do documento de cargas' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTLIB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTLIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que o documento de cargas' )
aAdd( aHlpPor, 'passou à situaçao "Liberado"' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRLIB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRLIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data prevista de saída ou' )
aAdd( aHlpPor, 'entrada do documento de cargas no' )
aAdd( aHlpPor, 'embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTPSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTPSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horário previsto para saída' )
aAdd( aHlpPor, 'ou entrada do documento de cargas no' )
aAdd( aHlpPor, 'embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRPSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRPSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de saída ou entrada do' )
aAdd( aHlpPor, 'documento de cargas no embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horário da saida ou entrada' )
aAdd( aHlpPor, 'do documento de cargas no embarcador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data prevista para entrega,' )
aAdd( aHlpPor, 'se houver.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horário previsto da entrega.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o documento de cargas sofreu' )
aAdd( aHlpPor, 'a última alteraçao no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTALT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTALT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário da última alteraçao realizada no' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRALT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRALT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que realizou a última alteraçao' )
aAdd( aHlpPor, 'do documento de cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_USUALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUALT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de cancelamento do documento de' )
aAdd( aHlpPor, 'cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_DTCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que o documento de cargas foi' )
aAdd( aHlpPor, 'cancelado no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_HRCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que realizou o cancelamento do' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_USUCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a Situação do Cálculo' )
aAdd( aHlpPor, 'Automático' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW1_CALCAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CALCAT" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  10/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.3 EFS / Upd. V.4.18.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Perguntas" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

//
// Helps Perguntas GFEA050F12
//
aHlpPor := {}
aAdd( aHlpPor, 'Define se será aberta a tela de filtro,' )
aAdd( aHlpPor, 'antes da exibição da tela de' )
aAdd( aHlpPor, 'relacionamento Romaneio X Doc. de carga' )
aAdd( aHlpPor, '(Ações Relacionadas > Doc. Carga).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA050F1201.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA050F1201" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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
@since  10/07/2014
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
