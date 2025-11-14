#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11520 บ Autor ณ TOTVS Protheus     บ Data ณ  06/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11520   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GFE11520( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11520", "Aguarde, atualizando ...", .F. )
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
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11520" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11520" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  06/03/2012 บฑฑ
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11520", @cTexto)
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
			
			GFEUMANATU("U_GFE11520")
			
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
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  06/03/2012 บฑฑ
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
// Tabela GU8
//
aAdd( aSX3, {'GU8','01','GU8_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GU8','02','GU8_CDVEIC','C',16,0,'Cod Veiculo','Cod Vehiculo','Vehicle Cd','Codigo do Veiculo','Codigo del Vehiculo','Vehicle Code','@!','ExistChav("GU8")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','INCLUI','','','','S'} )
aAdd( aSX3, {'GU8','03','GU8_CDTPVC','C',10,0,'Tipo Veiculo','Tip Vehiculo','Vehicle Type','Tipo de Veiculo','Tipo de Vehiculo','Tp of Vehicle','@!','GFEExistC(' + DUPLAS  + 'GV3' + DUPLAS  + ',1,FwFldGet(' + DUPLAS  + 'GU8_CDTPVC' + DUPLAS  + '),' + DUPLAS  + 'GV3->GV3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GV3',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','GFEA046WIF()','','','','S'} )
aAdd( aSX3, {'GU8','04','GU8_PLACA','C',8,0,'Placa','Matricula','Plate','Placa do Veiculo','Matricula del Vehiculo','Vehicle Plate','@R XXX-9999','ExistChav("GU8",M->GU8_PLACA,2)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','GFEA046WIF()','','','','S'} )
aAdd( aSX3, {'GU8','05','GU8_UFPLAC','C',2,0,'UF Placa','UF Matricul','Plate State','UF da Placa','UF de la Matricula','Plate State','@!','VAZIO().OR.ExistCpo("SX5","12"+M->GU8_UFPLACA)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','GFEA046WIF()','','010','','S'} )
aAdd( aSX3, {'GU8','06','GU8_CDPROP','C',14,0,'Proprietแrio','Propietario','Owner','Transp proprietแrio','Transp propietario','Owner Transp.','@!','VAZIO().OR.GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',1,FwFldGet(' + DUPLAS  + 'GU8_CDPROP' + DUPLAS  + '),' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '.AND.(GU3->GU3_AUTON==' + SIMPLES + '1' + SIMPLES + '.OR.GU3->GU3_TRANSP==' + SIMPLES + '1' + SIMPLES + ')' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(150) + Chr(192),'','S','','S','A','R','','','','','','','GFEA046WIF()','','052','','S'} )
aAdd( aSX3, {'GU8','07','GU8_NMPROP','C',80,0,'Nome Prop','Nombre Prop','Owner Name','Nome do proprietario','Nombre del propietario','Owner Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'POSICIONE("GU3",1,XFILIAL("GU3")+M->GU8_CDPROP,"GU3_NMEMIT")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GU8->GU8_CDPROP,"GU3_NMEMIT")','059','','S'} )
aAdd( aSX3, {'GU8','08','GU8_TPPROP','C',1,0,'Tipo Prop','Tipo Prop','Owner Type','Tipo de proprietario','Tipo de propietario','Type of Owner','@!','GFEA046RTP()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','1=Terceiro;2=Proprio;3=Alugado;4=Outros','1=Tercero;2=Propio;3=Arrendado;4=Otros','1=Third Party;2=Own;3=Rented;4=Others','','GFEA046WIF()','','','','S'} )
aAdd( aSX3, {'GU8','09','GU8_TPACES','C',1,0,'Tipo Acesso','Tipo Acceso','Access Type','Tipo de Acesso','Tipo de Acceso','Access Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','1=Sem restricoes;2=Sob permissao;3=Suspenso;4=Nao permitido','1=Sin restricciones;2=Con permiso;3=Suspendido;4=No permitido','1=No restriction;2=Permission req.;3=Suspended;4=Not allowed','','','"1"','','','S'} )
aAdd( aSX3, {'GU8','10','GU8_SIT','C',1,0,'Situacao','Situacion','Situation','Situacao','Situacion','Situation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','1=Ativo;2=Inativo','1=Activo;2=Inactivo','1=Active;2=Inactive','','ALTERA .AND. GFEA046WIF()','"1"','','','S'} )
aAdd( aSX3, {'GU8','11','GU8_DSSIT','C',50,0,'Desc Situac','Desc Situac','Status Desc.','Descricao da situacao','Descripcion de situacion','Status description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','GFEA046WIF()','','','','S'} )
aAdd( aSX3, {'GU8','12','GU8_DTIMPL','D',8,0,'Dt Cadastro','Fc Registro','Registr. Dt','Data do cadastro','Fecha del Registro','Registration Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','GFEA046WIF()','','','','S'} )
aAdd( aSX3, {'GU8','13','GU8_DTSIT','D',8,0,'Dt Situacao','Fc Situacion','Situation Dt','Data da situacao','Fecha de la situacion','Situation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','GFEA046WIF()','','','','S'} )
aAdd( aSX3, {'GU8','14','GU8_ALTUR','N',5,2,'Altura','Altura','Hight','Altura do veiculo (m)','Altura del vehiculo (m)','Vehicle Hight (m)','@E 99.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GU8','15','GU8_LARGUR','N',5,2,'Largura','Ancho','Width','Largura do veiculo (m)','Ancho del vehiculo (m)','Vehicle width (m)','@E 99.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GU8','16','GU8_COMPRI','N',5,2,'Comprimento','Longitud','Veh.Length','Comprimento veiculo (m)','Longitud vehiculo (m)','Vehicle Length (m)','@E 99.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GU8','17','GU8_VOLUT','N',6,2,'Volume ฺtil','Volum Util','Usf.Vol.','Volume ฺtil (m3)','Volumen Util (m3)','Usef.Volume (m3)','@E 999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GU8','18','GU8_CARGUT','N',9,2,'Carga ฺtil','Carga Util','Usf.Cargo','Carga ฺtil (kg)','Carga Util (kg)','Usef.Cargo (Kg.)','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GU8','19','GU8_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
//
// Tabela GUU
//
aAdd( aSX3, {'GUU','01','GUU_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GUU','02','GUU_CDMTR','C',6,0,'Cod Mot/Ajud','Cod Con/Ayud','Driv/Assist','Codigo Motorista/Ajudante','Codigo Conductor/Ayudante','Driver/Assistant Code','@!','ExistChav("GUU")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("GUU","GUU_CDMTR")','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','GETSXENUM("GUU","GUU_CDMTR")','054','','S'} )
aAdd( aSX3, {'GUU','03','GUU_NMMTR','C',50,0,'Nome','Nombre','Name','Nome Completo','Nombre Completo','Full Name','@!','NAOVAZIO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUU','04','GUU_PSEUD','C',20,0,'Pseud/Apelid','Seudo/Apodo','Pseud/Nickn','Pseudonimo ou Apelido','Seudonimo o Apodo','Pseudonym or Nickname','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUU','05','GUU_TPMTR','C',1,0,'Tipo','Tipo','Type','Tipo','Tipo','Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Motorista;2=Ajudante','1=Conductor;2=Ayudante','1=Driver;2=Assistant','','','"1"','','','S'} )
aAdd( aSX3, {'GUU','06','GUU_IDFED','C',14,0,'CPF','RFC','CPF','CPF','RFC','CPF','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUU','07','GUU_RG','C',15,0,'RG','DNI','RG','RG','DNI','RG','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUU','08','GUU_ORGEXP','C',6,0,'Orgao Exped','Organo Exped','Iss. Agency','Orgao Expedidor do RG','Organo Expedidor del RG','RG Issuer Agency','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUU','09','GUU_CDTRP','C',14,0,'Transp','Transp','Carrier','Transportador','Transportador','Carrier','@!','ALLTRIM(M->GUU_CDTRP)==' + DUPLAS  + '' + DUPLAS  + '.OR.GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,M->GUU_CDTRP,' + DUPLAS  + 'GU3->GU3_SIT=' + SIMPLES + '1' + SIMPLES + '.AND.(GU3->GU3_TRANSP==' + SIMPLES + '1' + SIMPLES + '.OR.GU3->GU3_AUTON==' + SIMPLES + '1' + SIMPLES + ')' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GUU','10','GUU_NMTRP','C',80,0,'Nome Transp','Nom Transp','Carrier Name','Nome do Transportador','Nombre de Transportador','Carrier Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'POSICIONE("GU3",1,XFILIAL("GU3")+M->GUU_CDTRP,"GU3_NMEMIT")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GUU->GUU_CDTRP,"GU3_NMEMIT")','059','','S'} )
aAdd( aSX3, {'GUU','11','GUU_SIT','C',1,0,'Sit Mot/Ajud','Sit Mot/Ayud','Driv/Assist','Situacao Motorista/Ajud','Situacion Conductor/Ayuda','Situation Driver/Assistan','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Ativo;2=Inativo;3=Entr Proib','1=Activo;2=Inactivo;3=Entr Prohib','1=Active;2=Inactive;3=Forb. Entr.','','ALTERA','"1"','','','S'} )
aAdd( aSX3, {'GUU','12','GUU_DTSIT','D',8,0,'Dt Situacao','Fc Situacion','Situation Dt','Data da Situacao','Fecha de Situacion','Situation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUU','13','GUU_DSSIT','C',150,0,'Mot Situacao','Mot Situacio','Situat Reas','Motivo da Situacao','Motivo de la Situacion','Status Reason','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GUU','14','GUU_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
//
// Tabela GWN
//
aAdd( aSX3, {'GWN','08','GWN_CDMTR','C',6,0,'Motorista','Conductor','Driver','Codigo do Motorista','Codigo del Conductor','Driver Code','@!','GFEA50RLMT(M->GWN_CDMTR, M->GWN_CDMTR2,"1",.F.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUU',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','054','','S'} )
aAdd( aSX3, {'GWN','10','GWN_CDMTR2','C',6,0,'Motorista 2','Conductor 2','Driver 2','Codigo Motorista 2','Codigo Conductor 2','Driver 2 Cd','@!','GFEA50RLMT(M->GWN_CDMTR, M->GWN_CDMTR2,"2",.F.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUU',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','054','','S'} )
aAdd( aSX3, {'GWN','11','GWN_NMMTR2','C',50,0,'Nm Motoris 2','Nm conduct 2','Driv 2 Nm','Nome do Motorista 2','Nombre de Conductor 2','Driver 2 Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR2,"GUU_NMMTR"),"")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GUU",1,XFILIAL("GUU")+GWN->GWN_CDMTR2,"GUU_NMMTR")','','','S'} )
aAdd( aSX3, {'GWN','13','GWN_PLACAD','C',8,0,'Placa Diant','Matric VDela','Front Lic.Pl','Placa Veiculo Dianteiro','Matricula Vehiculo Delant','Front Licence Plate','@R XXX-9999','GFEA50PLC(M->GWN_PLACAD, M->GWN_PLACAT, M->GWN_PLACAM, "D",.F.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8RPL',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','14','GWN_PLACAT','C',8,0,'Placa Trasei','Matric VTras','Rear Lic.Pl','Placa Veiculo Traseiro','Matricul Vehiculo Trasero','Rear Licence Plate','@R XXX-9999','GFEA50PLC(M->GWN_PLACAD, M->GWN_PLACAT, M->GWN_PLACAM, "T",.F.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8RPL',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWN','15','GWN_PLACAM','C',8,0,'Placa Meio','Matric. VMed','Interm.Lic.P','Placa Veiculo do Meio','Matricula Vehiculo Medio','Intermediate Lic.Plate','@R XXX-9999','GFEA50PLC(M->GWN_PLACAD, M->GWN_PLACAT, M->GWN_PLACAM, "M",.F.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8RPL',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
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
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  06/03/2012 บฑฑ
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
// Consulta GU8
//
aAdd( aSXB, {'GU8','1','01','DB','Veiculos','Vehiculos','Vehicles','GU8'} )
aAdd( aSXB, {'GU8','2','01','01','Cod Veiculo','Cod Vehiculo','Vehicle Cd','PK'} )
aAdd( aSXB, {'GU8','4','01','01','Cod Veiculo','Cod Vehiculo','Vehicle Cd','GU8_CDVEIC'} )
aAdd( aSXB, {'GU8','4','01','02','Placa','Matricula','Plate','GU8_PLACA'} )
aAdd( aSXB, {'GU8','4','01','03','Proprietario','Propietario','Owner','GU8_CDPROP'} )
aAdd( aSXB, {'GU8','4','01','04','Situacao','Situacion','Status','GU8_SIT'} )
aAdd( aSXB, {'GU8','5','01','','','','','GU8->GU8_CDVEIC'} )
aAdd( aSXB, {'GU8','6','01','','','','','GU8->GU8_SIT=="1"'} )
//
// Consulta GU8FIL
//
aAdd( aSXB, {'GU8FIL','1','01','DB','Placas','Placas','Placas','GU8'} )
aAdd( aSXB, {'GU8FIL','2','01','02','Placa','Matricula','Plate','PLACA'} )
aAdd( aSXB, {'GU8FIL','4','01','01','Placa','Matricula','Plate','GU8_PLACA'} )
aAdd( aSXB, {'GU8FIL','4','01','02','Cod Veiculo','Cod Vehiculo','Vehicle Cd','GU8_CDVEIC'} )
aAdd( aSXB, {'GU8FIL','4','01','03','Tipo Veiculo','Tip Vehiculo','Vehicle Type','GU8_CDTPVC'} )
aAdd( aSXB, {'GU8FIL','5','01','','','','','GU8->GU8_PLACA'} )
aAdd( aSXB, {'GU8FIL','6','01','','','','','GFEA50TPLP()'} )
//
// Consulta GU8PLC
//
aAdd( aSXB, {'GU8PLC','1','01','DB','Veํculo (placa)','Vehiculo (placa)','Vehicle (Plate)','GU8'} )
aAdd( aSXB, {'GU8PLC','2','01','02','Placa','Placa','Plate',''} )
aAdd( aSXB, {'GU8PLC','4','01','01','Placa','Placa','Plate','GU8_PLACA'} )
aAdd( aSXB, {'GU8PLC','4','01','02','Cod Veiculo','Cod Vehiculo','Vehicle Code','GU8_CDVEIC'} )
aAdd( aSXB, {'GU8PLC','4','01','03','Proprietแrio','Propietario','Owner','GU8_CDPROP'} )
aAdd( aSXB, {'GU8PLC','4','01','04','Nome Proprietแrio','Nombre Propietario','Owner Name','POSICIONE("GU3",1,XFILIAL("GU3")+GU8->GU8_CDPROP,"GU3_NMEMIT")'} )
aAdd( aSXB, {'GU8PLC','4','01','05','Carga ฺtil','Carga Util','Useful Load','GU8_CARGUT'} )
aAdd( aSXB, {'GU8PLC','4','01','06','Volume ฺtil','Volumen Util','Useful Volum','GU8_VOLUT'} )
aAdd( aSXB, {'GU8PLC','5','01','','','','','GU8->GU8_PLACA'} )
aAdd( aSXB, {'GU8PLC','6','01','','','','','GU8->GU8_SIT=="1"'} )
//
// Consulta GU8RPL
//
aAdd( aSXB, {'GU8RPL','1','01','DB','Veํculos Proprietar','Vehiculos Propiet.','Own.Vehicles','GU8'} )
aAdd( aSXB, {'GU8RPL','2','01','02','GU8_FILIAL + GU8_PLA','GU8_FILIAL + GU8_PLA','GU8_FILIAL + GU8_PLA',''} )
aAdd( aSXB, {'GU8RPL','4','01','01','Placa','Placa','Plate','GU8_PLACA'} )
aAdd( aSXB, {'GU8RPL','4','01','02','Cod Veํculo','Cod. vehiculo','Vehicle Code','GU8_CDVEIC'} )
aAdd( aSXB, {'GU8RPL','4','01','03','Cod Proprietแrio','Cod. propietario','Owner Code','GU8_CDPROP'} )
aAdd( aSXB, {'GU8RPL','4','01','04','Nome Proprietแrio','Nombre propietario','Owner Name','POSICIONE("GU3",1,XFILIAL("GU3")+GU8->GU8_CDPROP,"GU3_NMEMIT")'} )
aAdd( aSXB, {'GU8RPL','4','01','05','Carga ฺtil','Carga util','Useful Load','GU8_CARGUT'} )
aAdd( aSXB, {'GU8RPL','4','01','06','Volume ฺtil','Volumen util','Useful Volume','GU8_VOLUT'} )
aAdd( aSXB, {'GU8RPL','5','01','','','','','GU8->GU8_PLACA'} )
aAdd( aSXB, {'GU8RPL','6','01','','','','','GFEA50TRPL()'} )
//
// Consulta GUU
//
aAdd( aSXB, {'GUU','1','01','DB','MOTORISTAS/AJUDANTES','CONDUCTORES/AYUD.','DRIVERS/HELPERS','GUU'} )
aAdd( aSXB, {'GUU','2','01','01','Cod Mot/Ajud','Cod Cond/Ayud','Reas/Help Cd','PK'} )
aAdd( aSXB, {'GUU','2','02','02','Cpf','CPF','CPF','CPF'} )
aAdd( aSXB, {'GUU','2','03','03','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GUU','2','04','04','Pseud/Apelid','Seud/Apodo','Psed/Nick Name','APELIDO'} )
aAdd( aSXB, {'GUU','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GUU','4','01','01','Cod Mot/Ajud','Cod Con/Ayud','Reas/Help Cd','GUU_CDMTR'} )
aAdd( aSXB, {'GUU','4','01','02','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUU','4','01','03','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUU','4','01','04','Pseud/Apelid','Seud/Apodo','Pseu/Nick name','GUU_PSEUD'} )
aAdd( aSXB, {'GUU','4','01','05','CPF','CPF','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUU','4','01','06','Situacao','Situacion','Status','GUU_SIT'} )
aAdd( aSXB, {'GUU','4','02','01','CPF','CPF','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUU','4','02','02','Cod Mot/Ajud','Cod Cond/Ayud','Reas/Help Cd','GUU_CDMTR'} )
aAdd( aSXB, {'GUU','4','02','03','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUU','4','02','04','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUU','4','02','05','Pseud/Apelid','Seud/Apodo','Pseud/Nick name','GUU_PSEUD'} )
aAdd( aSXB, {'GUU','4','02','06','Situacao','Situacion','Status','GUU_SIT'} )
aAdd( aSXB, {'GUU','4','03','01','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUU','4','03','02','Cod Mot/Ajud','Cod Cond/Ayud','Readon/Help Cd','GUU_CDMTR'} )
aAdd( aSXB, {'GUU','4','03','03','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUU','4','03','04','Pseud/Apelid','Seud/Apodo','Pseud/Nick Name','GUU_PSEUD'} )
aAdd( aSXB, {'GUU','4','03','05','CPF','CPF','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUU','4','03','06','Situacao','Situacion','Status','GUU_SIT'} )
aAdd( aSXB, {'GUU','4','04','01','Pseud/Apelid','Pseud/Apelid','Pseud/Nick name','GUU_PSEUD'} )
aAdd( aSXB, {'GUU','4','04','02','Cod Mot/Ajud','Cod Cond/Ayud','Reason/Help Cd','GUU_CDMTR'} )
aAdd( aSXB, {'GUU','4','04','03','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUU','4','04','04','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUU','4','04','05','CPF','CPF','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUU','4','04','06','Situacao','Situacion','Status','GUU_SIT'} )
aAdd( aSXB, {'GUU','5','01','','','','','GUU->GUU_CDMTR'} )
aAdd( aSXB, {'GUU','6','01','','','','','GUU->GUU_SIT=="1"'} )
//
// Consulta GUUTRP
//
aAdd( aSXB, {'GUUTRP','1','01','DB','Motor./Ajud. Transp.','Motor./Ajud. Transp.','Motor./Ajud. Transp.','GUU'} )
aAdd( aSXB, {'GUUTRP','2','01','01','Cod Mot/Ajud','Cod Con/Ayud','Driv/Assist','PK'} )
aAdd( aSXB, {'GUUTRP','2','02','02','Cpf','Rfc','Cpf','CPF'} )
aAdd( aSXB, {'GUUTRP','2','03','03','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GUUTRP','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'GUUTRP','4','01','01','Cod Mot/Ajud','Cod Con/Ayud','Driv/Assist','GUU_CDMTR'} )
aAdd( aSXB, {'GUUTRP','4','01','02','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUUTRP','4','01','03','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUUTRP','4','01','04','CPF','RFC','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUUTRP','4','01','05','Sit Mot/Ajud','Sit Mot/Ayud','Driv/Assist','GUU_SIT'} )
aAdd( aSXB, {'GUUTRP','4','02','01','CPF','RFC','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUUTRP','4','02','02','Cod Mot/Ajud','Cod Con/Ayud','Driv/Assist','GUU_CDMTR'} )
aAdd( aSXB, {'GUUTRP','4','02','03','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUUTRP','4','02','04','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUUTRP','4','02','05','Sit Mot/Ajud','Sit Mot/Ayud','Driv/Assist','GUU_SIT'} )
aAdd( aSXB, {'GUUTRP','4','03','01','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUUTRP','4','03','02','Cod Mot/Ajud','Cod Con/Ayud','Driv/Assist','GUU_CDMTR'} )
aAdd( aSXB, {'GUUTRP','4','03','03','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUUTRP','4','03','04','CPF','RFC','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUUTRP','4','03','05','Sit Mot/Ajud','Sit Mot/Ayud','Driv/Assist','GUU_SIT'} )
aAdd( aSXB, {'GUUTRP','5','01','','','','','GUU->GUU_CDMTR'} )
aAdd( aSXB, {'GUUTRP','6','01','','','','','GUU->GUU_SIT == "1" .And. (Posicione("GWN",1,xfilial("GWN")+MV_PAR01,"GWN_CDTRP")==GUU->GUU_CDTRP .Or. Empty(Posicione("GWN",1,xfilial("GWN")+MV_PAR01,"GWN_CDTRP")))'} )
//
// Consulta GWN
//
aAdd( aSXB, {'GWN','1','01','DB','Romaneios de Carga','Romaneios de Carga','Romaneios de Carga','GWN'} )
aAdd( aSXB, {'GWN','2','01','01','Nr Romaneio','Nr Lista Emb','Manifest Nr','PK'} )
aAdd( aSXB, {'GWN','4','01','01','Nr Romaneio','Nr Lista Emb','Manifest Nr','GWN_NRROM'} )
aAdd( aSXB, {'GWN','4','01','02','Transp','Transp','Carrier','GWN_CDTRP'} )
aAdd( aSXB, {'GWN','4','01','03','Nome Transp','Transp nombre','Transp Name','POSICIONE("GU3",1,XFILIAL("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")'} )
aAdd( aSXB, {'GWN','4','01','04','Situacao','Situacion','Situation','GWN_SIT'} )
aAdd( aSXB, {'GWN','5','01','','','','','GWN->GWN_NRROM'} )
aAdd( aSXB, {'GWN','6','01','','','','','GWN->GWN_SIT=="1" .OR. GWN->GWN_SIT=="2"'} )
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
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  06/03/2012 บฑฑ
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
			 "X1_DEFSPA1", "X1_DEFENG1", "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", "X1_VAR03"  , ;
			 "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_VAR04"  , "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", ;
			 "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", "X1_DEFENG5", "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , ;
			 "X1_HELP"   , "X1_PICTURE", "X1_IDFIL" }


//
// Perguntas GFEA052
//
aAdd( aSX1, {'GFEA052','01','Romaneio ?','ฟDe Lista de Embarque ?','From Packlist ?','MV_CH0','C',8,0,0,'G','NaoVazio() .And. ExistCpo("GWN",MV_PAR01,1)','MV_PAR01','','','','','','','','','','','','','','','','','','','','GWN','S','','','',''} )
aAdd( aSX1, {'GFEA052','02','Motorista 1 ?','','','MV_CH0','C',6,0,0,'G','GFEA50RLMT(MV_PAR02, MV_PAR03,"1", .T.)','MV_PAR02','','','','','','','','','','','','','','','','','','','','GUUTRP','S','','','',''} )
aAdd( aSX1, {'GFEA052','03','Motorista 2 ?','','','MV_CH0','C',6,0,0,'G','GFEA50RLMT(MV_PAR02, MV_PAR03,"2", .T.)','MV_PAR03','','','','','','','','','','','','','','','','','','','','GUUTRP','S','','','',''} )
aAdd( aSX1, {'GFEA052','04','Placa Dianteira ?','','','MV_CH0','C',8,0,0,'G','GFEA50PLC(MV_PAR04, MV_PAR05, MV_PAR06, "D", .T.)','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU8FIL','S','','','',''} )
aAdd( aSX1, {'GFEA052','05','Placa Traseira ?','','','MV_CH0','C',8,0,0,'G','GFEA50PLC(MV_PAR04, MV_PAR05, MV_PAR06, "T", .T.)','MV_PAR05','','','','','','','','','','','','','','','','','','','','GU8FIL','S','','','',''} )
aAdd( aSX1, {'GFEA052','06','Placa Meio ?','','','MV_CH0','C',8,0,0,'G','GFEA50PLC(MV_PAR04, MV_PAR05, MV_PAR06, "M", .T.)','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU8FIL','','','','',''} )
aAdd( aSX1, {'GFEA052','07','Data Saํda ?','ฟFecha Salida ?','Date of Exit ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA052','08','Horแrio Saํda ?','ฟHorario Salida ?','Time of Exit ?','MV_CH0','C',4,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA052','09','Reimpressใo ?','ฟReimprime ?','Reprint ?','MV_CH0','C',1,0,1,'C','','MV_PAR09','Sim','Si','Yes','','Nใo','No','No','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA052','10','Tipo Impressใo ?','ฟTipo de Impresi๓n ?','Type of Print ?','MV_CH1','C',1,0,2,'C','','MV_PAR10','Pr้via','Previa','Previous','','Oficial','Oficial','Official','','','','','','','','','','','','','','','','','',''} )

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  06/03/2012 บฑฑ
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
