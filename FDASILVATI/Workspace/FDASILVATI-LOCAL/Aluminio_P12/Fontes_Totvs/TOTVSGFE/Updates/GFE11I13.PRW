#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11I13 บ Autor ณ TOTVS Protheus     บ Data ณ  25/07/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11I13   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11I13( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				MsgStop( "Atualiza็ใo Realizada.", "GFE11I13" )
				dbCloseAll()
			Else
				MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11I13" )
				dbCloseAll()
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11I13" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11I13" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  25/07/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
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

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlpX1( @cTexto )
			
			GFEUMANATU("U_GFE11I13")
			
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
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  25/07/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX1 - Perguntas     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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

//
// Perguntas GFER151
//
aAdd( aSX1, {'GFER151','01','Filial de ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER151','02','Filial ate ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER151','03','Data Criacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER151','04','Data Criacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER151','05','Data Liberacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER151','06','Data Liberacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER151','07','Transp. Roman. de ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','',''} )
aAdd( aSX1, {'GFER151','08','Transp. Roman. ate ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','',''} )
aAdd( aSX1, {'GFER151','09','Tipo Transp. Roman. ?','','','MV_CH0','C',1,0,1,'C','','MV_PAR09','Todos','','','','','Exceto Autonomo','','','','','Somente Autonom','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER151','10','Tipo Veiculo de ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GV3','','','','',''} )
aAdd( aSX1, {'GFER151','11','Tipo Veiculo ate ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR11','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GV3','','','','',''} )
aAdd( aSX1, {'GFER151','12','Class Frete Rom de?','','','MV_CH1','C',4,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','GUB','','','','',''} )
aAdd( aSX1, {'GFER151','13','Class Frete Rom ate ?','','','MV_CH1','C',4,0,0,'G','','MV_PAR13','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GUB','','','','',''} )

//
// Perguntas GFER152
//
aAdd( aSX1, {'GFER152','01','Filial de ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER152','02','Filial ate ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER152','03','Data Criacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER152','04','Data Criacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER152','05','Data Liberacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER152','06','Data Liberacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER152','07','Transp. Roman. de ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','',''} )
aAdd( aSX1, {'GFER152','08','Transp. Roman. ate ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','',''} )
aAdd( aSX1, {'GFER152','09','Tipo Transp. Roman. ?','','','MV_CH0','C',1,0,1,'C','','MV_PAR09','Todos','','','','','Exceto Autonomo','','','','','Somente Autonom','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER152','10','Tipo Veiculo de ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GV3','','','','',''} )
aAdd( aSX1, {'GFER152','11','Tipo Veiculo ate ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR11','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GV3','','','','',''} )
aAdd( aSX1, {'GFER152','12','Class Frete Rom de?','','','MV_CH1','C',4,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','GUB','','','','',''} )
aAdd( aSX1, {'GFER152','13','Class Frete Rom ate ?','','','MV_CH1','C',4,0,0,'G','','MV_PAR13','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GUB','','','','',''} )

//
// Perguntas GFER153
//
aAdd( aSX1, {'GFER153','01','Filial de ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER153','02','Filial ate ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER153','03','Data Criacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER153','04','Data Criacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER153','05','Data Liberacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER153','06','Data Liberacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER153','07','Transp. Roman. de ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','',''} )
aAdd( aSX1, {'GFER153','08','Transp. Roman. ate ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','',''} )
aAdd( aSX1, {'GFER153','09','Tipo Transp. Roman. ?','','','MV_CH0','C',1,0,1,'C','','MV_PAR09','Todos','','','','','Exceto Autonomo','','','','','Somente Autonom','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER153','10','Tipo Veiculo de ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GV3','','','','',''} )
aAdd( aSX1, {'GFER153','11','Tipo Veiculo ate ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR11','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GV3','','','','',''} )
aAdd( aSX1, {'GFER153','12','Class Frete Rom de?','','','MV_CH1','C',4,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','GUB','','','','',''} )
aAdd( aSX1, {'GFER153','13','Class Frete Rom ate ?','','','MV_CH1','C',4,0,0,'G','','MV_PAR13','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GUB','','','','',''} )

//
// Perguntas GFER154
//
aAdd( aSX1, {'GFER154','01','Filial de ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER154','02','Filial ate ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','','','','@!',''} )
aAdd( aSX1, {'GFER154','03','Data Criacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER154','04','Data Criacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','20490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER154','05','Data Liberacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER154','06','Data Liberacao ate ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','20490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER154','07','Transp. Roman. de ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','',''} )
aAdd( aSX1, {'GFER154','08','Transp. Roman. ate ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','','','',''} )
aAdd( aSX1, {'GFER154','09','Tipo Transp. Roman. ?','','','MV_CH0','C',1,0,1,'C','','MV_PAR09','Todos','','','','','Exceto Autonomo','','','','','Somente Autonom','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER154','10','Tipo Veiculo de ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','GV3','','','','',''} )
aAdd( aSX1, {'GFER154','11','Tipo Veiculo ate ?','','','MV_CH1','C',10,0,0,'G','','MV_PAR11','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GV3','','','','',''} )
aAdd( aSX1, {'GFER154','12','Class Frete Rom de?','','','MV_CH1','C',4,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','GUB','','','','',''} )
aAdd( aSX1, {'GFER154','13','Class Frete Rom ate ?','','','MV_CH1','C',4,0,0,'G','','MV_PAR13','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GUB','','','','',''} )

//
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

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlpXบ Autor ณ TOTVS Protheus     บ Data ณ  25/07/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Perguntas ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Perguntas" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

//
// Helps Perguntas GFER151
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial do Romaneio inicial' )
aAdd( aHlpPor, 'para sele็ใo' )
aAdd( aHlpPor, 'dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15101.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15101" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial do Romaneio final para' )
aAdd( aHlpPor, 'sele็ใo' )
aAdd( aHlpPor, 'dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15102.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15102" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do perํodo de' )
aAdd( aHlpPor, 'cria็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15103.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15103" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do perํodo de' )
aAdd( aHlpPor, 'cria็ใo do Romaneio para sele็ใo dos' )
aAdd( aHlpPor, 'dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15104.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15104" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do perํodo de' )
aAdd( aHlpPor, 'libera็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15105.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15105" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do perํodo de' )
aAdd( aHlpPor, 'libera็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15106.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15106" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio inicial.' )
aAdd( aHlpPor, 'Serใo avaliados apenas as' )
aAdd( aHlpPor, 'Transportadoras dos Romaneios e nใo as' )
aAdd( aHlpPor, 'Transportadores de Redespacho do Trechos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15107.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15107" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio final.' )
aAdd( aHlpPor, 'Serใo avaliados apenas as' )
aAdd( aHlpPor, 'Transportadoras dos Romaneios e nใo as' )
aAdd( aHlpPor, 'Transportadores de Redespacho do Trechos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15108.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15108" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o Tipo de Emitente de' )
aAdd( aHlpPor, 'Transporte na lista de op็๕es, onde:' )
aAdd( aHlpPor, 'Execeto Aut๔nomo  - Transportadoras de' )
aAdd( aHlpPor, 'Natureza fiscal Jurํdica ou Outras;' )
aAdd( aHlpPor, 'Somente Aut๔nomo - Somente' )
aAdd( aHlpPor, 'Transportadoras de Natureza fiscal' )
aAdd( aHlpPor, 'Fisํca.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15109.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15109" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Veํculo' )
aAdd( aHlpPor, 'inicial. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa do Tipo de' )
aAdd( aHlpPor, 'Veํculo' )
aAdd( aHlpPor, 'selecionado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15110.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15110" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Veํculo' )
aAdd( aHlpPor, 'final. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa do Tipo de' )
aAdd( aHlpPor, 'Veํculo' )
aAdd( aHlpPor, 'selecionado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15111.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15111" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Classifica็ใo de' )
aAdd( aHlpPor, 'Frete' )
aAdd( aHlpPor, 'incial. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa da Classifica็ใo' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'Frete selecionado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15112.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15112" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Classifica็ใo de' )
aAdd( aHlpPor, 'Frete' )
aAdd( aHlpPor, 'final. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa da Classifica็ใo' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'Frete selecionado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15113.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15113" + CRLF

//
// Helps Perguntas GFER152
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial do Romaneio inicial' )
aAdd( aHlpPor, 'para sele็ใo' )
aAdd( aHlpPor, 'dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15201.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15201" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial do Romaneio final para' )
aAdd( aHlpPor, 'sele็ใo' )
aAdd( aHlpPor, 'dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15202.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15202" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do perํodo de' )
aAdd( aHlpPor, 'cria็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15203.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15203" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do perํodo de' )
aAdd( aHlpPor, 'cria็ใo do Romaneio para sele็ใo dos' )
aAdd( aHlpPor, 'dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15204.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15204" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do perํodo de' )
aAdd( aHlpPor, 'libera็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15205.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15205" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do perํodo de' )
aAdd( aHlpPor, 'libera็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15206.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15206" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio inicial.' )
aAdd( aHlpPor, 'Serใo avaliados apenas as' )
aAdd( aHlpPor, 'Transportadoras dos Romaneios e nใo as' )
aAdd( aHlpPor, 'Transportadores de Redespacho do Trechos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15207.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15207" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio final.' )
aAdd( aHlpPor, 'Serใo avaliados apenas as' )
aAdd( aHlpPor, 'Transportadoras dos Romaneios e nใo as' )
aAdd( aHlpPor, 'Transportadores de Redespacho do Trechos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15208.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15208" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o Tipo de Emitente de' )
aAdd( aHlpPor, 'Transporte na lista de op็๕es, onde:' )
aAdd( aHlpPor, 'Execeto Aut๔nomo  - Transportadoras de' )
aAdd( aHlpPor, 'Natureza fiscal Jurํdica ou Outras;' )
aAdd( aHlpPor, 'Somente Aut๔nomo - Somente' )
aAdd( aHlpPor, 'Transportadoras de Natureza fiscal' )
aAdd( aHlpPor, 'Fisํca.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15209.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15209" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Veํculo' )
aAdd( aHlpPor, 'inicial. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa do Tipo de' )
aAdd( aHlpPor, 'Veํculo' )
aAdd( aHlpPor, 'selecionado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15210.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15210" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Veํculo' )
aAdd( aHlpPor, 'final. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa do Tipo de' )
aAdd( aHlpPor, 'Veํculo' )
aAdd( aHlpPor, 'selecionado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15211.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15211" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Classifica็ใo de' )
aAdd( aHlpPor, 'Frete' )
aAdd( aHlpPor, 'incial. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa da Classifica็ใo' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'Frete selecionado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15212.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15212" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Classifica็ใo de' )
aAdd( aHlpPor, 'Frete' )
aAdd( aHlpPor, 'final. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa da Classifica็ใo' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'Frete selecionado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15213.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15213" + CRLF

//
// Helps Perguntas GFER153
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial do Romaneio inicial' )
aAdd( aHlpPor, 'para sele็ใo' )
aAdd( aHlpPor, 'dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15301.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15301" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial do Romaneio final para' )
aAdd( aHlpPor, 'sele็ใo' )
aAdd( aHlpPor, 'dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15302.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15302" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do perํodo de' )
aAdd( aHlpPor, 'cria็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15303.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15303" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do perํodo de' )
aAdd( aHlpPor, 'cria็ใo do Romaneio para sele็ใo dos' )
aAdd( aHlpPor, 'dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15304.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15304" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do perํodo de' )
aAdd( aHlpPor, 'libera็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15305.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15305" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do perํodo de' )
aAdd( aHlpPor, 'libera็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15306.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15306" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio inicial.' )
aAdd( aHlpPor, 'Serใo avaliados apenas as' )
aAdd( aHlpPor, 'Transportadoras dos Romaneios e nใo as' )
aAdd( aHlpPor, 'Transportadores de Redespacho do Trechos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15307.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15307" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio final.' )
aAdd( aHlpPor, 'Serใo avaliados apenas as' )
aAdd( aHlpPor, 'Transportadoras dos Romaneios e nใo as' )
aAdd( aHlpPor, 'Transportadores de Redespacho do Trechos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15308.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15308" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o Tipo de Emitente de' )
aAdd( aHlpPor, 'Transporte na lista de op็๕es, onde:' )
aAdd( aHlpPor, 'Execeto Aut๔nomo  - Transportadoras de' )
aAdd( aHlpPor, 'Natureza fiscal Jurํdica ou Outras;' )
aAdd( aHlpPor, 'Somente Aut๔nomo - Somente' )
aAdd( aHlpPor, 'Transportadoras de Natureza fiscal' )
aAdd( aHlpPor, 'Fisํca.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15309.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15309" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Veํculo' )
aAdd( aHlpPor, 'inicial. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa do Tipo de' )
aAdd( aHlpPor, 'Veํculo' )
aAdd( aHlpPor, 'selecionado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15310.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15310" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Veํculo' )
aAdd( aHlpPor, 'final. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa do Tipo de' )
aAdd( aHlpPor, 'Veํculo' )
aAdd( aHlpPor, 'selecionado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15311.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15311" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Classifica็ใo de' )
aAdd( aHlpPor, 'Frete' )
aAdd( aHlpPor, 'incial. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa da Classifica็ใo' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'Frete selecionado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15312.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15312" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Classifica็ใo de' )
aAdd( aHlpPor, 'Frete' )
aAdd( aHlpPor, 'final. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa da Classifica็ใo' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'Frete selecionado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15313.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15313" + CRLF

//
// Helps Perguntas GFER154
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial do Romaneio inicial' )
aAdd( aHlpPor, 'para sele็ใo' )
aAdd( aHlpPor, 'dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15401.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15401" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial do Romaneio final para' )
aAdd( aHlpPor, 'sele็ใo' )
aAdd( aHlpPor, 'dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15402.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15402" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do perํodo de' )
aAdd( aHlpPor, 'cria็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15403.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15403" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do perํodo de' )
aAdd( aHlpPor, 'cria็ใo do Romaneio para sele็ใo dos' )
aAdd( aHlpPor, 'dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15404.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15404" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do perํodo de' )
aAdd( aHlpPor, 'libera็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15405.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15405" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do perํodo de' )
aAdd( aHlpPor, 'libera็ใo para sele็ใo dos dados' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15406.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15406" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio inicial.' )
aAdd( aHlpPor, 'Serใo avaliados apenas as' )
aAdd( aHlpPor, 'Transportadoras dos Romaneios e nใo as' )
aAdd( aHlpPor, 'Transportadores de Redespacho do Trechos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15407.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15407" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Transportadora do' )
aAdd( aHlpPor, 'Romaneio final.' )
aAdd( aHlpPor, 'Serใo avaliados apenas as' )
aAdd( aHlpPor, 'Transportadoras dos Romaneios e nใo as' )
aAdd( aHlpPor, 'Transportadores de Redespacho do Trechos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15408.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15408" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o Tipo de Emitente de' )
aAdd( aHlpPor, 'Transporte na lista de op็๕es, onde:' )
aAdd( aHlpPor, 'Execeto Aut๔nomo  - Transportadoras de' )
aAdd( aHlpPor, 'Natureza fiscal Jurํdica ou Outras;' )
aAdd( aHlpPor, 'Somente Aut๔nomo - Somente' )
aAdd( aHlpPor, 'Transportadoras de Natureza fiscal' )
aAdd( aHlpPor, 'Fisํca.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15409.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15409" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Veํculo' )
aAdd( aHlpPor, 'inicial. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa do Tipo de' )
aAdd( aHlpPor, 'Veํculo' )
aAdd( aHlpPor, 'selecionado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15410.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15410" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione o Tipo de Veํculo' )
aAdd( aHlpPor, 'final. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa do Tipo de' )
aAdd( aHlpPor, 'Veํculo' )
aAdd( aHlpPor, 'selecionado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15411.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15411" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Classifica็ใo de' )
aAdd( aHlpPor, 'Frete' )
aAdd( aHlpPor, 'incial. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa da Classifica็ใo' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'Frete selecionado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15412.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15412" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou selecione a Classifica็ใo de' )
aAdd( aHlpPor, 'Frete' )
aAdd( aHlpPor, 'final. Serใo avaliados somente os' )
aAdd( aHlpPor, 'Romaneios' )
aAdd( aHlpPor, 'que estiverem na faixa da Classifica็ใo' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'Frete selecionado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER15413.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER15413" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  25/07/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ณฑฑ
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
