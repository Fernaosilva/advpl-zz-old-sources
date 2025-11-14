#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO  "QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {  color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE1189B
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  28/01/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE1189B( cEmpAmb, cFilAmb )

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
AAdd( aSay, cDesc1 )
AAdd( aSay, cDesc2 )
AAdd( aSay, cDesc3 )
AAdd( aSay, cDesc4 )
AAdd( aSay, cDesc5 )
//AAdd( aSay, cDesc6 )
//AAdd( aSay, cDesc7 )

// Botoes Tela Inicial
AAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
AAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando GFE1189B", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					dbCloseAll()
				Else
					Final( "Atualização não Realizada." )
				EndIf
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "GFE1189B" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFE1189B" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  28/01/2015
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

Private aArqUpd   := {}

If ( lOpen := MyOpenSm0(.T.) )

	dbSelectArea( "SM0" )
	dbGoTop()

	While !SM0->( EOF() )
		// Só adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
			.AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			AAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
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

			If !lMan .And. !GFEUMANCAD("U_GFE1189B", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf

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

			//------------------------------------
			// Atualiza o dicionário SX1
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1()

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
			AutoGrLog( Replicate( "-", 128 ) )

			GFEUMANATU("U_GFE1189B")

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
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  28/01/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1()
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

AutoGrLog( "Ínicio da Atualização " + cAlias + CRLF )

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
				 "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
				 "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
				 "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
				 "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
				 "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
				 "X1_IDFIL"  }

//
// Perguntas GFEA056
//

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'¿De Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial ate ?'                   , ; //X1_PERGUNT
	'¿A Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Transportador de ?'             , ; //X1_PERGUNT
	'¿De Transportador ?'            , ; //X1_PERSPA
	'From Carrier ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Transportador ate ?'            , ; //X1_PERGUNT
	'¿A Transportador ?'             , ; //X1_PERSPA
	'To Carrier ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'05'                             , ; //X1_ORDEM
	'Data de Geracao de ?'           , ; //X1_PERGUNT
	'¿De Fecha de Generacion ?'      , ; //X1_PERSPA
	'From Generation Date ?'         , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'D'                              , ; //X1_TIPO
	8                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR05'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'20000101'                       , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'06'                             , ; //X1_ORDEM
	'Data de Geracao ate ?'          , ; //X1_PERGUNT
	'¿A Fecha de Generacion ?'       , ; //X1_PERSPA
	'To Generation Date ?'           , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'D'                              , ; //X1_TIPO
	8                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR06'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'20491231'                       , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'07'                             , ; //X1_ORDEM
	'Nr Pre-fatura de ?'             , ; //X1_PERGUNT
	'¿De Nº Factura Previa ?'        , ; //X1_PERSPA
	'Pre-Inv nmb from ?'             , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	8                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR07'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GWJ'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	'090'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'08'                             , ; //X1_ORDEM
	'Nr Pre-fatura ate ?'            , ; //X1_PERGUNT
	'¿A Nº Factura Previa ?'         , ; //X1_PERSPA
	'Pre-inv nmb to ?'               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	8                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR08'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GWJ'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	'090'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'09'                             , ; //X1_ORDEM
	'Tipo Docto Carga de ?'          , ; //X1_PERGUNT
	'¿De Tipo Docto Carga ?'         , ; //X1_PERSPA
	'Type Cargo Doc from ?'          , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	5                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR09'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GV5'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'10'                             , ; //X1_ORDEM
	'Tipo Docto Carga ate ?'         , ; //X1_PERGUNT
	'¿A Tipo Docto Carga ?'          , ; //X1_PERSPA
	'Type Cargo Doc to ?'            , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	5                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR10'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'ZZZZZ'                          , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GV5'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'11'                             , ; //X1_ORDEM
	'Tipo Normal ?'                  , ; //X1_PERGUNT
	'¿Tipo Normal ?'                 , ; //X1_PERSPA
	'Regular Type ?'                 , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	1                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR11'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'12'                             , ; //X1_ORDEM
	'Tipo Compl Valor ?'             , ; //X1_PERGUNT
	'¿Tipo Compl Valor ?'            , ; //X1_PERSPA
	'Type Compl Value ?'             , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	1                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR12'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'13'                             , ; //X1_ORDEM
	'Tipo Compl Imposto ?'           , ; //X1_PERGUNT
	'¿Tipo Compl Impuesto ?'         , ; //X1_PERSPA
	'Tp Compl. Tax ?'                , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	1                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR13'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'14'                             , ; //X1_ORDEM
	'Tipo Reentrega ?'               , ; //X1_PERGUNT
	'¿Tipo Reentrega ?'              , ; //X1_PERSPA
	'Redeliver Type ?'               , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	1                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR14'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'15'                             , ; //X1_ORDEM
	'Tipo Devolucao ?'               , ; //X1_PERGUNT
	'¿Tipo Devolucion ?'             , ; //X1_PERSPA
	'Return Type ?'                  , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	1                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR15'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'16'                             , ; //X1_ORDEM
	'Tipo Redespacho ?'              , ; //X1_PERGUNT
	'¿Tipo Redespacho ?'             , ; //X1_PERSPA
	'Redispatch Type ?'              , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	1                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR16'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'17'                             , ; //X1_ORDEM
	'Tipo Servico ?'                 , ; //X1_PERGUNT
	'¿Tipo Servicio ?'               , ; //X1_PERSPA
	'Type of Service ?'              , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	1                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR17'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'18'                             , ; //X1_ORDEM
	'Pendentes ?'                    , ; //X1_PERGUNT
	'¿Pendientes ?'                  , ; //X1_PERSPA
	'Pending ?'                      , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	1                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR18'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'19'                             , ; //X1_ORDEM
	'Enviadas ?'                     , ; //X1_PERGUNT
	'¿Enviadas ?'                    , ; //X1_PERSPA
	'Issued ?'                       , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	2                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR19'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'20'                             , ; //X1_ORDEM
	'Confirmadas ?'                  , ; //X1_PERGUNT
	'¿Confirmadas ?'                 , ; //X1_PERSPA
	'Confirmed ?'                    , ; //X1_PERENG
	'MV_CH2'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	2                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR20'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'21'                             , ; //X1_ORDEM
	'Vinculadas a Fatura ?'          , ; //X1_PERGUNT
	'¿Vinculadas a Factura ?'        , ; //X1_PERSPA
	'Related to Invoice ?'           , ; //X1_PERENG
	'MV_CH2'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	2                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR21'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'22'                             , ; //X1_ORDEM
	'Canceladas ?'                   , ; //X1_PERGUNT
	'¿Anuladas ?'                    , ; //X1_PERSPA
	'Canceled ?'                     , ; //X1_PERENG
	'MV_CH2'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	2                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR22'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'23'                             , ; //X1_ORDEM
	'Enviar por e-mail ?'            , ; //X1_PERGUNT
	'¿Enviar por e-mail ?'           , ; //X1_PERSPA
	'Issue by e-mail ?'              , ; //X1_PERENG
	'MV_CH2'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	1                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	2                                , ; //X1_PRESEL
	'C'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR23'                       , ; //X1_VAR01
	'Sim'                            , ; //X1_DEF01
	'Si'                             , ; //X1_DEFSPA1
	'Yes'                            , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	'Nao'                            , ; //X1_DEF02
	'No'                             , ; //X1_DEFSPA2
	'No'                             , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	''                               , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA057
//

AAdd( aSX1, { ;
	'GFEA057'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'¿De Sucursal ?'                 , ; //X1_PERSPA
	'Branch from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA057'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial ate ?'                   , ; //X1_PERGUNT
	'¿A Sucursal ?'                  , ; //X1_PERSPA
	'Branch to ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA057'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Transportador de ?'             , ; //X1_PERGUNT
	'¿De Transportador ?'            , ; //X1_PERSPA
	'Carrier from ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA057'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Transportador ate ?'            , ; //X1_PERGUNT
	'¿A Transportador ?'             , ; //X1_PERSPA
	'Carrier to ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA062
//

AAdd( aSX1, { ;
	'GFEA062'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Emitente de ?'                  , ; //X1_PERGUNT
	'¿De Emisor ?'                   , ; //X1_PERSPA
	'Issuer from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA062'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Emitente ate ?'                 , ; //X1_PERGUNT
	'¿A Emisor ?'                    , ; //X1_PERSPA
	'Issuer to ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	'NaoVazio()'                     , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA064
//

AAdd( aSX1, { ;
	'GFEA064'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Emitente De ?'                  , ; //X1_PERGUNT
	'¿De Emisor ?'                   , ; //X1_PERSPA
	'Issuer From ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3GVA'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA064'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Emitente Ate ?'                 , ; //X1_PERGUNT
	'¿A Emisor ?'                    , ; //X1_PERSPA
	'Issuer To ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3GVA'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA065
//

AAdd( aSX1, { ;
	'GFEA065'                        , ; //X1_GRUPO
	'07'                             , ; //X1_ORDEM
	'Emissor De ?'                   , ; //X1_PERGUNT
	'¿De Emisor ?'                   , ; //X1_PERSPA
	'Issuer From ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR07'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA065'                        , ; //X1_GRUPO
	'08'                             , ; //X1_ORDEM
	'Emissor Ate ?'                  , ; //X1_PERGUNT
	'¿A Emisor ?'                    , ; //X1_PERSPA
	'Issuer To ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR08'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA070A
//

AAdd( aSX1, { ;
	'GFEA070A'                       , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Do Emissor Docto ?'             , ; //X1_PERGUNT
	'¿De Emisor Docto ?'             , ; //X1_PERSPA
	'From Issuer Doc ?'              , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA070A'                       , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Ate Emissor Docto ?'            , ; //X1_PERGUNT
	'¿A Emisor Docto ?'              , ; //X1_PERSPA
	'To Issuer Doc ?'                , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA082
//

AAdd( aSX1, { ;
	'GFEA082'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Transportador ?'                , ; //X1_PERGUNT
	'¿Transportador ?'               , ; //X1_PERSPA
	'Carrier ?'                      , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	"ExistCpo('GU3', MV_PAR01)"      , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA094
//

AAdd( aSX1, { ;
	'GFEA094'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Da Filial ?'                    , ; //X1_PERGUNT
	'¿De Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA094'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Até a Filial ?'                 , ; //X1_PERGUNT
	'¿A Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA094'                        , ; //X1_GRUPO
	'06'                             , ; //X1_ORDEM
	'Codigo Transportador ?'         , ; //X1_PERGUNT
	'¿Codigo Transportador ?'        , ; //X1_PERSPA
	'Carrier Code ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR06'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA096
//

AAdd( aSX1, { ;
	'GFEA096'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'¿De Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA096'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial ate ?'                   , ; //X1_PERGUNT
	'¿A Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA097
//

AAdd( aSX1, { ;
	'GFEA097'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial De ?'                    , ; //X1_PERGUNT
	'¿De Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA097'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial Ate ?'                   , ; //X1_PERGUNT
	'¿A Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA097'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Transportador De ?'             , ; //X1_PERGUNT
	'¿De Transportador ?'            , ; //X1_PERSPA
	'From Carrier ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA097'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Transportador Ate ?'            , ; //X1_PERGUNT
	'¿A Transportador ?'             , ; //X1_PERSPA
	'To Carrier ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA098
//

AAdd( aSX1, { ;
	'GFEA098'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial De ?'                    , ; //X1_PERGUNT
	'¿De Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA098'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial Ate ?'                   , ; //X1_PERGUNT
	'¿A Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA098'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Proprietario De ?'              , ; //X1_PERGUNT
	'¿De Propietario ?'              , ; //X1_PERSPA
	'From Owner ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA098'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Proprietario Ate ?'             , ; //X1_PERGUNT
	'¿A Propietario ?'               , ; //X1_PERSPA
	'To Owner ?'                     , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA099
//

AAdd( aSX1, { ;
	'GFEA099'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'¿De sucursal ?'                 , ; //X1_PERSPA
	'Branch from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA099'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial ate ?'                   , ; //X1_PERGUNT
	'¿A sucursal ?'                  , ; //X1_PERSPA
	'Branch until ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA099'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Transportador de ?'             , ; //X1_PERGUNT
	'¿De Transportador ?'            , ; //X1_PERSPA
	'Carrier from ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA099'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Transportador ate ?'            , ; //X1_PERGUNT
	'¿A Transportador ?'             , ; //X1_PERSPA
	'Carrier until ?'                , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA101
//

AAdd( aSX1, { ;
	'GFEA101'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Proprietario De ?'              , ; //X1_PERGUNT
	'¿De Propietario ?'              , ; //X1_PERSPA
	'From Owner ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA101'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Proprietario Ate ?'             , ; //X1_PERGUNT
	'¿A Propietario ?'               , ; //X1_PERSPA
	'To Owner ?'                     , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	'NaoVazio()'                     , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA517
//

AAdd( aSX1, { ;
	'GFEA517'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Emitente De ?'                  , ; //X1_PERGUNT
	'¿De Emitente ?'                 , ; //X1_PERSPA
	'Issuer from ?'                  , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	''                               , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA517'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Emitente Ate ?'                 , ; //X1_PERGUNT
	'¿A Emitente ?'                  , ; //X1_PERSPA
	'Issuer to ?'                    , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	''                               , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEC055
//

AAdd( aSX1, { ;
	'GFEC055'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'¿De Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEC055'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial ate ?'                   , ; //X1_PERGUNT
	'¿A Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEC055'                        , ; //X1_GRUPO
	'06'                             , ; //X1_ORDEM
	'Transportador de ?'             , ; //X1_PERGUNT
	'¿De Transportador ?'            , ; //X1_PERSPA
	'From Carrier ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR06'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEC055'                        , ; //X1_GRUPO
	'07'                             , ; //X1_ORDEM
	'Transportador ate ?'            , ; //X1_PERGUNT
	'¿A Transportador ?'             , ; //X1_PERSPA
	'To Carrier ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR07'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3TRP'                         , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFER032
//

AAdd( aSX1, { ;
	'GFER032'                        , ; //X1_GRUPO
	'09'                             , ; //X1_ORDEM
	'Remetente de ?'                 , ; //X1_PERGUNT
	'¿De Remitente ?'                , ; //X1_PERSPA
	'Sender from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR09'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER032'                        , ; //X1_GRUPO
	'10'                             , ; //X1_ORDEM
	'Remetente ate ?'                , ; //X1_PERGUNT
	'¿A Remitente ?'                 , ; //X1_PERSPA
	'Sender to ?'                    , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR10'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER032'                        , ; //X1_GRUPO
	'11'                             , ; //X1_ORDEM
	'Destinatario de ?'              , ; //X1_PERGUNT
	'¿De Destinatario ?'             , ; //X1_PERSPA
	'Receiver from ?'                , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR11'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER032'                        , ; //X1_GRUPO
	'12'                             , ; //X1_ORDEM
	'Destinatario ate ?'             , ; //X1_PERGUNT
	'¿A Destinatario ?'              , ; //X1_PERSPA
	'Receiver to ?'                  , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR12'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFER061
//

AAdd( aSX1, { ;
	'GFER061'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Transportador de ?'             , ; //X1_PERGUNT
	'¿De Transportador ?'            , ; //X1_PERSPA
	'Carrier from ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER061'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Transportador até ?'            , ; //X1_PERGUNT
	'¿A Transportador ?'             , ; //X1_PERSPA
	'Carrier to ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'GU3'                            , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFER082
//

AAdd( aSX1, { ;
	'GFER082'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial Inicial'                 , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'SM0'                            , ; //X1_F3
	''                               , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER082'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial Final'                   , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'ZZZ'                            , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'SM0'                            , ; //X1_F3
	''                               , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFER091
//

AAdd( aSX1, { ;
	'GFER091'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Da Filial ?'                    , ; //X1_PERGUNT
	'¿De Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER091'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Ate Filial ?'                   , ; //X1_PERGUNT
	'¿A Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFER094
//

AAdd( aSX1, { ;
	'GFER094'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial inicial'                 , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'SM0'                            , ; //X1_F3
	''                               , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER094'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial fInal'                   , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'ZZZ'                            , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	'SM0'                            , ; //X1_F3
	''                               , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFER100
//

AAdd( aSX1, { ;
	'GFER100'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Proprietario De ?'              , ; //X1_PERGUNT
	'¿De Propietario ?'              , ; //X1_PERSPA
	'From Owner ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER100'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Proprietario Ate ?'             , ; //X1_PERGUNT
	'¿A Propietario ?'               , ; //X1_PERSPA
	'To Owner ?'                     , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	'NaoVazio()'                     , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	'S'                              , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFER510
//

AAdd( aSX1, { ;
	'GFER510'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Emitente De ?'                  , ; //X1_PERGUNT
	'¿De Emitente ?'                 , ; //X1_PERSPA
	'Issuer From ?'                  , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	''                               , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER510'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Emitente Ate ?'                 , ; //X1_PERGUNT
	'¿A Emitente ?'                  , ; //X1_PERSPA
	'Issuer To ?'                    , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	''                               , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFER510'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Emitente Ate ?'                 , ; //X1_PERGUNT
	'¿A Emitente ?'                  , ; //X1_PERSPA
	'Issuer To ?'                    , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	14                               , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	''                               , ; //X1_PYME
	'052'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEX100
//

AAdd( aSX1, { ;
	'GFEX100'                        , ; //X1_GRUPO
	'05'                             , ; //X1_ORDEM
	'Filial de'                      , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR05'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	''                               , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEX100'                        , ; //X1_GRUPO
	'06'                             , ; //X1_ORDEM
	'Filial ate'                     , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	2                                , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR06'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	''                               , ; //X1_CNT01
	''                               , ; //X1_VAR02
	''                               , ; //X1_DEF02
	''                               , ; //X1_DEFSPA2
	''                               , ; //X1_DEFENG2
	''                               , ; //X1_CNT02
	''                               , ; //X1_VAR03
	''                               , ; //X1_DEF03
	''                               , ; //X1_DEFSPA3
	''                               , ; //X1_DEFENG3
	''                               , ; //X1_CNT03
	''                               , ; //X1_VAR04
	''                               , ; //X1_DEF04
	''                               , ; //X1_DEFSPA4
	''                               , ; //X1_DEFENG4
	''                               , ; //X1_CNT04
	''                               , ; //X1_VAR05
	''                               , ; //X1_DEF05
	''                               , ; //X1_DEFSPA5
	''                               , ; //X1_DEFENG5
	''                               , ; //X1_CNT05
	''                               , ; //X1_F3
	''                               , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL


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
				AutoGrLog( "O tamanho da pergunta " + aSX1[nI][nPosPerg] + " / " + aSX1[nI][nPosOrd] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				"   por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
			EndIf
		EndIf
	EndIf

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][nPosPerg], nTam1 ) + PadR( aSX1[nI][nPosOrd], nTam2 ) ) )
		AutoGrLog( "Pergunta Criada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] )
		RecLock( "SX1", .T. )
	Else
		AutoGrLog( "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] )
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF )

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
		AAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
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
		AAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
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
@since  28/01/2015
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
@since  28/01/2015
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


/////////////////////////////////////////////////////////////////////////////
