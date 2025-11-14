#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11546 บ Autor ณ TOTVS Protheus     บ Data ณ  19/07/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11546   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11546( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11546", "Aguarde, atualizando ...", .F. )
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
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11546" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11546" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  19/07/2012 บฑฑ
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11546", @cTexto)
            	RpcClearEnv()
            	Final(cTexto)
			EndIf
			
			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

			oProcess:IncRegua1( "Dicionแrio de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/ํndices" )

			// Alteracao fisica dos arquivos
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
					MsgStop( "Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionแrio e da tabela.", "ATENวรO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de consultas padrใo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )
			
			GFEUMANATU("U_GFE11546")
			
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
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  19/07/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

//
// Tabela GU1
//
aAdd( aSX3, {'GU1','01','GU1_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GU1','02','GU1_CDGREM','C',4,0,'Grupo','Grupo','Group','Codigo do Grupo','Codigo del Grupo','Group Code','@!','ExistChav("GU1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','Inclui','','','','S'} )
aAdd( aSX3, {'GU1','03','GU1_DSGREM','C',50,0,'Descricao','Descripcion','Description','Descricao do Grupo','Descripcion del Grupo','Group Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','M->GU1_ORIGEM != "1"','','','','S'} )
aAdd( aSX3, {'GU1','04','GU1_TPGRP','C',1,0,'Finalidade','Finalidade','Finalidade','Grupo Emitente EDI','Grupo Emitente EDI','Grupo Emitente EDI','','Pertence("1;2;3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',0,	Chr(254) + Chr(192),'','','','S','A','R','','','1=Contabil;2=Gerencial;3=EDI','1=Contabil;2=Gerencial;3=EDI','1=Contabil;2=Gerencial;3=EDI','','M->GU1_ORIGEM != "1"','','','','S'} )
aAdd( aSX3, {'GU1','05','GU1_ORIGEM','C',1,0,'Origem','Origem','Origem','Origem do Cadastramento','Origem do Cadastramento','Origem do Cadastramento','','Pertence("1;2")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',0,	Chr(254) + Chr(192),'','','','N','V','R','','','1=ERP;2=Usuario','1=ERP;2=Usuario','1=ERP;2=Usuario','','','','','','S'} )
aAdd( aSX3, {'GU1','06','GU1_SIT','C',1,0,'Situacao','Situacion','Situation','Situacao','Situacion','Situation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Ativo;2=Inativo','1=Activo;2=Inactivo','1=Active;2=Inactive','','Altera','"1"','','','S'} )
//
// Tabela GU3
//
aAdd( aSX3, {'GU3','01','GU3_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GU3','02','GU3_CDEMIT','C',14,0,'Cod Emitente','Cod Emisor','Cod Issuer','Codigo do Emitente','Codigo del Emisor','Issuer Code','@!','ExistChav("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','INCLUI','','052','1','S'} )
aAdd( aSX3, {'GU3','03','GU3_NMEMIT','C',80,0,'Nome','Nombre','Name','Nome do Emitente','Nombre del Emisor','Issuer Name','@!','NaoVazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(128),'','','','S','A','R','','','','','','','','','059','1','S'} )
aAdd( aSX3, {'GU3','04','GU3_NMFAN','C',80,0,'Nome Fant','Nombre Fant','Trade Name','Nome Fantasia','Nombre Fantasia','Trade Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(128),'','','','N','A','R','','','','','','','','','059','1','S'} )
aAdd( aSX3, {'GU3','05','GU3_NMABRV','C',12,0,'Nome Abrev','Nombre Abrev','Name Abrev','Nome Abreviado/Apelido','Nombre Abreviado/Apodo','Short Name / Nickname','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(128),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GU3','06','GU3_NATUR','C',1,0,'Natureza','Naturaleza','Class','Natureza do Emitente','Naturaleza del Emisor','Issuer Class','@!','GFE015AU()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','J=Juridica;F=Fisica;X=Outros','J=Juridica;F=Fisica;X=Otros','J=Legal Ent.;F=Individual;X=Others','','','','','1','S'} )
aAdd( aSX3, {'GU3','07','GU3_CDGREM','C',4,0,'Cod Grupo','Cod Grupo','Group Cd.','Codigo do Grupo','Codigo del Grupo','Group Code','@!','GFEExistC(' + DUPLAS  + 'GU1' + DUPLAS  + ',1,M->GU3_CDGREM,' + DUPLAS  + 'GU1->GU1_SIT==' + SIMPLES + '1' + SIMPLES + ' .And. (GU1->GU1_TPGRP==' + SIMPLES + '1' + SIMPLES + ' .Or. Empty(GU1->GU1_TPGRP))' + DUPLAS  + ') .Or. Vazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU1',1,	Chr(150) + Chr(128),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GU3','08','GU3_DTNASC','D',8,0,'Nasc/Criacao','Nac/Creacion','Birth/Raise','Nascimento/Criacao','Nacimiento/Creacion','Birth/Raising','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GU3','09','GU3_DTIMPL','D',8,0,'Dt Cadastro','Fc Registro','Registr. Dt','Data de Cadastramento','Fecha de Registro','Registration Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(128),'','','','N','V','R','','','','','','','INCLUI','DDATABASE','','1','S'} )
aAdd( aSX3, {'GU3','10','GU3_ORIGEM','C',1,0,'Origem','Origen','Origin','Origem do cadastramento','Origen del registro','Registration origin','@!','PERTENCE("123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(128),'','','','S','V','R','','','1=Usuario;2=ERP;3=Outros','1=Usuario;2=ERP;3=Otros','1=User;2=ERP;3=Others','','.F.','','','1','S'} )
aAdd( aSX3, {'GU3','11','GU3_SIT','C',1,0,'Situacao','Situacion','Situation','Situacao do Emitente','Situacion del Emisor','Issuer Situation','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Ativo;2=Inativo','1=Activo;2=Inactivo','1=Active;2=Inactive','','ALTERA','','','1','S'} )
aAdd( aSX3, {'GU3','12','GU3_EMFIL','C',1,0,'Filial?','ฟSucursal?','branch?','Filial?','ฟSucursal?','Branch','@!','Pertence("12").and.GFE15VERF()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','1','S'} )
aAdd( aSX3, {'GU3','13','GU3_TRANSP','C',1,0,'Transp?','ฟTransp?','Carrier','Transportador?','ฟTransportador?','Carrier','@!','GFE015TR()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','GFE015AUT()','','','1','S'} )
aAdd( aSX3, {'GU3','14','GU3_CLIEN','C',1,0,'Cliente?','Cliente?','Customer?','Cliente?','ฟCliente?','Customer?','@!','PERTENCE("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_EMFIL $ "2"','','','1','S'} )
aAdd( aSX3, {'GU3','15','GU3_FORN','C',1,0,'Fornecedor?','Proveedor?','Supplier?','Fornecedor?','ฟProveedor?','Supplier?','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_EMFIL $ "2"','','','1','S'} )
aAdd( aSX3, {'GU3','16','GU3_AUTON','C',1,0,'Autonomo?','ฟAutonomo?','Autonomous','Autonomo?','ฟAutonomo?','Autonomous?','@!','GFE015ATN()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(151) + Chr(128),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','GFE015AUT()','','','1','S'} )
aAdd( aSX3, {'GU3','17','GU3_ENDER','C',50,0,'Endereco','Direccion','Address','Endereco do emitente','Direccion del emisor','Issuer address','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GU3','18','GU3_COMPL','C',50,0,'Complemento','Complemento','Complement','Coplemento do Endereco','Complemento de Direccion','Address Complement','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GU3','19','GU3_BAIRRO','C',30,0,'Bairro','Barrio','Neighborhood','Bairro','Barrio','Neighborhood','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GU3','20','GU3_CEP','C',8,0,'CEP','CP','Postal Cd.','CEP','CP','Postal Code','@R 99.999-999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GU3','21','GU3_NRCID','C',7,0,'Nr Cidade','Nr Ciudad','City No.','N๚mero da cidade','Numero de la ciudad','City Number','9999999','IF(!ISBLIND(), ExistCpo("GU7") .AND. GFE015AU(), .T.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7',1,	Chr(151) + Chr(128),'','S','','N','A','R','','','','','','','','','053','2','S'} )
aAdd( aSX3, {'GU3','22','GU3_NMCID','C',50,0,'Nome Cidade','Nombr Ciudad','City Name','Nome da Cidade','Nombre de la Ciudad','City Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_NMCID"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','NGSEEK("GU7",GU3->GU3_NRCID,1,"GU7_NMCID")','','2','S'} )
aAdd( aSX3, {'GU3','23','GU3_UF','C',2,0,'UF','Estado','State','Unidade de Federacao','Estado','State','@!','EXISTCPO("SX5","12"+M->GU3_UF)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_CDUF"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','NGSEEK("GU7",GU3->GU3_NRCID,1,"GU7_CDUF")','010','2','S'} )
aAdd( aSX3, {'GU3','24','GU3_IDFED','C',21,0,'CNPJ/CPF','RFC/CPF','CNPJ/CPF','Identificacao Federal','Identificacion Federal','Federal ID.','@R 99.999.999/9999-99','VAZIO().OR.CGC(M->GU3_IDFED)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','PICPES(M->GU3_NATUR)','','','','4','S'} )
aAdd( aSX3, {'GU3','25','GU3_TPTRIB','C',1,0,'Reg Tribut','Reg Tribut','Tax Regime','Regime Tributแrio','Regimen Tributario','Tax Regime','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','N','A','R','','','1=Normal;2=Simplificado;3=Especial;4=Imune','1=Normal;2=Simplificado;3=Especial;4=Inmune','1=Normal;2=Simplifed;3=Special;4=Immune','','','','','4','S'} )
aAdd( aSX3, {'GU3','26','GU3_CONICM','C',1,0,'Contrib ICMS','Contrib ICMS','ICMS Taxpaye','Contribuinte de ICMS?','ฟContribuyente de ICMS?','ICMS Taxpayer?','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(134) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nใo','1=Si;2=No','1=Yes;2=No','','','"1"','','4','S'} )
aAdd( aSX3, {'GU3','27','GU3_IE','C',19,0,'Insc Est/RG','Insc Est/RG','St.Reg./RG','Inscricao Estadual\RG','Inscricao Estatal\RG','State Registration\RG','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GU3','28','GU3_ORGEXP','C',8,0,'Orgao Exp','Organo Exp','Iss. Agency','Orgao Emissor do RG','Organo Emisor del RG','RG Issuing Agency','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GU3','29','GU3_IM','C',19,0,'Inscr Munic','Inscr Munic','City Regist.','Inscricao Municipal','Inscripcion Municipal','Municipal Enrollment','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GU3','30','GU3_CXPOS','C',10,0,'Caixa Postal','Cas. Postal','Mailbox','Caixa Postal','Casilla Postal','Mailbox','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','31','GU3_EMAIL','C',50,0,'E-mail','E-mail','E-mail','Endereco Eletronico','Direccion Electronica','E-mail','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','32','GU3_CONISS','C',1,0,'Contrib ISS','Contrib ISS','ISS Taxpayer','Contribuinte de ISS?','ฟContribuyente de ISS?','ISS Taxpayer?','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(134) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nใo','1=Si;2=No','1=Yes;2=No','','','"1"','','4','S'} )
aAdd( aSX3, {'GU3','33','GU3_FONE1','C',15,0,'Fone 1','Telefono 1','Phone 1','Fone Principal','Telefono Principal','Main Phone Number','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','34','GU3_RAMAL1','N',4,0,'Ramal 1','Extension 1','Extension 1','Ramal Fone Princiapal','Extension Tel.  Principal','Main Tel. Nr. Extension','9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','35','GU3_FONE2','C',15,0,'Fone 2','Telefono 2','Phone 2','Fone Alternativo','Telefono Alternativo','Alternative Phone No.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','36','GU3_RAMAL2','N',4,0,'Ramal 2','Extension 2','Extension 2','Ramal Fone Alternativo','Extension Tel Alternativa','Alternative Phone Extensi','9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','37','GU3_FAX','C',15,0,'Fax','Fax','Fax','Fax','Fax','Fax','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','38','GU3_RAMALF','N',4,0,'Ramal Fax','Extens Fax','Fax Extens','Ramal Fax','Extension Fax','Fax extension','9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','39','GU3_WSITE','C',50,0,'WEB Site','WEB Sitio','WEB Site','WEB Site','WEB Sitio','WEB Site','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GU3','40','GU3_MVTERC','C',1,0,'Mov Autonomo','Mov Autonomo','Autonom Tran','Gerar Movtos Autonomo','Generar Movtos Autonomo','Generate Autonom Trans','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_AUTON $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','41','GU3_CATTRP','C',1,0,'Categoria','Categoria','Categoria','Categoria Transportador','Categoria Transportador','Categoria Transportador','','Pertence("1;2;3;4;5;6;7;8")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"8"','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','1=Empresa Comercial;2=Autonomo;3=Cooperativa;4=Operador Logistico;5=Distribuidor;6=Correios;7=Proprio Embarcador;8=Outros','1=Empresa Comercial;2=Autonomo;3=Cooperativa;4=Operador Logistico;5=Distribuidor;6=Correios;7=Proprio Embarcador;8=Outros','1=Empresa Comercial;2=Autonomo;3=Cooperativa;4=Operador Logistico;5=Distribuidor;6=Correios;7=Proprio Embarcador;8=Outros','','M->GU3_TRANSP == "1" .And. M->GU3_AUTON == "2"','','','5','S'} )
aAdd( aSX3, {'GU3','42','GU3_MODAL','C',1,0,'Modal','Modal','Modal','Modal de Transporte','Modal de Transporte','Modal de Transporte','','Pertence("1;2;3;4;5;6;7")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','1=Nao-informado;2=Rodoviario;3=Ferroviario;4=Aereo;5=Aquaviario;6=Dutoviario;7=Multimodal','1=Nao-informado;2=Rodoviario;3=Ferroviario;4=Aereo;5=Aquaviario;6=Dutoviario;7=Multimodal','1=Nao-informado;2=Rodoviario;3=Ferroviario;4=Aereo;5=Aquaviario;6=Dutoviario;7=Multimodal','','M->GU3_TRANSP == "1" .And. M->GU3_AUTON == "2"','','','5','S'} )
aAdd( aSX3, {'GU3','43','GU3_FRCOMB','C',1,0,'Negoc Frete','Negoc Frete','Negoc Frete','Negociacao de Frete','Negociacao de Frete','Negociacao de Frete','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Permite Combinar;2=Somente com Tabela','1=Permite Combinar;2=Somente com Tabela','1=Permite Combinar;2=Somente com Tabela','','M->GU3_TRANSP $ "1" .OR. M->GU3_AUTON $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','44','GU3_ANTT','C',14,0,'RNTRC','RNTRC','RNTRC','RNTRC','RNTRC','RNTRC','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','GFEA015ANT()','','','5','S'} )
aAdd( aSX3, {'GU3','45','GU3_INSS','C',12,0,'Insc INSS','Insc INSS','INSS Reg','Incricao no INSS','Incripcion en el INSS','INSS Registration','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_AUTON $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','46','GU3_NRDEP','N',2,0,'Dependentes','Dependientes','Dependants','Numero de Dependentes','Numero de Dependientes','No. of Dependants','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_AUTON $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','47','GU3_CDEMFT','C',14,0,'Transp Fatur','Transp Factu','Trasp Inv.','Transp para Faturamento','Transp para Facturacion','Transp for Invoicing','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','052','5','S'} )
aAdd( aSX3, {'GU3','48','GU3_NMEMFT','C',80,0,'Transp Fatur','Transp Factu','Carrier Inv.','Nome Transp Faturamento','Nombre Transp Facturacion','Carrier Invoice Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'NGSEEK("GU3",M->GU3_CDEMFT,1,"GU3_NMEMIT")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','M->GU3_TRANSP $ "1"','','059','5','S'} )
aAdd( aSX3, {'GU3','49','GU3_MAXDOC','N',3,0,'Max Doc Carg','Max Doc Carg','Max load doc','Nr maximo de doctos carga','Nr maximo de doctos carga','Maximum No. of load accou','999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'999','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','50','GU3_AGRDOC','C',1,0,'Agrup Doctos','Agrup Doctos','Group Doc','Permitir Agrupar Doctos','Permitir Agrupar Docmtos','Grouping documents','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','51','GU3_ACOCO','C',1,0,'Acao Ocor','Accion Ocur','Occur.Action','Acao da Ocorrencia','Accion de Ocurrencia','Occurrence Action','@!','Pertence("123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Mantem;2=Nenhuma;3=Alerta','1=Mantiene;2=Ninguna;3=Alerta','1=Remain;2=None;3=Alert','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','52','GU3_PFFIL','C',1,0,'Por Filial','Por Sucursal','By branch','Pre-faturas por Filial','Facturas Previas por Suc.','Pre-invoices per Branch','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','53','GU3_PFUF','C',1,0,'Por UF','Por UF','By State','Pre-faturas por UF','Facturas Previa p/ Estado','Pre-invoices by State','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','54','GU3_PFCLAS','C',1,0,'Por Classif','Por Clasif','By Classif.','Por Classificacao Frete','Por Clasificacion Flete','By Freight Classification','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','55','GU3_PFTPFR','C',1,0,'Por Tp Frete','Por Tp Flete','Per Frei. Tp','Por tipo de calculo frete','Por tipo de calculo flete','Per freight calc. type','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','56','GU3_PFNORM','N',1,0,'Grp Normal','Grp Normal','Regular Grp','Grupo do Tipo Normal','Grupo del Tipo Normal','Group of Regular Type','9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','57','GU3_PFCPVL','N',1,0,'Grp Comp Val','Grp Comp Val','Comp Val Grp','Grupo do Tipo Comp Valor','Grupo del Tipo Comp Valor','Group of Value Clear Type','9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','58','GU3_PFCPIC','N',1,0,'Grp Comp Imp','Grp Comp Imp','Comp Tax Grp','Grupo do Tipo Comp ICMS','Grupo del Tipo Comp ICMS','ICMS Comp Type Group','9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','59','GU3_PFDEV','N',1,0,'Grp Devol','Grp Devol','Return Grp','Grupo do Tipo Devolucao','Grupo del Tipo Devolucion','Group of Return Type','9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','60','GU3_PFREDE','N',1,0,'Grp Redesp','Grp Redesp','Order Grp','Grupo do Tipo Redespacho','Grupo do Tipo Redespacho','Tp Order Group','9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','61','GU3_PFREEN','N',1,0,'Grp Reentreg','Grp Reentreg','Redeliv Grp','Grupo do Tipo Reentrega','Grupo del Tipo Reentrega','Group of Redelivery Type','9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','62','GU3_PFSERV','N',1,0,'Grp Servico','Grp Servicio','Service Grp','Grupo do Tipo Servico','Grupo del Tipo Servicio','Tp Service Group','9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','63','GU3_ENTOBR','C',1,0,'Entreg Obrig','Entreg Oblig','Req.Delivery','Entrega Obrigatoria?','ฟEntrega Obligatoria?','Mandatory Delivery?','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(147) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','64','GU3_CALCVC','C',1,0,'Calc Vencto','Calc Vencto','Valid. Calc','Calcular Vencto Pre-fatur','Calcular Vencto Fact. Pre','Calc. Pre-inv. due dt','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','65','GU3_PRAZO','N',3,0,'Prazo','Plazo','Deadline','Prazo para o Vencimento','Plazo para Vencimiento','Time to deadline','999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','66','GU3_ACAOVC','C',1,0,'Dia Nao-util','Dia No util','Non-Bus. Day','Acao para dias nao-uteis','Accion para dias no-utile','Act. for non-business day','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Manter;2=Adiar;3=Antecipar','1=Mantener;2=Aplazar;3=Anticipar','1=Maintain;2=Postpone;3=Advance','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','67','GU3_TPFREQ','C',1,0,'Tipo Frequen','Tipo Frecuen','Freq. Type','Tipo de Frequencia','Tipo de Frecuencia','Frequency Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','0=Qualquer dia;1=Dia Base;2=Dia da Semana','0=Cualquier dia;1=Dia Base;2=Dia de la Semana','0=Any Day;1=Base Day;2=Weekday','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','68','GU3_DBAS1','N',2,0,'Dia Base 1','Dia Base 1','Base Day 1','Dia Base 1','Dia Base 1','Base Day 1','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','69','GU3_DBAS2','N',2,0,'Dia Base 2','Dia Base 2','Base Day 2','Dia Base 2','Dia Base 2','Base Day 2','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','70','GU3_DBAS3','N',2,0,'Dia Base 3','Dia Base 3','Base Day 3','Dia Base 3','Dia Base 3','Base Day 3','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','71','GU3_DBAS4','N',2,0,'Dia Base 4','Dia Base 4','Base Day 4','Dia Base 4','Dia Base 4','Base Day 4','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','72','GU3_DBAS5','N',2,0,'Dia Base 5','Dia Base 5','Base Day 5','Dia Base 5','Dia Base 5','Base Day 5','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','73','GU3_SEGUN','C',1,0,'Segunda','Lunes','Monday','Segunda-feira','Lunes','Monday','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"','','','5','S'} )
aAdd( aSX3, {'GU3','74','GU3_TERCA','C',1,0,'Terca','Martes','Tuesday','Terca-feira','Martes','Tuesday','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"','','','5','S'} )
aAdd( aSX3, {'GU3','75','GU3_QUARTA','C',1,0,'Quarta','Miercoles','Wednesday','Quarta-feira','Miercoles','Wednesday','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"','','','5','S'} )
aAdd( aSX3, {'GU3','76','GU3_QUINTA','C',1,0,'Quinta','Jueves','Thursday','Quinta-feira','Jueves','Thursday','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"','','','5','S'} )
aAdd( aSX3, {'GU3','77','GU3_SEXTA','C',1,0,'Sexta','Viernes','Friday','Sexta-feira','Viernes','Friday','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1" .AND. M->GU3_TPFREQ $ "2"','','','5','S'} )
aAdd( aSX3, {'GU3','78','GU3_ICMPRE','C',1,0,'ICMS Presum','ICMS Estimad','Presum. ICMS','ICMS Presumido','ICMS Estimado','Presumed ICMS','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(128),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','"2"','','5','S'} )
aAdd( aSX3, {'GU3','79','GU3_APUICM','C',1,0,'Apurac ICMS','Calculo ICMS','ICMS Calcula','Forma de Apura็ใo do ICMS','Forma de Calculo del ICMS','ICMS Calculation Method','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(134) + Chr(192),'','','','N','A','R','','','1=Normal;2=Subs Tribut;3=Diferido;4=Presumido','1=Normal;2=Subs Tribut;3=Diferido;4=Presumido','1=Normal;2=Tax Replace;3=Deferred;4=Deemed','','M->GU3_TRANSP $ "1" .AND. M->GU3_CONICM $ "1"','"1"','','5','S'} )
aAdd( aSX3, {'GU3','80','GU3_APUISS','C',1,0,'Apuracใo ISS','Calculo ISS','ISS Calculat','Forma de Apura็ใo de ISS','Forma de Calculo de ISS','ISS Calculation Method','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(134) + Chr(192),'','','','N','A','R','','','1=Normal;2=Subs Tribut','1=Normal;2=Subs Tribut','1=Normal;2=Tax Replace','','M->GU3_TRANSP $ "1" .AND. M->GU3_CONISS $ "1"','"1"','','5','S'} )
aAdd( aSX3, {'GU3','81','GU3_SBTRIB','C',1,0,'Subs Trib','Sus Trib','Tax Substit.','Substituicao Tributaria','Sustituicion Tributaria','Tax Substitution','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(128),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','"2"','','5','S'} )
aAdd( aSX3, {'GU3','82','GU3_CAUTPF','C',1,0,'C A Pr้-Fatu','C A Fact.Pre','','Conf. Autom. Pr้-Fatura','Conf.Autom.Factura Previa','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(132) + Chr(128),'','','','','','','','','1=Sim;2=Nใo','1=Si;2=No','','','','','','5','S'} )
aAdd( aSX3, {'GU3','83','GU3_CTE','C',1,0,'Emite CT-e','Emite CT-e','Issue CT-e','Emite Ct-e','Emite Ct-e','Issue CT-e','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','"2"','','5','S'} )
aAdd( aSX3, {'GU3','84','GU3_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GU3','85','GU3_CXEDI','C',40,0,'Cx Post EDI','C. Corr. EDI','EDI P.O. Box','Caixa Postal EDI','Casilla Corr. EDI','EDI P.O. Box','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GU3','86','GU3_FATAUT','C',1,0,'Gera Fat Aut','Gera Fat Aut','Gera Fat Aut','Gera Fatura Automatico','Gera Fatura Automatico','Gera Fatura Automatico','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','M->GU3_TRANSP $ "1"','','','5','S'} )
aAdd( aSX3, {'GU3','87','GU3_CDGRED','C',4,0,'Grupo EDI','Grupo EDI','Grupo EDI','Grupo Emitente EDI','Grupo Emitente EDI','Grupo Emitente EDI','','GFEExistC(' + DUPLAS  + 'GU1' + DUPLAS  + ',1,M->GU3_CDGRED,' + DUPLAS  + 'GU1->GU1_SIT==' + SIMPLES + '1' + SIMPLES + ' .And. GU1->GU1_TPGRP==' + SIMPLES + '3' + SIMPLES + '' + DUPLAS  + ') .Or. Vazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU1EDI',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GU3','88','GU3_CDGRGL','C',4,0,'Grp Gerenc','Grp Gerenc','Grp Gerenc','Grupo Emitente Gerencial','Grupo Emitente Gerencial','Grupo Emitente Gerencial','','GFEExistC(' + DUPLAS  + 'GU1' + DUPLAS  + ',1,M->GU3_CDGRGL,' + DUPLAS  + 'GU1->GU1_SIT==' + SIMPLES + '1' + SIMPLES + ' .And. GU1->GU1_TPGRP==' + SIMPLES + '2' + SIMPLES + '' + DUPLAS  + ') .Or. Vazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU1GER',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
//
// Atualizando dicionแrio
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )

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
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			If nJ <> nPosOrd  // Ordem
				cTexto += "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF
				cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
				cTexto += "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF

				RecLock( "SX3", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				dbCommit()
				MsUnLock()
			EndIf
		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  19/07/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta GU1
//
aAdd( aSXB, {'GU1','1','01','DB','Grupos de Emitentes','Grupos de Emitentes','Issuers Group','GU1'} )
aAdd( aSXB, {'GU1','2','01','01','Codigo do Grupo+desc','Codigo do Grupo+desc','Group Cd + desc','CDDSGREMIT'} )
aAdd( aSXB, {'GU1','2','02','02','Descricao+grupo','Descricao+Grupo','Description + group','GU1_DESCR'} )
aAdd( aSXB, {'GU1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'GU1','4','01','01','Grupo','Grupo','Group','GU1_CDGREM'} )
aAdd( aSXB, {'GU1','4','01','02','Descricao','Descripcion','Description','GU1_DSGREM'} )
aAdd( aSXB, {'GU1','4','02','01','Descricao','Descripcion','Description','GU1_DSGREM'} )
aAdd( aSXB, {'GU1','4','02','02','Grupo','Grupo','Group','GU1_CDGREM'} )
aAdd( aSXB, {'GU1','5','01','','','','','GU1->GU1_CDGREM'} )
aAdd( aSXB, {'GU1','6','01','','','','','GU1->GU1_SIT=="1" .And. (GU1->GU1_TPGRP == "1" .Or. Empty(GU1->GU1_TPGRP))'} )
//
// Consulta GU1EDI
//
aAdd( aSXB, {'GU1EDI','1','01','DB','Grupo Emitente EDI','Grupo Emitente EDI','Grupo Emitente EDI','GU1'} )
aAdd( aSXB, {'GU1EDI','2','01','01','Grupo','Grupo','Group',''} )
aAdd( aSXB, {'GU1EDI','2','02','02','Descricao + Grupo','Descripcion + Grupo','Description + Group','GU1_DESCR'} )
aAdd( aSXB, {'GU1EDI','4','01','01','Grupo','Grupo','Group','GU1_CDGREM'} )
aAdd( aSXB, {'GU1EDI','4','01','02','Descricao','Descripcion','Description','GU1_DSGREM'} )
aAdd( aSXB, {'GU1EDI','4','02','01','Grupo','Grupo','Group','GU1_CDGREM'} )
aAdd( aSXB, {'GU1EDI','4','02','02','Descricao','Descripcion','Description','GU1_DSGREM'} )
aAdd( aSXB, {'GU1EDI','5','01','','','','','GU1->GU1_CDGREM'} )
aAdd( aSXB, {'GU1EDI','6','01','','','','','GU1->GU1_SIT == "1" .And. GU1->GU1_TPGRP == "3"'} )
//
// Consulta GU1GER
//
aAdd( aSXB, {'GU1GER','1','01','DB','Grupo Emitente Geren','Grupo Emitente Geren','Grupo Emitente Geren','GU1'} )
aAdd( aSXB, {'GU1GER','2','01','01','Grupo','Grupo','Group',''} )
aAdd( aSXB, {'GU1GER','2','02','02','Descricao + Grupo','Descripcion + Grupo','Description + Group','GU1_DESCR'} )
aAdd( aSXB, {'GU1GER','4','01','01','Grupo','Grupo','Group','GU1_CDGREM'} )
aAdd( aSXB, {'GU1GER','4','01','02','Descricao','Descripcion','Description','GU1_DSGREM'} )
aAdd( aSXB, {'GU1GER','4','02','01','Grupo','Grupo','Group','GU1_CDGREM'} )
aAdd( aSXB, {'GU1GER','4','02','02','Descricao','Descripcion','Description','GU1_DSGREM'} )
aAdd( aSXB, {'GU1GER','5','01','','','','','GU1->GU1_CDGREM'} )
aAdd( aSXB, {'GU1GER','6','01','','','','','GU1->GU1_SIT == "1" .And. GU1->GU1_TPGRP == "2"'} )
//
// Consulta GU3
//
aAdd( aSXB, {'GU3','1','01','DB','Emitentes Transporte','Emitentes Transporte','Issuers Transport','GU3'} )
aAdd( aSXB, {'GU3','2','01','01','Codigo do Emitente','Codigo del Emisor','Issuers Code','CODIGO'} )
aAdd( aSXB, {'GU3','2','02','02','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GU3','4','01','01','Cod Emitente','Cod Emitente','Issuer Cd','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','01','03','Nome Abrev','Nombre Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','01','04','Nome Fant','Nomb Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','01','05','Filial?','ฟSucursal?','Branch?','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','01','06','Transp?','ฟTransp?','Transp?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','01','07','Cliente?','ฟCliente?','Customer?','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','01','08','Fornecedor?','ฟProveedor?','Supplier?','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','01','09','Autonomo?','ฟAutonomo?','Autonomous?','GU3_AUTON'} )
aAdd( aSXB, {'GU3','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','02','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','02','03','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','02','04','Nome Fant','Nombre Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','02','05','Filial?','ฟSucursal?','branch?','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','02','06','Transp?','ฟTransp?','Carrier','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','02','07','Cliente?','Cliente?','Customer?','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','02','08','Fornecedor?','Proveedor?','Supplier?','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','02','09','Autonomo?','ฟAutonomo?','Autonomous','GU3_AUTON'} )
aAdd( aSXB, {'GU3','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','6','01','','','','','GU3->GU3_SIT=="1"'} )
//
// Consulta GU3AUT
//
aAdd( aSXB, {'GU3AUT','1','01','DB','Emitentes Autonomos','Emisores Autonomos','Autonomous Issuer','GU3'} )
aAdd( aSXB, {'GU3AUT','2','01','06','Autonomo?','ฟAutonomo?','Autonomous?','AUTONOMO'} )
aAdd( aSXB, {'GU3AUT','2','02','02','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GU3AUT','4','01','01','Cod Emitente','Cod Emisor','Issuer Cd','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','01','03','Natureza','Modalidad','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','01','04','Insc INSS','Insc INSS','INSS Subsc','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','01','05','Dependentes','Dependientes','Dependants','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','01','06','Insc ANTT','Insc ANTT','ANTT Inscr','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','02','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','02','03','Natureza','Naturaleza','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','02','04','Insc INSS','Insc INSS','INSS Reg','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','02','05','Dependentes','Dependientes','Dependants','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','02','06','Insc ANTT','Insc ANTT','ANTT Reg','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','6','01','','','','','GU3->GU3_AUTON=="1" .AND. GU3->GU3_SIT=="1"'} )
//
// Consulta GU3GUC
//
aAdd( aSXB, {'GU3GUC','1','01','DB','Emitente Cliente','Emisor Cliente','Customer Issuer','GU3'} )
aAdd( aSXB, {'GU3GUC','2','01','01','Codigo do Emitente','Codigo del Emisor','Issuer Code','CODIGO'} )
aAdd( aSXB, {'GU3GUC','2','02','02','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GU3GUC','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'GU3GUC','4','01','01','Cod Emitente','Cod Emisor','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GUC','4','01','03','Nome Abrev','Nombre Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3GUC','4','01','04','Nome Fant','Nomb Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3GUC','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GUC','4','02','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','4','02','03','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3GUC','4','02','04','Nome Fant','Nombre Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3GUC','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','6','01','','','','','GU3->GU3_CLIEN == "1" .AND. GU3->GU3_SIT == "1"'} )
//
// Consulta GU3GVA
//
aAdd( aSXB, {'GU3GVA','1','01','DB','Emitente Transporte','Emisor Transporte','Transport Issuer','GU3'} )
aAdd( aSXB, {'GU3GVA','2','01','01','Codigo do Emitente','Codigo del Emisor','Issuer Cd','CODIGO'} )
aAdd( aSXB, {'GU3GVA','2','02','02','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GU3GVA','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'GU3GVA','4','01','01','Cod Emitente','Cod Emisor','Issuer Cd','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GVA','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GVA','4','02','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','6','01','','','','','(GU3->GU3_TRANSP == "1" .OR. GU3->GU3_AUTON == "1") .AND. GU3->GU3_SIT == "1"'} )
//
// Consulta GU3TRP
//
aAdd( aSXB, {'GU3TRP','1','01','DB','Transportadores','Transportadores','Carriers','GU3'} )
aAdd( aSXB, {'GU3TRP','2','01','05','Transportador?','Transportador','Carrier',''} )
aAdd( aSXB, {'GU3TRP','2','02','02','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GU3TRP','4','01','01','C๓digo','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','01','02','Nome Abrev','Abrev. Nombre','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','01','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','02','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','02','03','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','6','01','','','','','GU3->GU3_SIT=="1".AND.(GU3->GU3_TRANSP=="1".OR. GU3->GU3_AUTON=="1")'} )
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += "Foi incluํda a consulta padrใo " + aSXB[nI][1] + CRLF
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
					cTexto += "Foi Alterada a consulta padrao " + aSXB[nI][1] + CRLF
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  19/07/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX1 - Perguntas     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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
// Perguntas GFEA110
//
aAdd( aSX1, {'GFEA110','01','Filial de ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA110','02','Filia ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','zz','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA110','03','Serie de ?','ฟSerie de ?','Serie de ?','MV_CH0','C',5,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','04','Serie ate ?','ฟSerie ate ?','Serie ate ?','MV_CH0','C',5,0,0,'G','','MV_PAR04','','','','zzzzz','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','05','Nr Docto de ?','ฟDe Nบ Docto ?','From Document No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','06','Nr Docto ate ?','ฟA Nบ Docto ?','To Document No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','zzzzzzzzzzzzzzzz','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','07','Dt Saida de ?','ฟDe Fch Salida ?','From Outflow Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','08','Dt Saida ate ?','ฟA Fecha Salida ?','To Outflow Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','20491231','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','09','Dt Emissao de ?','ฟDe Fch Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','10','Dt Emissao ate ?','ฟA Fch Emision ?','To Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR10','','','','20491231','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','11','Grupo Emitente ?','Grupo Emitente ?','Grupo Emitente ?','MV_CH0','C',4,0,0,'G','GFEA110GRP()','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','GU1EDI','S','','','',''} )
aAdd( aSX1, {'GFEA110','12','Transportador de ?','ฟDe Transportador ?','Carrier from ?','MV_CH1','C',14,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA110','13','Transportador ate ?','ฟA Transportador ?','Carrier to ?','MV_CH1','C',14,0,0,'G','','MV_PAR13','','','','zzzzzzzzzzzzzz','','','','','','','','','','','','','','','','','','','','','','S','052','','',''} )
aAdd( aSX1, {'GFEA110','14','Somente Embarcados ?','ฟSolamente Embarcados ?','Only Shipped ?','MV_CH1','C',1,0,2,'C','','MV_PAR14','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','15','Romaneio de ?','ฟDe Lista de Embarque ?','Tally from ?','MV_CH1','C',10,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','16','Romaneio ate ?','ฟA Lista de Embarque ?','Tally to ?','MV_CH1','C',10,0,0,'G','','MV_PAR16','','','','zzzzzzzz','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','17','Enviar sem Dt Saida ?','ฟEnviar sin Fch Salida ?','Send w/o Exit Date ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','18','Enviar Itens ?','ฟEnviar Items ?','Send items ?','MV_CH1','C',1,0,2,'C','','MV_PAR18','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','19','Reenviar documentos ?','ฟReenviar documentos ?','Resend documents ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','20','Saํda ?','ฟSalida ?','Outflow ?','MV_CH1','C',1,0,2,'C','','MV_PAR20','Arquivo','Archivo','File','','','Diret๓rio','Directorio','Directory','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','21','Destino ?','ฟDestino ?','Destination ?','MV_CH1','C',50,0,0,'G','','MV_PAR21','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  19/07/2012 บฑฑ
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
