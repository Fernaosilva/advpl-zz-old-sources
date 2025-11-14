#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11894
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  05/12/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11894( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11894", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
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
			Final( "Atualização não Realizada.", "GFE11894" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFE11894" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  05/12/2014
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
			GFEUMANATU("U_GFE11894") 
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
@since  05/12/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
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
// Perguntas GFEA082
//
aAdd( aSX1, { ;
	'GFEA082'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Transportador ?'														, ; //X1_PERGUNT
	'¿Transportador ?'														, ; //X1_PERSPA
	'Carrier ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	14																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'ExistCpo("GU3",MV_PAR01)'												, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'100'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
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
	'GU3TRP'																, ; //X1_VAR05
	'S'																		, ; //X1_DEF05
	'052'																	, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'GU3TRP'																, ; //X1_F3
	'S'																		, ; //X1_PYME
	'052'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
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

cTexto += CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  05/12/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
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
// Helps Tabela GU3
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o código do emitente de' )
aAdd( aHlpPor, 'transporte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of issuing group in the' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del grupo de' )
aAdd( aHlpSpa, 'emisores en el sistema' )

PutHelp( "PGU3_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a razão social quando empresa' )
aAdd( aHlpPor, 'ou o nome quando pessoal física.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar a razão social quando empresa' )
aAdd( aHlpEng, 'ou o nome quando pessoal física.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la razon social cuando sea' )
aAdd( aHlpSpa, 'empresa o el nombre cuando sea persona' )
aAdd( aHlpSpa, 'fisica.' )

PutHelp( "PGU3_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome fantasia quando empresa' )
aAdd( aHlpPor, 'ou o apelido/psedônimo quando pessoa' )
aAdd( aHlpPor, 'física .' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o nome fantasia quando empresa' )
aAdd( aHlpEng, 'ou o apelido/psedônimo quando pessoa' )
aAdd( aHlpEng, 'física .' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el nombre fantasia cuando sea' )
aAdd( aHlpSpa, 'empresa o el apodo/sedonimo cuando sea' )
aAdd( aHlpSpa, 'persona fisica.' )

PutHelp( "PGU3_NMFAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMFAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome Abreviado do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Nome Abreviado do Emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre Abreviado del Emisor.' )

PutHelp( "PGU3_NMABRV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMABRV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a natureza jurídica do' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar a natureza jurídica do' )
aAdd( aHlpEng, 'emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la naturaleza juridica del' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_NATUR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NATUR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do grupo de emitentes' )
aAdd( aHlpPor, 'relacionado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of group of issuers related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del grupo de emisores' )
aAdd( aHlpSpa, 'relacionado.' )

PutHelp( "PGU3_CDGREM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDGREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de criação quando' )
aAdd( aHlpPor, 'empresa ou a data de nascimento quando' )
aAdd( aHlpPor, 'pessoa física.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter creation date of company or' )
aAdd( aHlpEng, "individual's birth date." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha de creacion cuando la' )
aAdd( aHlpSpa, 'empresa o la fecha de nacimiento cuando' )
aAdd( aHlpSpa, 'sea persona fisica.' )

PutHelp( "PGU3_DTNASC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DTNASC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de criação do emitente no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of creation of issuer in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de creacion del emisor en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU3_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Origem do cadastramento do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Origin of issuer registration.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Origen del registro del emisor.' )

PutHelp( "PGU3_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situação do emitente no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of issuer in the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del emisor en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU3_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é uma Filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform is Issuer is a Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es una Sucursal.' )

PutHelp( "PGU3_EMFIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_EMFIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é um' )
aAdd( aHlpPor, 'Transportador.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a Carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un' )
aAdd( aHlpSpa, 'Transportador.' )

PutHelp( "PGU3_TRANSP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TRANSP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é um cliente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a customer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un cliente.' )

PutHelp( "PGU3_CLIEN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CLIEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é um Fornecedor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a Supplier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un Proveedor.' )

PutHelp( "PGU3_FORN  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FORN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é um Autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is self-employee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor es Autonomo.' )

PutHelp( "PGU3_AUTON ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_AUTON" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endereço do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter issuer address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion del emisor.' )

PutHelp( "PGU3_ENDER ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ENDER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o complemento do endereço do' )
aAdd( aHlpPor, 'emitente, se houver.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform supplement of issuer address, if' )
aAdd( aHlpEng, 'any.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el complemento de la direccion' )
aAdd( aHlpSpa, 'del emisor, si lo hubiera.' )

PutHelp( "PGU3_COMPL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_COMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Bairro do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's district." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Barrio del Emisor.' )

PutHelp( "PGU3_BAIRRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_BAIRRO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CEP do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's zip code (CEP)." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el CP del Emisor.' )

PutHelp( "PGU3_CEP   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da cidade do emitente' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of issuer city in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la ciudad del' )
aAdd( aHlpSpa, 'emisor en el sistema.' )

PutHelp( "PGU3_NRCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NRCID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da cidade do emitente no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, "Name of issuer's city in the system." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la ciudad del emisor en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU3_NMCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMCID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'UF do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'State of Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Estado/Provincia/Region del Emisor.' )

PutHelp( "PGU3_UF    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_UF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CNPJ ou CPF do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter CNPJ or CPF of Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el CNPJ o CPF del Emisor.' )

PutHelp( "PGU3_IDFED ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_IDFED" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o regime de tributação do' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter regime of issuer taxation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el regimen de tributacion del' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_TPTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TPTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Emitente é contribuinte de' )
aAdd( aHlpPor, 'ICMS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the Issuer is ICMS taxpayer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el Emitente es contribuyente' )
aAdd( aHlpSpa, 'de ICMS' )

PutHelp( "PGU3_CONICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CONICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição estadual' )
aAdd( aHlpPor, 'quando empresa ou o número do RG quando' )
aAdd( aHlpPor, 'pessoa física.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of state registration of' )
aAdd( aHlpEng, 'company or identity card number (RG) of' )
aAdd( aHlpEng, 'individual.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion' )
aAdd( aHlpSpa, 'estatal cuando la empresa o el numero' )
aAdd( aHlpSpa, 'del D.I. cuando sea persona fisica.' )

PutHelp( "PGU3_IE    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_IE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Órgão de Expedição do' )
aAdd( aHlpPor, 'documento de identificação do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter issuing agency of identification' )
aAdd( aHlpEng, 'document of issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Organismo Expedidor del' )
aAdd( aHlpSpa, 'documento de identificacion del emisor.' )

PutHelp( "PGU3_ORGEXP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ORGEXP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição' )
aAdd( aHlpPor, 'municipaldo eminte, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter city registration number of' )
aAdd( aHlpEng, 'issuer, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion' )
aAdd( aHlpSpa, 'municipal del emisor, si lo hay.' )

PutHelp( "PGU3_IM    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_IM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da Caixa Postal do' )
aAdd( aHlpPor, 'Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's mail box number." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la Casilla de' )
aAdd( aHlpSpa, 'Correos del Emisor.' )

PutHelp( "PGU3_CXPOS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CXPOS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endereço de correio' )
aAdd( aHlpPor, 'eletrônico do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's e-mail address." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion de correo' )
aAdd( aHlpSpa, 'electronico del emisor.' )

PutHelp( "PGU3_EMAIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_EMAIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Emitente é contribuinte de' )
aAdd( aHlpPor, 'ISS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the Issuer is ISS taxpayer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el Emitente es contribuyente' )
aAdd( aHlpSpa, 'de ISS' )

PutHelp( "PGU3_CONISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CONISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone principal' )
aAdd( aHlpPor, 'para contato com o emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter main phone number to contact' )
aAdd( aHlpEng, 'issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono' )
aAdd( aHlpSpa, 'principal para contacto con el emisor.' )

PutHelp( "PGU3_FONE1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FONE1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do telefone' )
aAdd( aHlpPor, 'principal para contato com o emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter extension of main phone number to' )
aAdd( aHlpEng, 'contact issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'telefono principal para contacto con el' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_RAMAL1", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_RAMAL1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone' )
aAdd( aHlpPor, 'alternativo para contato com o emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter alternative phone number to' )
aAdd( aHlpEng, 'contact issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono' )
aAdd( aHlpSpa, 'alternativo para contacto con el emisor.' )

PutHelp( "PGU3_FONE2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FONE2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do telefone' )
aAdd( aHlpPor, 'alternativo para contato com o emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter extension of alternative phone' )
aAdd( aHlpEng, 'number to contact issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'telefono alternativo para contacto con' )
aAdd( aHlpSpa, 'el emisor.' )

PutHelp( "PGU3_RAMAL2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_RAMAL2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone do' )
aAdd( aHlpPor, 'emitente para envio de fax.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's fax number." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono del' )
aAdd( aHlpSpa, 'emisor para envio de fax.' )

PutHelp( "PGU3_FAX   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FAX" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do fax do' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's fax number extension." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'fax del emisor.' )

PutHelp( "PGU3_RAMALF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_RAMALF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Site do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's website." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Sitio del Emisor.' )

PutHelp( "PGU3_WSITE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_WSITE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o emitente gera movimentos' )
aAdd( aHlpPor, 'de autônomos no sistema, quando' )
aAdd( aHlpPor, 'proprietário autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if issuer generates transfers of' )
aAdd( aHlpEng, 'autonomous in the system, in the event' )
aAdd( aHlpEng, 'of autonomous owner.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor genera movimientos' )
aAdd( aHlpSpa, 'de autonomos en el sistema, cuando sea' )
aAdd( aHlpSpa, 'propietario autonomo.' )

PutHelp( "PGU3_MVTERC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_MVTERC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Categoria de Transporte.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_CATTRP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CATTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Modalidade de Transporte' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_MODAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_MODAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente gera Frete' )
aAdd( aHlpPor, 'Combinado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer generates Combined' )
aAdd( aHlpEng, 'Freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor gera Flete' )
aAdd( aHlpSpa, 'Combinado.' )

PutHelp( "PGU3_FRCOMB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FRCOMB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição na ANTT' )
aAdd( aHlpPor, 'quando autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform registration number in ANTT in' )
aAdd( aHlpEng, 'the event of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion en' )
aAdd( aHlpSpa, 'la ANTT cuando sea autonomo.' )

PutHelp( "PGU3_ANTT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ANTT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição no INSS' )
aAdd( aHlpPor, 'quando autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform registration number in INSS in' )
aAdd( aHlpEng, 'the event of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion en' )
aAdd( aHlpSpa, 'el INSS cuando sea autonomo.' )

PutHelp( "PGU3_INSS  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_INSS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número de dependentes para' )
aAdd( aHlpPor, 'cálculo da dedução de IRRF quando' )
aAdd( aHlpPor, 'autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of dependants for' )
aAdd( aHlpEng, 'calculation of deduction of IRRF in' )
aAdd( aHlpEng, 'caseof autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de dependientes para' )
aAdd( aHlpSpa, 'el calculo de la deduccion de IRRF' )
aAdd( aHlpSpa, 'cuando sea autonomo.' )

PutHelp( "PGU3_NRDEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NRDEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é transportador' )
aAdd( aHlpPor, 'de Faturamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is billing carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es transportador' )
aAdd( aHlpSpa, 'de Facturacion.' )

PutHelp( "PGU3_CDEMFT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDEMFT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Transportador de Faturamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of billing carrier' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Transportador de Facturacion.' )

PutHelp( "PGU3_NMEMFT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMEMFT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Nr maximo de doctos carga' )
aAdd( aHlpPor, 'para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform maximum number of documents for' )
aAdd( aHlpEng, 'issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Nº maximo de doctos carga' )
aAdd( aHlpSpa, 'para el Emisor.' )

PutHelp( "PGU3_MAXDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_MAXDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Infomar se permite agrupar documentos' )
aAdd( aHlpPor, 'decarga para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it enables grouping of load' )
aAdd( aHlpEng, 'documents for Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Infomar si se permite agrupar' )
aAdd( aHlpSpa, 'documentosde carga para el Emisor.' )

PutHelp( "PGU3_AGRDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_AGRDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a ação que deverá ser tomada' )
aAdd( aHlpPor, 'para ocorrencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter action that must be taken for' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la accion que debe tomarse' )
aAdd( aHlpSpa, 'paraocurrencia.' )

PutHelp( "PGU3_ACOCO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ACOCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Gerar uma pré-fatura por cálculo.' )
aAdd( aHlpPor, 'Esta condição sobrescreve as outras' )
aAdd( aHlpPor, 'opções de agrupamento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_PFCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite Pré-Fatura por Filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues Pre-Invoice per' )
aAdd( aHlpEng, 'Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si emite Factura Previa por' )
aAdd( aHlpSpa, 'Sucursal.' )

PutHelp( "PGU3_PFFIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFFIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por UF.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues Pre-Invoice per' )
aAdd( aHlpEng, 'State.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Estado/Provincia/Region.' )

PutHelp( "PGU3_PFUF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por' )
aAdd( aHlpPor, 'Classificação de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues pre-invoice per' )
aAdd( aHlpEng, 'freight Classification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Clasificacion de flete.' )

PutHelp( "PGU3_PFCLAS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCLAS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por Tipo' )
aAdd( aHlpPor, 'defrete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues pre-invoice per' )
aAdd( aHlpEng, 'typeof freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Tipo de flete.' )

PutHelp( "PGU3_PFTPFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFTPFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of normal type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar' )
aAdd( aHlpSpa, 'calculosdel Tipo Normal.' )

PutHelp( "PGU3_PFNORM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFNORM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Comp Valor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of value component type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar' )
aAdd( aHlpSpa, 'calculosdel Tipo Comp Valor.' )

PutHelp( "PGU3_PFCPVL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCPVL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Comp ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of ICMS component type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar' )
aAdd( aHlpSpa, 'calculosdel Tipo Comp ICMS.' )

PutHelp( "PGU3_PFCPIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCPIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Devolução.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of return type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar los' )
aAdd( aHlpSpa, 'calculos del Tipo Devolucion.' )

PutHelp( "PGU3_PFDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFDEV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Redespacho.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of redispatch type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deban considerar' )
aAdd( aHlpSpa, 'calculosdel Tipo Redespacho.' )

PutHelp( "PGU3_PFREDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFREDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Reentrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of redelivery type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar' )
aAdd( aHlpSpa, 'calculosdel Tipo Reentrega.' )

PutHelp( "PGU3_PFREEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFREEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Serviço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of service type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar' )
aAdd( aHlpSpa, 'calculosdel Tipo Servicio.' )

PutHelp( "PGU3_PFSERV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFSERV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente exige entrega' )
aAdd( aHlpPor, 'obrigatória.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer required mandatory' )
aAdd( aHlpEng, 'delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor exige entrega' )
aAdd( aHlpSpa, 'obligatoria.' )

PutHelp( "PGU3_ENTOBR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ENTOBR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o sistema deverá calcular o' )
aAdd( aHlpPor, 'vencimento da pré-fatura para o' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if system must calculate' )
aAdd( aHlpEng, 'maturityof pre-invoice for issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el sistema debe calcular el' )
aAdd( aHlpSpa, 'vencimiento de la factura previa para' )
aAdd( aHlpSpa, 'elemisor.' )

PutHelp( "PGU3_CALCVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CALCVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o prazo para vencimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter term for maturity.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el plazo para vencimiento.' )

PutHelp( "PGU3_PRAZO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PRAZO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tratamento para a Data de Vencimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Tratamento para a Data de Vencimento.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tratamiento para la Fecha de' )
aAdd( aHlpSpa, 'Vencimiento.' )

PutHelp( "PGU3_ACAOVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ACAOVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de frequência Dia Base' )
aAdd( aHlpPor, 'ou Dia da Semana.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of frequency of Base Dar or' )
aAdd( aHlpEng, 'Week Day.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de frecuencia Dia Base' )
aAdd( aHlpSpa, 'o Dia de la Semana.' )

PutHelp( "PGU3_TPFREQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TPFREQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 1.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 1.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 1.' )

PutHelp( "PGU3_DBAS1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 2.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 2.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 2.' )

PutHelp( "PGU3_DBAS2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 3.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 3.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 3.' )

PutHelp( "PGU3_DBAS3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 4.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 4.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 4.' )

PutHelp( "PGU3_DBAS4 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS4" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 5.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 5.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 5.' )

PutHelp( "PGU3_DBAS5 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS5" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Seguna-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Monday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Lunes.' )

PutHelp( "PGU3_SEGUN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SEGUN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Terça-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Tuesday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Martes.' )

PutHelp( "PGU3_TERCA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TERCA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Quarta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Wednesday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Miercoles.' )

PutHelp( "PGU3_QUARTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_QUARTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Quinta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Thursday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Jueves.' )

PutHelp( "PGU3_QUINTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_QUINTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Sexta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Friday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Viernes.' )

PutHelp( "PGU3_SEXTA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SEXTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente possui o regime' )
aAdd( aHlpPor, 'de ICMS Presumido.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer has presumed ICMS' )
aAdd( aHlpEng, 'regime.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor tiene el regimen' )
aAdd( aHlpSpa, 'de ICMS Presumido.' )

PutHelp( "PGU3_ICMPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ICMPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe qual é a forma de apuração do' )
aAdd( aHlpPor, 'ICMS do Transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter which is the Carrier ICMS' )
aAdd( aHlpEng, 'calculation method' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe cual es la forma de calculo del' )
aAdd( aHlpSpa, 'ICMS del Transportador' )

PutHelp( "PGU3_APUICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_APUICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe qual é a forma de apuração do' )
aAdd( aHlpPor, 'ISS do Transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter which is the Carrier ISS' )
aAdd( aHlpEng, 'calculation method' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe cual es la forma de calculo del' )
aAdd( aHlpSpa, 'ISS del Transportador' )

PutHelp( "PGU3_APUISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_APUISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Confirção automática da Pré-Fatura' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Confirmacion automatica de la factura' )
aAdd( aHlpSpa, 'previa' )

PutHelp( "PGU3_CAUTPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CAUTPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if calculation of ICMS of' )
aAdd( aHlpEng, 'carrierfreight per tax replacement' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el calculo del ICMS del' )
aAdd( aHlpSpa, 'flete del transportador debe calcularse' )
aAdd( aHlpSpa, 'por sustitucion tributaria.' )

PutHelp( "PGU3_SBTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SBTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o codigo ONU' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the issuer issues Knowledge' )
aAdd( aHlpEng, 'ofElectronic Freight, when carrying' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor, cuando es un' )
aAdd( aHlpSpa, 'transportador, emite Conocimiento de' )
aAdd( aHlpSpa, 'Flete Electronico.' )

PutHelp( "PGU3_CTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo Observação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Field Note.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Campo Observacion.' )

PutHelp( "PGU3_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da Caixa Postal EDI' )
aAdd( aHlpPor, 'doEmitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter EDI mail box of Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la Casilla de' )
aAdd( aHlpSpa, 'Correos EDI del Emisor.' )

PutHelp( "PGU3_CXEDI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CXEDI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informa se gera a Fatura' )
aAdd( aHlpPor, 'automaticamentequando o Documento de' )
aAdd( aHlpPor, 'Frete for         aprovado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_FATAUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FATAUT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Grupo EDI' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_CDGRED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDGRED" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Grupo de Emitentes Gerencial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_CDGRGL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDGRGL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Posição da chave CT-e no arquivo EDI' )
aAdd( aHlpPor, 'ConEmb. A posição padrão caso não seja' )
aAdd( aHlpPor, 'informada é 675.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_EDICTE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_EDICTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Transportador recebe' )
aAdd( aHlpPor, 'adiantamento de pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_VALEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_VALEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da Loja do Cliente no ERP.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_CDERP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDERP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da Loja do Cliente no ERP.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_CDCERP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDCERP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Transportador no ERP.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_CDTERP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDTERP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o Transportador admite' )
aAdd( aHlpPor, 'Negociações com veículo dedicados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_DEDIC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DEDIC" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  05/12/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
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
// Helps Perguntas GFEA082
//
aHlpPor := {}
aAdd( aHlpPor, 'Transportador pelo qual os cálculos' )
aAdd( aHlpPor, 'serão filtrados para o agrupamento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08201.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08201" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data inicial para filtro dos cálculos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08205.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08205" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data Final tem que ser maior que a' )
aAdd( aHlpPor, 'inicial.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08206.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08206" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de imposto a ser utilizado para' )
aAdd( aHlpPor, 'filtro do agrupamento ICMS ou ISS.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA08207.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA08207" + CRLF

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
@since  05/12/2014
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


/////////////////////////////////////////////////////////////////////////////
