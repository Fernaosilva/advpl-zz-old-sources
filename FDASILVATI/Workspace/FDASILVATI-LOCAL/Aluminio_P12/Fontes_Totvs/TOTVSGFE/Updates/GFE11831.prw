#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11831 บ Autor ณ TOTVS Protheus     บ Data ณ  18/09/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11831   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11831( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc3    := "usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc4    := "BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5    := "ocorra eventuais falhas, esse backup seja ser restaurado."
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
		If lAuto .OR. MsgNoYes( "Confirma a atualiza็ใo dos dicionแrios ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando U_GFE11831", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				dbCloseAll()
			Else
				Final( "Atualiza็ใo nใo Realizada.")
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11831" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11831" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  18/09/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
		// So adiciona no aRecnoSM0 se a empresa for diferente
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
				MsgStop( "Atualiza็ใo da empresa " + aRecnoSM0[nI][2] + " nใo efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			If !lMan .And. !GFEUMANCAD("U_GFE11831", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf
			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza o dicionแrio SX1         ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				oProcess:IncRegua1( "Dicionแrio de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
				FSAtuSX1( @cTexto )

			GFEUMANATU("U_GFE11831")
			RpcClearEnv()

		Next nI


	EndIf

Else

	lRet := .F.

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX1   บ Autor ณ TOTVS Protheus     บ Data ณ  18/09/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Atualizacao do SX1 - Perguntas                             ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX1     - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX1( cTexto )
Local aArea     := GetArea()
Local aAreaDic  := SX1->( GetArea() )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )
Local nTamA062  := TamSX3("GVA_CDEMIT")[1]
Local nTamA064  := TamSX3("GV9_CDEMIT")[1]
Local nTamA065  := TamSX3("GW3_EMISDF")[1]
Local nTamA70A  := TamSX3("GU3_CDEMIT")[1]
Local nTamA082  := TamSX3("GWF_TRANSP")[1]
Local nTamA099  := TamSX3("GWJ_CDTRP")[1]
Local nTamA101  := TamSX3("GWF_TRANSP")[1]
Local nTamA517  := TamSX3("GWV_CDEMIT")[1]
Local nTamA032A := TamSX3("GW1_CDREM")[1]
Local nTamA032B := TamSX3("GW1_CDDEST")[1]
Local nTamR061  := TamSX3("GVA_CDEMIT")[1]
Local nTamR100  := TamSX3("GW2_CDPROP")[1]
Local nTamR510  := TamSX3("GWV_CDEMIT")[1]
Local nTamA056  := TamSX3("GWJ_CDTRP")[1]
Local nTamA057  := TamSX3("GWJ_CDTRP")[1]
Local nTamA094  := TamSX3("GWF_TRANSP")[1]
Local nTamA097  := TamSX3("GW6_EMIFAT")[1]
Local nTamA098  := TamSX3("GW2_CDPROP")[1]
Local nTamC055  := TamSX3("GWF_TRANSP")[1]
Local nTamA067  := TamSX3("GW3_EMISDF")[1]
Local nTamA095  := TamSX3("GW3_EMISDF")[1]
Local nTamA081  := TamSX3("GWN_CDTRP")[1]


cTexto  += "Inicio Atualizacao " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
				 "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
				 "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
				 "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
				 "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
				 "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
				 "X1_IDFIL"   }


//
// Perguntas GFEA062
//

AAdd( aSX1, { ;
	'GFEA062'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Emitente de ?'                  , ; //X1_PERGUNT
	'ฟDe Emisor ?'                   , ; //X1_PERSPA
	'Issuer from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA062                         , ; //X1_TAMANHO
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
	'ฟA Emisor ?'                    , ; //X1_PERSPA
	'Issuer to ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA062                         , ; //X1_TAMANHO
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
	'ฟDe Emisor ?'                   , ; //X1_PERSPA
	'Issuer From ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA064                         , ; //X1_TAMANHO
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
	'ฟA Emisor ?'                    , ; //X1_PERSPA
	'Issuer To ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA064                         , ; //X1_TAMANHO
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
	'ฟDe Emisor ?'                   , ; //X1_PERSPA
	'Issuer From ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA065                         , ; //X1_TAMANHO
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
	'ฟA Emisor ?'                    , ; //X1_PERSPA
	'Issuer To ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA065                         , ; //X1_TAMANHO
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
	'ฟDe Emisor Docto ?'             , ; //X1_PERSPA
	'From Issuer Doc ?'              , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA70A                         , ; //X1_TAMANHO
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
	'ฟA Emisor Docto ?'              , ; //X1_PERSPA
	'To Issuer Doc ?'                , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA70A                         , ; //X1_TAMANHO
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
	'ฟTransportador ?'               , ; //X1_PERSPA
	'Carrier ?'                      , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA082                         , ; //X1_TAMANHO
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
// Perguntas GFEA099
//

AAdd( aSX1, { ;
	'GFEA099'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'ฟDe sucursal ?'                 , ; //X1_PERSPA
	'Branch from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟA sucursal ?'                  , ; //X1_PERSPA
	'Branch until ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟDe Transportador ?'            , ; //X1_PERSPA
	'Carrier from ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA099                         , ; //X1_TAMANHO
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
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'Carrier until ?'                , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA099                         , ; //X1_TAMANHO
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
	'ฟDe Propietario ?'              , ; //X1_PERSPA
	'From Owner ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA101                         , ; //X1_TAMANHO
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
	'ฟA Propietario ?'               , ; //X1_PERSPA
	'To Owner ?'                     , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA101                         , ; //X1_TAMANHO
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
	'ฟDe Emitente ?'                 , ; //X1_PERSPA
	'Issuer from ?'                  , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA517                         , ; //X1_TAMANHO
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
	'ฟA Emitente ?'                  , ; //X1_PERSPA
	'Issuer to ?'                    , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA517                         , ; //X1_TAMANHO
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
// Perguntas GFER032
//

AAdd( aSX1, { ;
	'GFER032'                        , ; //X1_GRUPO
	'09'                             , ; //X1_ORDEM
	'Remetente de ?'                 , ; //X1_PERGUNT
	'ฟDe Remitente ?'                , ; //X1_PERSPA
	'Sender from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA032A                        , ; //X1_TAMANHO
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
	'ฟA Remitente ?'                 , ; //X1_PERSPA
	'Sender to ?'                    , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA032A                        , ; //X1_TAMANHO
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
	'ฟDe Destinatario ?'             , ; //X1_PERSPA
	'Receiver from ?'                , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA032B                        , ; //X1_TAMANHO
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
	'ฟA Destinatario ?'              , ; //X1_PERSPA
	'Receiver to ?'                  , ; //X1_PERENG
	'MV_CH1'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA032B                        , ; //X1_TAMANHO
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
	'ฟDe Transportador ?'            , ; //X1_PERSPA
	'Carrier from ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamR061                         , ; //X1_TAMANHO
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
	'Transportador at้ ?'            , ; //X1_PERGUNT
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'Carrier to ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamR061                         , ; //X1_TAMANHO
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
// Perguntas GFER100
//

AAdd( aSX1, { ;
	'GFER100'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Proprietario De ?'              , ; //X1_PERGUNT
	'ฟDe Propietario ?'              , ; //X1_PERSPA
	'From Owner ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamR100                         , ; //X1_TAMANHO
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
	'ฟA Propietario ?'               , ; //X1_PERSPA
	'To Owner ?'                     , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamR100                         , ; //X1_TAMANHO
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
	'ฟDe Emitente ?'                 , ; //X1_PERSPA
	'Issuer From ?'                  , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamR510                         , ; //X1_TAMANHO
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
	'ฟA Emitente ?'                  , ; //X1_PERSPA
	'Issuer To ?'                    , ; //X1_PERENG
	''                               , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamR510                         , ; //X1_TAMANHO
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
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
// Perguntas GFEA056
//

AAdd( aSX1, { ;
	'GFEA056'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟDe Transportador ?'            , ; //X1_PERSPA
	'From Carrier ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA056                         , ; //X1_TAMANHO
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
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'To Carrier ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA056                         , ; //X1_TAMANHO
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
// Perguntas GFEA057
//

AAdd( aSX1, { ;
	'GFEA057'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'Branch from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'Branch to ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟDe Transportador ?'            , ; //X1_PERSPA
	'Carrier from ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA057                         , ; //X1_TAMANHO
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
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'Carrier to ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA057                         , ; //X1_TAMANHO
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
// Perguntas GFEA094
//

AAdd( aSX1, { ;
	'GFEA094'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Da Filial ?'                    , ; //X1_PERGUNT
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'At้ a Filial ?'                 , ; //X1_PERGUNT
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟCodigo Transportador ?'        , ; //X1_PERSPA
	'Carrier Code ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA094                         , ; //X1_TAMANHO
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
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟDe Transportador ?'            , ; //X1_PERSPA
	'From Carrier ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA097                         , ; //X1_TAMANHO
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
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'To Carrier ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA097                         , ; //X1_TAMANHO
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
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟDe Propietario ?'              , ; //X1_PERSPA
	'From Owner ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA098                         , ; //X1_TAMANHO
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
	'ฟA Propietario ?'               , ; //X1_PERSPA
	'To Owner ?'                     , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA098                         , ; //X1_TAMANHO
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
// Perguntas GFEC055
//

AAdd( aSX1, { ;
	'GFEC055'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟDe Transportador ?'            , ; //X1_PERSPA
	'From Carrier ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamC055                         , ; //X1_TAMANHO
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
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'To Carrier ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamC055                         , ; //X1_TAMANHO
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
// Perguntas GFER091
//

AAdd( aSX1, { ;
	'GFER091'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Da Filial ?'                    , ; //X1_PERGUNT
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
// Perguntas GFEA116
//

AAdd( aSX1, { ;
	'GFEA116'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Filial das Faturas ?'           , ; //X1_PERGUNT
	'ฟSucursal de Facturas ?'        , ; //X1_PERSPA
	'Invoice Branch ?'               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	'GFEA117VLF(MV_PAR03)'           , ; //X1_VALID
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
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA067
//

AAdd( aSX1, { ;
	'GFEA067'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Filial de'                      , ; //X1_PERGUNT
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'Branch from ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'01'                             , ; //X1_CNT01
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
	'GFEA067'                        , ; //X1_GRUPO
	'05'                             , ; //X1_ORDEM
	'Filial ate'                     , ; //X1_PERGUNT
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'Branch to ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR05'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'01'                             , ; //X1_CNT01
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
	'GFEA067'                        , ; //X1_GRUPO
	'06'                             , ; //X1_ORDEM
	'Transportador de'               , ; //X1_PERGUNT
	'ฟDe Transportador ?'            , ; //X1_PERSPA
	'Carrier from ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA067                         , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR06'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'0'                              , ; //X1_CNT01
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
	'GFEA067'                        , ; //X1_GRUPO
	'07'                             , ; //X1_ORDEM
	'Transportador ate'              , ; //X1_PERGUNT
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'Carrier to ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA067                         , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR07'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'99999999999999'                 , ; //X1_CNT01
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
// Perguntas GFEA095
//

AAdd( aSX1, { ;
	'GFEA095'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial Inicial'                 , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'GFEA095'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Filial Final'                   , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR03'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'ZZz'                            , ; //X1_CNT01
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
	'GFEA095'                           , ; //X1_GRUPO
	'04'                                , ; //X1_ORDEM
	'Transportador Inicial'             , ; //X1_PERGUNT
	'ฟDe Transportador ?'               , ; //X1_PERSPA
	'From Carrier ?'                    , ; //X1_PERENG
	'MV_CH0'                            , ; //X1_VARIAVL
	'C'                                 , ; //X1_TIPO
	nTamA095                            , ; //X1_TAMANHO
	0                                   , ; //X1_DECIMAL
	0                                   , ; //X1_PRESEL
	'G'                                 , ; //X1_GSC
	''                                  , ; //X1_VALID
	'MV_PAR04'                          , ; //X1_VAR01
	''                                  , ; //X1_DEF01
	''                                  , ; //X1_DEFSPA1
	''                                  , ; //X1_DEFENG1
	''                                  , ; //X1_CNT01
	''                                  , ; //X1_VAR02
	''                                  , ; //X1_DEF02
	''                                  , ; //X1_DEFSPA2
	''                                  , ; //X1_DEFENG2
	''                                  , ; //X1_CNT02
	''                                  , ; //X1_VAR03
	''                                  , ; //X1_DEF03
	''                                  , ; //X1_DEFSPA3
	''                                  , ; //X1_DEFENG3
	''                                  , ; //X1_CNT03
	''                                  , ; //X1_VAR04
	''                                  , ; //X1_DEF04
	''                                  , ; //X1_DEFSPA4
	''                                  , ; //X1_DEFENG4
	''                                  , ; //X1_CNT04
	''                                  , ; //X1_VAR05
	''                                  , ; //X1_DEF05
	''                                  , ; //X1_DEFSPA5
	''                                  , ; //X1_DEFENG5
	''                                  , ; //X1_CNT05
	'GU3TRP'                            , ; //X1_F3
	'S'                                 , ; //X1_PYME
	'052'                               , ; //X1_GRPSXG
	''                                  , ; //X1_HELP
	''                                  , ; //X1_PICTURE
	''                                  } ) //X1_IDFIL

AAdd( aSX1, { ;
	'GFEA095'                        , ; //X1_GRUPO
	'05'                             , ; //X1_ORDEM
	'Transportador Final'            , ; //X1_PERGUNT
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'To Carrier ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA095                         , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR05'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'99999999999999'                 , ; //X1_CNT01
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
// Perguntas GFEA111
//

aAdd( aSX1, { ;
	'GFEA111'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial de ?'                    , ; //X1_PERGUNT
	'ฟDe Sucursal ?'                 , ; //X1_PERSPA
	'From Branch ?'                  , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'01'                             , ; //X1_CNT01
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

aAdd( aSX1, { ;
	'GFEA111'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial ate ?'                   , ; //X1_PERGUNT
	'ฟA Sucursal ?'                  , ; //X1_PERSPA
	'To Branch ?'                    , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
// Perguntas GFEA052
//

aAdd( aSX1, { ;
	'GFEA052'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial :'                       , ; //X1_PERGUNT
	'Filial'                         , ; //X1_PERSPA
	'Filial'                         , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	'GFEA052FIL(MV_PAR01)'           , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'01'                             , ; //X1_CNT01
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
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFEA117
//

aAdd( aSX1, { ;
	'GFEA117'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Filial Ocorrencias ?'           , ; //X1_PERGUNT
	'ฟSucursal de Ocurrencias ?'     , ; //X1_PERSPA
	'Occurrence Branch ?'            , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	'GFEA117VLF(MV_PAR03)'           , ; //X1_VALID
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
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

//
// Perguntas GFER081
//

aAdd( aSX1, { ;
	'GFER081'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial Inicial'                 , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFER081'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial Final'                   , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR02'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'ZZZZZZZZZZZZ'                   , ; //X1_CNT01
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
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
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
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	Len(cFilAnt)                     , ; //X1_TAMANHO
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

// Perguntas GFEA081
//
aAdd( aSX1, { ;
	'GFEA081'                        , ; //X1_GRUPO
	'01'                             , ; //X1_ORDEM
	'Filial Inicial'                 , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR01'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'01'                             , ; //X1_CNT01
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
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFEA081'                        , ; //X1_GRUPO
	'02'                             , ; //X1_ORDEM
	'Filial Final'                   , ; //X1_PERGUNT
	''                               , ; //X1_PERSPA
	''                               , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	Len(cFilAnt)                     , ; //X1_TAMANHO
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
	'S'                              , ; //X1_PYME
	'033'                            , ; //X1_GRPSXG
	''                               , ; //X1_HELP
	''                               , ; //X1_PICTURE
	''                               } ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFEA081'                        , ; //X1_GRUPO
	'03'                             , ; //X1_ORDEM
	'Transportador Inicial'          , ; //X1_PERGUNT
	'ฟDe Transportador ?'            , ; //X1_PERSPA
	'From Carrier ?'                 , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA081                         , ; //X1_TAMANHO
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

aAdd( aSX1, { ;
	'GFEA081'                        , ; //X1_GRUPO
	'04'                             , ; //X1_ORDEM
	'Transportador FInal'            , ; //X1_PERGUNT
	'ฟA Transportador ?'             , ; //X1_PERSPA
	'To Carrier ?'                   , ; //X1_PERENG
	'MV_CH0'                         , ; //X1_VARIAVL
	'C'                              , ; //X1_TIPO
	nTamA081                         , ; //X1_TAMANHO
	0                                , ; //X1_DECIMAL
	0                                , ; //X1_PRESEL
	'G'                              , ; //X1_GSC
	''                               , ; //X1_VALID
	'MV_PAR04'                       , ; //X1_VAR01
	''                               , ; //X1_DEF01
	''                               , ; //X1_DEFSPA1
	''                               , ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZ'                 , ; //X1_CNT01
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


// Atualizando dicionแrio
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
RestArea( aAreaDic )
RestArea( aArea )
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณESCEMPRESAบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Generica para escolha de Empresa, montado pelo SM0_ บฑฑ
ฑฑบ          ณ Retorna vetor contendo as selecoes feitas.                 บฑฑ
ฑฑบ          ณ Se nao For marcada nenhuma o vetor volta vazio.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EscEmpresa()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Parametro  nTipo                           ณ
//ณ 1  - Monta com Todas Empresas/Filiais      ณ
//ณ 2  - Monta so com Empresas                 ณ
//ณ 3  - Monta so com Filiais de uma Empresa   ณ
//ณ                                            ณ
//ณ Parametro  aMarcadas                       ณ
//ณ Vetor com Empresas/Filiais pre marcadas    ณ
//ณ                                            ณ
//ณ Parametro  cEmpSel                         ณ
//ณ Empresa que sera usada para montar selecao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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

oDlg:cToolTip := "Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualiza็ใo"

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
Message "Inverter Sele็ใo" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Mแscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando mแscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando mแscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Sele็ใo"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Sele็ใo" Enable Of oDlg
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณMARCATODOSบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar para marcar/desmarcar todos os itens do    บฑฑ
ฑฑบ          ณ ListBox ativo                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณINVSELECAOบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar para inverter selecao do ListBox Ativo     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณRETSELECAOบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar que monta o retorno com as selecoes        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ MARCAMAS บAutor  ณ Ernani Forastieri  บ Data ณ  20/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para marcar/desmarcar usando mascaras               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] :=  lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ VERTODOS บAutor  ณ Ernani Forastieri  บ Data ณ  20/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar para verificar se estao todos marcardos    บฑฑ
ฑฑบ          ณ ou nao                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  18/09/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
	MsgStop( "Nใo foi possํvel a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENวรO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
