#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO114.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDLO114 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDLO114   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDLO114()

Local   aSay      := {} 
Local   aButton   := {} 
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 // "para a nova funcionalidade do SIGALOJA/SIGAFRT: Garantia Estendida."
Local   cDesc3    := STR0004 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc4    := STR0005 //"usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc5    := STR0006 //"BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo. "
Local   lOk       := .F.

//ordem anterior
//ordem atual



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
// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

FormBatch(  cTitulo,  aSay,  aButton )

If lOk
	aMarcadas := EscEmpresa()

	If !Empty( aMarcadas )
		If  MsgNoYes( STR0007, cTitulo ) //"Confirma a atualiza็ใo dos dicionแrios ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

			If lOk
				Final( STR0010 ) //"Atualiza็ใo Concluํda."
			Else
				Final( STR0011 ) //"Atualiza็ใo nใo Realizada."
			EndIf

		Else
			MsgStop( STR0011, "UPDLO114" ) //"Atualiza็ใo nใo Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDLO114" ) //"Atualiza็ใo nใo Realizada."

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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
Local   cMask     := STR0012 + "(*.TXT)|*.txt|" //"Arquivos Texto"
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
Local	aSXA		:= {} 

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
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualiza็ใo da empresa "###" nใo efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )


			aSXA := {}

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza a tabela MDY             ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0045 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Tabela de Configura็ใo de Importa็ใo e-Commerce - "
			If  ChkFile("MDY")
				U_FSAtuMDY( @cTexto )
			EndIf	 

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio MEL         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0051 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de Campos De/Para da Configura็ใo de Importa็ใo e-Commerce - "
			If  ChkFile("MEL")
				U_FSAtuMEL( @cTexto )
			EndIf	

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio MF1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0052 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )     //"Dicionแrio de Configura็ใo de Exporta็ใo e-Commerce - "
			If  ChkFile("MF1")
				U_FSAtuMF1( @cTexto )
			EndIf	

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio MF2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0053 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de Campos De/Para da Configura็ใo de Exporta็ใo e-Commerce - "
			If  ChkFile("MF2")
				U_FSAtuMF2( @cTexto )
			EndIf	               

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0030 + CRLF //"LOG DA ATUALIZACAO DOS DICIONมRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0031 + CRLF //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0032 + cEmpAnt + "/" + cFilAnt  + CRLF //" Empresa / Filial...: "
			cAux += STR0033 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Empresa.......: "
			cAux += STR0034 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Filial........: "
			cAux += STR0035 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Inicio.: "
			cAux += STR0036 + GetEnvServer()  + CRLF //" Environment........: "
			cAux += STR0037 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
			cAux += STR0038 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "
			cAux += STR0039 + GetVersao(.T.)  + CRLF //" Versao.............: "
			cAux += STR0040 + __cUserId + " " +  cUserName + CRLF //" Usuario TOTVS .....: "

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0041 + DtoC( Date() ) + " / " + Time()  + CRLF //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0042 From 3, 0 to 340, 417 Pixel //"Atualizacao concluida."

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



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuMDY บ Autor ณ TOTVS Protheus     บ Data ณ  28/03/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do MDY - Tabela de     ณฑฑ
ฑฑบ          ณ Configuracao de Importacao do e-Commerce                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuMDY   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FSAtuMDY( cTexto )
Local aEstrut   := {}          
Local aMDY      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0043 + " MDY" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { 'MDY_FILIAL','MDY_ECFLAG','MDY_ECTARF','MDY_ECSEQ','MDY_ECNVL','MDY_ECWS','MDY_ECMETO','MDY_ECPARO','MDY_ECCNDM','MDY_ECMETV','MDY_ECPARV','MDY_ECCOND','MDY_ECALIA','MDY_ECIND','MDY_ECLOJA','MDY_ECEXEC','MDY_ECTAGB','MDY_ECTAGU','MDY_ECESTR','MDY_ECDTIM','MDY_ECCHAV','MDY_ECCNDP' }

//
// Tabela MDY
//

aAdd( aMDY, { ;
      xFilial('MDY')           , ; //MDY_FILIAL
      'A'          , ; //MDY_ECFLAG
      'A'          , ; //MDY_ECTARF
      '0010'          , ; //MDY_ECSEQ
      '01'          , ; //MDY_ECNVL
      'CLIENTE'          , ; //MDY_ECWS
      'LISTARNOVOS'          , ; //MDY_ECMETO
      'oObj:nLojaCodigo := 0'          , ; //MDY_ECPARO
      '(oObj:oWSListarNovosResult:nCodigo == 1)'          , ; //MDY_ECCNDM
      'VALIDAR'          , ; //MDY_ECMETV
      'oObj:nLojaCodigo := 0'+Chr(13)+Chr(10)+'oObj:cEmail := xx:_clsUsuario:_Email:TEXT'+Chr(13)+Chr(10)+'oObj:cContaCodigoInterno := zzChave'          , ; //MDY_ECPARV
      '!( Empty(oObj:oWSListarNovosResult:oWSLista:oWSClsUsuario[xxPos]:cEMail) )'          , ; //MDY_ECCOND
      'SA1'          , ; //MDY_ECALIA
      '03'          , ; //MDY_ECIND
      '0'          , ; //MDY_ECLOJA
      'LJ862CLIEN'          , ; //MDY_ECEXEC
      '</Lista>'          , ; //MDY_ECTAGB
      '</clsUsuario>'          , ; //MDY_ECTAGU
      'E1|SA1|xx:_clsUsuario:_Enderecos:_clsEndereco'+Chr(13)+Chr(10)+'E2|SU5|xx:_clsUsuario:_Enderecos:_clsEndereco'+Chr(13)+Chr(10)+'E3|XA1|xx:_clsUsuario:_Enderecos:_clsEndereco'          , ; //MDY_ECESTR
      'A1_ECDTIM'          , ; //MDY_ECDTIM
      'oObj:oWSListarNovosResult:oWSLista:oWSClsUsuario[xxPos]:cEMail'          , ; //MDY_ECCHAV
      ''          } ) //MDY_ECCNDP


aAdd( aMDY, { ;
      xFilial('MDY')           , ; //MDY_FILIAL
      'A'          , ; //MDY_ECFLAG
      'A'          , ; //MDY_ECTARF
      '0020'          , ; //MDY_ECSEQ
      '02'          , ; //MDY_ECNVL
      'PEDIDO'          , ; //MDY_ECWS
      'LISTARNOVOS'          , ; //MDY_ECMETO
      'oObj:nLojaCodigo := 0'+Chr(13)+Chr(10)+'oObj:nStatusPedido := 0'+Chr(13)+Chr(10)+'oObj:cStatusInternoPedido := ""'          , ; //MDY_ECPARO
      '(oObj:oWSListarNovosResult:nCodigo == 1)'          , ; //MDY_ECCNDM
      'VALIDAR'          , ; //MDY_ECMETV
      'oObj:nLojaCodigo := 0'+Chr(13)+Chr(10)+'oObj:nCodigoPedido := Val(xx:_clsPedido:_PedidoCodigo:TEXT)'+Chr(13)+Chr(10)+'oObj:cCodigoInternoPedido := zzChave'+Chr(13)+Chr(10)+''          , ; //MDY_ECPARV
      '!( Empty(oObj:oWSListarNovosResult:oWSLista:oWSClsPedido[xxPos]:nPedidoCodigo) )'          , ; //MDY_ECCOND
      'SL1'          , ; //MDY_ECALIA
      '01'          , ; //MDY_ECIND
      '0'          , ; //MDY_ECLOJA
      'LJ862ORCAM'          , ; //MDY_ECEXEC
      '</Lista>'          , ; //MDY_ECTAGB
      '</clsPedido>'          , ; //MDY_ECTAGU
      'E1|SL2|xx:_clsPedido:_Itens:_Item'+Chr(13)+Chr(10)+'E2|SL4|xx:_clsPedido:_Cartao'          , ; //MDY_ECESTR
      'L1_ECDTIM'          , ; //MDY_ECDTIM
      'StrZero(oObj:oWSListarNovosResult:oWSLista:oWSClsPedido[xxPos]:nPedidoCodigo,15)'          , ; //MDY_ECCHAV
       '(xx:_clsPedido:_FormaPgto:TEXT == "1" .OR. xx:_clsPedido:_FormaPgto:TEXT == "2" .OR. xx:_clsPedido:_FormaPgto:TEXT == "3")  .AND. IIF( FindFunction("LJ862LocCli"), LJ862LocCli(xx:_clsPedido:_CNPJ:TEXT, xx:_clsPedido:_CPF:TEXT, xx:_clsPedido:_Nome:TEXT, xx:_clsPedido:_SobreNome:TEXT, xx:_clsPedido:_RazaoSocial:TEXT, @xMens),'+;
           ' !Empty(If(!Empty(xx:_clsPedido:_CNPJ:TEXT),Posicione("SA1",3,xFilial("SA1")+Alltrim(xx:_clsPedido:_CNPJ:TEXT),"A1_COD"),Posicione("SA1",3,xFilial("SA1")+Alltrim(xx:_clsPedido:_CPF:TEXT),"A1_COD"))))'          } )


//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aMDY ) )

DbSelectArea( "MDY" )
DbSetOrder( 1 )

For nI := 1 To Len( aMDY )
	
	lInclui := !( MDY->( DbSeek(aMDY[nI][1] + aMDY[nI][2] + aMDY[nI][3] + aMDY[nI][4]) ) )
    
	RecLock( "MDY", lInclui )
	For nJ := 1 To Len( aEstrut )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aMDY[nI][nJ] )
		EndIf
	Next nJ
	dbCommit()
	MsUnLock()

	cTexto += STR0102 + aMDY[nI][1] + "/" + aMDY[nI][2]  + CRLF //"Foi incluํda a pasta "

	oProcess:IncRegua2( STR0105 ) //"Atualizando Arquivos (MDY)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " MDY" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aMDY )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuMEL บ Autor ณ TOTVS Protheus     บ Data ณ  28/03/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do MEL - Tabela de     ณฑฑ
ฑฑบ          ณ Configuracao de Importacao do e-Commerce                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuMEL   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FSAtuMEL( cTexto )
Local aEstrut   := {}          
Local aMEL      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0043 + " MEL" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { 'MEL_FILIAL','MEL_ECWS','MEL_ECMETO','MEL_ECALIA','MEL_ECFLAG','MEL_ECSEQ','MEL_ECTIPO','MEL_ECESTR','MEL_ECOBRI','MEL_ECCAMP','MEL_ECTAG','MEL_ECCOND' }

//
// Tabela MEL
//

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0010'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NOME'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Nome:TEXT + " " + xx:_clsUsuario:_Sobrenome:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0020'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NOME'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Conta:_RazaoSocial:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0030'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NREDUZ'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Nome:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0040'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NREDUZ'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Conta:_NomeFantasia:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0050'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_END'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_TipoLogradouro:TEXT+" "+yy:_Logradouro:TEXT+","+yy:_Numero:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0060'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_TIPO'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0070'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_BAIRRO'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Bairro:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0075'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MUN'          , ; //MEL_ECCAMP
      'ftAcento(Upper(yy:_Cidade:TEXT)) '          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0080'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_EST'          , ; //MEL_ECCAMP
      'Alltrim(Upper(yy:_Estado:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0085'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_COD_MUN'          , ; //MEL_ECCAMP
      'LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))   '          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato") .And. !( Empty(LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0090'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PESSOA'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0100'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PESSOA'          , ; //MEL_ECCAMP
      '"J"'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0110'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CGC'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_CNPJ:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0120'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CGC'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_CPF:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0130'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_RG'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_RG:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0140'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_INSCR'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_IE:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0150'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_INSCRM'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_IM:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0160'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_DTNASC'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsUsuario:_Conta:_DataNascimento:TEXT,1,10),"-","",))'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0170'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Ativo"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0180'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Inativo"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0190'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Nenhum")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0200'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_ECSEQ'          , ; //MEL_ECCAMP
      'MEY->MEY_ECSEQ'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0210'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_EMAIL'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Email:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0300'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'U5_CONTAT'          , ; //MEL_ECCAMP
      'ftAcento(yy:_Nome:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0310'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'U5_EMAIL'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Email:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0320'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_TIPO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0330'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_TIPO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0340'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_PADRAO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0350'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_END'          , ; //MEL_ECCAMP
      'ftAcento(yy:_TipoLogradouro:TEXT+" "+yy:_Logradouro:TEXT+","+yy:_Numero:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0360'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_CEP'          , ; //MEL_ECCAMP
      'yy:_CEP:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0370'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_BAIRRO'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Bairro:TEXT))'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0380'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_MUNDES'          , ; //MEL_ECCAMP
      'ftAcento(Upper(yy:_Cidade:TEXT))'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0390'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_EST'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Estado:TEXT))'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0400'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_MUN'          , ; //MEL_ECCAMP
      'LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))'          , ; //MEL_ECTAG
      '!( Empty(LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0410'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_COMP'          , ; //MEL_ECCAMP
      'ftAcento(yy:_Complemento:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0450'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial") .And. !Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0460'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial") .And. !Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0470'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0480'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD1:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0490'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Telefone1:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0500'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '"Ramal: " + yy:_Ramal1:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone1:TEXT) .And. !Empty(yy:_Ramal1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0510'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial") .And. !Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0520'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial") .And. !Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0530'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0540'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD2:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0550'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Telefone2:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0560'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '"Ramal: " + yy:_Ramal2:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone2:TEXT) .And. !Empty(yy:_Ramal2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0570'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial") .And. !Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0580'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial") .And. !Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0590'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0600'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD3:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0610'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Telefone3:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0620'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '"Ramal: " + yy:_Ramal3:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone3:TEXT) .And. !Empty(yy:_Ramal3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0660'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"5"'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0670'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0680'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDDCelular:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0690'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Celular:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0700'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '" "'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0750'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"3"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial") .And. !Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0760'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"4"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial") .And. !Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0770'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '!Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0780'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDDFax:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0790'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Fax:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0800'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '" "'          , ; //MEL_ECTAG
      '!Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND




aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0910'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NOME'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Nome:TEXT + " " + xx:_clsUsuario:_Sobrenome:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0920'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NOME'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Conta:_RazaoSocial:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0930'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NREDUZ'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Nome:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0940'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NREDUZ'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Conta:_NomeFantasia:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0950'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_END'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_TipoLogradouro:TEXT+" "+yy:_Logradouro:TEXT+","+yy:_Numero:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0960'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_TIPO'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0970'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_BAIRRO'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Bairro:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0975'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MUN'          , ; //MEL_ECCAMP
      'ftAcento(Upper(yy:_Cidade:TEXT)) '          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0980'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_EST'          , ; //MEL_ECCAMP
      'Alltrim(Upper(yy:_Estado:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0985'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_COD_MUN'          , ; //MEL_ECCAMP
      'LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))   '          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .And. !( Empty(LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0990'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PESSOA'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1000'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PESSOA'          , ; //MEL_ECCAMP
      '"J"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1110'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CGC'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_CNPJ:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1120'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CGC'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_CPF:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1130'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_RG'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_RG:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1140'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_INSCR'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_IE:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1150'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_INSCRM'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_IM:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurํdica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1160'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_DTNASC'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsUsuario:_Conta:_DataNascimento:TEXT,1,10),"-","",))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFํsica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1170'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Ativo"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0180'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Inativo"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1190'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. (xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Nenhum")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1200'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_ECSEQ'          , ; //MEL_ECCAMP
      'MEY->MEY_ECSEQ'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1210'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_EMAIL'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Email:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND






aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0010'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CLIENTE'          , ; //MEL_ECCAMP
      'Posicione("SA1",3,xFilial("SA1")+xx:_clsPedido:_CNPJ:TEXT,"A1_COD")'          , ; //MEL_ECTAG
      '!( Empty(xx:_clsPedido:_CNPJ:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0020'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CLIENTE'          , ; //MEL_ECCAMP
      'Posicione("SA1",3,xFilial("SA1")+xx:_clsPedido:_CPF:TEXT,"A1_COD")'          , ; //MEL_ECTAG
      '!( Empty(xx:_clsPedido:_CPF:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0030'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_LOJA'          , ; //MEL_ECCAMP
      'SA1->A1_LOJA'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0040'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TIPOCLI'          , ; //MEL_ECCAMP
      '"J"'          , ; //MEL_ECTAG
      '!( Empty(xx:_clsPedido:_CNPJ:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0050'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TIPOCLI'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      '!( Empty(xx:_clsPedido:_CPF:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0060'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VEND'          , ; //MEL_ECCAMP
      'SA1->( If(Empty(A1_VEND), GetMV("MV_LJECOMA",,"000001"), A1_VEND) )'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0070'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VLQTOT'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0080'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_DESCONT'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_Desconto:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0090'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VLQLIQ'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0100'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VALBRUT'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0110'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VALMERC'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0120'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_PARCELA'          , ; //MEL_ECCAMP
      '1'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0130'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CONDPG'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJECOM6",,"010")'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "2")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0140'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CONDPG'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJECOM7",,"011")'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "1")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0150'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CONDPG'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJECOM8",,"012")'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "3")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0160'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_EMISSAO'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsPedido:_Data:TEXT,1,10),"-","",))'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0170'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_DTLIM'          , ; //MEL_ECCAMP
      'Date() + SuperGetMV("MV_LJECOM2",,5)'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "2")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0175'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_DTLIM'          , ; //MEL_ECCAMP
      'Date() + SuperGetMV("MV_LJECOMB",,5)'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT != "2")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0180'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_IMPRIME'          , ; //MEL_ECCAMP
      '"1N        "'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0190'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TPFRETE'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJECOM9",,"C")'          , ; //MEL_ECTAG
      '(Val(xx:_clsPedido:_ValorFreteCobrado:TEXT) > 0)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0200'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_FRETE'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorFreteCobrado:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0210'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VLQDEBI'          , ; //MEL_ECCAMP
      '0'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0220'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_HORA'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0230'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_NUMMOV'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0240'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_ECFLAG'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0250'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TRANSP'          , ; //MEL_ECCAMP
      'Posicione("SA4",4,xFilial("SA4")+StrZero(Val(xx:_clsPedido:_ServicoEntregaCodigo:TEXT),3),"A4_COD")'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0340'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECPEDI'          , ; //MEL_ECCAMP
      'xx:_clsPedido:_PedidoCodigo:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0350'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECPEDC'          , ; //MEL_ECCAMP
      'xx:_clsPedido:_PedidoCodigoCliente:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0360'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECSEQ'          , ; //MEL_ECCAMP
      'MEY->MEY_ECSEQ'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0370'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECCONT'          , ; //MEL_ECCAMP
      'LJ862ENDENT(SA1->(A1_FILIAL+A1_COD+A1_LOJA),ftAcento(xx:_clsPedido:_NomeDestinatario:TEXT),FtAcento(xx:_clsPedido:_TipoLogradouro:TEXT+" "+xx:_clsPedido:_Logradouro:TEXT+","+xx:_clsPedido:_Numero:TEXT),@xMens, xx:_clsPedido:_CEP:TEXT, xx:_clsPedido)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0380'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECENDE'          , ; //MEL_ECCAMP
      'AGA->AGA_CODIGO /*Posicionado na funcao acima LJ862ENDENT()*/'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0385'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_CLIENT'          , ; //MEL_ECCAMP
      'Lj862EnPed(SA1->A1_COD, SA1->A1_LOJA, xx:_clsPedido,@xMens) '          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND                                                                                                                                                                                             

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0390'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECSTAT'          , ; //MEL_ECCAMP
      'xx:_clsPedido:_PedidoStatus:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0400'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECSTAX'          , ; //MEL_ECCAMP
      'xx:_clsPedido:_PedidoStatus:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0500'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_PRODUTO'          , ; //MEL_ECCAMP
      'yy:_CodigoInterno:TEXT'          , ; //MEL_ECTAG
      'Empty(yy:_ItemPartNumber:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0505'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_PRODUTO'          , ; //MEL_ECCAMP
      'yy:_ItemPartNumber:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_ItemPartNumber:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0510'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ITEM'          , ; //MEL_ECCAMP
      'StrZero(xItem,2)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0520'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_QUANT'          , ; //MEL_ECCAMP
      'Val(yy:_ItemQtde:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0530'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_VRUNIT'          , ; //MEL_ECCAMP
      'Lj862ItVl( Val(yy:_ItemValor:TEXT) , iiF(Empty(yy:_ItemPartNumber:TEXT), yy:_CodigoInterno:TEXT , yy:_ItemPartNumber:TEXT), Val(yy:_ItemValorFinal:TEXT)) '          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0540'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_DESC'          , ; //MEL_ECCAMP
      '0'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0550'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_VALDESC'          , ; //MEL_ECCAMP
      'Lj862itDsc(Val(yy:_ItemValorFinal:TEXT), Val(yy:_ItemValor:TEXT), iiF(Empty(yy:_ItemPartNumber:TEXT), yy:_CodigoInterno:TEXT , yy:_ItemPartNumber:TEXT) ) *  Val(yy:_ItemQtde:TEXT) '          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0560'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_TES'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJTESPE",,"507")'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0570'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ENTREGA'          , ; //MEL_ECCAMP
      '"3"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0580'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_VDMOST'          , ; //MEL_ECCAMP
      '"N"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0590'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_DESCPRO'          , ; //MEL_ECCAMP
      '0'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0600'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ECPRESN'          , ; //MEL_ECCAMP
      'If(yy:_Presente:TEXT == "Sim","1","2")'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0610'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ECSEDEX'          , ; //MEL_ECCAMP
      'If(Empty(yy:_Sedex:TEXT),"",yy:_Sedex:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0620'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ECMSGPR'          , ; //MEL_ECCAMP
      'yy:_ItemMsgPresente:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_ItemMsgPresente:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0625'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_LOTECTL'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0630'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_NLOTE'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0635'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_LOCAL'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0640'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_LOCALIZ'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0650'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'PRESENTESN'          , ; //MEL_ECCAMP
      'yy:_Presente:TEXT'          , ; //MEL_ECTAG
      '(yy:_Presente:TEXT == "Sim")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0660'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'PRESENTEVL'          , ; //MEL_ECCAMP
      'Val(yy:_ItemValorPresente:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Presente:TEXT == "Sim")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0670'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'PRESENTEQT'          , ; //MEL_ECCAMP
      'Val(yy:_ItemQtde:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Presente:TEXT == "Sim")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0950'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_PRCTAB'          , ; //MEL_ECCAMP
      'Lj862ItVl( Val(yy:_ItemValor:TEXT) , iiF(Empty(yy:_ItemPartNumber:TEXT), yy:_CodigoInterno:TEXT , yy:_ItemPartNumber:TEXT), Val(yy:_ItemValorFinal:TEXT)) '          , ; //MEL_ECTAG
      ''          } ) //MEL_ECC


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0800'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_DATA'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsPedido:_Data:TEXT,1,10),"-","",))'         , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0810'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI      
      'L4_DATA'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsPedido:_Data:TEXT,1,10),"-","",))+SuperGetMV("MV_LJECOM2",,7)'          , ; //MEL_ECTAG
      'Empty(yy:_CarTID:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0820'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_VALOR'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0830'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_FORMA'          , ; //MEL_ECCAMP
      '"FI"'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "2")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0840'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_FORMA'          , ; //MEL_ECCAMP
      '"CC"'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "1")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0850'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_FORMA'          , ; //MEL_ECCAMP
      '"CD"'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "3")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0860'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_ADMINIS'          , ; //MEL_ECCAMP
      '" "'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0880'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_FORMAID'          , ; //MEL_ECCAMP
      '" "'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0890'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_MOEDA'          , ; //MEL_ECCAMP
      '0'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0900'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_DOCTEF'          , ; //MEL_ECCAMP
      'Right(yy:_CarOperadoraRetornoMensagem:TEXT,6)'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarOperadoraRetornoMensagem:TEXT) )'          } ) //MEL_ECCOND




aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0910'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_AUTORIZ'          , ; //MEL_ECCAMP
      'yy:_CarAutorizacaoCodigo:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0920'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_NUMCART'          , ; //MEL_ECCAMP
      'yy:_Numero:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0930'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_CGC'          , ; //MEL_ECCAMP
      'yy:_CarCPFCNPJ:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0940'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_NOMECLI'          , ; //MEL_ECCAMP
      'yy:_Titular:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND



aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0960'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_NSUTEF'          , ; //MEL_ECCAMP
      'Right(yy:_CarOperadoraRetornoMensagem:TEXT,6)'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarOperadoraRetornoMensagem:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0055'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_COMPLEM'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Complemento:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0955'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_COMPLEM'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Complemento:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND  
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0071'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CEP'          , ; //MEL_ECCAMP
      'Upper(yy:_CEP:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0971'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CEP'          , ; //MEL_ECCAMP
      'Upper(yy:_CEP:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND    


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0077'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PAIS'          , ; //MEL_ECCAMP
      '"105"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND    
      
 aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0977'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PAIS'          , ; //MEL_ECCAMP
      '"105"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND  
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0241'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CODPAIS'          , ; //MEL_ECCAMP
      '"01058"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND 
      
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1241'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CODPAIS'          , ; //MEL_ECCAMP
      '"01058"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND       
      

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0093'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD1:TEXT'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND 
      
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0993'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD1:TEXT'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND          
       

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0095'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_TEL'          , ; //MEL_ECCAMP
      'StrTran(yy:_Telefone1:TEXT,"-")'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND 
      
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0995'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_TEL'          , ; //MEL_ECCAMP
      'StrTran(yy:_Telefone1:TEXT,"-")'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND  


      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0997'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CONTATO'          , ; //MEL_ECCAMP
      'ftAcento(yy:_Nome:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND  


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0215'          , ; //MEL_ECSEQ
      'A'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TRANSP'          , ; //MEL_ECCAMP
      'Posicione("SA4",4,xFilial("SA4")+PadL(xx:_clsPedido:_ServicoEntregaCodigo:TEXT, SA4->(TamSx3("A4_ECSERVI")[1]), "0"), "A4_COD")'          , ; //MEL_ECTAG
      '!Empty(xx:_clsPedido:_ServicoEntregaCodigo:TEXT)'          } ) //MEL_ECCOND  


//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aMEL ) )

DbSelectArea( "MEL" )
DbSetOrder( 1 )

For nI := 1 To Len( aMEL )
	
	lInclui := !( MEL->( DbSeek(aMEL[nI][1] + PadR(aMEL[nI][2],TamSX3(aEstrut[2])[1]) + PadR(aMEL[nI][3],TamSX3(aEstrut[3])[1]) + PadR(aMEL[nI][5],TamSX3(aEstrut[5])[1]) + aMEL[nI][6]) ) )
    
	RecLock( "MEL", lInclui )
	For nJ := 1 To Len( aEstrut )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aMEL[nI][nJ] )
		EndIf
	Next nJ
	dbCommit()
	MsUnLock()

	cTexto += STR0102 + aMEL[nI][1] + "/" + aMEL[nI][2]  + CRLF //"Foi incluํda a pasta "

	oProcess:IncRegua2( STR0106 ) //"Atualizando Arquivos (MEL)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " MEL" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aMEL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuMF1 บ Autor ณ TOTVS Protheus     บ Data ณ  28/03/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do MF1 - Tabela de     ณฑฑ
ฑฑบ          ณ Configuracao de Importacao do e-Commerce                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuMF1   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FSAtuMF1( cTexto )
Local aEstrut   := {}          
Local aMF1      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0043 + " MF1" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { 'MF1_FILIAL','MF1_ECFLAG','MF1_ECTARF','MF1_ECSEQ','MF1_ECWS','MF1_ECORD','MF1_ECFVAL','MF1_ECMET1','MF1_ECCND1','MF1_ECRET1','MF1_ECMET2','MF1_ECCND2','MF1_ECRET2','MF1_ECDESC','MF1_ECFUNC','MF1_ECQRY','MF1_ECPARM','MF1_ECALIA','MF1_ECIND','MF1_ECDTEX','MF1_ECCNDX','MF1_ECINTR' }

//
// Tabela MF1
//

aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0010'          , ; //MF1_ECSEQ
      'FABRICANTE'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsFabricante[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSSalvarResult:oWSLista:oWSclsFabricante[1]:cCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " + oObj:oWSSalvarResult:oWSLista:oWSclsFabricante[1]:cNome'+Chr(13)+Chr(10)+'"FabricanteStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsFabricante[1]:oWSFabricanteStatus:Value'          , ; //MF1_ECRET1
      'EXCLUIR'          , ; //MF1_ECMET2
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND2
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsFabricante[1]:nLojaCodigo))'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSExcluirResult:oWSLista:oWSclsFabricante[1]:cCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " +  oObj:oWSExcluirResult:oWSLista:oWSclsFabricante[1]:cNome'+Chr(13)+Chr(10)+'"FabricanteStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsFabricante[1]:oWSFabricanteStatus:Value'          , ; //MF1_ECRET2
      'Exportacao Fornecedores'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT SA2.R_E_C_N_O_ SA2RECNO"+Chr(13)+Chr(10)+"FROM __SA2 SA2"+Chr(13)+Chr(10)+"WHERE SA2.A2_FILIAL=  __FILIALSA2 "+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG <> ' '"+Chr(13)+Chr(10)+"AND   SA2.A2_ECDTEX = ' '"+Chr(13)+Chr(10)+"AND   SA2.A2_COD >= __PARAM01"+Chr(13)+Chr(10)+"AND   SA2.A2_COD <=  __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SA2.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'A2_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0020'          , ; //MF1_ECSEQ
      'CATEGORIA'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:cCategoriaCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " + oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:cNome'+Chr(13)+Chr(10)+'"PaiInterno:	" + oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:cPaiInterno'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:oWSCategoriaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao Categorias'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT ACU.R_E_C_N_O_ ACURECNO"+Chr(13)+Chr(10)+"FROM __ACU ACU"+Chr(13)+Chr(10)+"WHERE ACU.ACU_ECDTEX = ''	"+Chr(13)+Chr(10)+"AND   ACU.ACU_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   ACU.ACU_FILIAL= __FILIALACU"+Chr(13)+Chr(10)+"AND   ACU.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"ORDER BY ACU_CODPAI ASC"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'ACU'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'ACU_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0040'          , ; //MF1_ECSEQ
      'PRODUTO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      'LJ861LOCAL(@x)'          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsProduto[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSSalvarResult:oWSLista:oWSclsProduto[1]:cProdutoCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " + oObj:oWSSalvarResult:oWSLista:oWSclsProduto[1]:cNome'+Chr(13)+Chr(10)+'"ProdutoStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsProduto[1]:oWSProdutoStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao Produtos'          , ; //MF1_ECDESC
      'LJ861SA5()'          , ; //MF1_ECFUNC
      "SELECT SB1.R_E_C_N_O_ SB1RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO,"+Chr(13)+Chr(10)+"SA5.R_E_C_N_O_ SA5RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1, __SB5 SB5, __SA5 SA5, __SA2 SA2, __SB0 SB0"+Chr(13)+Chr(10)+"WHERE SB1.B1_COD     = SB5.B5_COD"+Chr(13)+Chr(10)+"AND   SB1.B1_COD     = SA5.A5_PRODUTO"+Chr(13)+Chr(10)+"AND   SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+"AND   SA2.A2_COD     = SA5.A5_FORNECE"+Chr(13)+Chr(10)+"AND   SA2.A2_LOJA    = SA5.A5_LOJA"+Chr(13)+Chr(10)+"AND   SB0.B0_FILIAL  = __FILIALSB0 "+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  = __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  = __FILIALSB5"+Chr(13)+Chr(10)+;
      "AND   SA5.A5_FILIAL  = __FILIALSA5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  = __FILIALSA2"+Chr(13)+Chr(10)+"AND   ((SB1.B1_PRODPAI = '') OR (SB1.B1_PRODPAI = SB1.B1_COD)) "+Chr(13)+Chr(10)+"AND   SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+"AND   SB5.B5_ECDTEX  = ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SB0.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SA2.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SB1.B1_COD >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   SB1.B1_COD <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SB1.R_E_C_N_O_, SB5.R_E_C_N_O_, SA5.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB5|SB1|SA5|SA2|SB0'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'B5_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0050'          , ; //MF1_ECSEQ
      'PRODUTO'          , ; //MF1_ECWS
      '02'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'ALTERARPRECO'          , ; //MF1_ECMET1
      '(oObj:oWSAlterarPrecoResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSAlterarPrecoResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarPrecoResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarPrecoResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarPrecoResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarPrecoResult:oWSLista:oWSclsProduto[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"Status: " + oObj:oWSAlterarPrecoResult:oWSLista:oWSclsProduto[1]:oWSProdutoStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Alteracao de Preco do Produto'          , ; //MF1_ECDESC
      'LJ861PRV()'          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO,"+Chr(13)+Chr(10)+"SB1.R_E_C_N_O_ SB1RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1, __SB5 SB5, __SB0 SB0, __SA5 SA5, __SA2 SA2"+Chr(13)+Chr(10)+"WHERE SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+"AND   SB1.B1_COD     =  SB5.B5_COD"+Chr(13)+Chr(10)+"AND   SB1.B1_COD     =  SA5.A5_PRODUTO "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+;
      "AND   SB1.B1_FILIAL  =  __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB0.B0_FILIAL  =  __FILIALSB0"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  =  __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  =  __FILIALSA5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND ((SB1.B1_PRODPAI =  '') OR (SB1.B1_PRODPAI = SB1.B1_COD)) "+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND   SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+"AND   SB0.B0_PRV__XMV01 <> SB0.B0_ECPRV"+Chr(13)+Chr(10)+"AND   SB0.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SA2.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB0.B0_COD     >= __PARAM01"+Chr(13)+Chr(10)+"AND   SB0.B0_COD     <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB0|SB5|SA5|SB1|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      ''          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0060'          , ; //MF1_ECSEQ
      'SKU'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      'LJ861LOCAL(@x)'          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsProdutoCaracteristica[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"SkuStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsProdutoCaracteristica[1]:oWSProdutoCaracteristicaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao Produto Filho'          , ; //MF1_ECDESC
      'LJ861SKU()'          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, SB1.R_E_C_N_O_ SB1RECNO,SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+;
      "FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_PRODPAI = SB5.B5_COD), __SA5 SA5, __SB0 SB0, __SA2 SA2"+Chr(13)+Chr(10)+;
      "WHERE  SB1.B1_FILIAL  =  __FILIALSB1 "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_FILIAL  =  __FILIALSB0 "+Chr(13)+Chr(10)+;
      "AND  SB5.B5_FILIAL  =  __FILIALSB5 "+Chr(13)+Chr(10)+;
      "AND  SA5.A5_FILIAL  =  __FILIALSA5 "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_PRODPAI <> '' "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND  SB5.B5_ECFLAG  <> '' "+Chr(13)+Chr(10)+;
      "AND  SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+;
      "AND  SB5.B5_COD     =  SA5.A5_PRODUTO"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+;
      "AND  SB0.B0_ECFLAG <>  '' "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_ECDTEX  =  '' "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+;
      "AND  SB0.B0_ECSEQ   =  ''"+Chr(13)+Chr(10)+;
      "AND  SB0.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+;
      "AND  SB1.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+;
      "AND  SB5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "AND  SA5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "AND  SA2.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     >= __PARAM01 "+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     <= __PARAM02"+Chr(13)+Chr(10)+;
      "GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB1|SB5|SA5|SB0|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'B0_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0070'          , ; //MF1_ECSEQ
      'SKU'          , ; //MF1_ECWS
      '02'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsProdutoCaracteristica[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"SkuStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsProdutoCaracteristica[1]:oWSProdutoCaracteristicaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao Produto Filho'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, SB1.R_E_C_N_O_ SB1RECNO,SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+;
      "FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_PRODPAI = SB5.B5_COD), __SA5 SA5, __SB0 SB0, __SA2 SA2"+Chr(13)+Chr(10)+;
      "WHERE  SB1.B1_FILIAL  =  __FILIALSB1 "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_FILIAL  =  __FILIALSB0 "+Chr(13)+Chr(10)+;
      "AND  SB5.B5_FILIAL  =  __FILIALSB5 "+Chr(13)+Chr(10)+;
      "AND  SA5.A5_FILIAL  =  __FILIALSA5 "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_PRODPAI <> '' "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND  SB5.B5_ECFLAG  <> '' "+Chr(13)+Chr(10)+;
      "AND  SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+;
      "AND  SB5.B5_COD     =  SA5.A5_PRODUTO"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+;   
      "AND  SB0.B0_ECFLAG  <>  '' "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_ECDTEX  =  '' "+Chr(13)+Chr(10)+;
      "AND  SB0.D_E_L_E_T_ <>  ''"+Chr(13)+Chr(10)+;
      "AND  SB1.D_E_L_E_T_ <>  ''"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     >= __PARAM01 "+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     <= __PARAM02"+Chr(13)+Chr(10)+;
      "GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB0|SB5|SA5|SB1|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'B0_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0080'          , ; //MF1_ECSEQ
      'SKU'          , ; //MF1_ECWS
      '03'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'ALTERARSTATUS'          , ; //MF1_ECMET1
      '(oObj:oWSAlterarStatusResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSAlterarStatusResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarStatusResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarStatusResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarStatusResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarStatusResult:oWSLista:oWSclsProdutoCaracteristica[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"SkuStatus: " + oObj:oWSAlterarStatusResult:oWSLista:oWSclsProdutoCaracteristica[1]:oWSProdutoCaracteristicaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Status do Produto Filho'          , ; //MF1_ECDESC
      'LJ861STATS()'          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, SB1.R_E_C_N_O_ SB1RECNO,SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_PRODPAI = SB5.B5_COD), __SA5 SA5, __SB0 SB0, __SA2 SA2"+Chr(13)+Chr(10)+"WHERE  SB1.B1_FILIAL  =  __FILIALSB1 "+Chr(13)+Chr(10)+"AND  SB0.B0_FILIAL  =  __FILIALSB0 "+Chr(13)+Chr(10)+"AND  SB5.B5_FILIAL  =  __FILIALSB5 "+Chr(13)+Chr(10)+"AND  SA5.A5_FILIAL  =  __FILIALSA5 "+Chr(13)+Chr(10)+"AND  SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND  SB1.B1_PRODPAI <> '' "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND  SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND  SB5.B5_ECFLAG  <> '' "+Chr(13)+Chr(10)+"AND  SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND  SB5.B5_COD     =  SA5.A5_PRODUTO"+Chr(13)+Chr(10)+"AND  SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+"AND  SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+"AND  SB0.B0_ECFLAG <> SB0.B0_ECFLAX"+Chr(13)+Chr(10)+"AND  SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND  SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND  SB0.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND  SB1.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+;
      "AND  SB5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND  SA5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND  SA2.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND  SB1.B1_COD     >= __PARAM01 "+Chr(13)+Chr(10)+"AND  SB1.B1_COD     <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB0|SB5|SA5|SB1|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      ''          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0090'          , ; //MF1_ECSEQ
      'SKU'          , ; //MF1_ECWS
      '04'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'ALTERARPRECO'          , ; //MF1_ECMET1
      '(oObj:oWSAlterarPrecoResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSAlterarPrecoResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarPrecoResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarPrecoResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarPrecoResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarPrecoResult:oWSLista:oWSclsProdutoCaracteristica[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"SkuStatus: " + oObj:oWSAlterarPrecoResult:oWSLista:oWSclsProdutoCaracteristica[1]:oWSProdutoCaracteristicaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao Preco Produto Filho'          , ; //MF1_ECDESC
      'LJ861PRV()'          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, "+Chr(13)+Chr(10)+;
      "SB5.R_E_C_N_O_ SB5RECNO,"+Chr(13)+Chr(10)+;
      "SB1.R_E_C_N_O_ SB1RECNO"+Chr(13)+Chr(10)+;
      "FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_PRODPAI = SB5.B5_COD), __SB0 SB0, __SA5 SA5, __SA2 SA2"+Chr(13)+Chr(10)+;
      "WHERE SB1.B1_COD     = SB0.B0_COD"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_COD     = SA5.A5_PRODUTO "+Chr(13)+Chr(10)+;
      "AND   SA5.A5_FORNECE = SA2.A2_COD"+Chr(13)+Chr(10)+;
      "AND   SA5.A5_LOJA    = SA2.A2_LOJA"+Chr(13)+Chr(10)+;
      "AND   SB1.B1_FILIAL  = __FILIALSB1"+Chr(13)+Chr(10)+;
      "AND   SB0.B0_FILIAL  = __FILIALSB0"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_FILIAL  = __FILIALSB5"+Chr(13)+Chr(10)+;
      "AND   SA5.A5_FILIAL  = __FILIALSA5"+Chr(13)+Chr(10)+;
      "AND   SA2.A2_FILIAL  = __FILIALSA2"+Chr(13)+Chr(10)+;
      "AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+;
      "AND   SB1.B1_PRODPAI <> '' "+Chr(13)+Chr(10)+;
      "AND   SB0.B0_ECFLAG  <>  '' "+Chr(13)+Chr(10)+;
      "AND   SB0.B0_COD     >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   SB0.B0_COD     <= __PARAM02"+Chr(13)+Chr(10)+;
      "AND   SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+;
      "AND   SB0.B0_PRV__XMV01 <> SB0.B0_ECPRV"+Chr(13)+Chr(10)+;
      "AND   SB0.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+;
      "AND   SB1.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+;
      "AND   SA5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+;
      "AND   SB5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+;
      "AND   SA2.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB0|SB5|SA5|SB1|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      ''          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0100'          , ; //MF1_ECSEQ
      'PRODUTO'          , ; //MF1_ECWS
      '03'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:nLojaCodigo))'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:cProdutoCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " +  oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:cNome'+Chr(13)+Chr(10)+'"ProdutoStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:oWSProdutoStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao de Produtos'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT SB1.R_E_C_N_O_ SB1RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1, __SB5 SB5, __SA5 SA5, __SA2 SA2"+Chr(13)+Chr(10)+"WHERE SB1.B1_COD     =  SB5.B5_COD"+Chr(13)+Chr(10)+"AND   SB5.B5_COD     =  SA5.A5_PRODUTO "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  =  __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  =  __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  =  __FILIALSA5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND   ((SB1.B1_PRODPAI  = '') OR (SB1.B1_PRODPAI = SB1.B1_COD)) "+Chr(13)+Chr(10)+;
      "AND   SB5.B5_ECDTEX  =  ''"+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ <> ''"+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ <> ''"+Chr(13)+Chr(10)+"AND   SB1.B1_COD >= __PARAM01"+Chr(13)+Chr(10)+"AND   SB1.B1_COD <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SB1.R_E_C_N_O_, SB5.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB5|SB1|SA5|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'B5_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0110'          , ; //MF1_ECSEQ
      'PRODUTO'          , ; //MF1_ECWS
      '04'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:nLojaCodigo))'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:cProdutoCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " +  oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:cNome'+Chr(13)+Chr(10)+'"ProdutoStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:oWSProdutoStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao pela amarracao Fornec'          , ; //MF1_ECDESC
      'LJ861PRD()'          , ; //MF1_ECFUNC
      "SELECT SA5.R_E_C_N_O_ SA5RECNO,"+Chr(13)+Chr(10)+"SB1.R_E_C_N_O_ SB1RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+"FROM __SA5 SA5, __SB1 SB1, __SB5 SB5, __SA2 SA2"+Chr(13)+Chr(10)+"WHERE SA5.A5_PRODUTO = SB5.B5_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_PRODUTO = SB1.B1_COD     "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE = SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    = SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  = __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  = __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  = __FILIALSA5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  = __FILIALSA2"+Chr(13)+Chr(10)+"AND   ((SB1.B1_PRODPAI = '') OR (SB1.B1_PRODPAI = SB1.B1_COD)) "+Chr(13)+Chr(10)+;
      "AND   SA2.A2_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECDTEX  =  ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ <> ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SB1.B1_COD >= __PARAM01"+Chr(13)+Chr(10)+"AND   SB1.B1_COD <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SA5.R_E_C_N_O_, SB1.R_E_C_N_O_, SB5.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB5|SB1|SA5|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'A5_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0120'          , ; //MF1_ECSEQ
      'PRODUTOCATEGORIA'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:OWSCLSProdutoCategoria[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSSalvarResult:oWSLista:OWSCLSProdutoCategoria[1]:oWSProdutoCategoriaStatus:Value'          , ; //MF1_ECRET1
      'EXCLUIR'          , ; //MF1_ECMET2
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND2
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:OWSCLSProdutoCategoria[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSExcluirResult:oWSLista:OWSCLSProdutoCategoria[1]:oWSProdutoCategoriaStatus:Value'          , ; //MF1_ECRET2
      'Exportacao ProdutoCategorias'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT ACV.R_E_C_N_O_ ACVRECNO "+Chr(13)+Chr(10)+"FROM __ACV ACV, __SA5 SA5, __SB1 SB1, __SB5 SB5, __SA2 SA2, __ACU ACU"+Chr(13)+Chr(10)+"WHERE ACV.ACV_CODPRO =  SA5.A5_PRODUTO"+Chr(13)+Chr(10)+"AND   ACV.ACV_CODPRO =  SB1.B1_COD "+Chr(13)+Chr(10)+"AND   ACV.ACV_CODPRO =  SB5.B5_COD "+Chr(13)+Chr(10)+"AND   ACV.ACV_CATEGO =  ACU.ACU_COD "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND   ((SB1.B1_COD   =  SB1.B1_PRODPAI) OR (SB1.B1_PRODPAI = ' ')) "+Chr(13)+Chr(10)+;
      "AND   ACV.ACV_FILIAL =  __FILIALACV"+Chr(13)+Chr(10)+"AND   ACU.ACU_FILIAL =  __FILIALACU"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  =  __FILIALSA5"+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  =  __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  =  __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   ACU.ACU_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+;
      "AND   ACV.ACV_ECDTEX =  ''"+Chr(13)+Chr(10)+"AND   ACV.ACV_CODPRO >= __PARAM01"+Chr(13)+Chr(10)+"AND   ACV.ACV_CODPRO <= __PARAM02"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SA2.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   ACU.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"GROUP BY ACV.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"     ","ZZZZZZ"'          , ; //MF1_ECPARM
      'ACV|SA5|SA2|SB1|SB5|ACU'          , ; //MF1_ECALIA
      '05'          , ; //MF1_ECIND
      'ACV_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0125'          , ; //MF1_ECSEQ
      'CATEGORIA'          , ; //MF1_ECWS
      '02'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:cCategoriaCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " + oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:cNome'+Chr(13)+Chr(10)+'"PaiInterno:	" + oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:cPaiInterno'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:oWSCategoriaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao das Categorias'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT ACU.R_E_C_N_O_ ACURECNO"+Chr(13)+Chr(10)+"FROM __ACU ACU"+Chr(13)+Chr(10)+"WHERE ACU.ACU_ECDTEX = ''	"+Chr(13)+Chr(10)+"AND   ACU.ACU_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   ACU.ACU_FILIAL= __FILIALACU"+Chr(13)+Chr(10)+"AND   ACU.D_E_L_E_T_ <> ''"+Chr(13)+Chr(10)+"ORDER BY ACU_CODPAI DESC"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'ACU'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'ACU_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0130'          , ; //MF1_ECSEQ
      'PEDIDO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'ALTERARSTATUS'          , ; //MF1_ECMET1
      '(oObj:oWSAlterarStatusResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSAlterarStatusResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarStatusResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarStatusResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarStatusResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarStatusResult:oWSLista:OWSCLSPedido[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"AlterarStatus: " + Alltrim(Str(oObj:oWSAlterarStatusResult:oWSLista:OWSCLSPedido[1]:nPedidoStatus))'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      '"Acao: " + oObj:oWSAlterarStatusItemResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarStatusItemResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarStatusItemResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarStatusItemResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarStatusItemResult:oWSLista:OWSCLSPedido[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSAlterarStatusItemResult:oWSLista:OWSCLSPedido[1]:nPedidoStatus:Value'          , ; //MF1_ECRET2
      'Exportacao de Status Pedido'          , ; //MF1_ECDESC
      'LJ861STATX()'          , ; //MF1_ECFUNC
      "SELECT SL1.R_E_C_N_O_ SL1RECNO, MF5.R_E_C_N_O_ MF5RECNO"+Chr(13)+Chr(10)+"FROM  __SL1 SL1, __MF5 MF5"+Chr(13)+Chr(10)+"WHERE MF5.MF5_ECDTEX =  ''"+Chr(13)+Chr(10)+"AND   MF5.MF5_ECALIA =  'SL1'"+Chr(13)+Chr(10)+"AND   MF5.MF5_ECSTAT <> '' "+Chr(13)+Chr(10)+"AND   MF5.MF5_ECSTAT <> MF5.MF5_ECSTAX "+Chr(13)+Chr(10)+"AND   MF5.MF5_ECVCHV =  SL1.L1_FILIAL+SL1.L1_NUM"+Chr(13)+Chr(10)+"AND   SL1.L1_NUM     >= __PARAM01 "+Chr(13)+Chr(10)+"AND   SL1.L1_NUM     <= __PARAM02"+Chr(13)+Chr(10)+"AND   SL1.L1_FILIAL= __FILIALSL1"+Chr(13)+Chr(10)+"AND   MF5.MF5_FILIAL= __FILIALMF5"+Chr(13)+Chr(10)+"AND   MF5.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"GROUP BY SL1.R_E_C_N_O_, MF5.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"    ","ZZZZZZ"'          , ; //MF1_ECPARM
      'SL1|SC5|MF5'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MF5_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR

aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0150'          , ; //MF1_ECSEQ
      'FILTRO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsCaracteristicas[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"FiltroStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsCaracteristicas[1]:oWSCaracteristicasStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2																																																																																											
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao de Tipos de Filtros'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT MF9.R_E_C_N_O_ MF9RECNO "+Chr(13)+Chr(10)+;
      "FROM __MF9 MF9"+Chr(13)+Chr(10)+;
      "WHERE "+Chr(13)+Chr(10)+;
      "      MF9.MF9_ECFLAG <> ''"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECDTEX =  ''"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECCODI >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECCODI <= __PARAM02"+Chr(13)+Chr(10)+;  
      "AND  MF9.MF9_FILIAL = __FILIALMF9"+Chr(13)+Chr(10)+; 
      "AND   MF9.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "GROUP BY MF9.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"     ","ZZZZZZ"'          , ; //MF1_ECPARM
      'MF9'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MF9_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0160'          , ; //MF1_ECSEQ
      'FILTRO'          , ; //MF1_ECWS
      '02'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsCaracteristicas[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"FiltroStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsCaracteristicas[1]:oWSCaracteristicasStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao de Tipos de Filtros'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT MF9.R_E_C_N_O_ MF9RECNO "+Chr(13)+Chr(10)+;
      "FROM __MF9 MF9"+Chr(13)+Chr(10)+;
      "WHERE "+Chr(13)+Chr(10)+;
      "      MF9.MF9_ECFLAG <> ''"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECCODI >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECCODI <= __PARAM02"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_FILIAL = __FILIALMF9"+Chr(13)+Chr(10)+; 
      "AND   MF9.D_E_L_E_T_ <>  '' "+Chr(13)+Chr(10)+;
      "GROUP BY MF9.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"     ","ZZZZZZ"'          , ; //MF1_ECPARM
      'MF9'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MF9_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0170'          , ; //MF1_ECSEQ
      'FILTROPRODUTO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsProdutoCaracteristicas[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"AmarracaoStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsProdutoCaracteristicas[1]:oWSStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Export amarrac Filtros x Prod'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT MFC.R_E_C_N_O_ MFCRECNO "+Chr(13)+Chr(10)+;
      "FROM __MFC MFC"+Chr(13)+Chr(10)+;
      "WHERE "+Chr(13)+Chr(10)+;
      "          MFC.MFC_ECFLAG <> ''"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECDTEX =  ''"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECCATE >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECCATE <= __PARAM02"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECPROD >= __PARAM03"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECPROD <= __PARAM04"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECFILT >= __PARAM05"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECFILT <= __PARAM06"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_FILIAL = __FILIALMFC"+Chr(13)+Chr(10)+; 
      "AND   MFC.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "GROUP BY MFC.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ","               ","ZZZZZZZZZZZZZZZ","      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'MFC'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MFC_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0180'          , ; //MF1_ECSEQ
      'FILTROPRODUTO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsProdutoCaracteristicas[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"AmarracaoStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsProdutoCaracteristicas[1]:oWSStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao amarrac Filtro x Prod'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT MFC.R_E_C_N_O_ MFCRECNO "+Chr(13)+Chr(10)+;
      "FROM __MFC MFC"+Chr(13)+Chr(10)+"WHERE "+Chr(13)+Chr(10)+;
      "          MFC.MFC_ECFLAG <> ''"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECDTEX =  ''"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECCATE >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECCATE <= __PARAM02"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECPROD >= __PARAM03"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECPROD <= __PARAM04"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECFILT >= __PARAM05"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECFILT <= __PARAM06"+Chr(13)+Chr(10)+; 
      "AND   MFC.MFC_FILIAL = __FILIALMFC"+Chr(13)+Chr(10)+; 
      "AND   MFC.D_E_L_E_T_ <>  '' "+Chr(13)+Chr(10)+;
      "GROUP BY MFC.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ","               ","ZZZZZZZZZZZZZZZ","      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'MFC'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MFC_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'B'          , ; //MF1_ECTARF
      '0140'          , ; //MF1_ECSEQ
      'ESTOQUE'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao:       " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data:       " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo:     " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao:  " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsEstoque[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"Qtde:       " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsEstoque[1]:nQtde))'+Chr(13)+Chr(10)+'"QtdeMinimo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsEstoque[1]:nQtdeMinimo))'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Posicao de Estoque'          , ; //MF1_ECDESC
      'LJ861ESTQ(SB2->B2_COD, .T.)'          , ; //MF1_ECFUNC
      "SELECT SB2.R_E_C_N_O_ SB2RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO,"+Chr(13)+Chr(10)+"SB1.R_E_C_N_O_ SB1RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_COD = SB5.B5_COD OR SB1.B1_PRODPAI = SB5.B5_COD), __SA5 SA5, __SA2 SA2,"+Chr(13)+Chr(10)+"     (SELECT B2_FILIAL, B2_COD, XSB2.D_E_L_E_T_, XSB2.R_E_C_N_O_ "+Chr(13)+Chr(10)+"             FROM __SB2 XSB2, __MF6 XMF6"+Chr(13)+Chr(10)+"             WHERE  (B2_ECSALDO <> (B2_QATU-B2_RESERVA-B2_QEMPN))"+Chr(13)+Chr(10)+"             AND XSB2.B2_FILIAL  = XMF6.MF6_XFILIA"+Chr(13)+Chr(10)+;
      "             AND XSB2.B2_LOCAL = XMF6.MF6_LOCAL"+Chr(13)+Chr(10)+"             AND XSB2.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"             AND XMF6.D_E_L_E_T_ = '') SB2"+Chr(13)+Chr(10)+"WHERE SB1.B1_COD     =  SB2.B2_COD"+Chr(13)+Chr(10)+"AND   SB5.B5_COD     =  SA5.A5_PRODUTO "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  =  __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB2.B2_FILIAL  =  __FILIALSB2"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  =  __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  =  __FILIALSA5"+Chr(13)+Chr(10)+;
      "AND   SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  =  '1'"+Chr(13)+Chr(10)+"AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND   SB2.B2_COD     >= __PARAM01"+Chr(13)+Chr(10)+"AND   SB2.B2_COD     <= __PARAM02"+Chr(13)+Chr(10)+"AND   SB2.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SA2.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"GROUP BY SB2.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB2|SB5|SA5|SB1|MF6|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      ''          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '2'          } ) //MF1_ECINTR


//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aMF1 ) )

DbSelectArea( "MF1" )
DbSetOrder( 1 )

For nI := 1 To Len( aMF1 )
	
	lInclui := !( MF1->( DbSeek(aMF1[nI][1] + PadR(aMF1[nI][2],TamSX3(aEstrut[2])[1]) + PadR(aMF1[nI][3],TamSX3(aEstrut[3])[1]) + aMF1[nI][4]) ) )
    
	RecLock( "MF1", lInclui )
	For nJ := 1 To Len( aEstrut )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aMF1[nI][nJ] )
		EndIf
	Next nJ
	dbCommit()
	MsUnLock()

	cTexto += STR0102 + aMF1[nI][1] + "/" + aMF1[nI][2]  + CRLF //"Foi incluํda a pasta "

	oProcess:IncRegua2( STR0107 ) //"Atualizando Arquivos (MF1)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " MF1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aMF1 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuMF2 บ Autor ณ TOTVS Protheus     บ Data ณ  28/03/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do MF2 - Tabela de     ณฑฑ
ฑฑบ          ณ Configuracao de Importacao do e-Commerce                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuMF2   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FSAtuMF2( cTexto )
Local aEstrut   := {}          
Local aMF2      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0043 + " MF2" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { 'MF2_FILIAL','MF2_ECWS','MF2_ECMETO','MF2_ECFLAG','MF2_ECSEQ','MF2_ECOBS','MF2_ECTAG','MF2_ECVAL','MF2_ECCOND' }

//
// Tabela MF2
//

aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACU->ACU_COD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACU->ACU_COD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nCategoriaStatus'          , ; //MF2_ECTAG
      'Val(ACU->ACU_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACU->ACU_COD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCategoriaPai'          , ; //MF2_ECTAG
      'ACU->( If(Empty(ACU_CODPAI),"0",ACU_CODPAI) )'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nCategoriaStatus'          , ; //MF2_ECTAG
      'Val(ACU->ACU_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cNomeCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACU->ACU_DESC)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoProdutoInterno'          , ; //MF2_ECTAG
      'If(Empty(LJ861Pos("SB1",1,xFilial("SB1")+SB2->B2_COD,"B1_PRODPAI")),Alltrim(SB2->B2_COD), SB1->B1_PRODPAI)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartNumber'          , ; //MF2_ECTAG
      'If(Empty(SB1->B1_PRODPAI), NIL, Alltrim(SB2->B2_COD))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nQtdEstoque'          , ; //MF2_ECTAG
      'LJ861ESTQ(SB2->B2_COD, .F.)   /* .F. para nao gravar o B2_ECSALDO agora, somente no final do processo */'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nQtdMinima'          , ; //MF2_ECTAG
      'SB1->B1_EMIN'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nTipoAlteracao'          , ; //MF2_ECTAG
      '3'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFabricante'          , ; //MF2_ECTAG
      'SA2->(zFilial+A2_COD+A2_LOJA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFabricante'          , ; //MF2_ECTAG
      'SA2->(zFilial+A2_COD+A2_LOJA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFabricante'          , ; //MF2_ECTAG
      'SA2->(zFilial+A2_COD+A2_LOJA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cNomeFabricante'          , ; //MF2_ECTAG
      'Alltrim(SA2->A2_NOME)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nFabricanteStatus'          , ; //MF2_ECTAG
      'Val(SA2->A2_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MF9->MF9_ECCODI)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MF9->MF9_ECCODI)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      'Vetor Catego'          , ; //MF2_ECOBS
      'oWSCategoriasCodigoInterno:cString[@@]'          , ; //MF2_ECTAG
      'LJ861MCatg(Alltrim(MF9->MF9_ECCODI), @@)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cNomeFiltro'          , ; //MF2_ECTAG
      'Alltrim(MF9->MF9_ECNOME)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cDescricaoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MF9->MF9_ECDESC)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nObrigatorio'          , ; //MF2_ECTAG
      '1'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0007'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusFiltro'          , ; //MF2_ECTAG
      'Val(MF9->MF9_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MFC->MFC_ECFILT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(MFC->MFC_ECPROD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusFiltroProduto'          , ; //MF2_ECTAG
      '1'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND
      
      
aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MFC->MFC_ECFILT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(MFC->MFC_ECPROD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cValorFiltroProduto'          , ; //MF2_ECTAG
      'Alltrim(Posicione("MFA",1,xFilial("MFA")+MFC->(MFC_ECFILT+MFC_ECCONT),"MFA_ECDESC"))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusFiltroProduto'          , ; //MF2_ECTAG
      '1'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nCodigoPedido'          , ; //MF2_ECTAG
      'Val(Posicione("MF5",1,xFilial("MF5")+"SL1"+xFilial("SL1")+SL1->L1_NUM,"MF5_ECPEDI"))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoPedido'          , ; //MF2_ECTAG
      'Alltrim(MF5->MF5_ECVCHV)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPedidoStatus'          , ; //MF2_ECTAG
      'Val(MF5->MF5_ECSTAT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cStatusInternoPedido'          , ; //MF2_ECTAG
      '""'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0007'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cObjetoSedex'          , ; //MF2_ECTAG
      '""'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0008'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNotaFiscal'          , ; //MF2_ECTAG
      'Val(Posicione("SC5",1,xFilial("SC5")+GetAdvFVal("SL1","L1_PEDRES",SL1->(L1_FILIAL+L1_NUM), 14, SL1->L1_PEDRES), "C5_NOTA"))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0009'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cSerie'          , ; //MF2_ECTAG
      'Alltrim(SC5->C5_SERIE)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(LJ861Pos("SB1",1,xFilial("SB1")+SB0->B0_COD,"B1_COD")) /*Posiciono no SB1 para condicionar os registros abaixo*/'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'nPrecoCheio'          , ; //MF2_ECTAG
      'SB1->B1_PRV1'          , ; //MF2_ECVAL
      '(SB1->B1_PRV1 > 0)'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'nPrecoCheio'          , ; //MF2_ECTAG
      'SB0->(FieldGet(FieldPos("B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))))'          , ; //MF2_ECVAL
      '(SB1->B1_PRV1 <= 0)'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPrecoPor'          , ; //MF2_ECTAG
      'SB0->(FieldGet(FieldPos("B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'SB5->B5_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusProduto'          , ; //MF2_ECTAG
      'Val(SB5->B5_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'SB5->B5_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'SB5->B5_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTipoProduto'          , ; //MF2_ECTAG
      'Val(SB5->B5_ECTIPOP)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(LJ861Pos("SB1",1,xFilial("SB1")+SB5->B5_COD,"B1_COD")) /*Posiciono no SB1 para condicionar os registros abaixo*/'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFornecedor'          , ; //MF2_ECTAG
      'IIF(!FindFunction("Lj861PrFab"),Alltrim(SA5->(zFilial+LJ861Pos("SA5",2,xFilial("SA5")+SB5->B5_COD,"A5_FORNECE")+A5_LOJA)),Lj861PrFab(SA5->(zFilial),SB5->B5_COD))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cNomeProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_CEME)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPesoEmbalagemProduto'          , ; //MF2_ECTAG
      'SB5->(B5_ECPESOE+B5_PESO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nAlturaProduto'          , ; //MF2_ECTAG
      'SB5->B5_ALTURA'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0007'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nAlturaEmbalagemProduto'          , ; //MF2_ECTAG
      'SB5->(B5_ECALTEM+B5_ALTURA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0008'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLarguraProduto'          , ; //MF2_ECTAG
      'SB5->B5_LARG'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0009'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLarguraEmbalagemProduto'          , ; //MF2_ECTAG
      'SB5->(B5_ECLARGE+B5_LARG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0010'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nProfundidadeProduto'          , ; //MF2_ECTAG
      'SB5->B5_ECPROFU'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0011'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nProfundidadeEmbalagemProduto'          , ; //MF2_ECTAG
      'SB5->(B5_ECPROFE+B5_ECPROFU)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0012'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nEntregaProduto'          , ; //MF2_ECTAG
      'SB5->B5_ECENTRE'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0013'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nQuantidadeMaximaPorVenda'          , ; //MF2_ECTAG
      'SB5->B5_ECQTMAX'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0014'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusProduto'          , ; //MF2_ECTAG
      'Val(SB5->B5_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0015'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTipoProduto'          , ; //MF2_ECTAG
      'SB5->B5_ECTIPOP'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0016'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPresente'          , ; //MF2_ECTAG
      'Val(SB5->B5_ECPRESE)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0017'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'nPrecoCheioProduto'          , ; //MF2_ECTAG
      'LJ861Pos("SB0",1,xFilial("SB0")+SB5->B5_COD,"B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))'          , ; //MF2_ECVAL
      '(SB1->B1_PRV1 <= 0)'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0018'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'nPrecoCheioProduto'          , ; //MF2_ECTAG
      'SB1->B1_PRV1'          , ; //MF2_ECVAL
      '(SB1->B1_PRV1 > 0)'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0019'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPrecoPor'          , ; //MF2_ECTAG
      'LJ861Pos("SB0",1,xFilial("SB0")+SB5->B5_COD,"B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0020'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero1Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0021'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero2Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0022'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero3Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0023'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero4Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0024'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero5Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0025'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero6Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0026'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero7Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0027'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero8Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0028'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero9Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0029'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero10Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0030'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPesoProduto'          , ; //MF2_ECTAG
      'SB5->B5_PESO'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0031'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPersonalizacaoExtra'          , ; //MF2_ECTAG
      '2'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0032'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cSubTituloProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECSUBT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0033'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cDescricaoProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECDESCR)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0034'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCaracteristicaProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECCARAC)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0035'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto1Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0036'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto2Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0037'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto3Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0038'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto4Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0039'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto5Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0040'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto6Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0041'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto7Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0042'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto8Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0043'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto9Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0044'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto10Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0045'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoEnquadramento'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECENQUA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0046'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cModeloProduto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0047'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPersonalizacaoLabel'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0048'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cISBN'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECISBN)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0049'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cEAN13'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECEAN1)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0050'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cYouTubeCode'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECYOUT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0051'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTituloProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECTITU)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(ACV->ACV_CODPRO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACV->ACV_CATEGO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(ACV->ACV_CODPRO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACV->ACV_CATEGO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartnumber'          , ; //MF2_ECTAG
      'SB0->B0_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPrecoPor'          , ; //MF2_ECTAG
      'SB0->(FieldGet(FieldPos("B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartnumber'          , ; //MF2_ECTAG
      'SB0->B0_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusSKU'          , ; //MF2_ECTAG
      'Val(SB0->B0_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartnumber'          , ; //MF2_ECTAG
      'SB0->B0_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'SB1->B1_PRODPAI'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartnumber'          , ; //MF2_ECTAG
      'SB1->B1_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusSKU'          , ; //MF2_ECTAG
      'Val(LJ861Pos("SB5",1,xFilial("SB5")+SB1->B1_PRODPAI,"B5_ECFLAG"))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(SB1->B1_PRODPAI)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartNumber'          , ; //MF2_ECTAG
      'Alltrim(SB1->B1_COD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPrecoPor'          , ; //MF2_ECTAG
      'LJ861Pos("SB0",1,xFilial("SB0")+SB1->B1_COD,"B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'oWSsku1:cString[xx]'          , ; //MF2_ECTAG
      'LJ861DGrade(LJ861Pos("SB4",1,xFilial("SB4")+SubStr(SB1->B1_COD,1,zGRDTAMRAIZ),"B4_LINHA"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) != "zZEROSLIN")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'oWSsku1:cString[xx]'          , ; //MF2_ECTAG
      'AllTrim(LJ861Pos("SBV",1,xFilial("SBV")+SB4->B4_LINHA+Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN),"BV_DESCRI"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) != "zZEROSLIN")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0007'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'oWSsku2:cString[xx]'          , ; //MF2_ECTAG
      'LJ861DGrade(SB4->B4_COLUNA)'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) != "zZEROSLIN") .And. (Right(Alltrim(SB1->B1_COD),zGRDTAMCOL) != "zZEROSCOL")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0008'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'oWSsku2:cString[xx]'          , ; //MF2_ECTAG
      'AllTrim(LJ861Pos("SBV",1,xFilial("SBV")+SB4->B4_COLUNA+Right(Alltrim(SB1->B1_COD),zGRDTAMCOL),"BV_DESCRI"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) != "zZEROSLIN") .And. (Right(Alltrim(SB1->B1_COD),zGRDTAMCOL) != "zZEROSCOL")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0010'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'oWSsku1:cString[xx]'          , ; //MF2_ECTAG
      'LJ861DGrade(LJ861Pos("SB4",1,xFilial("SB4")+SubStr(SB1->B1_COD,1,zGRDTAMRAIZ),"B4_COLUNA"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) == "zZEROSLIN")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0011'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'oWSsku1:cString[xx]'          , ; //MF2_ECTAG
      'AllTrim(LJ861Pos("SBV",1,xFilial("SBV")+SB4->B4_COLUNA+Right(Alltrim(SB1->B1_COD),zGRDTAMCOL),"BV_DESCRI"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) == "zZEROSLIN")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0012'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'oWSsku2'          , ; //MF2_ECTAG
      'NIL'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) == "zZEROSLIN") .Or. (Right(Alltrim(SB1->B1_COD),zGRDTAMCOL) == "zZEROSCOL")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0021'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'oWSsku3'          , ; //MF2_ECTAG
      'NIL'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0022'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'oWSsku4'          , ; //MF2_ECTAG
      'NIL'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0023'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'oWSsku5'          , ; //MF2_ECTAG
      'NIL'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0024'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusSKU'          , ; //MF2_ECTAG
      'If(!Empty(SB0->B0_ECFLAG), Val(SB0->B0_ECFLAG), Val(LJ861Pos("SB5",1,xFilial("SB5")+SB1->B1_PRODPAI,"B5_ECFLAG")))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND





//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aMF2 ) )

DbSelectArea( "MF2" )
DbSetOrder( 1 )

For nI := 1 To Len( aMF2 )
	
	lInclui := !( MF2->( DbSeek(aMF2[nI][1] + PadR(aMF2[nI][2],TamSX3(aEstrut[2])[1]) + PadR(aMF2[nI][3],TamSX3(aEstrut[3])[1]) + aMF2[nI][4] + aMF2[nI][5]) ) )

	RecLock( "MF2", lInclui )
	For nJ := 1 To Len( aEstrut )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aMF2[nI][nJ] )
		EndIf
	Next nJ
	dbCommit()
	MsUnLock()

	cTexto += STR0102 + aMF2[nI][1] + "/" + aMF2[nI][2]  + CRLF //"Foi incluํda a pasta "

	oProcess:IncRegua2( STR0108 ) //"Atualizando Arquivos (MF2)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " MF2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aMF2 )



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

oDlg:cToolTip := STR0119 //"Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := STR0120//"Selecione a(s) Empresa(s) para Atualiza็ใo"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0121 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oLbx:nAt ), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

//@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0481 + " " + STR0122   Message  Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
//on Click MarcaTodos( lChk, @aVetor, oLbx )

//@ 123, 10 Button oButInv Prompt STR0123  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
//Message STR0123 Of oDlg //"Inverter Sele็ใo"

// Marca/Desmarca por mascara
//@ 113, 51 Say  oSay Prompt STR0121 Size  40, 08 Of oDlg Pixel //"Empresa"
//@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
//Message STR0124  Of oDlg //"Mแscara Empresa ( ?? )"
//@ 123, 50 Button oButMarc Prompt STR0125    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
//Message STR0126    Of oDlg //"Marcar usando mแscara ( ?? )"
//@ 123, 80 Button oButDMar Prompt STR0127 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
//Message STR0128 Of oDlg //"Desmarcar usando mแscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0129  Enable Of oDlg //"Confirma a Sele็ใo"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0130 Enable Of oDlg //"Abandona a Sele็ใo"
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
Static Function VerTodos( aVetor, lChk, nPos )
Local nI     := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := IIf(nI <> nPos, .F., aVetor[nI][1] )
Next nI

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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
	MsgStop( STR0053 + ; //"Nใo foi possํvel a abertura da tabela "
	IIf( lShared, STR0054, STR0055 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENวรO"
EndIf

Return lOpen     

