#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11515 บ Autor ณ TOTVS Protheus     บ Data ณ  01/02/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11515   - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GFE11515( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11515", "Aguarde, atualizando ...", .F. )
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
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11515" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11515" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  01/02/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11515", @cTexto)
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
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de parโmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )
			
			GFEUMANATU("U_GFE11515")
			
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
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  01/02/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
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
// Tabela GW6
//
aAdd( aSX3, {'GW6','01','GW6_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GW6','02','GW6_EMIFAT','C',14,0,'Emissor','Emisor','Issuer','Emissor da fatura','Emisor de la factura','Invoice Issuer','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',1,M->GW6_EMIFAT,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ') .AND. GFEA070AV()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','inclui','','052','1','S'} )
aAdd( aSX3, {'GW6','03','GW6_NMEMIT','C',80,0,'Nome','Nombre','Name','Nome do emissor','Nombre del emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW6->GW6_EMIFAT,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW6->GW6_EMIFAT,"GU3_NMEMIT")','059','1','S'} )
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
aAdd( aSX3, {'GW6','26','GW6_SITFIN','C',1,0,'Sit. Financ.','Situacion Fi','Fin.Status','Situacao no Financeiro','Situaci๓n del Financiero','Financial Status','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','1=Nao Enviada;2=Pendente;3=Rejeitada;4=Atualizada;5=Pendente Desatualizacao','1=No Enviada;2=Pendiente;3=Rechazada;4=Actualizada;5=Pendente Desatualizacao','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Pendente Desatualizacao','','','','','2','S'} )
aAdd( aSX3, {'GW6','27','GW6_DTFIN','D',8,0,'Dt Env Finan','Fc Env Finan','FinanSend.Dt','Data envio ao Financeiro','Fecha envio al Financiero','Financial Date Send','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','28','GW6_HRFIN','C',5,0,'Hr Env Finan','Hr Env Finan','Fin Send Hr','Hora envio ao Financeiro','Hora envio al Financiero','Financial Send Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','29','GW6_USUFIN','C',50,0,'Usr Env Fin','Usr Env Fin','Fin Send Usr','Usuario envio Financeiro','Usuario envio Financiero','User of financials sen','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','30','GW6_OBS','M',10,0,'Observacao','Observacion','Note','Observacao','Observacion','Note','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','31','GW6_DSICCD','C',5,0,'Cod ICMS Ret','Cod ICMS Ret','ICMS With.C.','C๓digo Imposto ICMS Retid','Codigo Impuesto ICMS Ret','ICMS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSICCD","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','32','GW6_DSICCL','C',14,0,'Cla ICMS Ret','Cla ICMS Ret','ICMS With.C.','Class Imposto ICMS Retido','Clas Impuesto ICMS Reten','ICMS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSICCL","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','33','GW6_DSISCD','C',5,0,'Cod ISS Ret','Cod ISS Ret','ISS With.Cat','C๓digo Imposto ISS Retido','Codigo Impuesto ISS Reten','ISS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCD","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','34','GW6_DSISCL','C',14,0,'Cla ISS Ret','Cla ISS Ret','ISS With.Cat','Class Imposto ISS Retido','Clas Impuesto ISS Retenid','ISS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCL","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','35','GW6_DSESPF','C',2,0,'Esp Tit Fat','Esp Tit Fact','Inv.BillType','Esp้cie de Tํtulo Fatura','Especie de Tํtulo Factura','Invoice Bill type','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSESPF","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','36','GW6_PRNAT','C',10,0,'Natureza Tit','Natur. Titul','Bill Catg.','Natureza de Tํtulo','Naturaleza de Titulo','Bill Cartegory','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_PRNAT","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','37','GW6_MATREX','C',8,0,'Mat Trad Ext','Mat Trad Ext','Mat Trad Ext','Matriz Traducao Externa','Matriz Traducao Externa','Matriz Traducao Externa','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_MATREX","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','38','GW6_MOTFIN','M',10,0,'Mot Rej Fin','Mt.Rech.Fin','Fin.Rej.Rs.','Mot. Rejei็ใo Financeiro','Motivo Rechazo Financiero','Fin.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','2','S'} )
//
// Tabela GWJ
//
aAdd( aSX3, {'GWJ','01','GWJ_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWJ','02','GWJ_NRPF','C',8,0,'Pre-fatura','Pre-factura','Pre-Invoice','Numero da Pre-fatura','Numero de Factura Previa','Pre-Invoice Number','99999999','ExistChav("GWJ")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','Inclui','','','','S'} )
aAdd( aSX3, {'GWJ','03','GWJ_CDTRP','C',14,0,'Transp','Transp','Carrier','Transportador','Transportador','Carrier','@!','ExistCpo("GU3",GWJ_CDTRP)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GWJ','04','GWJ_NMTRP','C',80,0,'Nome Transp','Nomb Transp','Carrier Name','Nome do Transportador','Nombre del Transportador','Carrier Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWJ->GWJ_CDTRP,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GWJ->GWJ_CDTRP,"GU3_NMEMIT")','059','','S'} )
aAdd( aSX3, {'GWJ','05','GWJ_SIT','C',1,0,'SItuacao','SItuacion','Status','Situacao','Situacion','Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(151) + Chr(192),'','','','N','A','R','','','1=Pendente;2=Enviada;3=Confirmada;4=Cancelada','1=Pendiente;2=Enviada;3=Confirmada;4=Anulada','1=Pending;2=Sent;3=Confirmed;4=Canceled','','','"1"','','','S'} )
aAdd( aSX3, {'GWJ','06','GWJ_DTVCTO','D',8,0,'Data Vencto.','Fecha Vencto','Due Date','Data de Vencimento','Fecha de Vencimiento','Due Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','07','GWJ_DTIMPL','D',8,0,'Dt Criacao','Fch Creacion','Creation Dt','Data de criacao','Fecha de creacion','Creation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','08','GWJ_HRIMPL','C',5,0,'Hr Criacao','Hr Creacion','Creat. Hr','Horario de criacao','Horario de creacion','Creation Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'TIME()','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','09','GWJ_USUIMP','C',50,0,'Gerado Por','Generado Por','Generated by','Usuario Gerador','Usuario Generador','Generator User','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cUserName','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','10','GWJ_DTAPR','D',8,0,'Data Aprov','Fecha Aprob','Approv Date','Data da Aprovacao','Fecha de la Aprobacion','Approval Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','11','GWJ_DSEPRO','C',2,0,'Esp Provisใo','Esp.Provisio','Tp.Estim','Esp้cie de Provisใo','Especie de Previsi๓n','Type of Estimation','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetNewPar("MV_DSEPRO","")','',1,	Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','12','GWJ_DSEPRE','C',2,0,'Esp Previsใo','Esp.Provisio','Tp.Estim','Esp้cie de Previsใo','Especie de Previsi๓n','Type of Estimation','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetNewPar("MV_DSEPRE","")','',1,	Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','13','GWJ_HRAPR','C',5,0,'Hora Aprov','Hora Aprobac','Approv.Time','Hora da aprovacao','Hora de la aprobacion','Approval Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','14','GWJ_USUAPR','C',50,0,'Usuar Aprov','Usuar Aprob','Approv User','Usuario de aprovacao','Usuario de aprobacion','User of approval','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','15','GWJ_DTENV','D',8,0,'Data Envio','Fecha Envio','Submission D','Data de Envio','Fecha de Envio','Submission Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','16','GWJ_HRENV','C',5,0,'Hora Envio','Hora Envio','Send. Time','Horario de envio','Horario de envio','submission Hr','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','17','GWJ_USUENV','C',50,0,'Usuar Envio','Usuar Envio','Sub User','Usuario do envio','Usuario del envio','User of sending','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','18','GWJ_DTCANC','D',8,0,'Data Cancel','Fecha Anul.','Canc.Date','Data de cancelamento','Fecha de Anulacion','Canceling Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','19','GWJ_HRCAN','C',5,0,'Hora Cancel','Hora Anulac','Cancel Hour','Hora de cancelamento','Hora de anulacion','Canceling Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','20','GWJ_USUCAN','C',50,0,'Usuar Cancel','Usuar Anulac','Cancel User','Usuario de cancelamento','Usuario de anulacion','User Canceling','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','21','GWJ_MOTCAN','M',10,0,'Motivo Canc','Motivo Anula','Canc Reason','Motivo do Cancelamento','Motivo de la anulacion','Canceling Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','22','GWJ_EMIFAT','C',14,0,'Emis Fatura','Emis Factura','Inv. Issue','Emissor da Fatura','Emisor de la Factura','Invoice Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GWJ','23','GWJ_SERFAT','C',5,0,'Serie Fatura','Serie Factur','Invoice Ser.','Serie da Fatura','Serie de la Factura','Invoice Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','24','GWJ_NRFAT','C',16,0,'Nr Fatura','Nr Factura','Invoice Nmb','Numero da Fatura','Numero de la Factura','Invoice Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','25','GWJ_DTEMFA','D',8,0,'Dt Emis Fat','Fc Emis Fact','Inv Issue Dt','Data de Emissao da Fatura','Fecha de Emision Factura','Invoice Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','26','GWJ_FILFAT','C',2,0,'Filial Fat','Suc. Fact.','Inv. Branch','Filial da Fatura','Sucursal de la Factura','Inv. Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWJ','27','GWJ_SITFIN','C',1,0,'Sit. Financ.','Situacion Fi','Fin.Status','Situacao no Financeiro','Situaci๓n del Financiero','Financial Status','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(134) + Chr(192),'','','','S','V','R','','','1=Nao Enviada;2=Pendente;3=Rejeitada;4=Atualizada;5=Pendente Desatualizacao','1=No Enviada;2=Pendiente;3=Rechazada;4=Actualizada;5=Pendente Desatualizacao','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Pendente Desatualizacao','','','','','','S'} )
aAdd( aSX3, {'GWJ','28','GWJ_MOTFIN','M',80,0,'Mot Rejei็ใo','Mot.Rechazo','Rejec.Reason','Motivo Rejei็ใo','Motivo Rechazo','Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','29','GWJ_DTFIN','D',8,0,'Dt Envio Fin','Fc.Envio Fin','','Data Envio Financeiro','Fecha Envio Financiero','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','30','GWJ_MATREX','C',8,0,'Mat Trad Ext','Mat Trad Ext','Mat Trad Ext','Matriz Traducao Externa','Matriz Traducao Externa','Matriz Traducao Externa','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetNewPar("MV_MATREX","")','',1,	Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S'} )
//
// Tabela GW2
//
aAdd( aSX3, {'GW2','01','GW2_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GW2','02','GW2_NRCONT','C',8,0,'Nr Contrato','Nr Contrato','Contract No.','Nr Contrato com Autonomo','Nr Contrato con Autonomo','Contract Number w/ Freela','99999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("GW2","GW2_NRCONT")','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','03','GW2_SITCON','C',1,0,'Situacao','Situacion','Status','Situacao Contrato','Situacion Contrato','Contract Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','1=Criado;2=Confirmado;3=Impresso;4=Cancelado','1=Creado;2=Confirmado;3=Impreso;4=Anulado','1=Created;2=Confirmed;3=Printing;4=Cancelled','','','','','1','S'} )
aAdd( aSX3, {'GW2','04','GW2_DTCRIA','D',8,0,'Dt Criacao','Fch Creacion','Creation Dt','Data de Criacao','Fecha de Creacion','Creation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','05','GW2_DTVENC','D',8,0,'Dt Vencto','Fch Vencto','Due Dt','Data Vencimento','Fecha Vencimiento','Due Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','06','GW2_CDPROP','C',14,0,'Proprietario','Propietario','Owner','Cod Proprietario','Cod Propietario','Owner Cd','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3AUT',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GW2','07','GW2_NMABRV','C',12,0,'Nome Abrev','Nombr Abrev','Name Abrev','Nome Abreviado/Apelido','Nombre Abreviado/Apodo','Short Name / Nickname','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+M->GW2_CDPROP,"GU3_NMABRV"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','Posicione("GU3",1,xFilial("GU3")+GW2->GW2_CDPROP,"GU3_NMABRV")','','1','S'} )
aAdd( aSX3, {'GW2','08','GW2_QTDEIR','N',2,0,'Nr Depend.','Nr Depend.','Dependent Nr','Nr Dependentes','Nr Dependientes','Number of Dependents','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','09','GW2_CDMTR','C',6,0,'Motorista','Conductor','Driver','Codigo Motorista','Codigo Conductor','Driver Code','@!','ExistCpo("GUU")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUU',1,	Chr(146) + Chr(192),'','S','','N','A','R','','','','','','','','','054','1','S'} )
aAdd( aSX3, {'GW2','10','GW2_NMMTR','C',50,0,'Nom Motorist','Nom Conducto','Driver Name','Nome do Motorista','Nombre del Conductor','Driver Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+GW2->GW2_CDMTR,"GUU_NMMTR"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','11','GW2_DTIMPR','D',8,0,'Dt Impressao','Fc Impresion','Print Dt','Data Impressao.','Fecha Impresion','Print Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','12','GW2_VLMUDE','N',12,2,'Mult Atr Des','Mult Atr Des','Unl Del. Fin','Multa Atraso Descarga','Multa Atraso Descarga','Unload Delay Fine','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','13','GW2_VLMUEN','N',12,2,'Multa Atr En','Multa Atr En','Lt.Del.Fine','Multa Atrado na Entrega','Multa Atraso en Entrega','Late Delivery Fine','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','14','GW2_CDVEI1','C',16,0,'Veiculo 1','Vehiculo 1','Vehicle 1','Cod Veiculo 1','Codigo Vehiculo 1','Vehicle Cd 1','@!','GFEExistC(' + DUPLAS  + 'GU8' + DUPLAS  + ',1,M->GW2_CDVEI1,' + DUPLAS  + 'GU8->GU8_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','15','GW2_PLACA1','C',8,0,'Placa 1','Matricula 1','Plate 1','Placa do Veiculo 1','Matricula de Vehiculo 1','Vehicle Plate   1','@R XXX-9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU8",1,XFILIAL("GU8")+GW2->GW2_CDVEI2,"GU8_PLACA"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','16','GW2_CDVEI2','C',16,0,'Veiculo 2','Vehiculo 2','Vehicle 2','Cod Veiculo 2','Cod Vehiculo 2','Vehicle Cd 2','@!','GFEExistC(' + DUPLAS  + 'GU8' + DUPLAS  + ',1,M->GW2_CDVEI2,' + DUPLAS  + 'GU8->GU8_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','17','GW2_PLACA2','C',8,0,'Placa 2','Matricula 2','Plate 2','Placa do Veiculo 2.','Matricula de Vehiculo 2.','Vehicle Plate   2.','@R XXX-9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU8",1,XFILIAL("GU8")+GW2->GW2_CDVEI2,"GU8_PLACA"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','18','GW2_CDVEI3','C',16,0,'Veiculo 3','Vehiculo 3','Vehicle 3','Cod Veiculo 3','Cod Vehiculo 3','Vehicle Cd 3','@!','GFEExistC(' + DUPLAS  + 'GU8' + DUPLAS  + ',1,M->GW2_CDVEI3,' + DUPLAS  + 'GU8->GU8_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','19','GW2_PLACA3','C',8,0,'Placa 3','Matricula 3','Plate 3','Placa do Veiculo 3','Matricula de Vehiculo 3','Vehicle Plate   3','@R XXX-9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU8",1,XFILIAL("GU8")+GW2->GW2_CDVEI3,"GU8_PLACA"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','20','GW2_LOCCAR','C',50,0,'Local Carga','Local Carga','Load Place','Local de Carregamento.','Local de Carrega','Loading Place','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','21','GW2_LOCDES','C',50,0,'Loc Descarga','Loc Descarga','Unload Plac.','Local de Descarga','Local de Descarga','Place of Unload','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','22','GW2_RESCAR','C',50,0,'Resp Carga','Resp Carga','Cargo Respon','Responsavel Carga','Responsable Carga','Responsible for Cargo','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','23','GW2_RESDES','C',30,0,'Resp. Descar','Resp. Descar','Unload Respo','Responsavel Descarga.','Responsable Descarga.','Responsible for Unload','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','24','GW2_PZCARG','C',12,0,'Prz Carga','Plz Carga','Load Deadl.','Prazo Carga','Plazo Carga','Load deadline','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','25','GW2_PZDESC','C',12,0,'Prz Descarga','Plz Descarga','Unld Deadlin','Prazo Descarga','Plazo Descarga','Unload Deadline','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','26','GW2_QTENTR','N',3,0,'Nr Entregas','Nr Entregas','Deliv. Nmr','Nr Entregas','Nr Entregas','Number os Deliveries','999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','27','GW2_PZENTR','C',12,0,'Prz Entrega','Plz Entrega','Delivery Dt.','Prazo Entrega','Plazo Entrega','Delivery Date','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','28','GW2_QTPESO','N',13,5,'Peso','Peso','Weight','Peso','Peso','Weight','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','29','GW2_QTDIST','N',8,1,'Distancia','Distancia','Distance','Distancia','Distancia','Distance','@E 999,999.9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','30','GW2_CIDORI','C',7,0,'Cidade Orig','Ciudad Orig','Orig City','Cidade Origem','Ciudad Origen','Origin City','9999999','GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',1,M->GW2_CIDORI,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7GUA',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','053','3','S'} )
aAdd( aSX3, {'GW2','31','GW2_NMCIDO','C',50,0,'Cidade Orig','Ciudad Orige','Orig City','Cidade Origem','Ciudad Origen','Origin City','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GW2->GW2_CIDORI,"GU7_NMCID"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','32','GW2_CIDDES','C',7,0,'Cidade Term','Ciudad Term','End City','Cidade T้rmino','Ciudad Termino','End City','9999999','GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',1,M->GW2_CIDDES,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7GUA',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','053','3','S'} )
aAdd( aSX3, {'GW2','33','GW2_NMCIDT','C',50,0,'Cidade Termi','Ciudad Termi','Final City','Cidade Termino','Ciudad Termino','City Termino','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GW2->GW2_CIDDES,"GU7_NMCID"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','34','GW2_TEST1','C',30,0,'Testemunha 1','Testigo 1','Witness 1','Nome da Testemunha 1','Nombre del Testigo 1','Witness 1 Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','35','GW2_TEST2','C',30,0,'Testemunha 2','Testigo 2','Witness 2','Nome da Testemunha 2','Nombre del Testigo 2','Witness 2 Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','36','GW2_USUCRI','C',50,0,'Usuario','Usuario','User','Usuario Criacao','Usuario Creacion','User Creation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cUserName','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','37','GW2_ACINT','C',1,0,'Acao de Int','Accion Inte','Integr.Actio','Acao de Integracao','Accion de Integracion','Integration Action','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','1=Financeiro;2=RH;3=Apropriacao Despesa','1=Financeiro;2=RH;3=Apropriacao Despesa','1=Financeiro;2=RH;3=Apropriacao Despesa','','','','','4','S'} )
aAdd( aSX3, {'GW2','38','GW2_SITFIN','C',1,0,'Situacao Fin','Situacion Fi','Fin.Status','Situacao Financeiro','Situaci๓n Financiero','Fin.Status','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Cancelamento','1=No Enviada;2=Pendiente;3=Rechazada;4=Actualizada;5=Pendente Cancelamento','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Pendente Cancelamento','','','','','4','S'} )
aAdd( aSX3, {'GW2','39','GW2_DTFIN','D',8,0,'Dt Env Finan','Fch Env Fina','FinanSend.Dt','Data Envio ao Financeiro','Fecha Envio a Financiero','Date of Sending to Financ','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','40','GW2_HRFIN','C',5,0,'Hr Env Finan','Hr Env Finan','Fin.Send Hr','Hora Envio ao Financeiro','Hora Envio a Financiero','Send Hour to Financial','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','41','GW2_USUFIN','C',50,0,'Usr Env Fin','Usr Env Fin','Fin.Send Usr','Usuario Envio Financeiro','Usuario Envio Financiero','User Financial Send.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','42','GW2_SITRH','C',1,0,'Situacao RH','Situacion RH','HR Situation','Situacao Recursos Humanos','Situacion Recursos Humano','Human Resources Situation','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado;5=Pendente Desatualizacao','1=Not Sent;2=Pending;3=Rejected;4=Update;5=Pendente Desatualizacao','','','','','4','S'} )
aAdd( aSX3, {'GW2','43','GW2_DTRH','D',8,0,'Dt Env RH','Fch Env RH','HR Send. Dt','Data Envio ao RH','Fecha Envio a RRHH','Date of Sending to HR','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','44','GW2_HRRH','C',5,0,'Hr Env RH','Hr Env RH','HR Send Hr','Hora Envio ao RH','Hora Envio al RRHH','Send Hour to HR','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','45','GW2_USURH','C',50,0,'Usr Env RH','Usr Env RH','HR Send User','Usuario Envio RH','Usuario Envio RRHH','User HR Send.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','46','GW2_SITREC','C',1,0,'Sit Receb','Sit Recib','Receipt Stat','Situacao Recebedoria','Situaci necebedoria','Receipt Status','@!','Pertence("123456")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao;6=Nao se Aplica','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado;5=Pendente Desatualizacao;6=Nao se Aplica','1=Not Sent;2=Pending;3=Rejected;4=Update;5=Pendente Desatualizacao;6=Nao se Aplica','','','','','4','S'} )
aAdd( aSX3, {'GW2','47','GW2_DTREC','D',8,0,'Dt Env Rec','Fch Env Rec','Dt Sent T.A.','Data Envio Recebedoria','Fecha Envio Rec.','Date Sent Tax Authority','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','48','GW2_HRREC','C',5,0,'Hr Env Rec','Hr Env Rec','Tm Sent T.A.','Hora Envio Recebedoria','Hora Envio Rec.','Time Sent Tax Authority','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','49','GW2_USUREC','C',50,0,'Usr Env Rec','Usr Env Rec','Us Sub TA','Usuแrio Envio Recebedoria','Usuario Envio Rec.','User Subm. Tax Auth.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','50','GW2_DTCANC','D',8,0,'Dt Cancela','Fch Anulacio','Cancel Date','Data Cancelamento','Fecha de Anulacion','Canceling Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','51','GW2_USUCAN','C',50,0,'Usuario Canc','Usuario Anul','Canc.User','Usuario Cancelamento.','Usuario Anulacion','User Canceling.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','52','GW2_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','53','GW2_VLISS','N',12,2,'ISS Recolher','ISS Recoger','ISS Payable','ISS a Recolher','ISS por Recoger','ISS Payable','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','54','GW2_VLBAIN','N',12,2,'Base INSS','Base INSS','INSS Base','Base de cแlculo INSS.','Base de calculo INSS.','INSS Calculation Base','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','55','GW2_VLINEM','N',12,2,'INSS Pat Em','INSS Pat Em','INSS Comp Pt','INSS parte Empresa','INSS parte Empresa','INSS Company part','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','56','GW2_VLDESC','N',12,2,'Descontos','Descuentos','Discounts','Valor de Desconto.','Valor de Descuento.','Discount Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','57','GW2_VLLIQ','N',12,2,'VL Liquido','VL Neto','Net Value','Valor Liquido','Valor Neto','Net Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','58','GW2_VLBAIR','N',12,5,'Base IR','Base IR','Base IR','Base IR','Base IR','Income Tax Base','@E 99,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','59','GW2_VLINOE','N',12,2,'INSS Out Emp','INSS Otr Emp','INSS Oth Com','INSS Outras Empresas','INSS Otras Empresas','INSS Other Companys','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','60','GW2_VLFRET','N',12,2,'Frete Contr','Flete Contr','HiredFreight','Frete Contratado','Flete Contratado','Hired Freight','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','61','GW2_INSSPE','N',12,2,'INSS Periodo','INSS Periodo','Period INSS','INSS do Periodo.','INSS del Periodo.','INSS Period','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','62','GW2_VLSEST','N',12,2,'SEST/SENAT','SEST/SENAT','SEST/SENAT','SEST/SENAT','SEST/SENAT','SEST/SENAT','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','63','GW2_VLINSS','N',12,2,'INSS Terc re','INSS Terc re','INSS 3rd wit','INSS Terceiro Retido','INSS Tercero Retenido','INSS Third Party Withheld','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','64','GW2_VLDEDP','N',12,2,'Desc Depend','Desc Depend','Depnt. Disc.','Desconto Dependentes','Descuento Dependientes','Dependent Discount','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','65','GW2_VLIMP','N',12,2,'VL Impostos','VL Impuesto','Tax Value','Valor dos Impostos','Valor de los Impuestos','Tax Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','66','GW2_VLIRRF','N',12,2,'IRRF','IRRF','IRRF','Valor IRRF','Valor IRRF','IRRF Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','67','GW2_VLADIC','N',12,2,'Adicionais','Adicionales','Additional','Valor Adicional','Valor Adicional','Additional Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','68','GW2_VLREIR','N',12,2,'VL DED IR','VL DED IR','IR Deduc.Val','VL Deduzir Base IR','VL Deducir Base IR','Inc.Tax Bas. Deduct. Rate','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','69','GW2_DSINCD','C',5,0,'Cod INSS Emp','Cod INSS Emp','Co.INSS Code','Cod Imposto INSS Empre','Cod Impuesto INSS Empre','Company INSS Tax Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSINCD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','70','GW2_DSINCL','C',14,0,'Cla INSS Emp','Cla INSS Emp','Co.INSSClass','Class Imposto INSS Empres','Clas Impuesto INSS Empre','Company INSS Tax Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSINCL","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','71','GW2_DSIACD','C',5,0,'Cod INSS Aut','Cod INSS Aut','Freel.INSSCd','Cod Imposto INSS Aut๔nomo','Cod Impuesto INSS Auton.','Freelancer INSS Tax Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSIACD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','72','GW2_DSIACL','C',14,0,'Cla INSS Aut','Cla INSS Aut','Freel.INSSCl','Class INSS Aut๔nomo','Clas INSS Autonomo','Freelancer INSS Tax Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSIACL","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','73','GW2_DSSSCD','C',5,0,'C SEST/SENAT','C SEST/SENAT','SEST/SENAT C','Cod SEST/SENAT','Cod SEST/SENAT','SEST/SENAT Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSSSCD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','74','GW2_DSSSCL','C',14,0,'C SEST/SENAT','C SEST/SENAT','SEST/SENAT C','Class SEST/SENAT','Clas SEST/SENAT','SEST/SENAT Class.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSSSCL","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','75','GW2_DSIRCD','C',5,0,'Cod IRRF','Cod IRRF','IRRF Code','C๓digo Imposto IRRF','Codigo Impuesto IRRF','IRRF Tax Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSIRCD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','76','GW2_DSIRCL','C',14,0,'Class IRR','Clas IRR','IRR Class','Classifica็ใo Imp IRRF','Clasificacion Imp IRRF','IRRF Tax Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSIRCL","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','77','GW2_DSISCD','C',5,0,'Cod ISS Ret','Cod ISS Ret','Withh.ISS Cd','C๓digo Imposto ISS Retido','Codigo Impuesto ISS Ret','Withheld ISS Tax Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','78','GW2_DSISCL','C',14,0,'Cla ISS Ret','Cla ISS Ret','Withh.ISS Cl','Class ISS Retido','Clas. ISS Retenido','Withheld ISS Tax Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCL","")','',1,	Chr(128) + Chr(128),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','79','GW2_DSESCO','C',2,0,'Esp้cie do C','Esp.Contrato','Tp.Contract','Esp้cie do Contrato','Especie de Contrato','Type of Contract','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetNewPar("MV_DSESCO","")','',1,	Chr(158) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','80','GW2_MATREX','C',8,0,'Mat Trad Ext','Mat Trad Ext','Mat Trad Ext','Matriz Traducao Externa','Matriz Traducao Externa','Matriz Traducao Externa','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetNewPar("MV_MATREX","")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','81','GW2_MOTFIN','M',10,0,'Mot Rej Fin','Mt.Rech.Fin','Fin.Rej.Rs.','Mot. Rejei็ใo Financeiro','Motivo Rechazo Financiero','Fin.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','82','GW2_MOTRH','M',10,0,'Mot Rej Rh','Mt.Rech.RRHH','RH rej.Rs.','Moto Rejei็ใo RH','Motivo Rechazo RRHH','RH Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','83','GW2_MOTREC','M',10,0,'Mot Rej Rec','Mt.Rech.Rec','Rec.Rej.Rs.','Mot. Rejei็ใo Recebimento','Mot.Rechazo Recibimiento','Rec.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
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
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  01/02/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += "Inicio da Atualizacao" + " SX6" + CRLF + CRLF

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, {'  ','MV_MATREX','C','Valor para a matriz de traducao externa','','','','','','','','','S','S'} )

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX6 ) )

dbSelectArea( "SX6" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .F.
	lReclock  := .F.

	If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
		lContinua := .T.
		lReclock  := .T.
		cTexto += "Foi incluํdo o parโmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conte๚do [" + AllTrim( aSX6[nI][13] ) + "]"+ CRLF
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf

	oProcess:IncRegua2( "Atualizando Arquivos (SX6)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  01/02/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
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
