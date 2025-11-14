#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11540 บ Autor ณ TOTVS Protheus     บ Data ณ  12/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11540   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11540( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11540", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				dbCloseAll()
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11540" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11540" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  12/06/2012 บฑฑ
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11540", @cTexto)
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
			//ณAtualiza o dicionแrio SXA         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de pastas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			
			GFEUMANATU("U_GFE11540")
			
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
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  12/06/2012 บฑฑ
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
// Tabela GU3
//
aAdd( aSX3, {'GU3','01','GU3_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GU3','02','GU3_CDEMIT','C',14,0,'Cod Emitente','Cod Emisor','Cod Issuer','Codigo do Emitente','Codigo del Emisor','Issuer Code','@!','ExistChav("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','INCLUI','','052','1','S'} )
aAdd( aSX3, {'GU3','03','GU3_NMEMIT','C',80,0,'Nome','Nombre','Name','Nome do Emitente','Nombre del Emisor','Issuer Name','@!','NaoVazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(128),'','','','S','A','R','','','','','','','','','059','1','S'} )
aAdd( aSX3, {'GU3','04','GU3_NMFAN','C',80,0,'Nome Fant','Nombre Fant','Trade Name','Nome Fantasia','Nombre Fantasia','Trade Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(128),'','','','N','A','R','','','','','','','','','059','1','S'} )
aAdd( aSX3, {'GU3','05','GU3_NMABRV','C',12,0,'Nome Abrev','Nombre Abrev','Name Abrev','Nome Abreviado/Apelido','Nombre Abreviado/Apodo','Short Name / Nickname','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(128),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GU3','06','GU3_NATUR','C',1,0,'Natureza','Naturaleza','Class','Natureza do Emitente','Naturaleza del Emisor','Issuer Class','@!','GFE015AU()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','J=Juridica;F=Fisica;X=Outros','J=Juridica;F=Fisica;X=Otros','J=Legal Ent.;F=Individual;X=Others','','','','','1','S'} )
aAdd( aSX3, {'GU3','07','GU3_CDGREM','C',4,0,'Cod Grupo','Cod Grupo','Group Cd.','Codigo do Grupo','Codigo del Grupo','Group Code','@!','ExistCpo("GU1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU1',1,	Chr(150) + Chr(128),'','','','S','A','R','','','','','','','','','','1','S'} )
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

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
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

			cTexto += "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF
			cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
			cTexto += "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF

			RecLock( "SX3", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				dbCommit()
			MsUnLock()
			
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
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ TOTVS Protheus     บ Data ณ  12/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXA - Pastas        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXA( cTexto )

	Local aEstrut   := {}
	Local aSXA      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0
	
	// Elimina a aba de Aut๔nomos
	dbSelectArea("SXA")
	SXA->( dbSetOrder(1) )
	If SXA->( dbSeek('GU3' + '6') )
		
		RecLock("SXA", .F.)
			dbDelete()
		SXA->( MsUnlock() )
		
	EndIf
	
	cTexto  += "Inicio da Atualizacao" + " SXA" + CRLF + CRLF
	
	aEstrut := { "XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }
	
	//
	// Tabela GU3
	//
	aAdd( aSXA, {'GU3','1','Geral','General','General','S'} )
	aAdd( aSXA, {'GU3','2','Endereco','Direccion','Address','S'} )
	aAdd( aSXA, {'GU3','3','Contato','Contacto','Contact','S'} )
	aAdd( aSXA, {'GU3','4','Fiscal','Fiscal','Fiscal','S'} )
	aAdd( aSXA, {'GU3','5','Transportador','Transportador','Carrier','S'} )
	//
	// Atualizando dicionแrio
	//
	oProcess:SetRegua2( Len( aSXA ) )
	
	dbSelectArea( "SXA" )
	dbSetOrder( 1 )
	
	For nI := 1 To Len( aSXA )
	
		If !SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )
	
			If !( aSXA[nI][1] $ cAlias )
				cAlias += aSXA[nI][1] + "/"
			EndIf
	
			RecLock( "SXA", .T. )
			For nJ := 1 To Len( aSXA[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
	
			cTexto += "Foi incluํda a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2]  + CRLF
	
			oProcess:IncRegua2( "Atualizando Arquivos (SXA)..." )
	
		EndIf
	
	Next nI
	
	cTexto += CRLF + "Final da Atualizacao" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  12/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela GU3
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo do emitente de' )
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
aAdd( aHlpPor, 'Informar a razใo social quando empresa' )
aAdd( aHlpPor, 'ou o nome quando pessoal fํsica.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar a razใo social quando empresa' )
aAdd( aHlpEng, 'ou o nome quando pessoal fํsica.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la razon social cuando sea' )
aAdd( aHlpSpa, 'empresa o el nombre cuando sea persona' )
aAdd( aHlpSpa, 'fisica.' )

PutHelp( "PGU3_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome fantasia quando empresa' )
aAdd( aHlpPor, 'ou o apelido/psed๔nimo quando pessoa' )
aAdd( aHlpPor, 'fํsica .' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o nome fantasia quando empresa' )
aAdd( aHlpEng, 'ou o apelido/psed๔nimo quando pessoa' )
aAdd( aHlpEng, 'fํsica .' )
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
aAdd( aHlpPor, 'Informar a natureza jurํdica do' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar a natureza jurํdica do' )
aAdd( aHlpEng, 'emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la naturaleza juridica del' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_NATUR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NATUR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do grupo de emitentes' )
aAdd( aHlpPor, 'relacionado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of group of issuers related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del grupo de emisores' )
aAdd( aHlpSpa, 'relacionado.' )

PutHelp( "PGU3_CDGREM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDGREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de cria็ใo quando' )
aAdd( aHlpPor, 'empresa ou a data de nascimento quando' )
aAdd( aHlpPor, 'pessoa fํsica.' )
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
aAdd( aHlpPor, 'Data de cria็ใo do emitente no sistema.' )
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
aAdd( aHlpPor, 'Informar a situa็ใo do emitente no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of issuer in the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del emisor en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU3_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente ้ uma Filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform is Issuer is a Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es una Sucursal.' )

PutHelp( "PGU3_EMFIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_EMFIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente ้ um' )
aAdd( aHlpPor, 'Transportador.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a Carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un' )
aAdd( aHlpSpa, 'Transportador.' )

PutHelp( "PGU3_TRANSP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TRANSP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente ้ um cliente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a customer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un cliente.' )

PutHelp( "PGU3_CLIEN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CLIEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente ้ um Fornecedor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a Supplier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un Proveedor.' )

PutHelp( "PGU3_FORN  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FORN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente ้ um Aut๔nomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is self-employee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor es Autonomo.' )

PutHelp( "PGU3_AUTON ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_AUTON" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endere็o do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter issuer address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion del emisor.' )

PutHelp( "PGU3_ENDER ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ENDER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o complemento do endere็o do' )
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
aAdd( aHlpPor, 'Informar o n๚mero da cidade do emitente' )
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
aAdd( aHlpPor, 'Informar o regime de tributa็ใo do' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter regime of issuer taxation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el regimen de tributacion del' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_TPTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TPTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Emitente ้ contribuinte de' )
aAdd( aHlpPor, 'ICMS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the Issuer is ICMS taxpayer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el Emitente es contribuyente' )
aAdd( aHlpSpa, 'de ICMS' )

PutHelp( "PGU3_CONICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CONICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero da inscri็ใo estadual' )
aAdd( aHlpPor, 'quando empresa ou o n๚mero do RG quando' )
aAdd( aHlpPor, 'pessoa fํsica.' )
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
aAdd( aHlpPor, 'Informar o ำrgใo de Expedi็ใo do' )
aAdd( aHlpPor, 'documento de identifica็ใo do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter issuing agency of identification' )
aAdd( aHlpEng, 'document of issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Organismo Expedidor del' )
aAdd( aHlpSpa, 'documento de identificacion del emisor.' )

PutHelp( "PGU3_ORGEXP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ORGEXP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero da inscri็ใo municipal' )
aAdd( aHlpPor, 'do eminte, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter city registration number of' )
aAdd( aHlpEng, 'issuer, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion' )
aAdd( aHlpSpa, 'municipal del emisor, si lo hay.' )

PutHelp( "PGU3_IM    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_IM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero da Caixa Postal do' )
aAdd( aHlpPor, 'Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's mail box number." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la Casilla de' )
aAdd( aHlpSpa, 'Correos del Emisor.' )

PutHelp( "PGU3_CXPOS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CXPOS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endere็o de correio' )
aAdd( aHlpPor, 'eletr๔nico do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's e-mail address." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion de correo' )
aAdd( aHlpSpa, 'electronico del emisor.' )

PutHelp( "PGU3_EMAIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_EMAIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Emitente ้ contribuinte de' )
aAdd( aHlpPor, 'ISS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the Issuer is ISS taxpayer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el Emitente es contribuyente' )
aAdd( aHlpSpa, 'de ISS' )

PutHelp( "PGU3_CONISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CONISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero do telefone principal' )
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
aAdd( aHlpPor, 'Informar o n๚mero do ramal do telefone' )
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
aAdd( aHlpPor, 'Informar o n๚mero do telefone' )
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
aAdd( aHlpPor, 'Informar o n๚mero do ramal do telefone' )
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
aAdd( aHlpPor, 'Informar o n๚mero do telefone do' )
aAdd( aHlpPor, 'emitente para envio de fax.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's fax number." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono del' )
aAdd( aHlpSpa, 'emisor para envio de fax.' )

PutHelp( "PGU3_FAX   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FAX" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero do ramal do fax do' )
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
aAdd( aHlpPor, 'de aut๔nomos no sistema, quando' )
aAdd( aHlpPor, 'proprietแrio aut๔nomo.' )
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
aAdd( aHlpPor, 'Informar a Categoria do Transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_CATTRP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CATTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Modal de Transporte.' )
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
aAdd( aHlpPor, 'Informar o n๚mero da inscri็ใo na ANTT' )
aAdd( aHlpPor, 'quando aut๔nomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform registration number in ANTT in' )
aAdd( aHlpEng, 'the event of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion en' )
aAdd( aHlpSpa, 'la ANTT cuando sea autonomo.' )

PutHelp( "PGU3_ANTT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ANTT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero da inscri็ใo no INSS' )
aAdd( aHlpPor, 'quando aut๔nomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform registration number in INSS in' )
aAdd( aHlpEng, 'the event of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion en' )
aAdd( aHlpSpa, 'el INSS cuando sea autonomo.' )

PutHelp( "PGU3_INSS  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_INSS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero de dependentes para' )
aAdd( aHlpPor, 'cแlculo da dedu็ใo de IRRF quando' )
aAdd( aHlpPor, 'aut๔nomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of dependants for' )
aAdd( aHlpEng, 'calculation of deduction of IRRF in case' )
aAdd( aHlpEng, 'of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de dependientes para' )
aAdd( aHlpSpa, 'el calculo de la deduccion de IRRF' )
aAdd( aHlpSpa, 'cuando sea autonomo.' )

PutHelp( "PGU3_NRDEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NRDEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente ้ transportador' )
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
aAdd( aHlpSpa, 'Informar el Nบ maximo de doctos carga' )
aAdd( aHlpSpa, 'para el Emisor.' )

PutHelp( "PGU3_MAXDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_MAXDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Infomar se permite agrupar documentos de' )
aAdd( aHlpPor, 'carga para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it enables grouping of load' )
aAdd( aHlpEng, 'documents for Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Infomar si se permite agrupar documentos' )
aAdd( aHlpSpa, 'de carga para el Emisor.' )

PutHelp( "PGU3_AGRDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_AGRDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a a็ใo que deverแ ser tomada' )
aAdd( aHlpPor, 'para ocorrencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter action that must be taken for' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la accion que debe tomarse para' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGU3_ACOCO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ACOCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite Pr้-Fatura por Filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues Pre-Invoice per' )
aAdd( aHlpEng, 'Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si emite Factura Previa por' )
aAdd( aHlpSpa, 'Sucursal.' )

PutHelp( "PGU3_PFFIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFFIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pr้-fatura por UF.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues Pre-Invoice per' )
aAdd( aHlpEng, 'State.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Estado/Provincia/Region.' )

PutHelp( "PGU3_PFUF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pr้-fatura por' )
aAdd( aHlpPor, 'Classifica็ใo de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues pre-invoice per' )
aAdd( aHlpEng, 'freight Classification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Clasificacion de flete.' )

PutHelp( "PGU3_PFCLAS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCLAS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pr้-fatura por Tipo de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues pre-invoice per type' )
aAdd( aHlpEng, 'of freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Tipo de flete.' )

PutHelp( "PGU3_PFTPFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFTPFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cแlculos do' )
aAdd( aHlpPor, 'Tipo Normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of normal type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Normal.' )

PutHelp( "PGU3_PFNORM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFNORM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cแlculos do' )
aAdd( aHlpPor, 'Tipo Comp Valor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of value component type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Comp Valor.' )

PutHelp( "PGU3_PFCPVL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCPVL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cแlculos do' )
aAdd( aHlpPor, 'Tipo Comp ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of ICMS component type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Comp ICMS.' )

PutHelp( "PGU3_PFCPIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCPIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cแlculos do' )
aAdd( aHlpPor, 'Tipo Devolu็ใo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of return type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar los' )
aAdd( aHlpSpa, 'calculos del Tipo Devolucion.' )

PutHelp( "PGU3_PFDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFDEV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cแlculos do' )
aAdd( aHlpPor, 'Tipo Redespacho.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of redispatch type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deban considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Redespacho.' )

PutHelp( "PGU3_PFREDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFREDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cแlculos do' )
aAdd( aHlpPor, 'Tipo Reentrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of redelivery type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Reentrega.' )

PutHelp( "PGU3_PFREEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFREEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cแlculos do' )
aAdd( aHlpPor, 'Tipo Servi็o.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of service type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Servicio.' )

PutHelp( "PGU3_PFSERV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFSERV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente exige entrega' )
aAdd( aHlpPor, 'obrigat๓ria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer required mandatory' )
aAdd( aHlpEng, 'delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor exige entrega' )
aAdd( aHlpSpa, 'obligatoria.' )

PutHelp( "PGU3_ENTOBR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ENTOBR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o sistema deverแ calcular o' )
aAdd( aHlpPor, 'vencimento da pr้-fatura para o' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if system must calculate maturity' )
aAdd( aHlpEng, 'of pre-invoice for issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el sistema debe calcular el' )
aAdd( aHlpSpa, 'vencimiento de la factura previa para el' )
aAdd( aHlpSpa, 'emisor.' )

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
aAdd( aHlpPor, 'Informar o tipo de frequ๊ncia Dia Base' )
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
aAdd( aHlpPor, 'Informar se considera a Ter็a-Feira.' )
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
aAdd( aHlpPor, 'Informe qual ้ a forma de apura็ใo do' )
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
aAdd( aHlpPor, 'Informe qual ้ a forma de apura็ใo do' )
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
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if calculation of ICMS of carrier' )
aAdd( aHlpEng, 'freight per tax replacement' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el calculo del ICMS del' )
aAdd( aHlpSpa, 'flete del transportador debe calcularse' )
aAdd( aHlpSpa, 'por sustitucion tributaria.' )

PutHelp( "PGU3_SBTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SBTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Confir็ใo automแtica da Pr้-Fatura' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Confirmacion automatica de la factura' )
aAdd( aHlpSpa, 'previa' )

PutHelp( "PGU3_CAUTPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CAUTPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o codigo ONU' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the issuer issues Knowledge of' )
aAdd( aHlpEng, 'Electronic Freight, when carrying' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor, cuando es un' )
aAdd( aHlpSpa, 'transportador, emite Conocimiento de' )
aAdd( aHlpSpa, 'Flete Electronico.' )

PutHelp( "PGU3_CTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo Observa็ใo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Field Note.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Campo Observacion.' )

PutHelp( "PGU3_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo da Caixa Postal EDI do' )
aAdd( aHlpPor, 'Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter EDI mail box of Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la Casilla de' )
aAdd( aHlpSpa, 'Correos EDI del Emisor.' )

PutHelp( "PGU3_CXEDI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CXEDI" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  12/06/2012 บฑฑ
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
