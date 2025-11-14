#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11500 บ Autor ณ TOTVS Protheus     บ Data ณ  16/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11500   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GFE11500( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11500", "Aguarde, atualizando ...", .F. )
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
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11500" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11500" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  16/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11500", @cTexto)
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

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de ํndices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )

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
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXA         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de pastas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA( @cTexto )
			
			GFEUMANATU("U_GFE11500")
			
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
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  16/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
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
Local lTodosNao := .F.
Local lTodosSim := .T.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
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
// Tabela GUH
//
aAdd( aSX3, {'GUH','01','GUH_FILIAL','C',2,0,'FILIAL','FILIAL','BRANCH','FILIAL DO SISTEMA','FILIAL DEL SISTEMA','SYSTEM BRANCH','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GUH','02','GUH_CCUSTO','C',20,0,'Cent. Custo','CentroCosto','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','ExistChav("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(149) + Chr(192),'','','','S','A','R','','','','','','','Inclui','','057','','S'} )
aAdd( aSX3, {'GUH','03','GUH_DESC','C',40,0,'Descri็ใo','Descripci๓n','Description','Descri็ใo','Descripci๓n','Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(149) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUH','04','GUH_SIT','C',1,0,'Situa็ใo','Situacion','Status','Situa็ใo Centro de Custo','Situacion Centro de Costo','Cost Center Status','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','1=Ativo;2=Inativo','1=Activo;2=Inactivo','1=Active;2=Inactive','','ALTERA','','','','S'} )
//
// Tabela GUJ
//
aAdd( aSX3, {'GUJ','01','GUJ_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GUJ','02','GUJ_TABELA','C',10,0,'Tabela','Tabla','Table','Tabela a ser Filtrada','Tabla por Filtrarse','Table to be filtered','@!','GFEA48VLDT() .And. GFEA048FTM()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"GW1"','',1,	Chr(151) + Chr(192),'','','','S','','','','','GW1=Docto Carga;GW8=Itens;GWU=Trechos','GW1=Doc.Carga;GW8=Itens;GWU=Trechos','GW1=Load Docum.;GW8=Items;GWU=Parts','','','','','','S'} )
aAdd( aSX3, {'GUJ','03','GUJ_CAMPO','C',10,0,'Campo','Campo','Field','Campo a ser Filtrado','Campo que se filtrara','Field to be Filtered','@!','GFEA48VLDC()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GFESX3',1,	Chr(151) + Chr(192),'','','','S','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUJ','04','GUJ_VALOR','C',50,0,'Valor','Valor','Value','Valor do Campo','Valor del Campo','Field Value','@!','GFEA048FTM()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUJ','05','GUJ_ACAO','C',1,0,'A็ใo','Accion','Action','A็ใo Filtro','Accion Filtro','Filter Action','@!','Pertence("123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(151) + Chr(192),'','','','S','','','','','1=Rejeita;2=Bloqueia;3=Libera','1=Rechaza;2=Bloquea;3=Autoriza','1=Rejects;2=Blocks;3=Approve','','','','','','S'} )
//
// Tabela GUM
//
aAdd( aSX3, {'GUM','01','GUM_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GUM','02','GUM_CCUSTO','C',20,0,'Centro Custo','Centro Costo','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(148) + Chr(192),'','','','S','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GUM','03','GUM_CTACTB','C',20,0,'Conta Ctb','Cta Contable','Ledger','Conta Contแbil','Cuenta Contable','Ledger','@!','ExistCpo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUE',1,	Chr(148) + Chr(192),'','S','','S','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GUM','04','GUM_DSCTCB','C',50,0,'Tํtulo','Tํtulo','Bill','Tํtulo da Conta Contแbil','Tํtulo Cuenta Contable','Ledger Bill','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GUM->GUM_CTACTB,"GUE_TITULO"),"")','',1,	Chr(132) + Chr(128),'','','','S','V','V','','','','','','','','','','','S'} )
//
// Tabela GUR
//
aAdd( aSX3, {'GUR','01','GUR_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GUR','02','GUR_UF','C',2,0,'UF','UF','State','Unidade de Federacao','Unidad de Federacion','State','@!','NAOVAZIO().AND.ExistCpo("SX5","12"+M->GUR_UF)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','12',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','010','','S'} )
aAdd( aSX3, {'GUR','03','GUR_PRIOR','C',2,0,'Prioridade','Prioridad','Priority','Prioridade da Exce็ใo','Prioridad de la Excepcion','Exception Priority','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUR','04','GUR_UFORIG','C',2,0,'UF Origem','UF Origen','Origin State','UF de Origem','UF de Origen','Origin State','@!','NAOVAZIO().AND.((ALLTRIM(M->GUR_UFORIG)=="*").OR.ExistCpo("SX5","12"+M->GUR_UFORIG))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','12',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','010','','S'} )
aAdd( aSX3, {'GUR','05','GUR_UFDEST','C',2,0,'UF Dest','UF Dest','Dest. State','UF do Destinatario','UF del Destinatario','Receiver State','@!','NAOVAZIO().AND.((ALLTRIM(M->GUR_UFDEST)=="*").OR.ExistCpo("SX5","12"+M->GUR_UFDEST))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','12',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','010','','S'} )
aAdd( aSX3, {'GUR','06','GUR_TPITEM','C',4,0,'Tipo Item','Tipo Item','Item Type','Codigo do Tipo do Item','Codigo del Tipo de Item','Item type Code','@!','ALLTRIM(M->GUR_TPITEM)==' + DUPLAS  + '*' + DUPLAS  + '.OR.GFEExistC(' + DUPLAS  + 'GUQ' + DUPLAS  + ',,,' + DUPLAS  + 'GUQ->GUQ_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUQ',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUR','07','GUR_CDTPOP','C',10,0,'Tipo Oper','Tipo Oper','Tp.Oper.','Tipo de Opera็ใo','Tipo de Operacion','Type of Operation','@!','ALLTRIM(M->GUR_CDTPOP)==' + DUPLAS  + '*' + DUPLAS  + '.OR.GFEExistC(' + DUPLAS  + 'GV4' + DUPLAS  + ',,M->GUR_CDTPOP,' + DUPLAS  + 'GV4->GV4_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'','GV4',1,	Chr(134) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUR','08','GUR_TPCLFR','C',4,0,'Clas Frete','Clas Flete','Freight Clas','Classificacao de Frete','Clasificacion de Flete','Classificacao de Freight','@!','((ALLTRIM(M->GUR_TPCLFR)=="*").OR.ExistCpo("GUB",M->GUR_TPCLFR))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUB',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUR','09','GUR_TRIBT','C',1,0,'Transp Contr','Transp Contr','Taxp.Trasf.','Transp Contribuinte','Transp Contribuyente','Taxpayer Transf.','@!','Pertence("012")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'"0"','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','0=Indiferente;1=Sim;2=Nao','0=Indiferente;1=Si;2=No','0=Indiff.;1=Yes;2=No','','','','','','S'} )
aAdd( aSX3, {'GUR','10','GUR_TRTRAN','C',1,0,'Reg Trb Tran','Reg Trb Tran','Carr.TaxReg.','Regime Trib Transportador','Regim. Trib Transportador','Carrier Tax Regime','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'"0"','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','0=Quaisquer;1=Normal;2=Simplificado;3=Especial;4=Imune','0=Cualesquiera;1=Normal;2=Simplificado;3=Especial;4=Inmune','0=Any;1=regular;2=Simplified;3=Special;4=Exempt','','','','','','S'} )
aAdd( aSX3, {'GUR','11','GUR_TRIBR','C',1,0,'Remet Contr','Remet Contr','Txpr Sender','Remetente Contribuinte','Remetente Contribuyente','Taxpayer Sender','@!','Pertence("012")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','0=Indiferente;1=Sim;2=Nao','0=Indiferente;1=Si;2=No','0=Indiferente;1=Yes;2=No','','','"0"','','','S'} )
aAdd( aSX3, {'GUR','12','GUR_TRREM','C',1,0,'Reg Trb Rem','Reg Trb Rem','Send Tax Reg','Regime Tribut Remetente','Regimen Tribut Remitente','Sender Tax Regime','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(146) + Chr(192),'','','','S','A','R','','','0=Quaisquer;1=Normal;2=Simplificado;3=Especial;4=Imune','0=Cualquier;1=Normal;2=Simplificado;3=Especial;4=Inmune','0=Any;1=Normal;2=Simplified;3=Special;4=Immune','','','"0"','','','S'} )
aAdd( aSX3, {'GUR','13','GUR_TRIBD','C',1,0,'Dest Contrib','Dest Contrib','Receiv Taxp','Destinatแrio Contribuinte','Destinatario Contribuyent','Receiving Taxpayer','@!','Pertence("012")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','0=Indiferente;1=Sim;2=Nao','0=Indiferente;1=Si;2=No','0=Indifferent;1=Yes;2=No','','','"0"','','','S'} )
aAdd( aSX3, {'GUR','14','GUR_TRDEST','C',1,0,'Reg Trb Dest','Reg Trb Dest','Rec Tax Reg','Regime Tribut Destinat','Regimen Tribut Destinat','Receiving Tax Regime','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(146) + Chr(192),'','','','S','A','R','','','0=Quaisquer;1=Normal;2=Simplificado;3=Especial;4=Imune','0=Cualquiera;1=Normal;2=Simplificado;3=Especial;4=Inmune','0=Any;1=Normal;2=Simplified;3=Special;4=Immune','','','"0"','','','S'} )
aAdd( aSX3, {'GUR','15','GUR_USO','C',1,0,'Uso','Uso','Use','Finalidade de Uso','Finalidad de Uso','Use Purpose','@!','Pertence("012")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','0=Quaisquer;1=Industrializacao/Venda;2=Uso/Consumo','0=Cualquier;1=Industrializacion/Venta;2=Uso/Consumo','0=Any;1=Manufacturing/Sale;2=Use/Consumption','','','"0"','','','S'} )
aAdd( aSX3, {'GUR','16','GUR_CICMS','C',1,0,'Com ICMS?','ฟCon ICMS?','ICMS taxed?','Mercadorias com ICMS?','ฟMercaderias con ICMS?','ICMS taxed goods?','@!','Pertence("012")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(146) + Chr(192),'','','','S','A','R','','','0=Indiferente;1=Sim;2=Nao','0=Indiferente;1=Si;2=No','0=Indiferente;1=Yes;2=No','','','"0"','','','S'} )
aAdd( aSX3, {'GUR','17','GUR_TPTRIB','C',1,0,'Tipo Tribut','Tipo Tribut','Tax. Type','Tipo de Tributa็ใo','Tipo de Tributacion','Type of Taxation','@!','GFEA13RED()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Tributado;2=Isento/Nใo-tributado;3=Subs Tributแria;4=Diferido;5=Reduzido;6=Outros;7=Presumido','1=Tributado;2=Exento/No-tributado;3=Subs Tributaria;4=Diferido;5=Reducido;6=Otros;7=Presumido','1=Taxed;2=Exempt/Not taxed;3=Tax Replacement;4=Differed;5=Reduced;6=Others;7=Presumed','','','','','','S'} )
aAdd( aSX3, {'GUR','18','GUR_PCICMS','N',5,2,'Aliq ICMS','Alic ICMS','ICMS Rate','Alํquota de ICMS','Alicuota de ICMS','ICMS Rate','@E 99.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUR','19','GUR_PCREIC','N',5,2,'% Red. ICMS','% Red. ICMS','ICMS Red. %','Perc. Redu็ใo de ICMS','Porc. Reduccion de ICMS','ICMS Reduction Percentage','@E 99.99','GFEA13RED()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
//
// Tabela GV8
//
aAdd( aSX3, {'GV8','01','GV8_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GV8','02','GV8_CDEMIT','C',14,0,'Emitente','Emisor','Issuer','Codigo Emitente','Codigo Emisor','Issuer Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','GU3GVA',1,	Chr(146) + Chr(192),'','','','S','A','R','','','','','','','.F.','','052','','S'} )
aAdd( aSX3, {'GV8','03','GV8_NMEMIT','C',50,0,'Nome','Nombre','Name','Nome do Emitente','Nombre de Emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'POSICIONE("GU3",1,XFILIAL("GU3")+GV8->GV8_CDEMIT,"GU3_NMEMIT")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GV8->GV8_CDEMIT,"GU3_NMEMIT")','','','S'} )
aAdd( aSX3, {'GV8','04','GV8_NRTAB','C',6,0,'Tabela','Tabla','Table','Numero Tab. Frete','Numero Tab. Flete','Freight Table Number','999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','GVA2',1,	Chr(146) + Chr(192),'','','','S','A','R','','','','','','','.F.','','','','S'} )
aAdd( aSX3, {'GV8','05','GV8_DSTAB','C',50,0,'Descricao','Descripcion','Description','Descricao da Tabela','Descripcion de Tabla','Table Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'POSICIONE("GVA",1,XFILIAL("GVA")+GV8->GV8_CDEMIT+GV8->GV8_NRTAB,"GVA_DSTAB")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GVA",1,XFILIAL("GVA")+GV8->GV8_CDEMIT+GV8->GV8_NRTAB,"GVA_DSTAB")','','','S'} )
aAdd( aSX3, {'GV8','06','GV8_NRNEG','C',6,0,'Negociacao','Negociacion','Negotiation','Numero da Negociacao','Numero de Negociacion','Negotiation Number','999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','GV9',1,	Chr(146) + Chr(192),'','','','S','A','R','','','','','','','.F.','','','','S'} )
aAdd( aSX3, {'GV8','07','GV8_NRROTA','C',4,0,'Rota','Ruta','Route','Numero da Rota','Numero de Ruta','Route Number','9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GV8','08','GV8_PRIROT','N',2,0,'Prioridade','Prioridad','Priority','Prioridade','Prioridad','Priority','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GV8','09','GV8_TPORIG','C',1,0,'Tipo Origem','Tipo Origen','Source Type','Tipo de Origem','Tipo de Origen','Source Type','@!','Pertence("12345") .AND. GFE61ROTO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Cidade;2=Distancia;3=Regiao;4=Pais/UF;5=Remetente','1=Ciudad;2=Distancia;3=Region;4=Pais/UF;5=Remitente','1=City; 2=Distance; 3=Region; 4=Country/State; 5=Sender','','GFE61ROTO()','','','','S'} )
aAdd( aSX3, {'GV8','10','GV8_NRCIOR','C',7,0,'Cid. Origem','Ciud. Origen','Hometown','Cidade Origem','Ciudad Origen','Origin City','9999999','Vazio() .OR. GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',1,M->GV8_NRCIOR,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7GUA',1,	Chr(146) + Chr(192),'','S','','S','A','R','','','','','','','GFE61ROW()','','053','','S'} )
aAdd( aSX3, {'GV8','11','GV8_DSCIOR','C',50,0,'Ds Cid Orig','Ds Ciud Org','Orig City Ds','Descri็ใo Cidade Origem','Descripcion Ciudad Origen','Origin City Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GV8->GV8_NRCIOR,"GU7_NMCID"),"")','',1,	Chr(214) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU7",1,XFILIAL("GU7")+GV8_NRCIOR,"GU7_NMCID")','','','S'} )
aAdd( aSX3, {'GV8','12','GV8_DSTORI','N',15,5,'Dst.Ori.Ini.','Dst.Ori.Ini.','Ini.Ori.Dst.','Distancia Origem Inicial','Distancia Origen Inicial','Initial Origin Distance','@E 999,999,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','13','GV8_DSTORF','N',15,5,'Dst.Ori.Fin.','Dst.Ori.Fin.','Fin.Ori.Dst','Distancia Origem Final','Distancia Origen Final','Final Origin Distance','@E 999,999,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','14','GV8_NRREOR','C',6,0,'Reg. Origem','Reg. Origen','Orig. Region','Regiao Origem','Region Origen','Origin Region','999999','Vazio() .OR. GFEExistC(' + DUPLAS  + 'GU9' + DUPLAS  + ',1,M->GV8_NRREOR,' + DUPLAS  + 'GU9->GU9_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU9GUA',1,	Chr(146) + Chr(192),'','S','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','15','GV8_DSREOR','C',50,0,'Ds Reg Orig','Ds Reg Orig','Orig Reg Ds','Descri็ใo Regiใo Origem','Descripcion Region Origen','Origin Region Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU9",1,XFILIAL("GU9")+GV8->GV8_NRREOR,"GU9_NMREG"),"")','',1,	Chr(214) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU9",1,XFILIAL("GU9")+GV8->GV8_NRREOR,"GU9_NMREG")','','','S'} )
aAdd( aSX3, {'GV8','16','GV8_CDPAOR','C',3,0,'Pais Origem','Pais Origen','Origin Count','Codigo Pais Origem','Codigo Pais Origen','Code of Origin Country','@!','Vazio() .OR. ExistCpo("SYA",M->GV8_CDPAOR)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SYA',1,	Chr(146) + Chr(192),'','S','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','17','GV8_DSPAOR','C',50,0,'Ds Pais Orig','Ds Pais Orig','Orig Ctry Ds','Descri็ใo Pais Origem','Descripcion Pais Origen','Origin Country Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("SYA",1,XFILIAL("SYA")+GV8->GV8_CDPAOR,"YA_DESCR"),"")','',1,	Chr(214) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("SYA",1,XFILIAL("SYA")+GV8->GV8_CDPAOR,"YA_DESCR")','','','S'} )
aAdd( aSX3, {'GV8','18','GV8_CDUFOR','C',2,0,'UF Origem','UF Origen','Origin State','Estado (UF) Origem','Estado (UF) Origen','Origin State','@!','Vazio() .OR. ExistCpo("SX5","12"+M->GV8_CDUFOR)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','12',1,	Chr(146) + Chr(192),'','','','S','A','R','','','','','','','GFE61ROW()','','010','','S'} )
aAdd( aSX3, {'GV8','19','GV8_CDFIOR','C',2,0,'Fil. Origem','Suc. Orige','Origin Br.','Filial Origem','Sucursal Origen','Origin Branch','@!','EXISTCPO("SM0",SM0->M0_CODIGO+M->GV8_CDFIOR)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','DLB',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','20','GV8_TPDEST','C',1,0,'Tipo Destino','Tipo Destino','Target Type','Tipo de Destino','Tipo de Destino','Target Type','@!','Pertence("12345") .AND. GFE61ROTO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Cidade;2=Distancia;3=Regiao;4=Pais/UF;5=Destinatแrio','1=Ciudad;2=Distancia;3=Region;4=Pais/Estado;5=Destinatario','1=City; 2=Distance; 3=Region; 4=Country/State; 5=Recipient','','GFE61ROTO()','','','','S'} )
aAdd( aSX3, {'GV8','21','GV8_NRCIDS','C',7,0,'Cid. Destino','Ciud Destino','Destination','Cidade Destino','Ciudad Destino','Destiny City','9999999','Vazio() .OR. GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',1,M->GV8_NRCIDS,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7GUA',1,	Chr(146) + Chr(192),'','S','','S','A','R','','','','','','','GFE61ROW()','','053','','S'} )
aAdd( aSX3, {'GV8','22','GV8_DSCIDS','C',50,0,'Ds Cid Dest','Ds Ciud Dest','Dest Cit Ds','Descri็ใo Cidade Destino','Descripcion Ciudad Destin','Destination City Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GV8->GV8_NRCIDS,"GU7_NMCID"),"")','',1,	Chr(214) + Chr(192),'','','','S','V','V','','','','','','','','IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GV8->GV8_NRCIDS,"GU7_NMCID"),"")','','','S'} )
aAdd( aSX3, {'GV8','23','GV8_DSTDEI','N',15,5,'Dst.Des.Ini.','Dst.Des.Ini.','Ini.Des.Dst','Distancia Destino Inicial','Distancia Destino Inicial','Initial Destin.Distance','@E 999,999,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','24','GV8_DSTDEF','N',15,5,'Dst.Des.Fin.','Dst.Des.Fin.','Fin.Des.Dst','Distancia Destino Final','Distancia Destino Final','Final Destin.Distance','@E 999,999,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','25','GV8_NRREDS','C',6,0,'Reg. Destino','Reg. Destino','Dest.Region','Regiao Destino','Region Destino','Destination Region','999999','Vazio() .OR. GFEExistC(' + DUPLAS  + 'GU9' + DUPLAS  + ',1,M->GV8_NRREDS,' + DUPLAS  + 'GU9->GU9_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU9GUA',1,	Chr(146) + Chr(192),'','S','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','26','GV8_DSREDS','C',50,0,'Ds Reg Dest','Ds Reg Dest','Dest Reg Ds','Descri็ใo Regiใo Destino','Descripcion Region Destin','Destination Region Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU9",1,XFILIAL("GU9")+GV8->GV8_NRREDS,"GU9_NMREG"),"")','',1,	Chr(214) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU9",1,XFILIAL("GU9")+GV8->GV8_NRREDS,"GU9_NMREG")','','','S'} )
aAdd( aSX3, {'GV8','27','GV8_CDPADS','C',3,0,'Pais Destino','Pais Destino','Dest.Country','Codigo Pais Destino','Codigo Pais Destino','Code of Destinat.Country','@!','Vazio() .OR. ExistCpo("SYA",M->GV8_CDPADS)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SYA',1,	Chr(146) + Chr(192),'','S','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','28','GV8_DSPADS','C',50,0,'Ds Pais Dest','Ds Pais Dest','Dest Ctry Ds','Descri็ใo Pais Destino','Descripcion Pais Destino','Destination Country Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("SYA",1,XFILIAL("SYA")+GV8->GV8_CDPADS,"YA_DESCR"),"")','',1,	Chr(214) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("SYA",1,XFILIAL("SYA")+GV8->GV8_CDPADS,"YA_DESCR")','','','S'} )
aAdd( aSX3, {'GV8','29','GV8_CDUFDS','C',2,0,'UF Destino','Est Destino','State Destin','Estado (UF) Destino','Estado (UF) Destino','Destination State','@!','Vazio() .OR. ExistCpo("SX5","12"+M->GV8_CDUFDS)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','12',1,	Chr(146) + Chr(192),'','','','S','A','R','','','','','','','GFE61ROW()','','010','','S'} )
aAdd( aSX3, {'GV8','30','GV8_CDFIDS','C',2,0,'Fil. Destino','Suc. Destino','Destin.Brc','Filial Destino','Sucursal Destino','Destination branch','@!','EXISTCPO("SM0",SM0->M0_CODIGO+M->GV8_CDFIDS)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','DLB',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','GFE61ROW()','','','','S'} )
aAdd( aSX3, {'GV8','31','GV8_DUPSEN','C',1,0,'Ida e Volta','Ida y Vuelta','Round Trip','Ida e Volta','Ida e Vuelta','Round Trip','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(146) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S'} )
aAdd( aSX3, {'GV8','32','GV8_PCDEV','N',9,5,'% Devolucao','% Devolucion','Return %','Percentual Devolucao','Porcentaje Devolucion','Return Percentage','@E 999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GV8','33','GV8_PCREEN','N',9,5,'% Reentrega','% Reentrega','Redelivery %','Percentual Reentrega','Porcentaje Reentrega','Redelivery Percentage','@E 999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GV8','34','GV8_VLMXRE','N',12,2,'Max. Reentr.','Max. Reentr.','Redeliv.Max.','Valor Maximo Reentrega','Valor Maximo Reentrega','Maximum Redelivery Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'999999999.99','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GV8','35','GV8_CDREM','C',14,0,'Cod Remet','Cod Remit','Sen. Code','C๓digo Remetente','Codigo Remitente','Sender Code','@!','EXISTCPO("GU3",M->GV8_CDREM)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(222) + Chr(192),'','S','','S','A','R','','','','','','','GFE61ROW()','','052','','S'} )
aAdd( aSX3, {'GV8','36','GV8_NMREM','C',50,0,'Nome Remet','Nomb Remit','Sender Name','Nome do Remetente','Nombre del Remitente','Sender Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'If(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GV8->GV8_CDREM,"GU3_NMEMIT"),"")','',1,	Chr(222) + Chr(192),'','','','S','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GV8','37','GV8_CDDEST','C',14,0,'Cod Destin','Cod Destin','Rec. Code','C๓digo Destinatแrio','Codigo Destinatario','Recipient Code','@!','EXISTCPO("GU3",M->GV8_CDDEST)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(222) + Chr(192),'','S','','S','A','R','','','','','','','GFE61ROW()','','052','','S'} )
aAdd( aSX3, {'GV8','38','GV8_NMDEST','C',50,0,'Nome Destin','Nombre Desti','Rec. Name','Nome do Destinatแrio','Nombre del Destinatario','Recipient Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GV8->GV8_CDDEST,"GU3_NMEMIT"),"")','',1,	Chr(222) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
//
// Tabela GW1
//
aAdd( aSX3, {'GW1','01','GW1_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GW1','02','GW1_CDTPDC','C',5,0,'Tipo Docto','Tipo Docto','Doc. Type','Codigo Tipo Documento','Codigo Tipo Documento','Document Type Code','@!','GFEExistC(' + DUPLAS  + 'GV5' + DUPLAS  + ',,,' + DUPLAS  + 'GV5->GV5_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','GV5',1,	Chr(147) + Chr(128),'','','','S','A','R','','','','','','','INCLUI','','','1','S'} )
aAdd( aSX3, {'GW1','03','GW1_EMISDC','C',14,0,'Emissor','Emisor','Issuer','Emissor do Documento','Emisor del Documento','Document Issuer','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','GU3',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','INCLUI','','052','1','S'} )
aAdd( aSX3, {'GW1','04','GW1_NMEMIS','C',50,0,'Nome Emissor','Nombr Emisor','Issuer Name','Nome do Emissor','Nombre de Emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW1->GW1_EMISDC,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','INCLUI','POSICIONE("GU3",1,XFILIAL("GU3")+GW1->GW1_EMISDC,"GU3_NMEMIT")','','1','S'} )
aAdd( aSX3, {'GW1','05','GW1_DTEMIS','D',8,0,'Data Emissao','Fecha Emis.','Issue Date','Data de Emissao','Fecha de Emision','Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','INCLUI','','','1','S'} )
aAdd( aSX3, {'GW1','06','GW1_SERDC','C',5,0,'Serie','Serie','Series','Serie do Documento','Serie de Documento','Document Series','@!','VAZIO().OR.ExistCpo("SX5","01"+M->GW1_SERDC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','01',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','INCLUI','','','1','S'} )
aAdd( aSX3, {'GW1','07','GW1_NRDC','C',16,0,'Numero','Numero','Number','Numero do Documento','Numero de Documento','Document Number','@!','NAOVAZIO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','INCLUI','','','1','S'} )
aAdd( aSX3, {'GW1','08','GW1_ORIGEM','C',1,0,'Origem','Origen','Origin','Origem','Origen','Origin','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','1=Usuario;2=ERP;3=Outros','1=Usuario;2=ERP;3=Otros','1=User;2=ERP;3=Others','','','"1"','','1','S'} )
aAdd( aSX3, {'GW1','09','GW1_SIT','C',1,0,'Situacao','Situacion','Situation','Situacao','Situacion','Situation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','N','V','R','','','1=Digitado;2=Bloqueado;3=Liberado;4=Embarcado;5=Entregue;6=Retornado;7=Cancelado','1=Digitado;2=Bloqueado;3=Autorizado;4=Embarcado;5=Entregado;6=Retornado;7=Anulado','1=Entered;2=Blocked;3=Approved;4=Shipped;5=Delivered;6=Returned;7=Canceled','','','"1"','','1','S'} )
aAdd( aSX3, {'GW1','10','GW1_CDREM','C',14,0,'Remetente','Remitente','Sender','Remetente','Remitente','Sender','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ').AND.GFEA044EMI()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GW1','11','GW1_NMREM','C',50,0,'Nome Remet','Nomb Remet','Sender Name','Nome do Remetente','Nombre de Remitente','Sender Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW1->GW1_CDREM,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW1','12','GW1_NRREG','C',6,0,'Nr Regiao','Nr Region','Region Numb.','Numero da Regiao','Numero de la Region','Region Number','999999','Vazio().OR.GFEExistC(' + DUPLAS  + 'GU9' + DUPLAS  + ',,,' + DUPLAS  + 'GU9->GU9_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GU9',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW1','13','GW1_CDDEST','C',14,0,'Destinatario','Destinatario','Recipient','Destinatario','Destinatario','Recipient','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ').AND.GFEA044EMI()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GW1','14','GW1_NMDEST','C',50,0,'Nome Dest','Nombre Dest','Dest Name','Nome do Destinatario','Nombre del Destinatario','Recipient Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW1->GW1_CDDEST,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW1','15','GW1_TPFRET','C',1,0,'Tipo Frete','Tipo Flete','Freight Type','Tipo de Frete','Tipo de Flete','Freight Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=CIF;2=CIF Redesp.;3=FOB;4=FOB Redesp.;5=Consignado;6=Consig. Redesp.','1=CIF;2=CIF Redesp.;3=FOB;4=FOB Redesp.;5=Consignado;6=Consig. Redesp.','1=CIF;2=CIF Redesp.;3=FOB;4=FOB Redisp.;5=Consignee;6=Redisp.Consignee','','','','','1','S'} )
aAdd( aSX3, {'GW1','16','GW1_NRROM','C',8,0,'Nr Romaneio','Nr Lis Embar','Manif.Dt.','Numero do Romaneio','Numero de Lista Embarque','Manifest Number','99999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW1','17','GW1_DTIMPL','D',8,0,'Dt Implant','Fc Implement','Depl. Dt','Data de Implantacao','Fecha de Implementacion','Deployment Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','','','','','','DDATABASE','','1','S'} )
aAdd( aSX3, {'GW1','18','GW1_HRIMPL','C',5,0,'Hora Implant','Hora Implant','Deploy. Time','Hora Implantacao Docto','Hora Implantacion Docto','Docum.Deployment Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'TIME()','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','TIME()','','1','S'} )
aAdd( aSX3, {'GW1','19','GW1_ENVEDI','C',1,0,'Enviado EDI','Enviado EDI','EDI Sent','Enviado EDI','Enviado EDI','EDI Sent','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','1=Sim;2=Nao','1=Sอ;2=No','1=Yes;2=No','','','"2"','','1','S'} )
aAdd( aSX3, {'GW1','20','GW1_USO','C',1,0,'Uso','Uso','Use','Finalidade de Uso','Finalidad de Uso','Use Purpose','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','1=Industrializacao/Venda;2=Uso/Consumo','1=Industrializacion/Venta;2=Uso/Consumo','1=Industrialization/Sales;2=Use/Consumption','','','"1"','','1','S'} )
aAdd( aSX3, {'GW1','21','GW1_DSESP','C',10,0,'Especie','Especie','Type','Especie','Especie','Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','22','GW1_QTVOL','N',5,0,'Qtde Volumes','Ctd Volumen','Volum Amt','Quantidade de Volumes','Cantidad de Volumenes','Amount of Volume','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','23','GW1_CARREG','C',12,0,'Nr Carreg','Nr Cargament','Cargo Nr.','Numero do Carregamento','Numero de Cargamento','Cargo Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','24','GW1_REGCOM','C',12,0,'Regiao Coml','Region Coml','Trade Reg.','Regiao Comercial','Region Comercial','Trade Region','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','25','GW1_REPRES','C',20,0,'Represent','Represent','Represent.','Representante','Representante','Representative','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','26','GW1_ICMSDC','C',1,0,'ICMS?','ฟICMS?','ICMS?','Mercadoria com ICMS?','ฟMercaderia con ICMS?','ICMS taxed goods?','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','2','S'} )
aAdd( aSX3, {'GW1','27','GW1_ORINR','C',10,0,'Nr Doc Orig','Nr Doc Orig','Ori.Doc.Nr','Numero do Docto de Origem','Numero de Docto de Origen','Origin Document Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','28','GW1_ORISER','C',5,0,'Serie Origem','Serie Origen','Origin Serie','Serie Documento de Origem','Serie Documento de Origen','Origin Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','01',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','29','GW1_ENTEND','C',50,0,'Endereco Ent','Direccion En','Address Ent','Endereco de Entrega','Direccion de Entrega','Delivery Address','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','30','GW1_ENTBAI','C',50,0,'Bairro Ent','Barrio Ent','Infl. Neighb','Bairro de Entrega','Barrio de Entrega','Delivery Neighborhood','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','31','GW1_ENTCEP','C',8,0,'CEP Entrega','CP Entrega','Deliv. Zip C','CEP Endereco de Entrega','CP Direccion de Entrega','Delivery Postal Code','@R 99.999-999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','32','GW1_ENTNRC','C',7,0,'Nr Cid Ent','Nr Ciud Ent','Del. City No','N๚mero Cidade de Entrega','Numero Ciudad de Entrega','Delivery City Number','9999999','ALLTRIM(M->GW1_ENTNRC)==' + DUPLAS  + '' + DUPLAS  + '.OR.GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',,M->GW1_ENTNRC,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','053','2','S'} )
aAdd( aSX3, {'GW1','33','GW1_ENTCID','C',50,0,'Cidade Ent','Ciudad Ent','Inf. City','Cidade de Entrega','Ciudad de Entrega','Delivery City','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GW1->GW1_ENTNRC,"GU7_NMCID"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU7",1,XFILIAL("GU7")+GW1->GW1_ENTNRC,"GU7_NMCID")','','2','S'} )
aAdd( aSX3, {'GW1','34','GW1_ENTUF','C',2,0,'UF Entrega','UF Entrega','Delivery St.','UF Entrega','UF Entrega','Delivery State','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GW1->GW1_ENTNRC,"GU7_CDUF"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU7",1,XFILIAL("GU7")+GW1->GW1_ENTNRC,"GU7_CDUF")','010','2','S'} )
aAdd( aSX3, {'GW1','35','GW1_USUIMP','C',50,0,'Usuar Impl','Usuar Impl','Deploym.Usr','Usuario da Implantacao','Usuario de Implantacion','User of Deployment','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','36','GW1_DTLIB','D',8,0,'Dt Liberacao','Fec Autoriza','Approval Dt','Data de Liberacao','Fecha de Autorizacion','Approval Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','37','GW1_HRLIB','C',5,0,'Hr Liberacao','Hr Autorizac','Release Hr','Hora da Liberacao','Hora de la Autorizacion','Release Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','38','GW1_DTPSAI','D',8,0,'Dt Prev Sai','Fc Prev Sali','Est Outf Dt','Data Prevista de Saida','Fecha Prevista de Salida','Outflow Expected Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','39','GW1_HRPSAI','C',5,0,'Hr Prev Sai','Hr Prev Sali','Outf.Estm.Hr','Hora Prevista de Saida','Hora Prevista de Salida','Outflow Estim. Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','40','GW1_DTSAI','D',8,0,'Data Saida','Fecha Salida','Outf. Dt','Data de Saida','Fecha de Salida','Outflow Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','41','GW1_HRSAI','C',5,0,'Hora Saida','Hora Salida','Outfl.Hr','Hora da Saida','Hora de la Salida','Outflow Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','42','GW1_DTPENT','D',8,0,'Dat Prev Ent','Fec Prev Ent','Del.Exp.Dt','Data Prevista Entrega','Fecha Prevista Entrega','Delivery Expected Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','43','GW1_HRPENT','C',5,0,'Hr Prev Entr','Hr Prev Entr','Del.Est.Time','Hora Prevista Entrega','Hora Prevista Entrega','Deliv.Estim.Time','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'TIME()','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','44','GW1_DTALT','D',8,0,'Dt Alteracao','Fc Modificac','Change Dt','Data da Ultima Alteracao','Fecha de Ultima Modificac','Last Change Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','45','GW1_HRALT','C',5,0,'Hr Ult Alter','Hr Ult modif','Lst Chg Hr','Hora da Ultima Alteracao','Hora de Ultima Modificaci','Hour of Last Change','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','46','GW1_USUALT','C',50,0,'Usuar Alt','Usuar modif','Lst Chg Usr','Usuario Ultima Alteracao','Usuario Ultima Modificaci','User of Last Change','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','47','GW1_DTCAN','D',8,0,'Dt Cancel','Fc Anulacion','Cancel Dt','Data de Cancelamento','Fecha de Anulacion','Canceling Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','48','GW1_HRCAN','C',5,0,'Hr Cancel','Hr Anulacion','Cancel Hour','Hora do Cancelamento','Hora de Anulacion','Canceling Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW1','49','GW1_USUCAN','C',50,0,'Usuar Cancel','Usuar Anulac','Cancel User','Usuario Cancelamento','Usuario Anulacion','User Canceling','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
//
// Tabela GW6
//
aAdd( aSX3, {'GW6','01','GW6_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GW6','02','GW6_EMIFAT','C',14,0,'Emissor','Emisor','Issuer','Emissor da fatura','Emisor de la factura','Invoice Issuer','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',1,M->GW6_EMIFAT,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ') .AND. GFEA070AV()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','inclui','','052','1','S'} )
aAdd( aSX3, {'GW6','03','GW6_NMEMIT','C',50,0,'Nome','Nombre','Name','Nome do emissor','Nombre del emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW6->GW6_EMIFAT,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW6->GW6_EMIFAT,"GU3_NMEMIT")','','1','S'} )
aAdd( aSX3, {'GW6','04','GW6_SERFAT','C',5,0,'Serie','Serie','Series','Serie da fatura','Serie de factura','Invoice Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','01',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW6','05','GW6_NRFAT','C',16,0,'Nr Fatura','Nr Factura','Invoice Nmb','Numero da fatura','Numero de factura','Invoice Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW6','06','GW6_DTEMIS','D',8,0,'Data Emissao','Fecha Emis.','Issue Date','Data de emissao','Fecha de emision','Issue Date','','GFEA070VD()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','07','GW6_VLFATU','N',12,2,'Vl Fatura','Vl Factura','Invoice Vl','Valor bruto da fatura','Valor bruto de factura','Invoice Gross Value','@E 999,999,999.99','NaoVazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(155) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','08','GW6_VLDESC','N',12,2,'Vl Desconto','Vl Descuento','Vl Discount','Valor de desconto','Valor de descuento','Discount Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','09','GW6_VLICMS','N',12,2,'Vl ICMS','Vl ICMS','ICMS Vl.','Valor de ICMS da fatura','Valor de ICMS de factura','Invoice ICMS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','10','GW6_VLICRE','N',12,2,'Vl ICMS Ret','Vl ICMS Ret','With. ICMS','Valor de ICMS retido','Valor de ICMS retenido','Withheld ICMS value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','11','GW6_VLISS','N',12,2,'Vl ISS','Vl ISS','ISS Vl','Valor de ISS da fatura','Valor de ISS de factura','Invoice ISS value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','12','GW6_VLISRE','N',12,2,'Vl ISS Ret','Val ISS Ret','ISS Whh.Vl.','Valor de ISS retido','Valor de ISS retenido','ISS Withheld Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','A','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','13','GW6_VLJURO','N',12,2,'Vl Juros','Vl Intereses','Interests vl','Valor de juros','Valor de intereses','Interest Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','14','GW6_DTCRIA','D',8,0,'Data Criacao','Fecha Creac.','Creation Dt','Data de criacao','Fecha de creacion','Creation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','15','GW6_DTVENC','D',8,0,'Data Venc','Fecha Venc','Expir.Date','Data de vencimento','Fecha de vencimiento','Expiration date','','GFEA070VD()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','16','GW6_ORIGEM','C',1,0,'Origem','Origen','Origin','Origem da fatura','Origen de la factura','Invoice Origin','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Importacao;2=Manual','1=Importacion;2=Manual','1=Import;2=Manual','','','','','1','S'} )
aAdd( aSX3, {'GW6','17','GW6_DTBLOQ','D',8,0,'Dt Bloqueio','Fch Bloqueo','Blockage Dt','Data de bloqueio','Fecha de bloqueo','Blockage Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','18','GW6_HRBLOQ','C',5,0,'Hr Bloqueio','Hr Bloqueo','Block.Hour','Hora de bloqueio','Hora de bloqueo','Blockage Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','19','GW6_USUBLO','C',50,0,'Usr Bloqueio','Usr Bloqueo','Block.User','Usuario de bloqueio','Usuario de bloqueo','User of block','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','20','GW6_MOTBLO','M',10,0,'Motivo Bloq','Motivo Bloq','Block. Reas','Motivo do bloqueio','Motivo del bloqueo','Blockage Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','21','GW6_SITAPR','C',1,0,'Sit. Aprov.','Sit. Aprobac','Appr.Status','Situacao Aprovacao','Situacion Aprobacion','Approval Status','@!','Pertence("1234")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','1=Recebida;2=Bloqueada;3=Aprovada Sistema;4=Aprovada Usuario','1=Recibida;2=Bloqueada;3=Aprobada Sistema;4=Aprobada Usuario','1=Received;2=Blocked;3=System Approved;4=User Approved','','','','','1','S'} )
aAdd( aSX3, {'GW6','22','GW6_DTAPR','D',8,0,'Data Aprov','Fecha Aprob','Appov Date','Data de aprovacao','Fecha de aprobacion','Approval Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','23','GW6_HRAPR','C',5,0,'Hora Aprov','Hora Aprob','Approv.Hour','Hora de aprovacao','Hora de aprobacion','Approval Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','24','GW6_USUAPR','C',50,0,'Usr Aprov','Usr Aprob','Approv.Usr','Usuario de aprovacao','Usuario de aprobacion','User of approval','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','25','GW6_MOTDES','M',80,0,'Motivo Desbl','Motivo Desbl','Unbl Reas.','Motivo do desbloqueio','Motivo de desbloqueo','Unlock Reason','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','26','GW6_SITFIN','C',1,0,'Sit. Financ.','Situacion Fi','Fin.Status','Situacao no Financeiro','Situaci๓n del Financiero','Financial Status','@!','Pertence("1234")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','1=Nao Enviada;2=Pendente;3=Rejeitada;4=Atualizada;5=Excluido','1=No Enviada;2=Pendiente;3=Rechazada;4=Actualizada;5=Anulada','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Deleted','','','','','2','S'} )
aAdd( aSX3, {'GW6','27','GW6_DTFIN','D',8,0,'Dt Env Finan','Fc Env Finan','FinanSend.Dt','Data envio ao Financeiro','Fecha envio al Financiero','Financial Date Send','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','28','GW6_HRFIN','C',5,0,'Hr Env Finan','Hr Env Finan','Fin Send Hr','Hora envio ao Financeiro','Hora envio al Financiero','Financial Send Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','29','GW6_USUFIN','C',50,0,'Usr Env Fin','Usr Env Fin','Fin Send Usr','Usuario envio Financeiro','Usuario envio Financiero','User of financials sen','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','30','GW6_OBS','M',10,0,'Observacao','Observacion','Note','Observacao','Observacion','Note','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','31','GW6_DSICCD','C',5,0,'Cod ICMS Ret','Cod ICMS Ret','ICMS With.C.','C๓digo Imposto ICMS Retid','Codigo Impuesto ICMS Ret','ICMS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSICCD","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','32','GW6_DSICCL','C',14,0,'Cla ICMS Ret','Cla ICMS Ret','ICMS With.C.','Class Imposto ICMS Retido','Clas Impuesto ICMS Reten','ICMS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSICCL","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','33','GW6_DSISCD','C',5,0,'Cod ISS Ret','Cod ISS Ret','ISS With.Cat','C๓digo Imposto ISS Retido','Codigo Impuesto ISS Reten','ISS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCD","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','34','GW6_DSISCL','C',14,0,'Cla ISS Ret','Cla ISS Ret','ISS With.Cat','Class Imposto ISS Retido','Clas Impuesto ISS Retenid','ISS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCL","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','35','GW6_DSESPF','C',2,0,'Esp Tit Fat','Esp Tit Fact','Inv.BillType','Esp้cie de Tํtulo Fatura','Especie de Tํtulo Factura','Invoice Bill type','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSESPF","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','36','GW6_PRNAT','C',10,0,'Natureza Tit','Natur. Titul','Bill Catg.','Natureza de Tํtulo','Naturaleza de Titulo','Bill Cartegory','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_PRNAT","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','37','GW6_MOTFIN','M',10,0,'Mot Rej Fin','Mt.Rech.Fin','Fin.Rej.Rs.','Mot. Rejei็ใo Financeiro','Motivo Rechazo Financiero','Fin.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','2','S'} )
//
// Tabela GWF
//
aAdd( aSX3, {'GWF','01','GWF_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWF','02','GWF_NRCALC','C',8,0,'Calculo','Calculo','Calculation','Numero do Calculo','Numero del Calculo','Calculation Number','99999999','Val(M->GWF_NRCALC) > 0 .AND. ExistChav("GWF",M->GWF_NRCALC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("GWF","GWF_NRCALC")','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GWF','03','GWF_EMIREM','C',14,0,'Remetente','Remitente','Sender','Remetente','Remitente','Sender','@!','ExistCpo("GU3",M->GWF_EMIREM)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3GUC',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GWF','04','GWF_NMREM','C',50,0,'Nome Rem','Nombre Rem','Sender Name','Nome do Remetente','Nombre del Remitente','Sender Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_EMIREM,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_EMIREM,"GU3_NMEMIT")','','1','S'} )
aAdd( aSX3, {'GWF','05','GWF_EMIDES','C',14,0,'Destinatario','Destinatario','Recipient','Destinatario','Destinatario','Recipient','@!','ExistCpo("GU3",M->GWF_EMIDES)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3GUC',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GWF','06','GWF_NMDEST','C',50,0,'Nome Dest','Nombre Dest','Dest Name','Nome do Destinatario','Nombre de Destinatario','Recipient Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_EMIDES,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_EMIDES,"GU3_NMEMIT")','','1','S'} )
aAdd( aSX3, {'GWF','07','GWF_EMIRED','C',14,0,'Redesp.','Redesp.','Redispatch.','Transp Redespachante','Transp Redespachante','Redispatcher Transp.','@!','Vazio() .OR. ExistCpo("GU3",M->GWF_EMIRED)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(150) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GWF','08','GWF_NMRED','C',50,0,'Nome Redesp','Nomb Redesp','Redesp Name','Nome do Redespachante','Nombre de Redespachante','Reforwarding Agent Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_EMIRED,"GU3_NMEMIT"),"")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_EMIRED,"GU3_NMEMIT")','','1','S'} )
aAdd( aSX3, {'GWF','09','GWF_EMIPAG','C',14,0,'Pagador','Pagador','Payer','Pagador','Pagador','Payer','@!','ExistCpo("GU3",M->GWF_EMIPAG)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3GUC',1,	Chr(147) + Chr(192),'','S','','N','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GWF','10','GWF_NMPAG','C',50,0,'Nome Pag','Nomb Pag','Paymt Nm','Nome do Pagador','Nombre del Pagador','Payer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_EMIPAG,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_EMIPAG,"GU3_NMEMIT")','','1','S'} )
aAdd( aSX3, {'GWF','11','GWF_TRANSP','C',14,0,'Transp.','Transp.','Carrier','Transportador','Transportador','Carrier','@!','ExistCpo("GU3",M->GWF_TRANSP)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GWF','12','GWF_NMTRP','C',50,0,'Nome Transp','Nomb Transp','Nome Carrier','Nome do Transportador','Nombre del Transportador','Carrier Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_TRANSP,"GU3_NMEMIT"),"")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GWF->GWF_TRANSP,"GU3_NMEMIT")','','1','S'} )
aAdd( aSX3, {'GWF','13','GWF_ORIGEM','C',1,0,'Origem Valor','Origen Valor','Value Origin','Origem Valor Cแlculo','Origen Valor Calculo','Calculation Value Origin','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','N','V','R','','','1=Calculado;2=Informado','1=Calculado;2=Informado','1=Calculated; 2=Entered','','','','','1','S'} )
aAdd( aSX3, {'GWF','14','GWF_TPCALC','C',1,0,'Tipo Calculo','Tipo Calculo','Calcul. Type','Tipo de Calculo','Tipo de Calculo','Type of Calculation','@!','Pertence("12345678")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(151) + Chr(192),'','','','S','V','R','','','1=Normal;2=Compl Valor;3=Compl Imposto;4=Reentrega;5=Devolucao;6=Redespacho;7=Servico;8=Provisao','1=Normal;2=Compl Valor;3=Compl Impuesto;4=Reentrega;5=Devolucion;6=Redespacho;7=Servicio;8=Provision','1=Normal;2=Compl Value;3=Compl Tax;4=Redelivery;5=Return;6=Redispatch;7=Service;8=Provision','','','','','1','S'} )
aAdd( aSX3, {'GWF','15','GWF_TPFRET','C',1,0,'Tipo Frete','Tipo Flete','Freight Type','Tipo de Frete','Tipo de Flete','Freight Type','@!','Pertence("123456")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','1=CIF;2=CIF Redesp.;3=FOB;4=FOB Redesp.;5=Consignado;6=Consig. Redesp.','1=CIF;2=CIF Redesp.;3=FOB;4=FOB Redesp.;5=Consignado;6=Consig. Redesp.','1=CIF;2=CIF Redisp.;3=FOB;4=FOB Redisp.;5=Consignee;6=Redisp.Consig.','','','','','1','S'} )
aAdd( aSX3, {'GWF','16','GWF_FINCAL','C',1,0,'Finalidade','Finalidad','Reason','Finalidade Calculo','Finalidad Cแlculo','Calc.Reason','@!','Pertence("123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=CTR;2=NFST;3=Contrato','1=CTR;2=NFST;3=Contrato','1=CTR;2=NFST;3=Contract','','','','','1','S'} )
aAdd( aSX3, {'GWF','17','GWF_CIDORI','C',7,0,'Cid. Origem','Ciud. Origen','Hometown','Cidade de Origem','Ciudad de Origen','Origin City','9999999','ExistCpo("GU7",M->GWF_CIDORI)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','S','','S','A','R','','','','','','','','','053','1','S'} )
aAdd( aSX3, {'GWF','18','GWF_NMCIOR','C',50,0,'Nome Cid Ori','Nom Ciud Ori','Orig.CityNam','Nome da Cidade de Origem','Nombre de Ciudad de Orige','Name of Origin City','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GWF->GWF_CIDORI,"GU7_NMCID"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU7",1,XFILIAL("GU7")+GWF->GWF_CIDORI,"GU7_NMCID")','','1','S'} )
aAdd( aSX3, {'GWF','19','GWF_CIDDES','C',7,0,'Cid. Destino','Ciud Destino','Dest City','Cidade de Destino','Ciudad de Destino','Destination City','9999999','ExistCpo("GU7",M->GWF_CIDDES)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','S','','S','A','R','','','','','','','','','053','1','S'} )
aAdd( aSX3, {'GWF','20','GWF_NMCIDE','C',50,0,'Nome Cid Des','Nom Ciud Des','Dest.CityNam','Nome Cidade Destino','Nombre Ciudad Destino','Name of Destiny City','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GWF->GWF_CIDDES,"GU7_NMCID"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GWF','21','GWF_ENDENT','C',50,0,'Ender. Entr.','Direc. Entr.','Del Address','Endereco de Entrega','Direccion de Entrega','Delivery Address','@!','Texto()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GWF','22','GWF_BAIENT','C',30,0,'Bairro Entr.','Barrio Entr.','Infl. Neighb','Bairro de Entrega','Barrio de Entrega','Delivery Neighborhood','@!','Texto()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GWF','23','GWF_CIDENT','C',7,0,'Cid. Entrega','Cid. Entrega','Delivery Cit','Cidade de Entrega','Ciudad de Entrega','Delivery City','9999999','Vazio() .OR. ExistCpo("GU7",M->GWF_CIDENT)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','053','1','S'} )
aAdd( aSX3, {'GWF','24','GWF_DTCRIA','D',8,0,'Data Criacao','Fecha Creac.','Creation Dt','Data de Criacao','Fecha de Creacion','Creation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GWF','25','GWF_HRCRIA','C',5,0,'Hora Criacao','Hora Creacio','CreationTime','Hora de Criacao','Hora de Creacion','Creation Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'TIME()','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GWF','26','GWF_USUCRI','C',50,0,'Usr. Criacao','Usr. Creacio','Creation Usr','Usuario de Criacao','Usuario de Creacion','User Creation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cUserName','',1,	Chr(147) + Chr(192),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GWF','27','GWF_DTPREN','D',8,0,'Dat Prev Ent','Dat Prev Ent','Del Exp Dt','Data Prevista de Entrega','Fecha Prevista de Entrega','Delivery Expected Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GWF','28','GWF_HRPREN','C',5,0,'Hr Prev Entr','Hr Prev Entr','Del Exp Hr','Hora Prevista de Entrega','Hora Prevista de Entrega','Delivery Estim. Time','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GWF','29','GWF_CARREG','C',12,0,'Carregamento','Cargamento','Loading','Identific. Carregamento','Identific. Cargamento','Loading Identification','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GWF','30','GWF_NRROM','C',8,0,'Romaneio','List Embarqu','Manifest','Numero do Romaneio','Numero Lista Embarque','Number of Manifest','99999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GWF','31','GWF_VLAJUS','N',12,2,'Valor Ajuste','Valor Ajuste','Adjust. Vl.','Valor de Ajuste','Valor de Ajuste','Adjustment Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(222) + Chr(192),'','','','S','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GWF','32','GWF_TPTRIB','C',1,0,'Tipo Tribut.','Tipo Tribut.','Taxat. Type','Tipo de Tributacao','Tipo de Tributacion','Taxation Type','','Pertence("123456")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Tributado;2=Isento/Nใo-tributado;3=Subs Tributแria;4=Diferido;5=Reduzido;6=Outros;7=Presumido','1=Tributado;2=Exento/No-tributado;3=Sus.Tributaria;4=Diferido;5=Reducido;6=Otros;7=Presumido','1=Taxed;2=Exempt/Not taxed;3=Tax Replacement;4=Deferred;5=Reduced;6=Others;7=Deemed','','','','','2','S'} )
aAdd( aSX3, {'GWF','33','GWF_BASISS','N',12,2,'Base ISS','Base ISS','ISS Base','Base de calculo de ISS','Base de calculo de ISS','ISS Calculation Base','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','M->GWF_IMPOST = "2"','','','2','S'} )
aAdd( aSX3, {'GWF','34','GWF_PCISS','N',9,5,'% ISS','% ISS','% ISS','Aliquota de ISS','Alicuota de ISS','Rate ISS','@E 999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','M->GWF_IMPOST = "2"','','','2','S'} )
aAdd( aSX3, {'GWF','35','GWF_VLISS','N',12,2,'Vl. ISS','Vl. ISS','ISS Vl.','Valor de ISS','Valor de ISS','ISS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','M->GWF_IMPOST = "2"','','','2','S'} )
aAdd( aSX3, {'GWF','36','GWF_BASICM','N',12,2,'Base ICMS','Base ICMS','Icms Base','Base de Calculo do ICMS','Base de Calculo del ICMS','ICMS Calculation Base','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','M->GWF_IMPOST = "1"','','','2','S'} )
aAdd( aSX3, {'GWF','37','GWF_PCICMS','N',9,5,'% ICMS Aplic','% ICMS Aplic','ICMS Appl. %','Perc. ICMS Aplicado','Porc. ICMS Aplicado','Applied ICMS Percentage','@E 999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','M->GWF_IMPOST = "1"','','','2','S'} )
aAdd( aSX3, {'GWF','38','GWF_PCREIC','N',9,5,'% Red. ICMS','% Red. ICMS','ICMS Red. %','Perc. Reducao ICMS','Porc. Reduccion ICMS','ICMS Reduction Percentage','@E 999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GWF','39','GWF_VLICMS','N',12,2,'Vl. ICMS','Vl. ICMS','ICMS Val.','Valor de ICMS','Valor de ICMS','ICMS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','M->GWF_IMPOST = "1"','','','2','S'} )
aAdd( aSX3, {'GWF','40','GWF_ICMRET','N',12,2,'ICMS Retido','ICMS Retenid','Withh. ICMS','Valor de ICMS retido','Valor de ICMS retenido','Withheld ICMS value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GWF','41','GWF_BAPICO','N',12,2,'Base PIS/COF','Base PIS/COF','PIS/COF Base','Base Calculo PIS/COFINS','Base Calculo PIS/COFINS','PIS/COFINS Calc Base','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GWF','42','GWF_VLPIS','N',12,2,'Vl. PIS','Vl. PIS','PIS Vl.','Valor de PIS','Valor de PIS','PIS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GWF','43','GWF_VLCOFI','N',12,2,'Vl. COFINS','Vl. COFINS','COFINS Vl.','Valor de COFINS','Valor de COFINS','COFINS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GWF','44','GWF_FILPRE','C',2,0,'Fil. Pre-fat','Suc. Pre-fac','Pre-Inv Bran','Filial Pre Fatura','Sucursal Factura Previa','Pre-Invoice Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','033','3','S'} )
aAdd( aSX3, {'GWF','45','GWF_NRPREF','C',8,0,'Nr Pre-fat.','Nr Pre-fact.','Pre Inv Nmb','Numero Pre Fatura','Numero Factura Previa','Pro Forma Number','99999999','Vazio .OR. ExistCpo("GWJ",M->GWF_FILIAL+M->GWF_NRPREF)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GWF','46','GWF_NRCONT','C',8,0,'Nr Contrato','Nr Contrato','Contract No.','Nr Contrato com Autonomo','Nr Contrato con Autonomo','Contract Nr w/ Freelancer','99999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GWF','47','GWF_IDFRVI','C',1,0,'Fr Viagem?','ฟCal Viaje?','Calc.Trip','Calculo por viagem?','ฟCalculo por viaje?','Calcular. per trip?','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','3','S'} )
aAdd( aSX3, {'GWF','48','GWF_AGRUP','C',1,0,'Agrupado?','ฟAgrupado?','Grouped','Calculo agrupado?','ฟCalculo agrupado?','Grouped Calculation?','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','3','S'} )
aAdd( aSX3, {'GWF','49','GWF_SEQTRE','C',3,0,'Sequencia','Secuencia','Sequence','Sequencia do trecho','Secuencia del trecho','Part sequence','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GWF','50','GWF_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GWF','51','GWF_IMPOST','C',1,0,'Imposto','Impuesto','Tax','Imposto','Impuesto','Tax','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=ICMS;2=ISS','1=ICMS;2=ISS','1=ICMS;2=ISS','','','','','2','S'} )
aAdd( aSX3, {'GWF','52','GWF_CRDICM','C',1,0,'Cred ICMS','Cred ICMS','ICMS cred','Gera Cr้dito ICMS','Genera Credito ICMS','Gen.ICMS credit','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Sim;2=Nใo','1=Si;2=No','1=Yes;2=No','','','','','2','S'} )
aAdd( aSX3, {'GWF','53','GWF_CRDPC','C',1,0,'Cred PIS/COF','Cred PIS/COF','PIS/COF Crd','Gera cr้dito PIS/COFINS','Gen credito PIS/COFINS','Gen.PIS/COFINS credit','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','2','S'} )
//
// Tabela GWL
//
aAdd( aSX3, {'GWL','01','GWL_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWL','02','GWL_NROCO','C',8,0,'Ocorrencia','Ocurrencia','Occurrence','Numero da Ocorrencia','Numero de la Ocurrencia','Occurrence Number','99999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWL','03','GWL_NRDC','C',16,0,'Numero DC','Numero DC','DC Nmb','Numero Docto Carga','Numero Docto Carga','Cargo Document No.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GW1FIL',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWL','04','GWL_FILDC','C',2,0,'Filial DC','Sucursal DC','Branch DC','Filial do Docto Carga','Sucursal do Docto Carga','Load Doc. Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWL','05','GWL_EMITDC','C',14,0,'Emit DC','Emisor DC','Issuer DC','Emitente Docto Carga','Emitente Docto Carga','Cargo Document Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GWL','06','GWL_SERDC','C',5,0,'Serie DC','Serie DC','C.D.Series','Serie Docto Carga','Serie Docto Carga','Cargo Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWL','07','GWL_TPDC','C',5,0,'Tipo DC','Tipo DC','LD Type','Tipo Docto Carga','Tipo Docto Carga','Cargo Doc Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
//
// Tabela GWN
//
aAdd( aSX3, {'GWN','01','GWN_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWN','02','GWN_NRROM','C',8,0,'Nr Romaneio','Nr Lista Emb','Manifest Nr','Numero do Romaneio','Numero Lista de Embarque','Manifest Number','99999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("GWN","GWN_NRROM")','',1,	Chr(151) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','03','GWN_CDTPOP','C',10,0,'Tipo Oper','Tipo Oper','Oper Type','Tipo de Operacao','Tipo de Operacion','Tp Operation','@!','GFEExistC(' + DUPLAS  + 'GV4' + DUPLAS  + ',,M->GWN_CDTPOP,' + DUPLAS  + 'GV4->GV4_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GV4',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','04','GWN_CDCLFR','C',4,0,'Class Frete','Clasif Flete','Freight Clas','Classificacao de Frete','Clasificacion de Flete','Freight Classification','9999','ALLTRIM(M->GWN_CDCLFR)==' + DUPLAS  + '' + DUPLAS  + '.OR.GFEExistC(' + DUPLAS  + 'GUB' + DUPLAS  + ',,M->GWN_CDCLFR,' + DUPLAS  + 'GUB->GUB_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUB',1,	Chr(150) + Chr(192),'','S','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','05','GWN_DSCLFR','C',50,0,'Desc Class','Desc Clas','Class. Desc.','Descricao Classific Frete','Descripcion Clasif Flete','Freight Class. Descrip.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','06','GWN_CDTRP','C',14,0,'Transp','Transp','Carrier','Transportador','Transportador','Carrier','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,M->GWN_CDTRP,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '.AND.(GU3->GU3_TRANSP==' + SIMPLES + '1' + SIMPLES + '.OR.GU3->GU3_AUTON==' + SIMPLES + '1' + SIMPLES + ')' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(151) + Chr(192),'','S','','S','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GWN','07','GWN_DSTRP','C',50,0,'Nome Transp','Nomb Transp','Carrier Name','Nome do Transportador','Nombre Transportador','Carrier Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+M->GWN_CDTRP,"GU3_NMEMIT"),"")','',1,	Chr(158) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")','','','S'} )
aAdd( aSX3, {'GWN','08','GWN_CDMTR','C',6,0,'Motorista','Conductor','Driver','Codigo do Motorista','Codigo del Conductor','Driver Code','@!','GFEA50RLMT(M->GWN_CDMTR,"1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUU',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','054','','S'} )
aAdd( aSX3, {'GWN','09','GWN_NMMTR','C',50,0,'Nome Motoris','Nome Conduct','Driver Name','Nome do Motorista','Nombre de Conductor','Driver Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR,"GUU_NMMTR"),"")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GUU",1,XFILIAL("GUU")+GWN->GWN_CDMTR,"GUU_NMMTR")','','','S'} )
aAdd( aSX3, {'GWN','10','GWN_CDMTR2','C',6,0,'Motorista 2','Conductor 2','Driver 2','Codigo Motorista 2','Codigo Conductor 2','Driver 2 Cd','@!','GFEA50RLMT(M->GWN_CDMTR2,"2")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUU',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','054','','S'} )
aAdd( aSX3, {'GWN','11','GWN_NMMTR2','C',50,0,'Nm Motoris 2','Nm conduct 2','Driv 2 Nm','Nome do Motorista 2','Nombre de Conductor 2','Driver 2 Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR2,"GUU_NMMTR"),"")','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','POSICIONE("GUU",1,XFILIAL("GUU")+GWN->GWN_CDMTR2,"GUU_NMMTR")','','','S'} )
aAdd( aSX3, {'GWN','12','GWN_CDTPVC','C',10,0,'Tipo Veiculo','Tipo Vehicul','Vehicle Type','Tipo de Veiculo','Tipo de Vehiculo','Type of Vehicle','@!','GFEA50TPVC(M->GWN_CDTPVC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GV3',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','13','GWN_PLACAD','C',8,0,'Placa Diant','Matric VDela','Front Lic.Pl','Placa Veiculo Dianteiro','Matricula Vehiculo Delant','Front Licence Plate','@R XXX-9999','GFEA50PLC(M->GWN_PLACAD,"D")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8RPL',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','14','GWN_PLACAT','C',8,0,'Placa Trasei','Matric VTras','Rear Lic.Pl','Placa Veiculo Traseiro','Matricul Vehiculo Trasero','Rear Licence Plate','@R XXX-9999','GFEA50PLC(M->GWN_PLACAT,"T")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8RPL',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','15','GWN_PLACAM','C',8,0,'Placa Meio','Matric. VMed','Interm.Lic.P','Placa Veiculo do Meio','Matricula Vehiculo Medio','Intermediate Lic.Plate','@R XXX-9999','GFEA50PLC(M->GWN_PLACAM,"M")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8RPL',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','16','GWN_SIT','C',1,0,'Situacao','Situacion','Situation','Situacao','Situacion','Situation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(151) + Chr(192),'','','','N','V','R','','','1=Digitado;2=Impresso;3=Liberado;4=Encerrado','1=Digitado;2=Impreso;3=Liberado;4=Encerrado','1=Entered;2=Printed;3=Approved;4=Closed','','','"1"','','','S'} )
aAdd( aSX3, {'GWN','17','GWN_DTIMPL','D',8,0,'Data Criacao','Fecha Creac.','Creation Dt','Data da Criacao Romaneio','Fecha de Creacion Lista E','Manifest Creation date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','DDATABASE','','','S'} )
aAdd( aSX3, {'GWN','18','GWN_HRIMPL','C',5,0,'Hora Criacao','Hora Creacio','CreationHour','Horario Criacao Romaneio','Horario Creacion Lista Em','Manifest Creation Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'TIME()','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','19','GWN_CALC','C',1,0,'Calculado','Calculado','Calculated','Calculado?','ฟCalculado?','Calculated?','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(151) + Chr(192),'','','','S','V','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"2"','','','S'} )
aAdd( aSX3, {'GWN','20','GWN_DTCALC','D',8,0,'Data Calculo','Fech Calcula','Calc. Date','Data do Calculo','Fecha del Calculo','Calculation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','21','GWN_HRCALC','C',5,0,'Hora Calculo','Hora Calculo','Calc. Time','Horario do Calculo','Horario del Calculo','Calculation Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','22','GWN_USUIMP','C',50,0,'Usuario','Usuario','User','Usuario Criacao Romaneio','Usuario Creacion Lista Em','User Manifest Creation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cUserName','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','cUserName','','','S'} )
aAdd( aSX3, {'GWN','23','GWN_ORI','C',1,0,'Origem','Origen','Origin','Origem','Origen','Origin','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(151) + Chr(192),'','','','S','V','R','','','1=Usuario;2=ERP;3=Outros','1=Usuario;2=ERP;3=Otros','1=User;2=ERP;3=Others','','','"1"','','','S'} )
aAdd( aSX3, {'GWN','24','GWN_PRIOR','N',2,0,'Prioridade','Prioridad','Priority','Prioridade','Prioridad','Priority','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','25','GWN_DTSAI','D',8,0,'Dt Said/Entr','Fc Salid/Ent','Outf/Inf Dt','Data de Saida/Entrada','Fecha de Salida/Entrada','Outflow/Inflow Dt','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','26','GWN_HRSAI','C',5,0,'Hr Said/Entr','Hr Salid/Ent','Out/Inf Hr','Hora da Saida/Entrada','Hora de la Salida/Entrada','Outflow/Inflow Hr','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','27','GWN_DISTAN','N',8,0,'Percurso','Recorrido','Route','Percurso (km)','Recorrido (Km)','Route (km)','@E 999,999.9','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','28','GWN_NRCIDD','C',7,0,'Cidade Dest','Cuidad Dest','Dest City','Cidade Destino','Ciudad Destino','Destiny City','9999999','ALLTRIM(M->GWN_NRCIDD)==' + DUPLAS  + '' + DUPLAS  + '.OR.GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',,M->GWN_NRCIDD,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7GUA',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','053','','S'} )
aAdd( aSX3, {'GWN','29','GWN_NMCIDD','C',50,0,'Nome Cidade','Nombr Cuidad','City Name','Nome Cidade','Nombre Ciudad','City Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+M->GWN_NRCIDD,"GU7_NMCID"),"")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU7",1,XFILIAL("GU7")+GWN->GWN_NRCIDD,"GU7_NMCID")','','','S'} )
aAdd( aSX3, {'GWN','30','GWN_CEPD','C',8,0,'CEP Destino','CP Destino','Dest. Zip Cd','CEP Destino','CP Destino','Destin. Postal Code','@R 99.999-999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','31','GWN_BLOQPF','C',1,0,'Bloq PF','Bloq PF','PI Block.','Bloquear para Pre-faturas','Bloquear para Pre-factura','Block for Pre-Invoice','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"2"','','','S'} )
aAdd( aSX3, {'GWN','32','GWN_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','33','GWN_AGRUP','C',1,0,'Agrupado?','ฟAgrupada?','Grouped','Romaneio agrupado?','ฟLis. Embarque agrupada?','Grouped manifest','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(128) + Chr(128),'','','','S','V','R','','','1=Sim;2=Nใo','1=Si;2=No','1=Yes;2=No','','','','','','S'} )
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

			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , " ", "" ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM"

				cMsg := "O campo " + aSX3[nI][nPosCpo] + " estแ com o " + SX3->( FieldName( nJ ) ) + ;
				" com o conte๚do" + CRLF + ;
				"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
				"que serแ substituido pelo NOVO conte๚do" + CRLF + ;
				"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
				"Deseja substituir ? "

				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( "ATUALIZAวรO DE DICIONมRIOS E TABELAS", cMsg, { "Sim", "Nใo", "Sim p/Todos", "Nใo p/Todos" }, 3, "Diferen็a de conte๚do - SX3" )
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( "Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SX3 e NรO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a a็ใo [Sim p/Todos] ?" )
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( "Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SX3 que esteja diferente da base e NรO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta a็ใo [Nใo p/Todos]?" )
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
					cTexto += "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()
				EndIf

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
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  16/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SIX" + CRLF + CRLF

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela GUH
//
aAdd( aSIX, {'GUH','1','GUH_FILIAL+GUH_CCUSTO','Cent. Custo','CentroCosto','Cost Center','S','','','S'} )
//
// Tabela GUJ
//
aAdd( aSIX, {'GUJ','1','GUJ_FILIAL+GUJ_CAMPO+GUJ_VALOR','Campo + Valor','Campo + Valor','Field + Value','S','','','S'} )
aAdd( aSIX, {'GUJ','2','GUJ_FILIAL+GUJ_TABELA+GUJ_CAMPO','Tabela + Campo','Tabla + Campo','Table + Field','S','','','S'} )
//
// Tabela GUM
//
aAdd( aSIX, {'GUM','1','GUM_FILIAL+GUM_CCUSTO+GUM_CTACTB','Centro Custo + Conta Ctb','Centro Costo + Cta Contable','Cost Center + Ledger','S','','','S'} )
aAdd( aSIX, {'GUM','2','GUM_FILIAL+GUM_CTACTB+GUM_CCUSTO','Conta Ctb + Centro Custo','Cta Contable + Centro Costo','Ledger + Cost Center','S','','','S'} )
//
// Tabela GUR
//
aAdd( aSIX, {'GUR','1','GUR_FILIAL+GUR_UF+GUR_UFDEST+GUR_TPITEM+GUR_CDTPOP+GUR_TPCLFR+GUR_TRIBT+GUR_TRTRAN+GUR_TRIBR+GUR_TRREM+GUR_TRIBD+GUR_TRDEST+GUR_USO','UF + UF Dest + Tipo Item + Tipo Oper + Clas Frete + Transp Contr + Reg','UF + UF Dest + Tipo Item + Tipo Oper + Clas Flete + Transp Contr + Reg','State + Dest. State + Item Type + Tp.Oper. + Freight Clas + Taxp.Trasf','S','','PK','S'} )
aAdd( aSIX, {'GUR','2','GUR_FILIAL+GUR_UF+GUR_PRIOR','UF + Prioridade','UF + Prioridad','State + Priority','S','','UF','S'} )
//
// Tabela GV8
//
aAdd( aSIX, {'GV8','1','GV8_FILIAL+GV8_CDEMIT+GV8_NRTAB+GV8_NRNEG+GV8_NRROTA','Emitente + Tabela + Negociacao + Rota','Emisor + Tabla + Negociacion + Ruta','Issuer + Table + Negotiation + Route','S','','','S'} )
//
// Tabela GW1
//
aAdd( aSIX, {'GW1','1','GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC','Tipo Docto + Emissor + Serie + Numero','Tipo Docto + Emisor + Serie + Numero','Doc. Type + Issuer + Series + Number','S','','PK','S'} )
aAdd( aSIX, {'GW1','2','GW1_FILIAL+GW1_SIT+DTOS(GW1_DTIMPL)','Situacao + Dt Implant','Situacion + Fc Implement','Situation + Depl. Dt','S','','SIT+DTIMPL','S'} )
aAdd( aSIX, {'GW1','3','GW1_FILIAL+GW1_ENVEDI+DTOS(GW1_DTIMPL)','Enviado EDI + Dt Implant','Enviado EDI + Fc Implement','EDI Sent + Depl. Dt','S','','EDI','S'} )
aAdd( aSIX, {'GW1','4','GW1_FILIAL+DTOS(GW1_DTEMIS)+GW1_EMISDC','Data Emissao + Emissor','Fecha Emis. + Emisor','Issue Date + Issuer','S','','DTEMISS','S'} )
aAdd( aSIX, {'GW1','5','GW1_FILIAL+GW1_ORIGEM+DTOS(GW1_DTIMPL)','Origem + Dt Implant','Origen + Fc Implement','Origin + Depl. Dt','S','','ORIGEM','S'} )
aAdd( aSIX, {'GW1','6','GW1_FILIAL+GW1_CDREM+DTOS(GW1_DTIMPL)','Remetente + Dt Implant','Remitente + Fc Implement','Sender + Depl. Dt','S','','REMETENTE','S'} )
aAdd( aSIX, {'GW1','7','GW1_FILIAL+GW1_CDDEST+DTOS(GW1_DTIMPL)','Destinatario + Dt Implant','Destinatario + Fc Implement','Recipient + Depl. Dt','S','','DESTINAT','S'} )
aAdd( aSIX, {'GW1','8','GW1_FILIAL+GW1_NRDC','Numero','Numero','Number','S','','NRDC','S'} )
aAdd( aSIX, {'GW1','9','GW1_FILIAL+GW1_NRROM+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC','Nr Romaneio + Tipo Docto + Emissor + Serie + Numero','Nr Lis Embar + Tipo Docto + Emisor + Serie + Numero','Manif.Dt. + Doc. Type + Issuer + Series + Number','S','','ROMANEIO','S'} )
aAdd( aSIX, {'GW1','A','GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC','Tipo Docto + Emissor + Serie + Numero','Tipo Docto + Emisor + Serie + Numero','Doc. Type + Issuer + Series + Number','S','','','S'} )
aAdd( aSIX, {'GW1','B','GW1_FILIAL+GW1_SERDC+GW1_NRDC','Serie + Numero','Serie + Numero','Series + Number','S','','SERNRDC','S'} )
//
// Tabela GW6
//
aAdd( aSIX, {'GW6','1','GW6_FILIAL+GW6_EMIFAT+GW6_SERFAT+GW6_NRFAT','Emissor + Serie + Nr Fatura','Emisor + Serie + Nr Factura','Issuer + Series + Invoice Nmb','S','','','S'} )
//
// Tabela GWF
//
aAdd( aSIX, {'GWF','1','GWF_FILIAL+GWF_NRCALC','Calculo','Calculo','Calculation','S','','','S'} )
aAdd( aSIX, {'GWF','2','GWF_FILIAL+GWF_NRCONT','Nr Contrato','Nr Contrato','Contract No.','S','','','S'} )
aAdd( aSIX, {'GWF','3','GWF_FILIAL+GWF_FILPRE+GWF_NRPREF','Fil. Pre-fat + Nr Pre-fat.','Suc. Pre-fac + Nr Pre-fact.','Pre-Inv Bran + Pre Inv Nmb','S','','','S'} )
aAdd( aSIX, {'GWF','4','GWF_FILIAL+GWF_NRROM','Romaneio','List Embarqu','Manifest','S','','','S'} )
//
// Tabela GWL
//
aAdd( aSIX, {'GWL','1','GWL_FILIAL+GWL_NROCO+GWL_FILDC+GWL_EMITDC+GWL_SERDC+GWL_NRDC+GWL_TPDC','Ocorrencia + Filial DC + Emit DC + Serie DC + Numero DC','Ocurrencia + Sucursal DC + Emisor DC + Serie DC + Numero DC','Occurrence + Branch DC + Issuer DC + C.D.Series + DC Nmb','S','','','S'} )
aAdd( aSIX, {'GWL','2','GWL_FILIAL+GWL_NRDC+GWL_FILDC+GWL_EMITDC+GWL_SERDC+GWL_TPDC+GWL_NROCO','Numero DC + Filial DC + Emit DC + Serie DC + Ocorrencia','Numero DC + Sucursal DC + Emisor DC + Serie DC + Ocurrencia','DC Nmb + Branch DC + Issuer DC + C.D.Series + Occurrence','S','','DC','S'} )
//
// Tabela GWN
//
aAdd( aSIX, {'GWN','1','GWN_FILIAL+GWN_NRROM','Nr Romaneio','Nr Lista Emb','Manifest Nr','S','','PK','S'} )
aAdd( aSIX, {'GWN','2','GWN_FILIAL+GWN_CDTRP+GWN_SIT','Transp + Situacao','Transp + Situacion','Carrier + Situation','S','','TRANSP','S'} )
aAdd( aSIX, {'GWN','3','GWN_FILIAL+DTOS(GWN_DTIMPL)','Data Criacao','Fecha Creac.','Creation Dt','S','','DATA CRIAC','S'} )
aAdd( aSIX, {'GWN','4','GWN_FILIAL+DTOS(GWN_DTSAI)','Dt Said/Entr','Fc Salid/Ent','Outf/Inf Dt','S','','DT SAI/ENT','S'} )
aAdd( aSIX, {'GWN','5','GWN_FILIAL+GWN_CDTPOP','Tipo Oper','Tipo Oper','Oper Type','S','','TIPOPER','S'} )
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( "SIX", .T. )
		lDelInd := .F.
		cTexto += "อndice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
	Else
		lAlt := .F.
		RecLock( "SIX", .F. )
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
		aAdd( aArqUpd, aSIX[nI][1] )

		If lAlt
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
			cTexto += "อndice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
		EndIf

		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ

		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		EndIf

	EndIf

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( "Atualizando ํndices..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  16/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo GUM_CTACTB
//
aAdd( aSX7, {'GUM_CTACTB','001','Posicione("GUE",1,xFilial("GUE")+M->GUM_CTACTB,"GUE_TITULO")','GUM_DSCTCB','P','N','',0,'','S',''} )
//
// Campo GV8_CDDEST
//
aAdd( aSX7, {'GV8_CDDEST','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GV8_CDDEST,"GU3_NMEMIT")','GV8_NMDEST','P','N','',0,'','S',''} )
//
// Campo GV8_CDPADS
//
aAdd( aSX7, {'GV8_CDPADS','001','POSICIONE("SYA",1,XFILIAL("SYA")+M->GV8_CDPADS,"YA_DESCR")','GV8_DSPADS','P','','',0,'','S',''} )
//
// Campo GV8_CDPAOR
//
aAdd( aSX7, {'GV8_CDPAOR','001','POSICIONE("SYA",1,XFILIAL("SYA")+M->GV8_CDPAOR,"YA_DESCR")','GV8_DSPAOR','P','','',0,'','S',''} )
//
// Campo GV8_CDREM
//
aAdd( aSX7, {'GV8_CDREM','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GV8_CDREM,"GU3_NMEMIT")','GV8_NMREM','P','N','',0,'','S',''} )
//
// Campo GV8_NRCIDS
//
aAdd( aSX7, {'GV8_NRCIDS','001','POSICIONE("GU7",1,XFILIAL("GU7")+M->GV8_NRCIDS,"GU7_NMCID")','GV8_DSCIDS','P','','',0,'','S',''} )
//
// Campo GV8_NRCIOR
//
aAdd( aSX7, {'GV8_NRCIOR','001','POSICIONE("GU7",1,XFILIAL("GU7")+M->GV8_NRCIOR,"GU7_NMCID")','GV8_DSCIOR','P','','',0,'','S',''} )
//
// Campo GV8_NRREDS
//
aAdd( aSX7, {'GV8_NRREDS','001','POSICIONE("GU9",1,XFILIAL("GU9")+M->GV8_NRREDS,"GU9_NMREG")','GV8_DSREDS','P','','',0,'','S',''} )
//
// Campo GV8_NRREOR
//
aAdd( aSX7, {'GV8_NRREOR','001','POSICIONE("GU9",1,XFILIAL("GU9")+M->GV8_NRREOR,"GU9_NMREG")','GV8_DSREOR','P','','',0,'','S',''} )
//
// Campo GW1_CDDEST
//
aAdd( aSX7, {'GW1_CDDEST','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW1_CDDEST,"GU3_NMEMIT")','GW1_NMDEST','P','N','',0,'','S',''} )
//
// Campo GW1_CDREM
//
aAdd( aSX7, {'GW1_CDREM','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW1_CDREM,"GU3_NMEMIT")','GW1_NMREM','P','N','',0,'','S',''} )
//
// Campo GW1_EMISDC
//
aAdd( aSX7, {'GW1_EMISDC','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW1_EMISDC,"GU3_NMEMIT")','GW1_NMEMIS','P','N','',0,'','S',''} )
//
// Campo GW1_ENTNRC
//
aAdd( aSX7, {'GW1_ENTNRC','001','POSICIONE("GU7",1,XFILIAL("GU7")+M->GW1_ENTNRC,"GU7_NMCID")','GW1_ENTCID','P','N','',0,'','S',''} )
aAdd( aSX7, {'GW1_ENTNRC','002','POSICIONE("GU7",1,XFILIAL("GU7")+M->GW1_ENTNRC,"GU7_CDUF")','GW1_ENTUF','P','N','',0,'','S',''} )
//
// Campo GW6_EMIFAT
//
aAdd( aSX7, {'GW6_EMIFAT','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW6_EMIFAT,"GU3_NMEMIT")','GW6_NMEMIT','P','N','',0,'','S',''} )
//
// Campo GWF_CIDDES
//
aAdd( aSX7, {'GWF_CIDDES','001','Posicione("GU7",1,xFilial("GU7")+M->GWF_CIDDES,"GU7_NMCID")','GWF_NMCIDE','P','N','',0,'','S',''} )
//
// Campo GWF_CIDORI
//
aAdd( aSX7, {'GWF_CIDORI','001','Posicione("GU7",1,xFilial("GU7")+M->GWF_CIDORI,"GU7_NMCID")','GWF_NMCIOR','P','N','',0,'','S',''} )
//
// Campo GWF_EMIDES
//
aAdd( aSX7, {'GWF_EMIDES','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_EMIDES,"GU3_NMEMIT")','GWF_NMDEST','P','N','',0,'','S',''} )
//
// Campo GWF_EMIPAG
//
aAdd( aSX7, {'GWF_EMIPAG','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_EMIPAG,"GU3_NMEMIT")','GWF_NMPAG','P','N','',0,'','S',''} )
//
// Campo GWF_EMIRED
//
aAdd( aSX7, {'GWF_EMIRED','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_EMIRED,"GU3_NMEMIT")','GWF_NMRED','P','N','',0,'','S',''} )
//
// Campo GWF_EMIREM
//
aAdd( aSX7, {'GWF_EMIREM','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_EMIREM,"GU3_NMEMIT")','GWF_NMREM','P','N','',0,'','S',''} )
//
// Campo GWF_TRANSP
//
aAdd( aSX7, {'GWF_TRANSP','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_TRANSP,"GU3_NMEMIT")','GWF_NMTRP','P','N','',0,'','S',''} )
//
// Campo GWN_CDCLFR
//
aAdd( aSX7, {'GWN_CDCLFR','001','POSICIONE("GUB",1,XFILIAL("GUB")+M->GWN_CDCLFR,"GUB_DSCLFR")','GWN_DSCLFR','P','N','',0,'','S',''} )
//
// Campo GWN_CDMTR
//
aAdd( aSX7, {'GWN_CDMTR','001','POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR,"GUU_NMMTR")','GWN_NMMTR','P','N','',0,'','S',''} )
//
// Campo GWN_CDMTR2
//
aAdd( aSX7, {'GWN_CDMTR2','001','POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR2,"GUU_NMMTR")','GWN_NMMTR2','P','N','',0,'','S',''} )
//
// Campo GWN_CDTRP
//
aAdd( aSX7, {'GWN_CDTRP','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GWN_CDTRP,"GU3_NMEMIT")','GWN_DSTRP','P','N','',0,'','S',''} )
//
// Campo GWN_NRCIDD
//
aAdd( aSX7, {'GWN_NRCIDD','001','Posicione("GU7",1,xFilial("GU7")+M->GWN_NRCIDD,"GU7_NMCID")','GWN_NMCIDD','P','N','',0,'','S',''} )
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi incluํdo o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .T. )
		For nJ := 1 To Len( aSX7[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

	EndIf
	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ TOTVS Protheus     บ Data ณ  16/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXA - Pastas        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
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

cTexto  += "Inicio da Atualizacao" + " SXA" + CRLF + CRLF

aEstrut := { "XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Tabela GW1
//
aAdd( aSXA, {'GW1','1','GERAL','GENERAL','GENERAL','S'} )
aAdd( aSXA, {'GW1','2','Complementar','Complemento','Complement','S'} )
//
// Tabela GW6
//
aAdd( aSXA, {'GW6','1','Principal','Principal','Main','S'} )
aAdd( aSXA, {'GW6','2','Outros','Otros','Other','S'} )
//
// Tabela GWF
//
aAdd( aSXA, {'GWF','1','Geral','General','General','S'} )
aAdd( aSXA, {'GWF','2','Impostos','Impuestos','Taxes','S'} )
aAdd( aSXA, {'GWF','3','Diversos','Diversos','Sundry','S'} )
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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  16/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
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
