#INCLUDE "PROTHEUS.CH" 

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE1155  บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE1155    - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11555( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11555", "Aguarde, atualizando ...", .F. )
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
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11555" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11555" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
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
			/*
			If !lMan .And. !GFEUMANCAD("U_GFE11555", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf			
			*/

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de ํndices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2( @cTexto )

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
			//ณAtualiza o dicionแrio SX1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			// FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )

			GFEUMANATU("U_GFE11555")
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
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  26/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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
// Tabela GW1
//
aAdd( aSIX, {'GW1','C','GW1_DANFE','Chave NF-e','Chave NF-e','Chave NF-e','U','','','N'} )
aAdd( aSIX, {'GW1','D','GW1_EMISDC+GW1_SERDC+GW1_NRDC','Emissor + Serie + Nr Documento','Emisor + Serie + Nr Documento','Issuer + Series + Document Nm','S','','','S'} )
//
// Tabela GW3
//
aAdd( aSIX, {'GW3','1','GW3_FILIAL+GW3_CDESP+GW3_EMISDF+GW3_SERDF+GW3_NRDF+DTOS(GW3_DTEMIS)','Especie + Emissor + Serie + Nr Documento + Dt Emissao','Especie + Emisor + Serie + Nr Documento + Fc Emision','Type + Issuer + Series + Document Nm + Issue Dt','S','','PK','S'} )
aAdd( aSIX, {'GW3','2','GW3_FILIAL+GW3_CDREM+DTOS(GW3_DTENT)','Remetente + Data Entrada','Remitente + Fecha Entrad','Sender + Inflow Date','S','','REMETENTE','S'} )
aAdd( aSIX, {'GW3','3','GW3_FILIAL+GW3_CDDEST+DTOS(GW3_DTENT)','Destinatario + Data Entrada','Destinatario + Fecha Entrad','Recipient + Inflow Date','S','','DESTINATAR','S'} )
aAdd( aSIX, {'GW3','4','GW3_FILIAL+GW3_CDCONS+DTOS(GW3_DTENT)','Consignat + Data Entrada','Consignat + Fecha Entrad','Consignee + Inflow Date','S','','CONSIGNAT','S'} )
aAdd( aSIX, {'GW3','5','GW3_FILIAL+DTOS(GW3_DTENT)','Data Entrada','Fecha Entrad','Inflow Date','S','','DT ENTRADA','S'} )
aAdd( aSIX, {'GW3','6','GW3_FILIAL+GW3_SITFIS+DTOS(GW3_DTENT)','Sit Fiscal + Data Entrada','Sit Fiscal + Fecha Entrad','Fiscal Statu + Inflow Date','S','','SIT FISCAL','S'} )
aAdd( aSIX, {'GW3','7','GW3_FILIAL+GW3_SIT+DTOS(GW3_DTENT)','GW3_SIT+Data Entrada','GW3_SIT+Fecha Entrad','GW3_SIT+Inflow Date','S','','SIT DOCTO','S'} )
aAdd( aSIX, {'GW3','8','GW3_FILFAT+GW3_EMIFAT+GW3_SERFAT+GW3_NRFAT+DTOS(GW3_DTEMFA)','Filial Fat + Emis Fatura + Serie Fatura + Nr Fatura + Dt Emis Fat','Suc. Fact. + Emis Factura + Serie Factur + Nr Factura + Fc Emis Fact','Inv. branch + Invoice Issu + Invoice Seri + Invoice Nmb + Inv Issue Dt','S','','FATURA','S'} )
aAdd( aSIX, {'GW3','9','GW3_FILIAL+GW3_SERDF+GW3_NRDF','Serie + Nr Documento','Serie + Nr Documento','Series + Document Nm','S','','SERNRDF','S'} )
aAdd( aSIX, {'GW3','A','GW3_FILIAL+GW3_EMISDF+GW3_SERDF+GW3_NRDF','Emissor + Serie + Nr Documento','Emisor + Serie + Nr Documento','Issuer + Series + Document Nm','S','','CHAVEEDI','S'} )
aAdd( aSIX, {'GW3','B','GW3_FILIAL+GW3_CDESP+GW3_EMISDF+GW3_NRDF+GW3_SERDF+DTOS(GW3_DTEMIS)','Nr Df + Especie Df + Emissor Df + Serie Df + Dt Emis Df','Nr Df + Especie Df + Emissor Df + Serie Df + Dt Emis Df','Nr Df + Especie Df + Emissor Df + Serie Df + Dt Emis Df','S','','','N'} )
aAdd( aSIX, {'GW3','C','GW3_EMISDF+GW3_SERDF+GW3_NRDF','Emissor+Serie+Nr Documento','Emisor+Serie+Nr Documento','Issuer+Serie+Nr Documento','U','','','S'} )
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += "อndice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += "Chave do ํndice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += "Indice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	oProcess:IncRegua2( "Atualizando ํndices..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL
                                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX2 บ Autor ณ TOTVS Protheus     บ Data ณ  24/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SX2" + CRLF + CRLF

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela GXG
//
aAdd( aSX2, {'GXG',cPath,'GXG'+cEmpr,'EDI - DOCUMENTO DE FRETE','EDI - DOCUMENTOS DE FLETE','EDI - FREIGHT DOCUMENTS',0,'C','','','S','GXG_FILIAL+GXG_NRIMP','C','C',78} )
//
// Tabela GXH
//
aAdd( aSX2, {'GXH',cPath,'GXH'+cEmpr,'EDI - DOC CARGA DO DOC FRETE','EDI - DOC CARGA DEL DOC FLETE','EDI - CARGO DOC OF FREIGHT DOC',0,'C','','','S','GXH_FILIAL+GXH_NRIMP+GXH_SEQ','C','C',78} )
//
// Tabela GXI
//
aAdd( aSX2, {'GXI',cPath,'GXI'+cEmpr,'EDI - FATURA FRETE','EDI - FACTURA FLETE','EDI - FREIGHT INVOICE',0,'C','','','S','GXI_FILIAL+GXI_NRIMP','C','C',78} )
//
// Tabela GXJ
//
aAdd( aSX2, {'GXJ',cPath,'GXJ'+cEmpr,'EDI - DOC FRETE DA FATURA','EDI - DOC FLETE DEL FACTURA','EDI - INVOICE FREIGHT DOC',0,'C','','','S','GXJ_FILIAL+GXJ_NRIMP+GXJ_SEQ','C','C',78} )
//
// Tabela GXL
//
aAdd( aSX2, {'GXL',cPath,'GXL'+cEmpr,'EDI - OCORRENCIAS DE ENTREGA','EDI - OCURRENCIAS DE ENTREGA','EDI - DELIVERY OCCURRENCES',0,'C','','','S','GXL_FILIAL+GXL_NRIMP','C','C',78} )
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += "Foi incluํda a tabela " + aSX2[nI][1] + CRLF
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
				cTexto += "Foi alterada chave unica da tabela " + aSX2[nI][1] + CRLF
			Else
				cTexto += "Foi criada   chave unica da tabela " + aSX2[nI][1] + CRLF
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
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

// Elimina GXG
/*
dbSelectArea( "SX3" )
dbSetOrder( 1 )           
dbSeek("GXG")
While !SX3->( EOF() ) .AND. X3_ARQUIVO = "GXG"
	SX3->(dbSkip())
EndDo
*/


cTexto  += "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

//
// Tabela GXG
//
aAdd( aSX3, {'GXG','01','GXG_FILIAL','C',Len(cFilAnt),0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GXG','02','GXG_MARKBR','C',2,0,'Sel.','Sel.','Sel.','Sel.','Sel.','Sel.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','U','N','V','R','','','','','','','','','','1',''} )
aAdd( aSX3, {'GXG','03','GXG_NRIMP','C',16,0,'Seq Import','Sec Import','Imp.Seq.','Nr Sequencial Importacao','Nบ Secuencial Importacion','Imp.Seq.No.','9999999999999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXG','04','GXG_ACAO','C',1,0,'A็ใo','Accion','Action','A็ใo','Accion','Action','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXG','05','GXG_EDINRL','N',5,0,'Nr Linha','Nr Linea','Nr Row','Sequencia da Linha','Secuencia de la Linea','Row Sequence','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXG','06','GXG_EDILIN','M',10,0,'Linha','Linea','Row','Conteudo Linhas 322/329','Contenido Lineas 322/329','Content Lines 322/329','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXG','07','GXG_EDIARQ','C',200,0,'Arquivo','Archivo','File','Nome Arquivo Importacao','Nombre Archivo Importac.','Import File Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXG','08','GXG_DTIMP','D',8,0,'Data Import','Fecha Import','Date Import','Data deImportacao Arquivo','Fecha Importacion Archivo','File Import Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXG','09','GXG_ALTER','C',1,0,'Alterado?','','Edited?','Alterado?','','Edited?','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'2','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nใo','','1=Yes;2=No','','','','','1','S'} )
aAdd( aSX3, {'GXG','10','GXG_EDISIT','C',1,0,'Sit EDI','Sit EDI','EDI Status','Situacao no EDI','Situacion en el EDI','Status in EDI','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','1=Importado;2=Importado com erro;3=Rejeitado;4=Processado','1=Importado;2=Importado con error;3=Rechazado;4=Procesado','','','','','','1','S'} )
aAdd( aSX3, {'GXG','11','GXG_EDIMSG','M',10,0,'Mensagens','Mensajes','Messages','Mensagens Processamento','Mensajes Procesamiento','Processing Messages','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXG','12','GXG_USUIMP','C',25,0,'Usuแrio Imp.','Usuario Imp.','Imp. User','Usuแrio de Importa็ใo','Usuario de Importacion','Import User','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXG','13','GXG_FILDOC','C',Len(cFilAnt),0,'Filial Doc','','Doc Branch','Filial do Docto Frete','','Freight Dct Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','033','2','S'} )
aAdd( aSX3, {'GXG','14','GXG_CDESP','C',5,0,'Especie','Especie','Specie','Especie de Documento','Especie de Documento','Document Species','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','15','GXG_EMISDF','C',14,0,'Emissor','Emisor','Issuer','Emissor do Documento','Emisor del Documento','Document Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','2','S'} )
aAdd( aSX3, {'GXG','16','GXG_SERDF','C',5,0,'Serie','Serie','Series','Serie do Documento','Serie del Documento','Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','17','GXG_ORIGEM','C',1,0,'Origem','','Origin','Origem','','Origin','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1, Chr(150) + Chr(192),'','','','S','A','R','','','1=EDI;2=CT-e','','1=EDI;2=CT-e','','','','','2','S'} )
aAdd( aSX3, {'GXG','18','GXG_NRDF','C',16,0,'Nr Docto','Nบ Docto','Doc.No.','Numero do Documento','Numero del Documento','Document No.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','19','GXG_DTEMIS','D',8,0,'Data Emissao','Fecha Emis.','Iss.Date','Data de Emissao','Fecha de Emision','Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','20','GXG_CDREM','C',14,0,'Cod Remet','Cod Remit','Sender Cd','Codigo do Remetente','Codigo del Remitente','Sender Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','2','S'} )
aAdd( aSX3, {'GXG','21','GXG_CDDEST','C',14,0,'Cod Dest','Cod Dest','Rec Cd','Codigo do Destinatario','Codigo del Destinatario','Recipient Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','2','S'} )
aAdd( aSX3, {'GXG','22','GXG_TPDF','C',1,0,'Tipo Docto','Tipo Docto','Doc.Tp.','Tipo do Documento','Tipo del Documento','Document Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','23','GXG_DTENT','D',8,0,'Data Entrada','Fch Entrad','Inf.Date','Data de Entrada','Fecha de Entrada','Inflow Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','24','GXG_CDCONS','C',14,0,'Cod Consig','Cod Consig','Consg.Code','Codigo do Consignatario','Codigo del Consignatario','Consig.Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','2','S'} )
aAdd( aSX3, {'GXG','25','GXG_CFOP','C',4,0,'CFOP','CFOP','CFOP','CFOP do Documento','CFOP del Documento','Document CFOP','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','26','GXG_PCIMP','N',5,2,'Aliq Imposto','Alic Impuest','Tax Rate','Aliquota do Imposto','Alicuota de Impuesto','Tax Rate','@E 99.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','27','GXG_TRBIMP','C',1,0,'Tributacao','Tributacion','Taxation','Tipo de Tributacao','Tipo de Tributacion','Type of Taxation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','28','GXG_PESOC','N',13,5,'Peso Cubado','Peso Cubic.','Cubic Weight','Peso Cubado (kg)','Peso Cubicado (kg)','Cubic Weight (kg)','@E 9,999,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','29','GXG_PESOR','N',13,5,'Peso','Peso','Weight','Peso (kg)','Peso (kg)','Weight (Kg)','@E 9,999,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','30','GXG_FRPESO','N',13,5,'Frete Peso','Flete Peso','Wgt.Freight','Frete Peso','Flete Peso','Weight Freight','@E 9,999,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','31','GXG_FRVAL','N',13,5,'Frete Valor','Flete Valor','Freight Valu','Frete Valor','Flete Valor','Freight Value','@E 9,999,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','32','GXG_VLIMP','N',9,2,'Vl Imposto','Val Impuesto','Tax Vl','Valor do Imposto','Valor del Impuesto','Tax Value','@E 999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','33','GXG_PEDAG','N',9,2,'Vl Pedagio','Val Peaje','Toll Value','Valor do Pedagio','Valor del Peaje','Toll Value','@E 999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','34','GXG_TAXAS','N',9,2,'Taxas','Tasas','Rates','Valor das Taxas','Valor de las Tasas','Rates Value','@E 999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','35','GXG_VLDF','N',12,2,'Valor Docto','Valor Docto','Doc.Vl.','Valor do Documento Frete','Valor de Documento Flete','Freight Doc.Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','36','GXG_BASIMP','N',12,2,'Base Imposto','Base Impuest','Tax Base','Base de Calculo Imposto','Base de Calculo Impuesto','Tax Calc. Base','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','37','GXG_ORISER','C',5,0,'Serie Origem','Serie Origen','Src.Series','Serie Docto Origem','Serie Docto Origen','Source Doc.Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','38','GXG_ORINR','C',16,0,'Doc Origem','Doc Origen','Src.Code','Nr Docto Origem','Nr Docto Origen','Source Doc.Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','39','GXG_CTE','C',44,0,'Chave CT-e','Clave CT-e','Key CT-e','Chave CT-e','Clave CT-e','Key CT-e','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(222) + Chr(192),'','','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXG','40','GXG_IMPRET','N',9,2,'Val Imp Ret','Val Imp Ret','Val Imp Ret','Valor Imposto Retido','Valor Imposto Retido','Valor Imposto Retido','@E 999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','2',''} )
aAdd( aSX3, {'GXG','41','GXG_PCRET','N',6,2,'% Imp Retido','% Imp Retido','% Imp Retido','Percentual Imposto Retido','Percentual Imposto Retido','Percentual Imposto Retido','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','2',''} )
//
// Tabela GXH
//
aAdd( aSX3, {'GXH','01','GXH_FILIAL','C',Len(cFilAnt),0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GXH','02','GXH_NRIMP','C',16,0,'Nr Import','Nบ Import','Imp.No.','Nr Sequencial Importacao','Nบ Secuencial Importacion','Import Sequence No.','9999999999999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXH','03','GXH_SEQ','C',5,0,'Sequencial','Secuencial','Sequence','Sequencia no Documento','Secuencia en el Documento','Sequence in Document','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXH','04','GXH_FILDC','C',Len(cFilAnt),0,'Filial Doc','','Doc Branch','Filial do Docto Frete','','Freight Dct Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','033','2','S'} )
aAdd( aSX3, {'GXH','05','GXH_EMISDC','C',14,0,'Emissor DC','Emisor DC','DC Issuer','Emissor Documento Carga','Emisor Documento Carga','Cargo Document Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GXH','06','GXH_SERDC','C',5,0,'Serie DC','Serie DC','C.D.Series','Serie Documento Carga','Serie Documento Carga','Cargo Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXH','07','GXH_NRDC','C',16,0,'Nr Doc Carga','Nบ Doc Carga','Carg Doc Nm','Numero Documento Carga','Numero Documento Carga','Cargo Document No.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXH','08','GXH_TPDC','C',5,0,'Tipo DC','Tipo DC','DC Type','Tipo Documento Carga','Tipo Documento Carga','Cargo Document Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
//
// Tabela GXI
//
aAdd( aSX3, {'GXI','01','GXI_FILIAL','C',Len(cFilAnt),0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GXI','02','GXI_MARKBR','C',2,0,'Sel.','Sel.','Sel.','Sel.','Sel.','Sel.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','U','N','V','R','','','','','','','','','','1',''} )
aAdd( aSX3, {'GXI','03','GXI_NRIMP','C',16,0,'Seq Import','Sec Import','Imp.Seq.','Sequencial Importacao','Secuencial Importacion','Import Sequence','9999999999999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXI','04','GXI_EDINRL','N',5,0,'Num Linha','Num Linea','Num Row','Numero Linha Arquivo','Numero Linea Archivo','Number file Line','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXI','05','GXI_EDILIN','M',10,0,'Linha','Linea','Row','Conteudo Linha Importacao','Contenido Linea Importaci','Import Row Content','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXI','06','GXI_EDIARQ','C',200,0,'Arquivo','Archivo','File','Arquivo de Importacao','Archivo de Importacion','Import File','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXI','07','GXI_DTIMP','D',8,0,'Data Import','Fecha Import','Import Date','Data Importacao Arquivo','Fecha Importacion Archivo','Import File Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXI','08','GXI_ALTER','C',1,0,'Alterado?','','Edited?','Alterado?','','Edited?','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'2','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','1=Sim;2=Nใo','','1=Yes;2=No','','','','','1','S'} )
aAdd( aSX3, {'GXI','09','GXI_EDISIT','C',1,0,'Situacao','Situacion','Status','Situacao Importacao','Situacion Importacion','Import Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','1=Importado;2=Importado com erro;3=Rejeitado;4=Processado','1=Importado;2=Importado con error;3=Rechazado;4=Procesado','1=Imported;2=Imported with error;3=Rejected;4=Processed','','','','','1','S'} )
aAdd( aSX3, {'GXI','10','GXI_EDIMSG','M',10,0,'Mensagem','Mensaje','Message','Mensagem Processamento','Mensaje Procesamiento','Processing Message','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXI','11','GXI_USUIMP','C',25,0,'Usuแrio Imp.','Usuario Imp.','Imp. User','Usuแrio de Importa็ao','Usuario de Importacion','Import User','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXI','12','GXI_FILFAT','C',Len(cFilAnt),0,'Filial Fat','','Fac Branch','Invoice do Docto Frete','','Freight Dct Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','033','2','S'} )
aAdd( aSX3, {'GXI','13','GXI_EMIFAT','C',14,0,'Emissor','Emisor','Issuer','Emissor da Fatura','Emisor de la Factura','Invoice Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','2','S'} )
aAdd( aSX3, {'GXI','14','GXI_SERFAT','C',5,0,'Serie','Serie','Series','Serie da Fatura','Serie de la Factura','Invoice Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXI','15','GXI_NRFAT','C',16,0,'Nr Fatura','Nr Factura','Invc.No.','Numero da Fatura','Numero de la Factura','Invoice Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXI','16','GXI_DTEMIS','D',8,0,'Data Emissao','Fecha Emis.','Iss.Date','Data de Emissao da Fatura','Fecha de Emision Factura','Invoice Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXI','17','GXI_VLFATU','N',12,2,'Valor Fatura','Valor Fact.','Invc.Vl.','Valor Bruto da Fatura','Valor Bruto de la Factura','Invoice Gross Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXI','18','GXI_VLDESC','N',12,2,'Val Desconto','Val Descuent','Val Discount','Valor do Desconto','Valor del Descuento','Discount Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXI','19','GXI_VLICMS','N',12,2,'Val ICMS','Val ICMS','ICMS Vl.','Valor do ICMS','Valor del ICMS','ICMS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXI','20','GXI_VLJURO','N',12,2,'Valor Juros','Valor Inter.','Int. vl','Valor dos Juros','Valor de los Intereses','Interests Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXI','21','GXI_DTVENC','D',8,0,'Data Vencto','Fecha Vencto','Due date','Data do Vencimento Fatura','Fecha de Vencim. Factura','Invoice Exp. Dt','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
//
// Tabela GXJ
//
aAdd( aSX3, {'GXJ','01','GXJ_FILIAL','C',Len(cFilAnt),0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GXJ','02','GXJ_NRIMP','C',16,0,'Seq Import','Sec Import','Import Seq.','Sequencial Importacao','Secuencial Importacion','Import Sequential','9999999999999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXJ','03','GXJ_SEQ','C',5,0,'Seq Registro','Sec Registro','Rec.Series','Sequencial do Registro','Secuencial del Registro','Record Series','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXJ','04','GXJ_FILDF','C',Len(cFilAnt),0,'Filial Doc','','Doc Branch','Filial do Docto Frete','','Freight Dct Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','033','2','S'} )
aAdd( aSX3, {'GXJ','05','GXJ_SERDF','C',5,0,'Serie DF','Serie DF','FD Series','Serie Documento de Frete','Serie Documento de Flete','Freight Doc Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXJ','06','GXJ_NRDF','C',16,0,'Nr Doc Frete','Nr Doc Flete','Frtg.Doc.No','Numero Documento de Frete','Numero Documento de Flete','Freight Doc Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXJ','07','GXJ_CDESP','C',5,0,'Cod Especie','Cod Especie','Cd Specie','Especie Documento Frete','Especie Documento Flete','Freight Doc Species','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GXJ','08','GXJ_EMISDF','C',14,0,'Emissor DF','Emisor DF','FD Issuer','Emissor Docto Frete','Emisor Docto Flete','Freight Doc.Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GXJ','09','GXJ_DTEMIS','D',8,0,'Data Emis DF','Fch Emis DF','F.D.Is.Date','Data Emissao Docto Frete','Fecha Emision Docto Flete','Freight Doc.Iss.Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
//
// Tabela GXL
//
aAdd( aSX3, {'GXL','01','GXL_FILIAL','C',Len(cFilAnt),0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GXL','02','GXL_MARKBR','C',2,0,'Sel.','Sel.','Sel.','Sel.','Sel.','Sel.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','U','N','V','R','','','','','','','','','','1',''} )
aAdd( aSX3, {'GXL','03','GXL_NRIMP','C',16,0,'Seq Import','Sec Import','Imp.Seq.','Sequencial da Importacao','Secuencial de Importacion','Import Sequence','9999999999999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXL','04','GXL_EDINRL','N',5,0,'Num Linha','Num Linea','Row No.','Numero da Linha Arquivo','Numero de Linea Archivo','Number of File Line','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXL','05','GXL_EDILIN','M',10,0,'Linha','Linea','Row','Conteudo Linha Arquivo','Contenido Linea Archivo','Content Line File','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXL','06','GXL_EDIARQ','C',200,0,'Arquivo','Archivo','File','Arquivo Importacao','Archivo Importacion','Import File','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXL','07','GXL_DTIMP','D',8,0,'Data Import','Fecha Import','Import Date','Data Importacao Arquivo','Fecha Importacion Archivo','File Import Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXL','08','GXL_ALTER','C',1,0,'Alterado?','','Edited?','Alterado?','','Edited?','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'2','',1,	Chr(128) + Chr(128),'','','','S','V','R','','','1=Sim;2=Nใo','','1=Yes;2=No','','','','','1','S'} )
aAdd( aSX3, {'GXL','09','GXL_EDISIT','C',1,0,'Situacao','Situacion','Status','Situacao EDI','Situacion EDI','EDI Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','1=Importado;2=Importado com erro;3=Rejeitado;4=Processado','1=Importado;2=Importado con error;3=Rechazado;4=Procesado','1=Imported;2=Imported with error;3=Rejected;4=Processed','','','','','1','S'} )
aAdd( aSX3, {'GXL','10','GXL_EDIMSG','M',10,0,'Mensagem','Mensaje','Message','Mensagem EDI','Mensaje EDI','EDI Message','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GXL','11','GXL_USUIMP','C',25,0,'Usu Imp.','Usu Imp.','Usu Imp.','','','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','U','S','V','R','','','','','','','','','','1',''} )
aAdd( aSX3, {'GXL','12','GXL_FILOCO','C',Len(cFilAnt),0,'Filial Oco','Filial Oco','Filial Oco','Filial Ocorrencias','Filial Ocorrencias','Filial Ocorrencias','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','U','N','A','R','','','','','','','','','','2',''} )
aAdd( aSX3, {'GXL','13','GXL_CODOCO','C',2,0,'Cod Ocor EDI','Cod Ocur EDI','EDI Oc Cd','Codigo Ocorrencia EDI','Codigo Ocurrencia EDI','EDi Occurrence Cd','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXL','14','GXL_DTOCOR','D',8,0,'Data Ocorren','Fecha Ocurre','Occurr. Dt','Data da Ocorrencia','Fecha de Ocurrencia','Occurrence Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXL','15','GXL_HROCOR','C',5,0,'Hora Ocor','Hora Ocurr.','Occur. Hour','Horario da Ocorrencia','Horario de Ocurrencia','Occurrence Time','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXL','16','GXL_CODOBS','N',2,0,'Cod Observ','Cod Observ','Note Code','C๓digo da Observa็ใo','Codigo de la Observacion','Note Code','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXL','17','GXL_OBS','C',70,0,'Observacoes','Observac.','Notes','Texto Complem Ocorrencia','Texto Complem Ocurrencia','Occr. Add. Text','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXL','18','GXL_FILDC','C',Len(cFilAnt),0,'Fillial DC','Fillial DC','Fillial DC','Filial Documento de Carga','Filial Documento de Carga','Filial Documento de Carga','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','U','S','A','R','','','','','','','','','','2',''} )
aAdd( aSX3, {'GXL','19','GXL_EMISDC','C',14,0,'Emissor DC','Emisor DC','DC Issuer','Emissor do Docto de Carga','Emisor del Docto de Carga','Cargo Doc Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','2','S'} )
aAdd( aSX3, {'GXL','20','GXL_SERDC','C',5,0,'Serie DC','Serie DC','DC Series','Serie do Docto de Carga','Serie del Docto de Carga','Cargo Doc Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXL','21','GXL_NRDC','C',16,0,'Nr Doc Carga','Nr Doc Carga','Carg Doc Nm','Numero do Docto de Carga','Numero de Docto de Carga','Cargo Document No.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GXL','22','GXL_CDTRP','C',14,0,'Cod Transp','Cod Transp','Carrier Cd','Codigo do Transportador','Codigo del Transportador','Carrier Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','052','2','S'} )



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
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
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

cTexto  += "Inicio da Atualizacao" + " SXA" + CRLF + CRLF

aEstrut := { "XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Tabela GXG
//
aAdd( aSXA, {'GXG','1','Controle','Control','Control','S'} )
aAdd( aSXA, {'GXG','1','Geral','General','General','S'} )
aAdd( aSXA, {'GXG','2','Arquivo','Archivo','File','S'} )
aAdd( aSXA, {'GXG','2','Situa็ao','Situacion','Status','S'} )
aAdd( aSXA, {'GXG','3','Nota Fiscal','Factura','Invoice','S'} )
aAdd( aSXA, {'GXG','4','Valores','Valores','Values','S'} )
//
// Tabela GXI
//
aAdd( aSXA, {'GXI','1','Controle','Control','Control','S'} )
aAdd( aSXA, {'GXI','1','Controle','Control','Control','S'} )
aAdd( aSXA, {'GXI','2','Arquivo','Archivo','File','S'} )
aAdd( aSXA, {'GXI','2','Situa็ao','Situacion','Status','S'} )
aAdd( aSXA, {'GXI','3','Fatura','Factura','Invoice','S'} )
aAdd( aSXA, {'GXI','4','Valores','Valores','Values','S'} )
//
// Tabela GXL
//
aAdd( aSXA, {'GXL','1','Controle','Control','Control','S'} )
aAdd( aSXA, {'GXL','1','Geral','General','General','S'} )
aAdd( aSXA, {'GXL','2','Arquivo','Archivo','File','S'} )
aAdd( aSXA, {'GXL','2','Situa็ao','Situacion','Status','S'} )
aAdd( aSXA, {'GXL','3','Ocorr๊ncia','Ocurrencia','Event','S'} )
aAdd( aSXA, {'GXL','4','Nota Fiscal','Factura','Invoice','S'} )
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
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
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
// Perguntas GFEA115
//
aAdd( aSX1, {'GFEA115','01','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA115','02','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','ZZZZZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA115','03','Diretorio Importacao ?','ฟDirectorio Importacion ?','Import Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR03)','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA115','04','Diretorio Backup OK ?','ฟDirectorio Backup OK ?','OK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR04)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA115','05','Diretorio Backup NOK ?','ฟDirectorio Backup NOK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR05)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA116
//
aAdd( aSX1, {'GFEA116','01','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA116','02','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','ZZZZZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA116','03','Filial das Faturas ?','ฟSucursal de Facturas ?','Invoice Branch ?','MV_CH0','C',2,0,0,'G','GFEA117VLF(MV_PAR03)','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA116','04','Diretorio Importacao ?','ฟDirectorio Importacion ?','Import Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR04)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA116','05','Diretorio Backup OK ?','ฟDirectorio Backup OK ?','OK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR05)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA116','06','Diretorio Backup NOK ?','ฟDirectorio Backup NOK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR06)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA117
//
aAdd( aSX1, {'GFEA117','01','Transportador de ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA117','02','Transportador ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','ZZZZZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','S','052','','',''} )
aAdd( aSX1, {'GFEA117','03','Filial Ocorrencias ?','ฟSucursal de Ocurrencias ?','Occurrence Branch ?','MV_CH0','C',2,0,0,'G','GFEA117VLF(MV_PAR03)','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','S','033','','',''} )
aAdd( aSX1, {'GFEA117','04','Diretorio Importacao ?','ฟDirectorio Importacion ?','Import Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR04)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA117','05','Diretorio Backup OK?','ฟDirectorio Backup OK?','Backup Directory OK?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR05)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA117','06','Diretorio Backup NOK ?','ฟDirectorio Backup NOK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR06)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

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
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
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
// Helps Tabela GXG
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu o Documento de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch that receivedfreight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio el Documento de' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGXG_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero sequencial de importa็ao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Import sequential number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema' )

PutHelp( "PGXG_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_NRIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica qual a a็ใo do programa de' )
aAdd( aHlpPor, 'processamento de documentos de frete via' )
aAdd( aHlpPor, 'EDI: incluir ou eliminar.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates the action of the freight' )
aAdd( aHlpEng, 'documents processing program via EDI:' )
aAdd( aHlpEng, 'add or eliminate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica cual es la accion del programa de' )
aAdd( aHlpSpa, 'procesamiento de documentos de flete via' )
aAdd( aHlpSpa, 'EDI: incluir o eliminar.' )

PutHelp( "PGXG_ACAO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_ACAO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da linha correspondente ao' )
aAdd( aHlpPor, 'documento de frete no arquivo de' )
aAdd( aHlpPor, 'importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of row corresponding to freight' )
aAdd( aHlpEng, 'document in the import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la linea correspondiente al' )
aAdd( aHlpSpa, 'documento de flete en el archivo de' )
aAdd( aHlpSpa, 'importaci๓n.' )

PutHelp( "PGXG_EDINRL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDINRL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conte๚do da linha do arquivo de' )
aAdd( aHlpPor, 'importa็ao correspondente ao documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Content of import file row corresponding' )
aAdd( aHlpEng, 'to freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Contenido de la linea del archivo de' )
aAdd( aHlpSpa, 'importacion correspondiente al documento' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGXG_EDILIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDILIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Arquivo de importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Archivo de importacion.' )

PutHelp( "PGXG_EDIARQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDIARQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que foi importado o arquivo' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when file was imported.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que se importo el archivo.' )

PutHelp( "PGXG_DTIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_DTIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ao do documento de frete importado' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of freight document imported in' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del documento de flete' )
aAdd( aHlpSpa, 'importado en el sistema.' )

PutHelp( "PGXG_EDISIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDISIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mensagens ocorridas no processamento do' )
aAdd( aHlpPor, 'documento de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Messages generated in freight document' )
aAdd( aHlpEng, 'processing.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Mensajes ocurridas en el procesamiento' )
aAdd( aHlpSpa, 'del documento de flete.' )

PutHelp( "PGXG_EDIMSG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDIMSG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da esp้cie de documento' )
aAdd( aHlpPor, '(MV_ESPDF1 ou MV_ESPDF2)' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of document series (MV_ESPDF1 or' )
aAdd( aHlpEng, 'MV_ESPDF2).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de documento (MV_ESPDF1' )
aAdd( aHlpSpa, 'o MV_ESPDF2)' )

PutHelp( "PGXG_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CDESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente correspondente do' )
aAdd( aHlpPor, 'CNPJ da transportadora emissora do' )
aAdd( aHlpPor, 'documento do arquivo de importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to CNPJ of' )
aAdd( aHlpEng, 'carrier that issued document of import' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente del' )
aAdd( aHlpSpa, 'RFC de la transportadora emisora del' )
aAdd( aHlpSpa, 'documento del archivo de importacion' )

PutHelp( "PGXG_EMISDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EMISDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento de frete no arquivo' )
aAdd( aHlpPor, 'de importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight document in import' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de flete en el' )
aAdd( aHlpSpa, 'archivo de importacion' )

PutHelp( "PGXG_SERDF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_SERDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento de frete no arquivo' )
aAdd( aHlpPor, 'de importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight document in import' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de flete en el' )
aAdd( aHlpSpa, 'archivo de importacion' )

PutHelp( "PGXG_NRDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_NRDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissใo do documento de frete no' )
aAdd( aHlpPor, 'arquivo de entrada' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of freight document issue in inflow' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision del documento de flete' )
aAdd( aHlpSpa, 'en el archivo de entrada' )

PutHelp( "PGXG_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente correspondente ao' )
aAdd( aHlpPor, 'CNPJ do remetente da carga no arquivo de' )
aAdd( aHlpPor, 'importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to CNPJ of' )
aAdd( aHlpEng, 'load sender in import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al RFC' )
aAdd( aHlpSpa, 'del remitente de la carga en el archivo' )
aAdd( aHlpSpa, 'de importacion' )

PutHelp( "PGXG_CDREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CDREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente correspondente ao' )
aAdd( aHlpPor, 'CNPJ do destinatแrio da carga no arquivo' )
aAdd( aHlpPor, 'de importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to CNPJ of' )
aAdd( aHlpEng, 'load recipient in import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al RFC' )
aAdd( aHlpSpa, 'del destinatario de la carga en el' )
aAdd( aHlpSpa, 'archivo de importacion' )

PutHelp( "PGXG_CDDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CDDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do frete do Documento de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight type of Freight Document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo del flete del Documento de Flete' )

PutHelp( "PGXG_TPDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_TPDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de entrada do documento de frete' )
aAdd( aHlpPor, 'via arquivo de importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Entry date of freight document via' )
aAdd( aHlpEng, 'import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de entrada del documento de flete' )
aAdd( aHlpSpa, 'via archivo de importacion' )

PutHelp( "PGXG_DTENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_DTENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente correspondente ao' )
aAdd( aHlpPor, 'consignatแrio da carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to load' )
aAdd( aHlpEng, 'consignee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al' )
aAdd( aHlpSpa, 'consignatario de la carga' )

PutHelp( "PGXG_CDCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CDCONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da Opera็ao Fiscal da entrada do' )
aAdd( aHlpPor, 'documento' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Fiscal Operation of document' )
aAdd( aHlpEng, 'entry.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la Operacion Fiscal de la' )
aAdd( aHlpSpa, 'entrada del documento' )

PutHelp( "PGXG_CFOP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CFOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Alํquota do imposto (ICMS ou ISS) do' )
aAdd( aHlpPor, 'documento de frete no arquivo de' )
aAdd( aHlpPor, 'importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Tax rate (ICMS or ISS) of freight' )
aAdd( aHlpEng, 'document in import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Alicuota del impuesto (ICMS o ISS) del' )
aAdd( aHlpSpa, 'documento de flete en el archivo de' )
aAdd( aHlpSpa, 'importacion' )

PutHelp( "PGXG_PCIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_PCIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de tributa็ao do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Taxation type of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de tributacion del documento de' )
aAdd( aHlpSpa, 'flete' )

PutHelp( "PGXG_TRBIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_TRBIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso cubado da carga em kilogramas' )
aHlpEng := {}
aAdd( aHlpEng, 'Cubic load weight in kilograms.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Peso cubicado de la carga en kilogramos' )

PutHelp( "PGXG_PESOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_PESOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso real da carga em kilogramas' )
aHlpEng := {}
aAdd( aHlpEng, 'Real load weight in kilograms.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Peso real de la carga en kilogramos' )

PutHelp( "PGXG_PESOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_PESOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Frete peso do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Weight freight of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Flete peso del documento de flete' )

PutHelp( "PGXG_FRPESO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_FRPESO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Frete valor do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Value freight of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Flete valor del documento de flete.' )

PutHelp( "PGXG_FRVAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_FRVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do imposto (ICMS ou ISS) do' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Tax value (ICMS or ISS) of freight' )
aAdd( aHlpEng, 'document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del impuesto (ICMS o ISS) del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGXG_VLIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_VLIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do pedแgio do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Toll value of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del peaje del documento de flete.' )

PutHelp( "PGXG_PEDAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_PEDAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor das taxas do documento de frete' )
aAdd( aHlpPor, 'somadas' )
aHlpEng := {}
aAdd( aHlpEng, 'Total value of freight document rates.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de las tasas del documento de' )
aAdd( aHlpSpa, 'flete sumadas.' )

PutHelp( "PGXG_TAXAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_TAXAS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor total do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Total value of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor total del documento de flete.' )

PutHelp( "PGXG_VLDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_VLDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor usado como base de cแlculo de' )
aAdd( aHlpPor, 'imposto do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used as tax calculation base of' )
aAdd( aHlpEng, 'freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado como base de calculo de' )
aAdd( aHlpSpa, 'impuesto del documento de flete.' )

PutHelp( "PGXG_BASIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_BASIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento de origem do' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of origin document of freight' )
aAdd( aHlpEng, 'document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de origen del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGXG_ORISER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_ORISER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento de origem do' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of origin document of freight' )
aAdd( aHlpEng, 'document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de origen del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGXG_ORINR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_ORINR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Chave de valida็ao do CT-e na SEFAZ' )
aHlpEng := {}
aAdd( aHlpEng, 'Validation key of CT-e in SEFAZ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clave de validacion del e-CT en la' )
aAdd( aHlpSpa, 'SEFAZ.' )

PutHelp( "PGXG_CTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CTE" + CRLF

//
// Helps Tabela GXH
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu o Documento de Frete' )
aAdd( aHlpPor, '(ao qual o Documento de Carga estแ' )
aAdd( aHlpPor, 'associado).' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch which received the Freight' )
aAdd( aHlpEng, 'Document (whose Cargo Document is' )
aAdd( aHlpEng, 'associated to).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio el Documento de' )
aAdd( aHlpSpa, 'Flete (al cual el Documento de Carga' )
aAdd( aHlpSpa, 'esta asociado).' )

PutHelp( "PGXH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero sequencial de importa็ao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Import sequential number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema.' )

PutHelp( "PGXH_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_NRIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do documento de carga no' )
aAdd( aHlpPor, 'documento de frete no arquivo de' )
aAdd( aHlpPor, 'importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of load document in freight' )
aAdd( aHlpEng, 'document in import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del documento de carga en el' )
aAdd( aHlpSpa, 'documento de flete en el archivo de' )
aAdd( aHlpSpa, 'importacion.' )

PutHelp( "PGXH_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_SEQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente do emissor do' )
aAdd( aHlpPor, 'documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGXH_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de carga.' )

PutHelp( "PGXH_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_SERDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'No. of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de carga.' )

PutHelp( "PGXH_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_NRDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do tipo do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of load document type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de documento de carga.' )

PutHelp( "PGXH_TPDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_TPDC" + CRLF

//
// Helps Tabela GXI
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu a Fatura de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch which received Freight Invoice.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio la Factura de' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGXI_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero sequencial de importa็ao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequential import number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema.' )

PutHelp( "PGXI_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_NRIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da linha correspondente เ fatura' )
aAdd( aHlpPor, 'no arquivo de importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of row corresponding to invoice' )
aAdd( aHlpEng, 'in the import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la linea correspondiente a la' )
aAdd( aHlpSpa, 'factura en el archivo de importacion.' )

PutHelp( "PGXI_EDINRL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDINRL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conte๚do da linha correspondente เ' )
aAdd( aHlpPor, 'fatura no arquivo de importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Content of row corresponding to invoice' )
aAdd( aHlpEng, 'in the import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Contenido de la linea correspondiente a' )
aAdd( aHlpSpa, 'la factura en el archivo de importacion.' )

PutHelp( "PGXI_EDILIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDILIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Arquivo de importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Archivo de importacion.' )

PutHelp( "PGXI_EDIARQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDIARQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Import date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la importacion.' )

PutHelp( "PGXI_DTIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_DTIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ao da fatura importada do arquivo' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of invoice imported in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la factura importada del' )
aAdd( aHlpSpa, 'archivo en el sistema.' )

PutHelp( "PGXI_EDISIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDISIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mensagens ocorridas no processamento da' )
aAdd( aHlpPor, 'fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Messages generated in invoice processing' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Mensajes ocurridas en el procesamiento' )
aAdd( aHlpSpa, 'de la factura.' )

PutHelp( "PGXI_EDIMSG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDIMSG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente correspondente ao' )
aAdd( aHlpPor, 'CNPJ do emissor da fatura de frete do' )
aAdd( aHlpPor, 'arquivo de importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to CNPJ of' )
aAdd( aHlpEng, 'issuer of freight invoice of the import' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al' )
aAdd( aHlpSpa, 'CNPJ del emisor de la factura de flete' )
aAdd( aHlpSpa, 'del archivo de importacion.' )

PutHelp( "PGXI_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice series' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie de la factura.' )

PutHelp( "PGXI_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice number' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura.' )

PutHelp( "PGXI_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_NRFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissใo da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice issue date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision de la factura.' )

PutHelp( "PGXI_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice Value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la factura.' )

PutHelp( "PGXI_VLFATU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_VLFATU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do desconto a ser concedido เ' )
aAdd( aHlpPor, 'fatura quando pago at้ a data mแxima' )
aAdd( aHlpPor, 'para desconto' )
aHlpEng := {}
aAdd( aHlpEng, 'Discount value to be granted to invoice' )
aAdd( aHlpEng, 'when paid until maximum date for' )
aAdd( aHlpEng, 'discount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del descuento que se concedera a' )
aAdd( aHlpSpa, 'la factura cuando se pague hasta la' )
aAdd( aHlpSpa, 'fecha maxima para descuento.' )

PutHelp( "PGXI_VLDESC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_VLDESC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do ICMS dos documentos de frete da' )
aAdd( aHlpPor, 'fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS value of freight documents of the' )
aAdd( aHlpEng, 'invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del ICMS de los documentos de' )
aAdd( aHlpSpa, 'flete da factura.' )

PutHelp( "PGXI_VLICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_VLICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor dos juros de mora quando a fatura' )
aAdd( aHlpPor, 'for paga com atraso' )
aHlpEng := {}
aAdd( aHlpEng, 'Interest on arrears when invoice is paid' )
aAdd( aHlpEng, 'late.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de los intereses de mora cuando la' )
aAdd( aHlpSpa, 'factura se paga atrasada.' )

PutHelp( "PGXI_VLJURO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_VLJURO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do vencimento da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice due date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha del vencimiento de la factura.' )

PutHelp( "PGXI_DTVENC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_DTVENC" + CRLF

//
// Helps Tabela GXJ
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu a Fatura de Frete (a' )
aAdd( aHlpPor, 'qual o Documento de Frete estแ' )
aAdd( aHlpPor, 'associado).' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch which received reight Invoice' )
aAdd( aHlpEng, '(whose Freight Document is linked to).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio la Factura de Flete' )
aAdd( aHlpSpa, '(al cual el Documento de Flete esta' )
aAdd( aHlpSpa, 'asociado).' )

PutHelp( "PGXJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero sequencial de importa็ao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Import sequential number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema.' )

PutHelp( "PGXJ_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_NRIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do documento de frete na' )
aAdd( aHlpPor, 'fatura de frete do arquivo de importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of freight document in freight' )
aAdd( aHlpEng, 'invoice of the import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del documento de flete en la' )
aAdd( aHlpSpa, 'factura de flete del archivo de' )
aAdd( aHlpSpa, 'importacion.' )

PutHelp( "PGXJ_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_SEQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de flete.' )

PutHelp( "PGXJ_SERDF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_SERDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de flete.' )

PutHelp( "PGXJ_NRDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_NRDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da esp้cie do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of freight document type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de documento de flete.' )

PutHelp( "PGXJ_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_CDESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Emissor do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuer of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Emisor del documento de flete.' )

PutHelp( "PGXJ_EMISDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_EMISDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissใo do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Issue date of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision del documento de flete.' )

PutHelp( "PGXJ_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_DTEMIS" + CRLF

//
// Helps Tabela GXL
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu a Importa็ใo de' )
aAdd( aHlpPor, 'Ocorr๊ncia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch that received the Event Import.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio la Importacion de' )
aAdd( aHlpSpa, 'Ocurrencia.' )

PutHelp( "PGXL_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero sequencial de importa็ao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Import sequential number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema.' )

PutHelp( "PGXL_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_NRIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente correspondente ao' )
aAdd( aHlpPor, 'transportador da ocorr๊ncia' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to' )
aAdd( aHlpEng, 'occurrence carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al' )
aAdd( aHlpSpa, 'transportador de la ocurrencia.' )

PutHelp( "PGXL_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_CDTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da ocorr๊ncia no arquivo de' )
aAdd( aHlpPor, 'importa็ao' )
aHlpEng := {}
aAdd( aHlpEng, 'Occurrence date in import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la ocurrencia en el archivo de' )
aAdd( aHlpSpa, 'importacion.' )

PutHelp( "PGXL_DTOCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_DTOCOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio da ocorr๊ncia no arquivo de' )
aAdd( aHlpPor, 'importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Occurrence time in import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario de la ocurrencia en el archivo' )
aAdd( aHlpSpa, 'de importacion.' )

PutHelp( "PGXL_HROCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_HROCOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente emissor do documento' )
aAdd( aHlpPor, 'de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGXL_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento de carga da' )
aAdd( aHlpPor, 'ocorr๊ncia' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of occurrence load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de carga de la' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGXL_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_SERDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento de carga da' )
aAdd( aHlpPor, 'ocorr๊ncia' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of occurrence load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de carga de la' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGXL_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_NRDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da ocorr๊ncia no arquivo de' )
aAdd( aHlpPor, 'importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of occurrence in import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la ocurrencia en el archivo de' )
aAdd( aHlpSpa, 'importacion.' )

PutHelp( "PGXL_CODOCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_CODOCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observa็oes contantes no arquivo de' )
aAdd( aHlpPor, 'importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Observations in import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Observaciones que constan en el archivo' )
aAdd( aHlpSpa, 'de importacion.' )

PutHelp( "PGXL_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ao da ocorr๊ncia importada pelo' )
aAdd( aHlpPor, 'arquivo no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of occurrence imported by the' )
aAdd( aHlpEng, 'file in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la ocurrencia importada por' )
aAdd( aHlpSpa, 'el archivo en el sistema.' )

PutHelp( "PGXL_EDISIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDISIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mensagens ocorridas no processamento da' )
aAdd( aHlpPor, 'ocorr๊ncia' )
aHlpEng := {}
aAdd( aHlpEng, 'Messages generated in occurrence' )
aAdd( aHlpEng, 'processing' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Mensajes ocurridas en el procesamiento' )
aAdd( aHlpSpa, 'de la ocurrencia.' )

PutHelp( "PGXL_EDIMSG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDIMSG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da linha correspondente เ' )
aAdd( aHlpPor, 'ocorr๊ncia no arquivo de importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of row corresponding to' )
aAdd( aHlpEng, 'occurrence in the import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la linea correspondiente a la' )
aAdd( aHlpSpa, 'ocurrencia en el archivo de importacion.' )

PutHelp( "PGXL_EDINRL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDINRL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conte๚do da linha da ocorr๊ncia no' )
aAdd( aHlpPor, 'arquivo de importa็ใo' )
aHlpEng := {}
aAdd( aHlpEng, 'Content of occurrence row in the import' )
aAdd( aHlpEng, 'file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Contenido de la linea de la ocurrencia' )
aAdd( aHlpSpa, 'en el archivo de importacion.' )

PutHelp( "PGXL_EDILIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDILIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Arquivo de importa็ao do EDI' )
aHlpEng := {}
aAdd( aHlpEng, 'EDI import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Archivo de importacion del EDI.' )

PutHelp( "PGXL_EDIARQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDIARQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da importa็ao do arquivo' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of file import' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la importacion del archivo.' )

PutHelp( "PGXL_DTIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_DTIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da observa็ใo da ocorr๊ncia' )
aAdd( aHlpPor, 'segundo o layout OCOREN v 3.1 do padrใo' )
aAdd( aHlpPor, 'Proceda.' )
aHlpEng := {}
aAdd( aHlpEng, 'Observation code of occurrence according' )
aAdd( aHlpEng, 'to layout  OCOREN v 3.1 from Proceda.' )
aAdd( aHlpEng, 'standard' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la observacion de la' )
aAdd( aHlpSpa, 'ocurrencia segun el layout OCOREN v 3.1' )
aAdd( aHlpSpa, 'del estandar Proceda.' )

PutHelp( "PGXL_CODOBS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_CODOBS" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlpXบ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Perguntas ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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
// Helps Perguntas GFEA115
//
aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial do Transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11501.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11501" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final do Transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11502.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11502" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio de importa็ใo dos arquivos' )
aAdd( aHlpPor, 'EDI.' )
aAdd( aHlpPor, 'OBS: Caso seja diret๓rio compartilhado' )
aAdd( aHlpPor, 'da rede, certifique-se que o servi็o do' )
aAdd( aHlpPor, 'Protheus tenha permissใo de leitura no' )
aAdd( aHlpPor, 'diret๓rio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11503.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11503" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio onde os arquivos importados' )
aAdd( aHlpPor, 'com sucesso serใo movidos.' )
aAdd( aHlpPor, 'OBS: A importa็ใo com sucesso significa' )
aAdd( aHlpPor, 'que o arquivo ้ valido e nใo contempla' )
aAdd( aHlpPor, 'as valida็oes e consist๊ncia do conte๚do' )
aAdd( aHlpPor, 'do registro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11504.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11504" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio onde os arquivos invแlidos' )
aAdd( aHlpPor, 'serใo movidos.' )
aAdd( aHlpPor, 'OBS: Arquivos invแlidos sใo arquivos com' )
aAdd( aHlpPor, 'layout nใo suportado ou corrompidos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11505.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11505" + CRLF

//
// Helps Perguntas GFEA116
//
aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial do Transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11601.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11601" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final do Transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11602.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11602" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial onde as faturas importadas serใo' )
aAdd( aHlpPor, 'geradas.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11603.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11603" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio de importa็ใo dos arquivos' )
aAdd( aHlpPor, 'EDI.' )
aAdd( aHlpPor, 'OBS: Caso seja diret๓rio compartilhado' )
aAdd( aHlpPor, 'da rede, certifique-se que o servi็o do' )
aAdd( aHlpPor, 'Protheus tenha permissใo de leitura no' )
aAdd( aHlpPor, 'diret๓rio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11604.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11604" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio onde os arquivos importados' )
aAdd( aHlpPor, 'com sucesso serใo movidos.' )
aAdd( aHlpPor, 'OBS: A importa็ใo com sucesso significa' )
aAdd( aHlpPor, 'que o arquivo ้ valido e nใo contempla' )
aAdd( aHlpPor, 'as valida็oes e consist๊ncia do conte๚do' )
aAdd( aHlpPor, 'do registro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11605.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11605" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio onde os arquivos invแlidos' )
aAdd( aHlpPor, 'serใo movidos.' )
aAdd( aHlpPor, 'OBS: Arquivos invแlidos sใo arquivos com' )
aAdd( aHlpPor, 'layout nใo suportado ou corrompidos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11606.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11606" + CRLF

//
// Helps Perguntas GFEA117
//
aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial do Transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11701.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11701" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final do Transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11702.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11702" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial onde as ocorr๊ncias importadas' )
aAdd( aHlpPor, 'serใo geradas.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11703.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11703" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio de importa็ใo dos arquivos' )
aAdd( aHlpPor, 'EDI.' )
aAdd( aHlpPor, 'OBS: Caso seja diret๓rio compartilhado' )
aAdd( aHlpPor, 'da rede, certifique-se que o servi็o do' )
aAdd( aHlpPor, 'Protheus tenha permissใo de leitura no' )
aAdd( aHlpPor, 'diret๓rio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11704.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11704" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio onde os arquivos importados' )
aAdd( aHlpPor, 'com sucesso serใo movidos.' )
aAdd( aHlpPor, 'OBS: A importa็ใo com sucesso significa' )
aAdd( aHlpPor, 'que o arquivo ้ valido e nใo contempla' )
aAdd( aHlpPor, 'as valida็oes e consist๊ncia do conte๚do' )
aAdd( aHlpPor, 'do registro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11705.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11705" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Diret๓rio onde os arquivos invแlidos' )
aAdd( aHlpPor, 'serใo movidos.' )
aAdd( aHlpPor, 'OBS: Arquivos invแlidos sใo arquivos com' )
aAdd( aHlpPor, 'layout nใo suportado ou corrompidos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFEA11706.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFEA11706" + CRLF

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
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


///////////////////////////////////////////////////////////////////////////
