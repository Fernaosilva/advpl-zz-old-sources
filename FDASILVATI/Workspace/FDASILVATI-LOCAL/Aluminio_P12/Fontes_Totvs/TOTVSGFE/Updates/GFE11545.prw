#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11545 บ Autor ณ TOTVS Protheus     บ Data ณ  13/07/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11545   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11545( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11545", "Aguarde, atualizando ...", .F. )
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
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11545" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11545" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  13/07/2012 บฑฑ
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

			If !lMan .And. !GFEUMANCAD("U_GFE11545", @cTexto)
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
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			GFEUMANATU("U_GFE11545")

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
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  13/07/2012 บฑฑ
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

dbSelectArea("SX3")
SX3->( dbSetOrder(2) )
If SX3->( dbSeek("GW8_TRIBC") )
	
	RecLock("SX3", .F.)
		dbDelete()
	SX3->( MsUnlock() )
	
EndIf

//
// Tabela GW3
//
aAdd( aSX3, {'GW3','01','GW3_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(146) + Chr(192),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GW3','02','GW3_CDESP','C',5,0,'Especie','Especie','Type','Especie de documento','Especie de documento','Type of Document','@!','GFEExistC(' + DUPLAS  + 'GVT' + DUPLAS  + ',,,' + DUPLAS  + 'GVT->GVT_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GVTFRT',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW3','03','GW3_EMISDF','C',14,0,'Emissor','Emisor','Issuer','Emissor do Documento','Emisor del Documento','Issuer of Document','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + ' .AND. GU3->GU3_TRANSP==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','inclui','','052','1','S'} )
aAdd( aSX3, {'GW3','04','GW3_NMEMIS','C',80,0,'Nome Emissor','Nombr Emisor','Issuer Name','Nome do emissor','Nombre del emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_EMISDF,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_EMISDF,"GU3_NMEMIT")','059','1','S'} )
aAdd( aSX3, {'GW3','05','GW3_SERDF','C',5,0,'Serie','Serie','Series','Serie do Documento','Serie de Documento','Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','01',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW3','06','GW3_NRDF','C',16,0,'Nr Documento','Nr Documento','Document Nm','Numero do Documento','Numero de Documento','Document Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW3','07','GW3_DTEMIS','D',8,0,'Dt Emissao','Fc Emision','Issue Dt','Data de Emissao','Fecha de Emision','Issue Date','','FwFldGet("GW3_DTEMIS") <= dDataBase',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW3','08','GW3_TPDF','C',1,0,'Tipo','Tipo','Type','Tipo do documento','Tipo de documento','Type of Document','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Normal;2=Complementar Valor;3=Complementar Imposto;4=Reentrega;5=Devolucao;6=Redespacho;7=Servico','1=Normal;2=Complementa Valor;3=Complementa Impuesto;4=Reentrega;5=Devolucion;6=Redespacho;7=Servicio','1=Normal;2=Additional Value;3=Additional Tax;4=Redelivery;5=Return;6=Redispatch;7=Service','','','"1"','','1','S'} )
aAdd( aSX3, {'GW3','09','GW3_DTENT','D',8,0,'Data Entrada','Fecha Entrad','Inflow Date','Data de Entrada','Fecha de Entrada','Inflow Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','DDATABASE','','1','S'} )
aAdd( aSX3, {'GW3','10','GW3_CFOP','C',6,0,'CFOP','CFOP','CFOP','CFOP','CFOP','CFPO','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','11','GW3_SIT','C',1,0,'Situacao','Situacion','Status','Situacao','Situacion','Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Recebido;2=Bloqueado;3=Aprov.Sistema;4=Aprov.Usuario','1=Recibido;2=Bloqueado;3=Aprob.Sistema;4=Aprob.Usuario','1=Received;2=Blocked;3=System Approv.;4=User Approv.','','','"1"','','1','S'} )
aAdd( aSX3, {'GW3','12','GW3_USUIMP','C',50,0,'Usuar Entrad','Usuar Entrad','Infl.User','Usuario de Entrada','Usuario de Entrada','Inflow User','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cUserName','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','13','GW3_CDREM','C',14,0,'Remetente','Remitente','Sender','Remetente','Remitente','Sender','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GW3','14','GW3_NMREM','C',80,0,'Nome Remet','Nombre Remet','Sender Name','Nome do remetente','Nombre de remitente','Sender Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDREM,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDREM,"GU3_NMEMIT")','059','1','S'} )
aAdd( aSX3, {'GW3','15','GW3_CDDEST','C',14,0,'Destinatario','Destinatario','Recipient','Codigo do destinatario','Codigo del destinatario','Recipient Code','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GW3','16','GW3_NMDEST','C',80,0,'Nome Dest','Nombr Dest','Dest name','Nome do destinatario','Nombre de destinatario','Recipient Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDDEST,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDDEST,"GU3_NMEMIT")','059','1','S'} )
aAdd( aSX3, {'GW3','17','GW3_VLDF','N',12,2,'Valor Docto','Valor Docto','Doc. Value','Valor do documento frete','Valor del documento flete','Freight Document Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(155) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','18','GW3_TAXAS','N',9,2,'Taxas','Tasas','Fee Value','Valor das Taxas','Valor de las Tasas','Fee Value','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','19','GW3_FRPESO','N',9,2,'Frete Peso','Flete Peso','Weig.Freight','Frete Peso','Flete Peso','Weight Fright','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','20','GW3_FRVAL','N',9,2,'Frete Valor','Flete Valor','Frei. Vl','Frete Valor','Flete Valor','Freight Value','@E 999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','21','GW3_PEDAG','N',9,2,'Vl Pedagio','Vl Peaje','Toll Value','Valor do pedagio','Valor de peaje','Toll value','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','22','GW3_PDGFRT','C',1,0,'Pedag Frete','Peaje Flete','Freight Toll','Pedagio no valor do frete','Peaje en valor de flete','Toll in freight value','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"1"','','1','S'} )
aAdd( aSX3, {'GW3','23','GW3_ICMPDG','C',1,0,'Pedag ICMS','Peaje ICMS','ICMS Toll','Pedagio na Base de ICMS','Peaje en Base de ICMS','ICMS-based Toll','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"2"','','1','S'} )
aAdd( aSX3, {'GW3','24','GW3_PDGPIS','C',1,0,'Pedag PIS/CF','Peaje PIS/CF','PIS/CF Toll','Pedagio base PIS/COFINS','Peaje base PIS/COFINS','PIS/COFINS base toll','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"2"','','1','S'} )
aAdd( aSX3, {'GW3','25','GW3_QTDCS','N',5,0,'Qtde Docto','Ctd Docto','Doc.Amt','Quantidade de Documentos','Cantidad de Documentos','Documents Amount','99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','26','GW3_QTVOL','N',5,0,'Qtde Volumes','Ctd Volumen','Vol.Amt','Quantidade de volumes','Cantidad de volumenes','Amount of volume','99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','27','GW3_VOLUM','N',12,5,'Volume','Volumen','Volume','Volume (m3)','Volumen (m3)','Volume (m3)','@E 999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','28','GW3_PESOR','N',13,5,'Peso','Peso','Weight','Peso (kg)','Peso (kg)','Weight (kg)','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','29','GW3_PESOC','N',13,5,'Peso Cubado','Peso Cubicad','Cubic Weight','Peso Cubado (kg)','Peso Cubicado (kg)','Cubic Weight (kg)','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','30','GW3_VLCARG','N',12,2,'Valor Carga','Valor Carga','Load Value','Valor da Carga','Valor de la Carga','Cargo Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','31','GW3_TPIMP','C',1,0,'Tipo Imposto','Tipo Impuest','Tax Type','Tipo de Imposto','Tipo de Impuesto','Tax Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'If(!Inclui,POSICIONE("GVT",1,XFILIAL("GVT")+GW3->GW3_CDESP,"GVT_TPIMP"),"")','',1,	Chr(214) + Chr(192),'','','','N','V','V','','','1=ICMS;2=ISS','1=ICMS;2=ISS','1=ICMS;2=ISS','','','','','1','S'} )
aAdd( aSX3, {'GW3','32','GW3_TRBIMP','C',1,0,'Tributacao','Tributacion','Taxation','Tipo de Tributacao','Tipo de Tributacion','Type of Taxation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','1=Tributado;2=Isento/Nใo-tributado;3=Subs Tributแria;4=Diferido;5=Reduzido;6=Outros;7=Presumido','1=Tributado;2=Exento/No-tributado;3=Subs Tributaria;4=Diferido;5=Reducido;6=Otros;7=Presumido','1=Taxed;2=Exempted/Not taxed;3=Tax Replacement;4=Differed;5=Reduced;6=Others;7=Presumed','','','"1"','','1','S'} )
aAdd( aSX3, {'GW3','33','GW3_BASIMP','N',12,2,'Base Imposto','Base Impuest','Tax Base','Base de Calculo Imposto','Base de Calculo Impuesto','Tax Calc. Base','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','S','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','34','GW3_PCIMP','N',5,2,'Aliq Imposto','Alic Impuest','Tax Rate','Alํquota Imposto','Alicuota Impuesto','Tax Rate','@E 99.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','S','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','35','GW3_VLIMP','N',9,2,'Vl Imposto','Vl Impuesto','Tax Vl.','Valor do Imposto','Valor de Impuesto','Tax Value','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','36','GW3_IMPRET','N',9,2,'Val Imp Ret','Val Imp Ret','Withh Tax Vl','Valor Imposto Retido','Valor Impuesto Retenido','Withholding Tax Value','@E 999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(148) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','37','GW3_PCRET','N',6,2,'% Imp Retido','% Imp Reted','Withh Tax %','Percentual Imposto Retido','Porcentaje Impuesto Reten','Withholding Tax %','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(192),'','S','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','38','GW3_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','39','GW3_CRDICM','C',1,0,'Cred ICMS','Cred ICMS','ICMS Cred.','Permite Cr้dito de ICMS','Permite Credito de ICMS','Allow ICMS Credit','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Sim;2=Nใo','1=Si;2=No','1=Yes;2=No','','altera','','','1','S'} )
aAdd( aSX3, {'GW3','40','GW3_CTE','C',44,0,'Chave CT-e','Clave CT-e','CT-e Key','Chave do CT-e','Clave de CT-e','CT-e Key','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','41','GW3_MOTBLQ','M',10,0,'Mot Bloqueio','Mot Bloqueo','Block.Reason','Motivo do Bloqueio','Motivo del Bloqueo','Blockage Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','42','GW3_DTBLQ','D',8,0,'Dt Bloqueio','Fch Bloqueo','Blockage Dt','Data do Bloqueio','Fecha del Bloqueo','Blockage Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','43','GW3_USUBLQ','C',50,0,'Usuar Bloq','Usuar Bloq','Block.User','Usuario de Bloqueio','Usuario de Bloqueo','User of Block','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','44','GW3_MOTAPR','M',10,0,'Mot Aprovac','Mot Aprobac','Approv.Reas.','Motivo aprovacao usuario','Motivo aprobacion usuario','Reason of User Approval','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','45','GW3_DTAPR','D',8,0,'Dt Aprovacao','Fc Aprobacio','Approval Dt','Data da aprovacao','Fecha de aprobacion','Approval Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','46','GW3_USUAPR','C',50,0,'Usuar Aprov','Usuar Aprob','Approv.User','Usuario de aprovacao','Usuario de aprobacion','User of approval','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','47','GW3_EMIFAT','C',14,0,'Emis Fatura','Emis Factura','Invoice Issu','Emissor da Fatura','Emisor de la Factura','Invoice Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','052','3','S'} )
aAdd( aSX3, {'GW3','48','GW3_SERFAT','C',5,0,'Serie Fatura','Serie Factur','Invoice Seri','Serie da fatura','Serie de factura','Invoice Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW3','49','GW3_NRFAT','C',16,0,'Nr Fatura','Nr Factura','Invoice Nmb','Numero da Fatura','Numero de Factura','Invoice Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW3','50','GW3_DTEMFA','D',8,0,'Dt Emis Fat','Fc Emis Fact','Inv Issue Dt','Data de Emissao da Fatura','Fecha de Emision Factura','Invoice Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW3','51','GW3_FILFAT','C',2,0,'Filial Fat','Suc. Fact.','Inv. branch','Filial da Fatura','Sucursal de la Factura','Inv Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','033','3','S'} )
aAdd( aSX3, {'GW3','52','GW3_CDCONS','C',14,0,'Consignat','Consignat','Consignee','Codigo do consignatario','Codigo del consignatario','Consignee Code','@!','VAZIO().OR.GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','052','4','S'} )
aAdd( aSX3, {'GW3','53','GW3_NMCONS','C',80,0,'Nome Consig','Nombre Consi','ConsigneeNam','Nome do Consignatario','Nombre de Consignatario','Consignee Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDCONS,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDCONS,"GU3_NMEMIT")','059','4','S'} )
aAdd( aSX3, {'GW3','54','GW3_ORINR','C',16,0,'Nr Doc Orig','Nr Doc Orig','Ori Doc Nr','Numero do Docto de Origem','Numero de Docto de Origen','Number of Origin Document','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','55','GW3_ORISER','C',5,0,'Serie Orig','Serie Orig','Orig. Series','Serie do Docto de Origem','Serie Docto de Origen','Origin Doc. Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','56','GW3_ORIDTE','D',8,0,'Dt Emis Orig','Fc Emis Orig','Orig Iss Dt','Data Emissao Docto Origem','Fecha Emision Docto Orige','Issue Date of Origin Doc.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','57','GW3_ACINT','C',1,0,'Acao Integr','Accion Integ','Integr.Act.','Acao de Integracao','Accion de Integracion','Integration Action','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','1=Fiscal;2=Aprop.Desp','1=Fiscal;2=Aprop.Desalojo','1=Fiscal;2=Dispatch Approp.','','','','','4','S'} )
aAdd( aSX3, {'GW3','58','GW3_DSOFDT','C',1,0,'Tipo Data OF','Tipo Fch OF','Tipo Date OF','Tipo Data OF Datasul','Tipo Fecha OF Datasul','Date OF Datasul Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','1=Data de Entrada;2=Data Financeira;3=Data Informada','1=Fecha de Entrada;2=Fecha Financiera;3=Fecha Informada','1=Inflow Date;2=Financial Date;3=Date Informed','','','','','4','S'} )
aAdd( aSX3, {'GW3','59','GW3_DTFIS','D',8,0,'Data Fiscal','Fecha Fiscal','Date Fiscal','Data Integracao Fiscal','Fecha Integracion Fiscal','Fiscal Integration Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','60','GW3_DSOFIT','C',16,0,'Item OF','Item OF','OF Item','Codigo Item Datasul OF','Codigo Item Datasul OF','Datesul OF Item Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','61','GW3_SITFIS','C',1,0,'Sit Fiscal','Sit Fiscal','Fiscal Statu','Situacao Fiscal','Situacion Fiscal','Fiscal Status','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado;5=Pendente Desatualizacao','1=Not Sent;2=Pending;3=Rejected;4=Update;5=Pendente Desatualizacao','','','','','4','S'} )
aAdd( aSX3, {'GW3','62','GW3_DTREC','D',8,0,'Data Receb','Fecha Recep.','Date Receb','Data Integr Recebedoria','Data Integr Recepcion','Receipt Integr.Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','63','GW3_SITREC','C',1,0,'Sit Receb','Sit Recep','Rec.Status','Situacao Recebedoria','Situac Recepcion','Rec.Status','@!','Pertence("123456")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao;6=Nao se Aplica','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado;5=Pendente Desatualizacao;6=Nao se Aplica','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Pendente Desatualizacao;6=Nao se Aplica','','','','','4','S'} )
aAdd( aSX3, {'GW3','64','GW3_PRITDF','C',30,0,'Cod Item Reg','Cod Item Reg','Rec.Item Cod','Cod Item Regi de Entrada','Cod Item Regi de Entrada','Infl.Rec.Item Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_PRITDF","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','65','GW3_BASCOF','N',12,2,'Base Cofins','Base Cofins','COFINS Base','Valor Base Cofins','Valor Base Cofins','COFINS Base Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','66','GW3_VLCOF','N',12,2,'Valor Cofins','Valor Cofins','COFINS Value','Valor Cofins','Valor Cofins','COFINS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','67','GW3_BASPIS','N',12,2,'Base PIS','Base PIS','PIS Base','Valor Base PIS','Valor Base PIS','PIS Base Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','68','GW3_MOTFIS','M',10,0,'Mot Rej Fisc','Mt.Rech.Fisc','Tax Rej.rs.','Motivo de Rejei็ใo Fiscal','Motivo de Rechazo Fiscal','Tax Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','69','GW3_VLPIS','N',12,2,'Valor PIS','Valor PIS','PIS Value','Valor PIS','Valor PIS','PIS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','70','GW3_CRDPC','C',1,0,'Cred PIS/COF','Cred PIS/COF','PIS/COF Cred','Gera cr้dito PIS/COFINS','Gen credito PIS/C','Gen.PIS/COFINS cred.','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Sim;2=Nใo','1=Si;2=No','1=Yes;2=No','','altera','','','1','S'} )
aAdd( aSX3, {'GW3','71','GW3_MOTREC','M',10,0,'Mot Rej Rec','Mt.Rech.Rec','Rec.Rej.Rs.','Mot. de Rej. Recebimento','Mot.de Rechazo Recibimien','Rec.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','72','GW3_NATFRE','C',1,0,'Natur SPED','Natur SPED','','Natur Frt SPED-PIS/COFINS','Natur Frt SPED-PIS/COFINS','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','0=Venda c/ ิnus;1=Vendas s/ ิnus;2=Compra c/ Cr้dito;3=Compra s/ Cr้dito;4=Transf Prod Acabado;5=Transf Prod Elabora็ใo;9=Outras','0=Venta c/ costo;1=Ventas s/ costo;2=Compra c/ credito;3=Compra s/ cr้dito;4=Transf.Prod.Acabado;5=Transf.Prod.Elaborac;9=Otro','','','','','','1','S'} )
aAdd( aSX3, {'GW3','73','GW3_TPCTB','C',1,0,'Tipo Contab','Tipo Contab','Account.Tp.','Tipo de Contabiliza็ใo','Tipo de Contabilizacion','Type of Accounting','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Despesa;2=Custo;3=Nenhum','1=Gasto;2=Costo;3=Ningun','1=Expense;2=Cost;3=None','','','','','4','S'} )
aAdd( aSX3, {'GW3','74','GW3_DTVNFT','D',8,0,'Dt Venc Fatu','Dt Venc Fatu','Dt Venc Fatu','Data de Vencimento da Fat','Data de Vencimento da Fat','Data de Vencimento da Fat','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','GFEA65DTVN()','','','3','S'} )
//
// Tabela GW8
//
aAdd( aSX3, {'GW8','01','GW8_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GW8','02','GW8_CDTPDC','C',5,0,'Tipo Docto','Tipo Docto','Doc. Type','Tipo de documento','Tipo de documento','Tp of Document','@!','ExistCpo("GV5",M->GW8_CDTPDC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GV5',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','03','GW8_EMISDC','C',14,0,'Emissor','Emisor','Issuer','Emissor do Documento','Emisor del Documento','Document Issuer','@!','ExistCpo("GU3",M->GW8_EMISDC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GW8','04','GW8_SERDC','C',5,0,'Serie','Serie','Series','Serie do documento','Serie del documento','Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','01',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','05','GW8_NRDC','C',16,0,'Numero Docto','Numero Docto','Doc Nmb','Numero do documento','Numero del documento','Document Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','06','GW8_SEQ','C',5,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','Sequence','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','07','GW8_ITEM','C',16,0,'Item','Item','Item','Item','Item','Item','@!','NAOVAZIO().AND.TEXTO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','S','','S','A','R','','','','','','','','','055','','S'} )
aAdd( aSX3, {'GW8','08','GW8_DSITEM','C',50,0,'Descricao','Descripcion','Description','Descricao do item','Descripcion del item','Item Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','09','GW8_CDCLFR','C',4,0,'Clas Frete','Clas Flete','Freight Clas','Classificacao de frete','Clasificacion de flete','Freight Classification','@!','NAOVAZIO().and.GFEExistC(' + DUPLAS  + 'GUB' + DUPLAS  + ',,,' + DUPLAS  + 'GUB->GUB_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUB',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','10','GW8_DSCLFR','C',50,0,'Desc Clas','Desc Clas','Class. Desc.','Descricao classificacao','Descripcion clasificacion','Classif. Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUB",1,XFILIAL("GUB")+GW8->GW8_CDCLFR,"GUB_DSCLFR"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','11','GW8_QTDE','N',13,5,'Quantidade','Cantidad','Amount','Quantidade do item','Cantidad del item','Item Amount','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','12','GW8_VALOR','N',11,2,'Valor','Valor','Value','Valor do item','Valor del item','Item Value','@E 99,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','13','GW8_VOLUME','N',11,5,'Volume (m3)','Volumen (m3)','Volume (m3)','Volume em m3','Volumen en m3','Volume in m3','@E 99,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','14','GW8_PESOR','N',13,5,'Peso Real','Peso Real','ActualWeight','Peso Real','Peso Real','Actual Weight','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','15','GW8_PESOC','N',13,5,'Peso Cubado','Peso Cubicad','Cubic Weight','Peso Cubado','Peso Cubicado','Cubic Weight','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','16','GW8_QTDALT','N',13,5,'Qtd/Peso Alt','Qtd/Peso Alt','Qtd/Peso Alt','Quantidade ou Peso Altern','Quantidade ou Peso Altern','Quantidade ou Peso Altern','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','17','GW8_INFO1','C',16,0,'Info Ctb 1','Info Ctb 1','Acc.Info 1','Informacao Contabil 1','Informacion Contable 1','Accounting Inform.1','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','18','GW8_INFO2','C',16,0,'Info Ctb 2','Info Ctb 2','Acc.Info 2','Informacao Contabil 2','Informacion Contable 2','Accounting Inform.2','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','19','GW8_INFO3','C',16,0,'Info Ctb 3','Info Ctb 3','Acc.Info 3','Informacao Contabil 3','Informacion Contable 3','Accounting Inform.3','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','20','GW8_INFO4','C',16,0,'Info Ctb 4','Info Ctb 4','Acc.Info 4','Informacao Contabil 4','Informacion Contable 4','Accounting Inform.4','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','21','GW8_INFO5','C',16,0,'Info Ctb 5','Info Ctb 5','Acc.Info 5','Informacao Contabil 5','Informacion Contable 5','Accounting Inform.5','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','22','GW8_UNINEG','C',3,0,'Unid Negocio','Unid Negocio','Unid Negocio','Unidade de Negocio','Unidade de Negocio','Unidade de Negocio','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'GW8','23','GW8_RATEIO','C',1,0,'Rateio Ctb','Prorrateo Ct','Acc. Apport.','Considerar no Rateio Ctbl','Considerar en Prorrat Ctb','Consider in Acc. Apport.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','1','','','S'} )
aAdd( aSX3, {'GW8','24','GW8_TPITEM','C',4,0,'Tipo Item','Tipo Item','Item Type','Tipo Item Tributacao','Tipo Item Tributacion','Taxation Item Type','@!','GFEExistC(' + DUPLAS  + 'GUQ' + DUPLAS  + ',,,' + DUPLAS  + 'GUQ->GUQ_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUQ',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','25','GW8_DSTPIT','C',50,0,'Desc Tp Item','Desc Tp Item','Tp Item Desc','Descricao Tipo Item','Descripcion Tipo Item','Type of Item Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUQ",1,XFILIAL("GUQ")+GW8->GW8_TPITEM,"GUQ_DSTPIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','26','GW8_TRIBP','C',1,0,'Trib PIS/COF','Trib PIS/COF','Trib PIS/COF','Tributa Frete PIS/COFINS','Tributa Frete PIS/COFINS','Tributa Frete PIS/COFINS','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"1"','','','S'} )

//aAdd( aSX3, {'GW8','27','GW8_TRIBC','C',1,0,'Trib COFINS','Trib COFINS','COFINS Tax','Frete tributado de COFINS','Flete tributado de COFINS','CONFINS taxed freight','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"1"','','','S'} )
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
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  13/07/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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
// Campo GW3_BASIMP
//
aAdd( aSX7, {'GW3_BASIMP','001','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_BASIMP','002','GFEA065IMP()','GW3_IMPRET','P','','',0,'','S',''} )
//
// Campo GW3_CDCONS
//
aAdd( aSX7, {'GW3_CDCONS','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDCONS,"GU3_NMEMIT")','GW3_NMCONS','P','N','',0,'','S',''} )
//
// Campo GW3_CDDEST
//
aAdd( aSX7, {'GW3_CDDEST','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDDEST,"GU3_NMEMIT")','GW3_NMDEST','P','N','',0,'','S',''} )
aAdd( aSX7, {'GW3_CDDEST','002','GFE065CFOP()','GW3_CFOP','P','N','',0,'','U',''} )
//
// Campo GW3_CDESP
//
aAdd( aSX7, {'GW3_CDESP','001','GFEA65GTRB()','GW3_TRBIMP','P','N','',0,'','S',''} )
aAdd( aSX7, {'GW3_CDESP','002','GVT->GVT_TPIMP','GW3_TPIMP','P','S','GVT',1,'xFilial("GVT") + M->GW3_CDESP','S',''} )
//
// Campo GW3_CDREM
//
aAdd( aSX7, {'GW3_CDREM','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDREM,"GU3_NMEMIT")','GW3_NMREM','P','N','',0,'','S',''} )
aAdd( aSX7, {'GW3_CDREM','002','GFE065CFOP()','GW3_CFOP','P','N','',0,'','U',''} )
//
// Campo GW3_EMISDF
//
aAdd( aSX7, {'GW3_EMISDF','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_EMISDF,"GU3_NMEMIT")','GW3_NMEMIS','P','N','',0,'','S',''} )
//
// Campo GW3_PCIMP
//
aAdd( aSX7, {'GW3_PCIMP','001','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
//
// Campo GW3_PCRET
//
aAdd( aSX7, {'GW3_PCRET','001','GFEA065IMP()','GW3_BASIMP','P','','',0,'','S',''} )
//
// Campo GW3_TRBIMP
//
aAdd( aSX7, {'GW3_TRBIMP','001','GFEA065ISE()','GW3_PCIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','002','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','003','GFEA065PRE()','GW3_PCRET','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','004','GFEA065IMP()','GW3_IMPRET','P','','',0,'','S',''} )
//
// Campo GW8_CDCLFR
//
aAdd( aSX7, {'GW8_CDCLFR','001','POSICIONE("GUB",1,XFILIAL("GUB")+M->GW8_CDCLFR,"GUB_DSCLFR")','GW8_DSCLFR','P','N','',0,'','S',''} )
//
// Campo GW8_ITEM
//
aAdd( aSX7, {'GW8_ITEM','001','GFE044CLF()','GW8_CDCLFR','P','','',0,'','S',''} )
aAdd( aSX7, {'GW8_ITEM','002','GFE044ITEM()','GW8_TPITEM','P','','',0,'','S',''} )
aAdd( aSX7, {'GW8_ITEM','003','GFE044DESC()','GW8_DSITEM','P','','',0,'','S',''} )
//
// Campo GW8_TPITEM
//
aAdd( aSX7, {'GW8_TPITEM','001','POSICIONE("GUQ",1,XFILIAL("GUQ")+M->GW8_TPITEM,"GUQ_DSTPIT")','GW8_DSTPIT','P','N','',0,'','S',''} )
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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  13/07/2012 บฑฑ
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
