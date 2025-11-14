#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118E
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118E( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := "ocorram eventuais falhas, esse backup possa ser restaurado."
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
		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118E", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk 
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118E" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118E" )
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "JUR118E" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118E" )

	EndIf

EndIf

Return lOk


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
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
		// Só adiciona no aRecnoSM0 se a empresa for diferente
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
				MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog( " Dados Ambiente" )
			AutoGrLog( " --------------------" )
			AutoGrLog( " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt )
			AutoGrLog( " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( " DataBase...........: " + DtoC( dDataBase ) )
			AutoGrLog( " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time() )
			AutoGrLog( " Environment........: " + GetEnvServer()  )
			AutoGrLog( " StartPath..........: " + GetSrvProfString( "StartPath", "" ) )
			AutoGrLog( " RootPath...........: " + GetSrvProfString( "RootPath" , "" ) )
			AutoGrLog( " Versão.............: " + GetVersao(.T.) )
			AutoGrLog( " Usuário TOTVS .....: " + __cUserId + " " +  cUserName )
			AutoGrLog( " Computer Name......: " + GetComputerName() )

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLOg( " " )
				AutoGrLOg( " Dados Thread" )
				AutoGrLOg( " --------------------" )
				AutoGrLOg( " Usuário da Rede....: " + aInfo[nPos][1] )
				AutoGrLOg( " Estação............: " + aInfo[nPos][2] )
				AutoGrLOg( " Programa Inicial...: " + aInfo[nPos][5] )
				AutoGrLOg( " Environment........: " + aInfo[nPos][6] )
				AutoGrLOg( " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) )
			EndIf
			AutoGrLOg( Replicate( "-", 128 ) )
			AutoGrLOg( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF )
			EndIf

			oProcess:SetRegua1( 8 )

			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )
			
			FSAtuSX3()

			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX()

			oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2()

			// Alteração física dos arquivos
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
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					AutoGrLog( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] )
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX


			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7()


			oProcess:IncRegua1( "Dicionário de pastas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA()


			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB()


			oProcess:IncRegua1( "Dicionário de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9()


			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp()

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
			AutoGrLOg( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		If !lAuto

			cTexto := LeLog()

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title "Atualização concluida." From 3, 0 to 340, 417 Pixel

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


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SX2" + CRLF )

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aAdd( aSX2, {'NV0',cPath,'NV0'+cEmpr,'Hist. Exc Da Tab Honor - Part','Hist. Exc De Tab Honor - Part','Fee Table Book-Keep.Hist.-Part',0,'C','','','N','NV0_FILIAL+NV0_CCLIEN+NV0_CLOJA+NV0_CCASO+NV0_CPART+NV0_CCAT+NV0_COD+NV0_AMINI','C','C',77} )
aAdd( aSX2, {'NV1',cPath,'NV1'+cEmpr,'Excessao Da Tab Honor - Cat','Excepcion De Tab Honor - Cat','Fee Table Exempt.-Cat',0,'C','','','N','NV1_FILIAL+NV1_CCLIEN+NV1_CLOJA+NV1_CCASO+NV1_CCAT','C','C',77} )
aAdd( aSX2, {'NV2',cPath,'NV2'+cEmpr,'Excessao Da Tab Honor - Part','Excepcion De Tab Honor - Part','Fee Table Exempt.',0,'C','','','N','NV2_FILIAL+NV2_CCLIEN+NV2_CLOJA+NV2_CCASO+NV2_CPART+NV2_CCAT','C','C',77} )
aAdd( aSX2, {'NV3',cPath,'NV3'+cEmpr,'Historico de Movimentação','Historial de Movimiento','Transaction History',0,'C','','','S','NV3_FILIAL+NV3_COD','C','C',76} )
aAdd( aSX2, {'NV4',cPath,'NV4'+cEmpr,'Lançamento Tabelado','Asiento controlado','Fixed Entry',0,'C','','','N','NV4_FILIAL+NV4_COD','C','C',77} )
aAdd( aSX2, {'NV5',cPath,'NV5'+cEmpr,'Pref. Individuais P/ Cada Part','Pref. Individuales P/ Cada Par','Individual Pref. for Each Part',0,'C','','','N','NV5_FILIAL+NV5_COD','C','C',77} )
aAdd( aSX2, {'NV6',cPath,'NV6'+cEmpr,'INTEGRACAO JURIDICA','INTEGRACION JURIDICA','LEGAL INTEGRATION',0,'C','','','S','NV6_FILIAL+NV6_COD+NV6_CCLIEN+NV6_LOJA+NV6_ROTINA','C','C',76} )
aAdd( aSX2, {'NV7',cPath,'NV7'+cEmpr,'INTEGRACAO JURIDICA CADASTROS','INTEGRACION JURIDICA ARCHIVOS','FILE LEGAL INTEGRATION',0,'C','','','S','NV7_FILIAL+NV7_CODIGO','C','C',76} )
aAdd( aSX2, {'NV8',cPath,'NV8'+cEmpr,'INTEGRACAO ORIGEM DESTINO','INTEGRACION ORIGEN DESTINO','SOURCE TARGET INTEGRATION',0,'C','','','S','NV8_FILIAL+NV8_CADBAS+NV8_VLRORI','C','C',76} )
aAdd( aSX2, {'NV9',cPath,'NV9'+cEmpr,'SINCRONIZAÇÃO JURÍDICA','SINCRONIZACION JURIDICA','LEGAL SYNCHRONIZATION',0,'C','','','S','NV9_FILIAL+NV9_COD','C','C',76} )
aAdd( aSX2, {'NVA',cPath,'NVA'+cEmpr,'Restrição de Cadastros','Restriccion de Archivos','File Restriction',0,'C','','','S','NVA_FILIAL+NVA_COD','C','C',76} )
aAdd( aSX2, {'NVB',cPath,'NVB'+cEmpr,'Restrição Pesquisa x Cadastro','Restricc. Busq. vs Archivo','Search x File Restriction',0,'C','','','S','NVB_FILIAL+NVB_COD','C','C',76} )
aAdd( aSX2, {'NVC',cPath,'NVC'+cEmpr,'Restrição Pesquisa x Valores','Restricc. Busq. vs Valores','Search x Values Restriction',0,'C','','','S','NVC_FILIAL+NVC_COD','C','C',76} )
aAdd( aSX2, {'NVD',cPath,'NVD'+cEmpr,'Modelo FW X Tipo FW','Modelo FW X Tipo FW','FW Model X FW Type',0,'C','','','N','NVD_FILIAL+NVD_CTIPOF+NVD_CTFPAD','C','C',76} )
aAdd( aSX2, {'NVE',cPath,'NVE'+cEmpr,'Caso','Caso','Case',0,'C','','','N','NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','C','C',77} )
aAdd( aSX2, {'NVF',cPath,'NVF'+cEmpr,'HIST PARTICIPAÇÃO NO CASO','HIST PARTICIPACION EN LA CAUSA','HISTORY OF CASE PARTIC.',0,'C','','','N','NVF_FILIAL+NVF_CCLIEN+NVF_CLOJA+NVF_NUMCAS+NVF_CPART+NVF_CTIPO+NVF_AMINI+NVF_AMFIM','C','C',77} )
//aAdd( aSX2, {'NVG',cPath,'NVG'+cEmpr,'Layout dos Campos de Pesquisa','Layout de los Campos de Invest','Layout of Search Fields',0,'C','','','N','NVG_FILIAL+NVG_COD','C','C',76} )
//aAdd( aSX2, {'NVH',cPath,'NVH'+cEmpr,'Config Campos de Pesquisa','Config Campos de Investigacion','Research Field Config.',0,'C','','','N','NVH_FILIAL+NVH_COD','C','C',76} )
aAdd( aSX2, {'NVI',cPath,'NVI'+cEmpr,'Area Juridica X Correspondente','Area Juridica vs. Corresponsal','Legal X corresponding Area',0,'C','','','N','NVI_FILIAL+NVI_CCREDE+NVI_CLOJA+NVI_CAREA','C','C',76} )
//aAdd( aSX2, {'NVJ',cPath,'NVJ'+cEmpr,'Tipo Assunto X Pesquisa','Tipo Asunto X Busqueda','Subject Type x Search',0,'C','','','N','NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ','C','C',76} )
//aAdd( aSX2, {'NVK',cPath,'NVK'+cEmpr,'USUARIO X PESQUISA','USUARIO vs INVESTIGACION','USER X SEARCH',0,'C','','','N','NVK_FILIAL+NVK_COD','C','C',76} )
aAdd( aSX2, {'NVL',cPath,'NVL'+cEmpr,'CONF. RELATORIO X TIPO ASSUNTO','VERIF.INFORMME VS.TIPO ASUNTO','REPORT CHECK X TOPIC TYPE',0,'C','','','N','NVL_FILIAL+NVL_CODCON+NVL_CTIPOA','C','C',76} )
aAdd( aSX2, {'NVM',cPath,'NVM'+cEmpr,'Hist. Rateio Centro de Custos','Hist. Rateio Centro de Custos','Apport. History of Cost Center',0,'C','','','N','NVM_FILIAL+NVM_CPART+NVM_AMINI+NVM_CC+NVM_COD','C','C',77} )
aAdd( aSX2, {'NVN',cPath,'NVN'+cEmpr,'ENCAMINHAMENTO DE FATURAS','ENVIO DE FACTURAS','INVOICE SENDING',0,'C','','','N','NVN_FILIAL+NVN_CJCONT+NVN_CCONTR+NVN_CFATAD+NVN_COD+NVN_CLIPG+NVN_LOJPG+NVN_CPREFT','C','C',77} )
aAdd( aSX2, {'NVO',cPath,'NVO'+cEmpr,'Vinculo Tipo Assunto','Vinculo Tipo Asunto','Subject Type Association',0,'C','','','N','NVO_FILIAL+NVO_CAJUR1+NVO_CAJUR2','C','C',76} )
aAdd( aSX2, {'NVP',cPath,'NVP'+cEmpr,'HIST TAB HON PADRÃO','HIST TAB HON ESTANDAR','STAND.FEE TB HIST',0,'C','','','N','NVP_FILIAL+NVP_AMINI+NVP_AMFIM','C','C',77} )
aAdd( aSX2, {'NVQ',cPath,'NVQ'+cEmpr,'Fechamento Período','Cierre Periodo','Period Closing',0,'C','','','S','NVQ_FILIAL+NVQ_COD','C','C',77} )
aAdd( aSX2, {'NVR',cPath,'NVR'+cEmpr,'Dados Juridicos(Cabecalho)','Datos Juridicos(Encabezado)','Legal Information (Header)',0,'E','','','S','','E','E',6} )
aAdd( aSX2, {'NVS',cPath,'NVS'+cEmpr,'Dados Juridicos (Detalhe)','Datos Juridicos (Detalle)','Legal Information (Detail)',0,'E','','','S','','E','E',6} )
aAdd( aSX2, {'NVT',cPath,'NVT'+cEmpr,'Rateios Juridicos (Cabecalhos)','Prorrateos Jurid. (Encabezado)','Legal Proration (Headers)',0,'E','','','S','','E','E',6} )
aAdd( aSX2, {'NVU',cPath,'NVU'+cEmpr,'Rateio Juridico Pre-Configurad','Prorrateo Jurid. Config. Prev.','Pre-Config.Legal Prorat.',0,'E','','','S','','E','E',6} )
aAdd( aSX2, {'NVV',cPath,'NVV'+cEmpr,'Fatura Adicional','Factura Adicional','Extra Invoice',0,'C','','','N','NVV_FILIAL+NVV_COD','C','C',77} )
aAdd( aSX2, {'NVW',cPath,'NVW'+cEmpr,'Caso da Fatura Adicional','Caso de Factura Adicional','Case of Advance Invoice',0,'C','','','N','NVW_FILIAL+NVW_CODFAD+NVW_CCLIEN+NVW_CLOJA+NVW_CCASO','C','C',77} )
aAdd( aSX2, {'NVX',cPath,'NVX'+cEmpr,'Cad. Agrupamento Campos','Reg. Agrupacion Campos','Field Grouping Register',0,'C','','','N','NVX_FILIAL+NVX_TABELA+NVX_FUNCAO','C','C',77} )
aAdd( aSX2, {'NVY',cPath,'NVY'+cEmpr,'Despesas','Gastos','Costs',0,'C','','','N','NVY_FILIAL+NVY_COD','C','C',77} )
aAdd( aSX2, {'NVZ',cPath,'NVZ'+cEmpr,'Despesa Faturamento','Gasto Facturacion','Invoicing Cost',0,'C','','','N','NVZ_FILIAL+NVZ_CDESP+NVZ_SITUAC+NVZ_PRECNF+NVZ_CFATUR+NVZ_CESCR+NVZ_CWO+NVZ_CODUSR','C','C',77} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			AutoGrLog( "Foi incluída a tabela " + aSX2[nI][1] )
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
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			EndIf

			AutoGrLog( "Foi alterada a chave única da tabela " + aSX2[nI][1] )
		EndIf

	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cSeqAtu   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

AutoGrLog( "Ínicio da Atualização" + " SX3" + CRLF )

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


aAdd( aSX3, {{'NV0',.T.},{'01',.T.},{'NV0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'02',.T.},{'NV0_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Exc Tab Honor Part',.T.},{'Codigo Exc Tab Honor Part',.T.},{'Part Fee Tb Surplus Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NV0","NV0_COD")',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'03',.T.},{'NV0_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod Cliente',.T.},{'Client Code',.T.},{'Código do cliente',.T.},{'Codigo de cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'04',.T.},{'NV0_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Código da loja do cliene',.T.},{'Codigo de tienda de clien',.T.},{'Client Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'05',.T.},{'NV0_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo de caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'06',.T.},{'NV0_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mês Ini',.T.},{'Ano-Mes Ini',.T.},{'St Year-Mon',.T.},{'Ano-Mês Inicial',.T.},{'Ano-Mes Inicial',.T.},{'Start Year-Month',.T.},{'@R 9999-99',.T.},{'JHISTVMIni("NV0")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'07',.T.},{'NV0_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mes Fim',.T.},{'Ano-Mes Fin',.T.},{'End Year-Mon',.T.},{'Ano-Mês Final',.T.},{'Ano-Mes Final',.T.},{'End Year-Month',.T.},{'@R 9999-99',.T.},{'JHISTVMFim("NV0")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'08',.T.},{'NV0_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcptrAcrn',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NV0_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NV0_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NV0->NV0_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NV0->NV0_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'09',.T.},{'NV0_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód particip',.T.},{'Cod particip',.T.},{'Employee Cd',.T.},{'Código do profissional',.T.},{'Codigo de profesional',.T.},{'Professional Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NV0_CPART,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'10',.T.},{'NV0_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Partic',.T.},{'Nombre Part.',.T.},{'Employee Nam',.T.},{'Nome do participante',.T.},{'Nombre de participante',.T.},{'Employee Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("RD0",1,XFILIAL("RD0")+NV0->NV0_CPART,"RD0_NOME"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,XFILIAL("RD0")+NV0->NV0_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'11',.T.},{'NV0_DCAT1',.T.},{'C',.T.},{55,.T.},{0,.T.},{'Cat original',.T.},{'Cat original',.T.},{'Origin Cat.',.T.},{'Cód desc categ original',.T.},{'Cod desc categ original',.T.},{'Orig cat desc code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'12',.T.},{'NV0_VALOR1',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr original',.T.},{'Vlr original',.T.},{'Original Vl',.T.},{'Valor original particip',.T.},{'Valor original particip',.T.},{'Original Particip. Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'13',.T.},{'NV0_EXCCAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Acumulativo',.T.},{'Acumulativo',.T.},{'Cumulative',.T.},{'Acumula com exec categ',.T.},{'Acumula con ejec cate',.T.},{'Accumulates w/ categ surp',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'14',.T.},{'NV0_REGRA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Regra',.T.},{'Regla',.T.},{'Rule',.T.},{'Regra para ajuste',.T.},{'Regla para ajuste',.T.},{'Rule for Adjustment',.T.},{'',.T.},{'Pertence("1234").And.J70ValNeg("NV0_VALOR2").AND.J70CodCat("NV0")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(247) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Porcentagem;2=Soma;3=Fixo;4=Categoria',.T.},{'1=Porcentaje;2=Suma;3=Fijo;4=Categoria',.T.},{'1=Percentage;2=Sum;3=Fixed;4=Category',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'15',.T.},{'NV0_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód categ',.T.},{'Cod categ',.T.},{'Categ. Code',.T.},{'Cód categoria ajustada',.T.},{'Cod categoria ajustada',.T.},{'Adjusted Category Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRN' + SIMPLES + ',M->NV0_CCAT,1).OR.J70CodCat(' + DUPLAS  + 'NV0_CCAT' + DUPLAS  + ').Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FWFLDGET(' + DUPLAS  + 'NV0_REGRA' + DUPLAS  + ') ==' + SIMPLES + '4' + SIMPLES + '',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'16',.T.},{'NV0_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Categ',.T.},{'Desc Categ',.T.},{'Categ Desc',.T.},{'Desc categoria ajustada',.T.},{'Desc categoria ajustada',.T.},{'Adjusted Category Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NRN",1,XFILIAL("NRN")+NV0->NV0_CCAT,"NRN_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FWFLDGET(' + DUPLAS  + 'NV0_REGRA' + DUPLAS  + ') ==' + SIMPLES + '4' + SIMPLES + '',.T.},{'POSICIONE("NRN",1,XFILIAL("NRN")+NV0->NV0_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'17',.T.},{'NV0_VALOR2',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr ajuste',.T.},{'Vlr ajuste',.T.},{'Adjust. Vl.',.T.},{'Valor para ajustar',.T.},{'Valor para ajustar',.T.},{'Value to Adjust',.T.},{'@E 9,999,999,999,999.99',.T.},{'J70ValNeg("NV0_VALOR2")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!FwFldGet(' + DUPLAS  + 'NV0_REGRA' + DUPLAS  + ') == ' + SIMPLES + '4' + SIMPLES + '',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV0',.T.},{'18',.T.},{'NV0_VALOR3',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr ajustado',.T.},{'Vlr ajustado',.T.},{'Adjusted Vl.',.T.},{'Valor ajustado da categ',.T.},{'Valor ajustado de categ',.T.},{'Category Adjusted Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'01',.T.},{'NV1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'02',.T.},{'NV1_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da exceção Tab Hon',.T.},{'Codigo de excep. Tab Hono',.T.},{'Fee Tab.exception code',.T.},{'',.T.},{"ExistChav('NV1',M->NV1_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NV1","NV1_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'03',.T.},{'NV1_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Custom.Code',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'04',.T.},{'NV1_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Código da loja do cliente',.T.},{'Codigo tienda del cliente',.T.},{'Custom.store code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'05',.T.},{'NV1_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo de caso',.T.},{'Case code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'06',.T.},{'NV1_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód categ',.T.},{'Cod categ',.T.},{'Categ.Code',.T.},{'Código da categoria',.T.},{'Codigo de categoria',.T.},{'Category Code',.T.},{'',.T.},{"ExistCpo('NRN',M->NV1_CCAT,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'07',.T.},{'NV1_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des categ',.T.},{'Des categ',.T.},{'Categ.Descr.',.T.},{'Descrição da categoria',.T.},{'Descripcion de categoria',.T.},{'Category Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NRN",1,XFILIAL("NRN")+NV1->NV1_CCAT,"NRN_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRN",1,XFILIAL("NRN")+NV1->NV1_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'08',.T.},{'NV1_VALOR1',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr original',.T.},{'Val original',.T.},{'Orig.Value',.T.},{'Valor original categoria',.T.},{'Valor original categoria',.T.},{'Original category value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'09',.T.},{'NV1_REGRA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Regra',.T.},{'Regla',.T.},{'Rule',.T.},{'Regra para ajuste',.T.},{'Regla para ajuste',.T.},{'Rule to adjust',.T.},{'',.T.},{'Pertence("123").And.J70ValNeg("NV1_VALOR2")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(247) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Percentual;2=Soma;3=Fixo',.T.},{'1=Porcentaje;2=Suma;3=Fijo',.T.},{'1=Percentage;2=Sum;3=Fixed',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'10',.T.},{'NV1_VALOR2',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr ajuste',.T.},{'Val ajuste',.T.},{'Adjust.Value',.T.},{'Valor  para ajustar',.T.},{'Valor  para ajustar',.T.},{'Value to adjust',.T.},{'@E 9,999,999,999,999.99',.T.},{'J70ValNeg("NV1_VALOR2")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV1',.T.},{'11',.T.},{'NV1_VALOR3',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr ajustado',.T.},{'Val ajustado',.T.},{'Val.Adjusted',.T.},{'Valor ajustado da categ',.T.},{'Valor ajustado de categ',.T.},{'Category Adjusted Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'01',.T.},{'NV2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'02',.T.},{'NV2_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'código',.T.},{'codigo',.T.},{'Code',.T.},{'código da Exceção Tab Hon',.T.},{'codigo da Excepcion Tab H',.T.},{'Fee Table Exception Code',.T.},{'',.T.},{"ExistChav('NV2',M->NV2_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NV2","NV2_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'03',.T.},{'NV2_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Client Code',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'04',.T.},{'NV2_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Código da loja do cliente',.T.},{'Codigo de tienda de clien',.T.},{'Client Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'05',.T.},{'NV2_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo del caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'06',.T.},{'NV2_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcptrAcrn',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NV2_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NV2_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NV2->NV2_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NV2->NV2_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'07',.T.},{'NV2_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód part',.T.},{'Cod part',.T.},{'Part. Code',.T.},{'Código do profissional',.T.},{'Codigo del profesional',.T.},{'Professional Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NV2_CPART,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'08',.T.},{'NV2_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Partic',.T.},{'Nomb Partic',.T.},{'Partic. Name',.T.},{'Descricao do profissional',.T.},{'Descripcion de profesiona',.T.},{'Professional Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("RD0",1,XFILIAL("RD0")+NV2->NV2_CPART,"RD0_NOME"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,XFILIAL("RD0")+NV2->NV2_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'09',.T.},{'NV2_DCAT1',.T.},{'C',.T.},{55,.T.},{0,.T.},{'Cat original',.T.},{'Cat original',.T.},{'Original Cat',.T.},{'Cód desc categ original',.T.},{'Cod desc categ original',.T.},{'Original Categ. Disc. Cd',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'10',.T.},{'NV2_VALOR1',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr original',.T.},{'Vlr original',.T.},{'Original Vl',.T.},{'Valor original particip',.T.},{'Valor original particip',.T.},{'Original Particip. Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'11',.T.},{'NV2_EXCCAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Acumulativo',.T.},{'Acumulativo',.T.},{'Cumulative',.T.},{'Acumula com exec categ',.T.},{'Acumula com ejec categ',.T.},{'Accumulates w/ categ surp',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'12',.T.},{'NV2_REGRA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Regra',.T.},{'Regla',.T.},{'Rule',.T.},{'Regra para ajuste',.T.},{'Regla para ajuste',.T.},{'Rule for Adjustment',.T.},{'',.T.},{'Pertence("1234").And.J70ValNeg("NV2_VALOR2").AND.J70CodCat("NV2")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(247) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Percentual;2=Soma;3=Fixo;4=Categoria',.T.},{'1=Porcentaje;2=Suma;3=Fijo;4=Categoria',.T.},{'1=Percentage;2=Sum;3=Fixed;4=Category',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'13',.T.},{'NV2_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Categ',.T.},{'Cod Categ',.T.},{'Categ Code',.T.},{'Cód categoria ajustada',.T.},{'Cod categoria ajustada',.T.},{'Adjusted Category Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRN' + SIMPLES + ',M->NV2_CCAT,1).OR.J70CodCat(' + DUPLAS  + 'NV2_CCAT' + DUPLAS  + ').Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FWFLDGET(' + DUPLAS  + 'NV2_REGRA' + DUPLAS  + ') ==' + SIMPLES + '4' + SIMPLES + '',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'14',.T.},{'NV2_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Categ',.T.},{'Desc Categ',.T.},{'Categ Desc',.T.},{'Desc categoria ajustada',.T.},{'Desc categoria ajustada',.T.},{'Adjusted Category Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NRN",1,XFILIAL("NRN")+NV2->NV2_CCAT,"NRN_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FWFLDGET(' + DUPLAS  + 'NV2_REGRA' + DUPLAS  + ') ==' + SIMPLES + '4' + SIMPLES + '',.T.},{'POSICIONE("NRN",1,XFILIAL("NRN")+NV2->NV2_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'15',.T.},{'NV2_VALOR2',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr ajuste',.T.},{'Vlr ajuste',.T.},{'Adjust. Vl.',.T.},{'Valor para ajustar',.T.},{'Valor para ajustar',.T.},{'Value to Adjust',.T.},{'@E 9,999,999,999,999.99',.T.},{'J70ValNeg("NV2_VALOR2")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!FwFldGet(' + DUPLAS  + 'NV2_REGRA' + DUPLAS  + ') == ' + SIMPLES + '4' + SIMPLES + '',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV2',.T.},{'16',.T.},{'NV2_VALOR3',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr ajustado',.T.},{'Vlr ajustado',.T.},{'Adjusted Vl.',.T.},{'Valor ajustado particip',.T.},{'Valor ajustado particip',.T.},{'Particip. Adjusted Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'01',.T.},{'NV3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'FIlial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'02',.T.},{'NV3_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NV3',M->NV3_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NV3","NV3_COD")',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'03',.T.},{'NV3_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As Jur',.T.},{'L. Mat. Code',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Matter Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NV3_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'04',.T.},{'NV3_CODLAN',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Movim',.T.},{'Cod Movim',.T.},{'Trans Code',.T.},{'Codigo do lancamento',.T.},{'Codigo de asiento',.T.},{'Entry code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(190) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'05',.T.},{'NV3_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Movim',.T.},{'Fecha Mov',.T.},{'Trans. Date',.T.},{'Data da movimentacao',.T.},{'Fecha de Movimiento',.T.},{'Transaction Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'06',.T.},{'NV3_DATAVL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Valor',.T.},{'Fecha Valor',.T.},{'Value Date',.T.},{'Data Valor',.T.},{'Fecha Valor',.T.},{'Value Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'07',.T.},{'NV3_VALOR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'08',.T.},{'NV3_TIPOM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Mov',.T.},{'Tipo Mov',.T.},{'Trans Type',.T.},{'Tipo Movimentacao',.T.},{'Tipo Movimiento',.T.},{'Transaction Type',.T.},{'',.T.},{'Pertence("123").Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Valor;2=Correção;3=Juros',.T.},{'1=Valor;2=Correccion;3=Intereses',.T.},{'1=Value;2=Correction;3=Interest',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'09',.T.},{'NV3_TIPOL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Lan',.T.},{'Tipo Asto',.T.},{'Entry Type',.T.},{'Tipo Lançamento',.T.},{'Tipo de asiento',.T.},{'Entry Type',.T.},{'',.T.},{'Vazio() .Or. Pertence("12345678")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Provisão;2=Garantia;3=Despesa;4=Provisao Positiva;5=Garantia Positiva;6=Provisao Negativa;7=Garantia Negativa;8=Envolvido',.T.},{'1=Provision;2=Garantia;3=Gasto;4=Provision Positiva;5=Garantia Positiva;6=Provision Negativa;7=Garantia Negativa;8=Involucrado',.T.},{'1=Provision;2=Guarantee;3=Expense;4=Positive Provision;5=Positive Guarantee;6=Negative Provision;7=Nagative Guarantee',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'10',.T.},{'NV3_OPERA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Operacao',.T.},{'Operacion',.T.},{'Operation',.T.},{'Operacao',.T.},{'Operacion',.T.},{'Operation',.T.},{'',.T.},{'Pertence("345").Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'3=Incluir;4=Alterar;5=Excluir',.T.},{'3=Incluir;4=Modificar;5=Borrar',.T.},{'3=Add;4=Edit;5=Delete',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'11',.T.},{'NV3_PEDIDO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ped. Compra',.T.},{'Ped. Compra',.T.},{'Purchase Ord',.T.},{'Pedido de Compra',.T.},{'Pedido de Compra',.T.},{'Purchase Order',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(190) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'12',.T.},{'NV3_DATAUL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ult Cont',.T.},{'Fc Ult Cont',.T.},{'Las Acc Dt',.T.},{'Dt Ultima Contabilizacao',.T.},{'Fc Ultima Contabiliz.',.T.},{'Last Accounting Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(190) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'13',.T.},{'NV3_LA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Contabiliza?',.T.},{'Contabiliza',.T.},{'Account?',.T.},{'Contabilizado?',.T.},{'Contabilizado',.T.},{'Accounted?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(190) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'14',.T.},{'NV3_PREFIX',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Prefixo',.T.},{'Prefijo',.T.},{'Prefix',.T.},{'Prefixo do Titulo',.T.},{'Prefijo del Titulo',.T.},{'Bill Prefix',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'15',.T.},{'NV3_NUM',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Num Titulo',.T.},{'Num Titulo',.T.},{'Bil Number',.T.},{'Numero do Titulo',.T.},{'Numero del Titulo',.T.},{'Bil Number',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'018',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'16',.T.},{'NV3_PARC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Parcelo',.T.},{'Cuota',.T.},{'Installment',.T.},{'Parcela do Título',.T.},{'Cuota del Titulo',.T.},{'Bill Installment',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'011',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'17',.T.},{'NV3_TIPO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tipo Titulo',.T.},{'Tipo Titulo',.T.},{'Type Title',.T.},{'Tipo do Titulo',.T.},{'Tipo de Titulo',.T.},{'Type Title',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'18',.T.},{'NV3_FORNEC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Fornecedor',.T.},{'Proveedor',.T.},{'Supplier',.T.},{'Codigo do Fornecedor',.T.},{'Codigo del Proveedor',.T.},{'Supplier Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'19',.T.},{'NV3_LOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Fornece',.T.},{'Tda Proveed',.T.},{'Sup. Store',.T.},{'Loja do Fornecedor',.T.},{'Tienda del Proveedor',.T.},{'Supplier Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV3',.T.},{'20',.T.},{'NV3_GRPAPR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Grupo Aprov',.T.},{'Grupo Aprob',.T.},{'Appr. Group',.T.},{'Grupo de Aprovação',.T.},{'Grupo de Aprobacion',.T.},{'Approval Group',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'01',.T.},{'NV4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'J202RTKT("NV4")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'02',.T.},{'NV4_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Check',.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Check',.T.},{'',.T.},{'J202RTKT("NV4")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NV4_CPREFT"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'03',.T.},{'NV4_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NV4',M->NV4_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NV4","NV4_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'04',.T.},{'NV4_CGRUPO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Grupo',.T.},{'Cod Grupo',.T.},{'Grp.Code',.T.},{'Codigo Grupo',.T.},{'Codigo Grupo',.T.},{'Group Code',.T.},{'@!',.T.},{'Vazio() .Or. J027ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'05',.T.},{'NV4_DGRUPO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Grupo',.T.},{'Grupo',.T.},{'Group',.T.},{'Descricao Grupo Clientes',.T.},{'Descripcion Grupo Cliente',.T.},{'Customer Group Desc.',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, POSICIONE("ACY", 1, XFILIAL("ACY") + NV4->NV4_CGRUPO, "ACY_DESCRI"), "")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("ACY", 1, XFILIAL("ACY") + NV4->NV4_CGRUPO, "ACY_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'06',.T.},{'NV4_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod.Cliente',.T.},{'Cust.Code',.T.},{'Codigo do Cliente',.T.},{'Codigo del cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'Vazio() .Or. J027ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'07',.T.},{'NV4_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod.Tienda',.T.},{'Unit Code',.T.},{'Codigo Da Loja',.T.},{'Codigo de la tienda',.T.},{'Unit Code',.T.},{'@!',.T.},{'Vazio() .Or. J027ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'08',.T.},{'NV4_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb.Cliente',.T.},{'Cust.Name',.T.},{'Nome do Cliente',.T.},{'Nombre del cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NV4->NV4_CCLIEN+NV4->NV4_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'09',.T.},{'NV4_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Caso',.T.},{'Cod Caso',.T.},{'Case Cod.',.T.},{'Codigo do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'J027ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVENV4',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'.AND.JA027VLCLC('NV4_CCASO')",.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'10',.T.},{'NV4_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Caso',.T.},{'Desc.Caso',.T.},{'Case Desc.',.T.},{'Descricao do Caso',.T.},{'Descripcion del caso',.T.},{'Case Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(! INCLUI, J027INICPO('NV4_DCASO'), '')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J027INICPO('NV4_DCASO')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'11',.T.},{'NV4_DTLANC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Lanc',.T.},{'Fc.Asiento',.T.},{'Entry Dt.',.T.},{'Data de Lancamento',.T.},{'Fech de Asiento',.T.},{'Entry Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'dDataBase',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'12',.T.},{'NV4_CONC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Concluido?',.T.},{'¿Concluido?',.T.},{'Concluded',.T.},{'Concluido?',.T.},{'¿Concluido?',.T.},{'Concluded',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'13',.T.},{'NV4_DTCONC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Conclusao',.T.},{'Fc.Conclusio',.T.},{'Concl.Date',.T.},{'Data Conclusao',.T.},{'Fecha conclusion',.T.},{'Conclusion Date',.T.},{'',.T.},{'Vazio() .OR. JurVldPart("NV4_DTCONC")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'.and.FwFldGet('NV4_CONC') =='1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'14',.T.},{'NV4_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'ParticAcrnm',.T.},{'Sigla do Participante',.T.},{'Sigla del participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.JurVldPart("NV4_SIGLA")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NV4->NV4_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{"Posicione('RD0',1,xFilial('RD0')+NV4->NV4_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'15',.T.},{'NV4_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Part',.T.},{'Cod Part',.T.},{'ParticipCode',.T.},{'Codigo do Participante',.T.},{'Codigo del Participante',.T.},{'Code of Participator',.T.},{'',.T.},{'Vazio() .Or. ExistCpo("RD0",FWFLDGET("NV4_CPART"),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'16',.T.},{'NV4_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Participante',.T.},{'Participante',.T.},{'Participant',.T.},{'Nome do Participante',.T.},{'Nombre del Participante',.T.},{'Name of Participant',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NV4->NV4_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NV4->NV4_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'17',.T.},{'NV4_CTPSRV',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cod Tp Serv',.T.},{'Cod.Tp.Serv.',.T.},{'Tp.Sv.Code',.T.},{'Codigo Tipo Servico',.T.},{'Codigo Tipo Servicio',.T.},{'Type Service Code',.T.},{'',.T.},{'Vazio() .OR. J027ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRD',.T.},{1,.T.},{Chr(247) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'.AND.JA027VLCLC('NV4_CTPSRV')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'18',.T.},{'NV4_DTPSRV',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Tp Serv',.T.},{'Desc Tp Serv',.T.},{'Tp.Sv.Desc.',.T.},{'Descricao Tipo Servico',.T.},{'Descripcion Tipo Servicio',.T.},{'Type Service Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(! INCLUI, JA027DESCS('NV4_DTPSRV'), '')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA027DESCS('NV4_DTPSRV')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'19',.T.},{'NV4_QUANT',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Qtd Servicos',.T.},{'Ctd.Servicio',.T.},{'Serv.Qty.',.T.},{'Quantidade de Servicos',.T.},{'Cantidade de Servicios',.T.},{'Service Quantity',.T.},{'@E 9999',.T.},{'POSITIVO() .AND. J027ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'20',.T.},{'NV4_CMOEH',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod. Moeda',.T.},{'Cod.Moneda',.T.},{'Curr.Code',.T.},{'Codigo Da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'J027ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA027VLCLC('NV4_CMOEH')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'21',.T.},{'NV4_DMOEH',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc.Moneda',.T.},{'Curr.Desc.',.T.},{'Descricao Da Moeda',.T.},{'Descripcion de la moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, GetAdvFVal(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NV4->NV4_CMOEH,1), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GetAdvFVal(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NV4->NV4_CMOEH,1)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'22',.T.},{'NV4_VLHFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr Hon Fat',.T.},{'Vlr.Hon.Fact',.T.},{'Inv.Fee.Vl.',.T.},{'Valor Honorarios Faturar',.T.},{'Valor Honorarios Facturar',.T.},{'Fee Value to Invoice',.T.},{'@E 999,999.99',.T.},{"JA202VAL( 'NV4_VLHFAT' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'23',.T.},{'NV4_VLHTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr Hon Tab',.T.},{'Vlr.Hon.Tab',.T.},{'Tb.Fee Vl.',.T.},{'Valor Honorarios Tab Serv',.T.},{'Valor Honorarios Tab.Serv',.T.},{'Serv.Table fee Value',.T.},{'@E 999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'24',.T.},{'NV4_CMOED',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moe Taxa',.T.},{'Cod.Mon.Tasa',.T.},{'Rate C.Code',.T.},{'Codigo Da Moeda Taxa',.T.},{'Codigo de la Moneda Tasa',.T.},{'Rate Currency Code',.T.},{'',.T.},{'J027ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA027VLCLC('NV4_CMOED')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'25',.T.},{'NV4_DMOED',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moe Taxa',.T.},{'Desc.Mon.Ts',.T.},{'Rate C.Desc.',.T.},{'Descricao Moeda Taxa',.T.},{'Descripcion Moneda Tasa',.T.},{'Rate Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, GetAdvFVal(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NV4->NV4_CMOED,1), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GetAdvFVal(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NV4->NV4_CMOED,1)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'26',.T.},{'NV4_VLDFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr Taxa Fat',.T.},{'Vlr.Tasa Fac',.T.},{'Inv.Rate Vl.',.T.},{'Valor Taxa Faturar',.T.},{'Valor Tasa Facturar',.T.},{'Invoicing Rate Value',.T.},{'@E 999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'27',.T.},{'NV4_VLDTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr Taxa Tab',.T.},{'Vlr.Tasa Tab',.T.},{'Tb.Rate Vl.',.T.},{'Valor Taxa Tab Serv',.T.},{'Valor Tasa Tab.Serv.',.T.},{'Serv.Tb.Rate Value',.T.},{'@E 999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'28',.T.},{'NV4_COBRAR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrar?',.T.},{'¿Cobrar?',.T.},{'Collect',.T.},{'Cobrar?',.T.},{'¿Cobrar?',.T.},{'Collect',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'29',.T.},{'NV4_FINANC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Gerar CP?',.T.},{'¿Generar CP?',.T.},{'Gen.Pa.Acc',.T.},{'Gerar Contas a Pagar?',.T.},{'¿Generar Cuentas por Pag?',.T.},{'Generate Acct.Payable',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'J027CPW()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'30',.T.},{'NV4_DESCRI',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Desc Lanc',.T.},{'Desc Asiento',.T.},{'Entry Desc.',.T.},{'Descricao do Lancamento',.T.},{'Descripcion del Asiento',.T.},{'Entry Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'31',.T.},{'NV4_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Concluido',.T.},{'1=Pendiente;2=Concluido',.T.},{'1=Pending;2=Concluded',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'32',.T.},{'NV4_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-Fat',.T.},{'Cod Fact-Pre',.T.},{'Pre Inv.Code',.T.},{'Cod Pre-Fatura',.T.},{'Cod.Fact.Previa',.T.},{'Pre Inv.Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'33',.T.},{'NV4_DTINC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Inclusao',.T.},{'Fc.Inclusion',.T.},{'Ins.Date',.T.},{'Data de Inclusao',.T.},{'Fecha de inclusion',.T.},{'Insertion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Date()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'34',.T.},{'NV4_HRINC',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Hr Inclusao',.T.},{'Hr Inclusion',.T.},{'Ins.Hour',.T.},{'Hora Da Inclusao',.T.},{'Hora De la Inclusion',.T.},{'Insertion Hour',.T.},{'@R 99:99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Time()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'35',.T.},{'NV4_ANOMES',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mês',.T.},{'Ano-Mes',.T.},{'Year-Month',.T.},{'Ano-Mês',.T.},{'Ano-Mes',.T.},{'Year-Month',.T.},{'@R 9999-99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'AnoMes(Date())',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'36',.T.},{'NV4_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'37',.T.},{'NV4_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'38',.T.},{'NV4_CLOTE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo Lote',.T.},{'Codigo Lote',.T.},{'Lot Code',.T.},{'Codigo Lote',.T.},{'Codigo Lote',.T.},{'Lot Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV4',.T.},{'39',.T.},{'NV4_OK',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Check OK',.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Check OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NV4_SITUAC') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV5',.T.},{'01',.T.},{'NV5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV5',.T.},{'02',.T.},{'NV5_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NV5","NV5_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV5',.T.},{'03',.T.},{'NV5_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Part',.T.},{'Cod Part',.T.},{'Part. Code',.T.},{'Codigo do Participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NV5_CPART,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV5',.T.},{'04',.T.},{'NV5_DPART',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Nome Part',.T.},{'Nombre Part',.T.},{'Part. Name',.T.},{'Nome do Participante',.T.},{'Nombre del Participante',.T.},{'Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NV5->NV5_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NV5->NV5_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV5',.T.},{'05',.T.},{'NV5_TIPO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Tipo Pref',.T.},{'Tipo Pref',.T.},{'Pref. Type',.T.},{'Tipo Da Preferencia',.T.},{'Tipo de Preferencia',.T.},{'Preference Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV5',.T.},{'06',.T.},{'NV5_VALOR',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Valor Pref',.T.},{'Valor Pref',.T.},{'Pref. Value',.T.},{'Valor Da Preferencia',.T.},{'Valor de la Preferencia',.T.},{'Preference Value',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV6',.T.},{'01',.T.},{'NV6_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV6',.T.},{'02',.T.},{'NV6_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Integração',.T.},{'Codigo Integracion',.T.},{'Integration Code',.T.},{'',.T.},{"ExistChav('NV6',M->NV6_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NV6","NV6_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV6',.T.},{'03',.T.},{'NV6_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Costumer Cd',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Costumer Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NV6_CCLIEN,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV6',.T.},{'04',.T.},{'NV6_LOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja do Sistema',.T.},{'Tienda del Sistema',.T.},{'System Store',.T.},{'@!',.T.},{"(ExistCpo('SA1',M->NV6_CCLIEN+M->NV6_LOJA  ,1)).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV6',.T.},{'05',.T.},{'NV6_ROTINA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Rotina',.T.},{'Rutina',.T.},{'Routine',.T.},{'Rotina Jurídica',.T.},{'Rutina Juridica',.T.},{'Legal Routine',.T.},{'',.T.},{'JA113NCAMP(M->NV6_ROTINA)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Processos;2=Andamentos;3=Follow Ups;4=Valores;5=Garantias;6=Despesas;7=Correspondente',.T.},{'1=Procesos;2=Marcha de proces.;3=Follow Ups;4=Valores;5=Garantias;6=Gastos;7=Correspondiente',.T.},{'1=Proceedings;2=Progresses;3=Follow ups;4=Values;5=Guarantees;6=Expenses;7=Correspondent',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV6',.T.},{'06',.T.},{'NV6_WSURL',.T.},{'C',.T.},{100,.T.},{0,.T.},{'URL WebServc',.T.},{'URL WebServc',.T.},{'WebServ URL',.T.},{'URL WebServc',.T.},{'URL WebServc',.T.},{'WebServ URL',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV6',.T.},{'07',.T.},{'NV6_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Serviço Ativo',.T.},{'Servicio Activo',.T.},{'Active Service',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV7',.T.},{'01',.T.},{'NV7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV7',.T.},{'02',.T.},{'NV7_CODIGO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NV7',M->NV7_CODIGO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NV7","NV7_CODIGO")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV7',.T.},{'03',.T.},{'NV7_CINTJU',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. Int Jur',.T.},{'Cod. Int Jur',.T.},{'Legal Int Cd',.T.},{'Cód. Integracao Jurídica',.T.},{'Cod. Integracion Juridica',.T.},{'Legal Integration Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NV6',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV7',.T.},{'04',.T.},{'NV7_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV7',.T.},{'05',.T.},{'NV7_CADBAS',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Cad. Básico',.T.},{'Arc. Basico',.T.},{'Basic File',.T.},{'Cadastro Básico',.T.},{'Archivo Basico',.T.},{'Basic File',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV8',.T.},{'01',.T.},{'NV8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV8',.T.},{'02',.T.},{'NV8_CADBAS',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Cadastro',.T.},{'Cod Archivo',.T.},{'File Code',.T.},{'Código do cadastro',.T.},{'Codigo del archivo',.T.},{'File Code',.T.},{'',.T.},{'JurExistSX3(M->NV8_CAMPO).AND.If(!Empty(M->NV8_CADBAS),ExistChav("NUZ",M->NV8_CADBAS+M->NV8_CAMPO,1),.T.).OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV8',.T.},{'03',.T.},{'NV8_CAMPO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Campo Referenciado',.T.},{'Campo Referido',.T.},{'Referenced Field',.T.},{'',.T.},{"ExistChav('NV8',M->NV8_CAMPO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3J',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV8',.T.},{'04',.T.},{'NV8_VLRORI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Valor Origem',.T.},{'Valor Origen',.T.},{'Source Value',.T.},{'Valor Origem',.T.},{'Valor Origen',.T.},{'Source Value',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV8',.T.},{'05',.T.},{'NV8_DESTIN',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Valor Dest.',.T.},{'Valor Dest.',.T.},{'Target Vl.',.T.},{'Valor Destino',.T.},{'Valor Destino',.T.},{'Target Value',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'01',.T.},{'NV9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'02',.T.},{'NV9_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'03',.T.},{'NV9_ROTINA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Rotina',.T.},{'Rutina',.T.},{'Routine',.T.},{'Rotina',.T.},{'Rutina',.T.},{'Routine',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'04',.T.},{'NV9_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'05',.T.},{'NV9_CHAVE',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Chave',.T.},{'Clave',.T.},{'Key',.T.},{'Chave',.T.},{'Clave',.T.},{'Key',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'06',.T.},{'NV9_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod. Assunto',.T.},{'Cod. Asunto',.T.},{'Matter Cd.',.T.},{'Cod. Assunto Jurídico',.T.},{'Cod. Asunto Juridico',.T.},{'Legal Matter Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'07',.T.},{'NV9_FLAGEN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Enviado?',.T.},{'¿Enviado?',.T.},{'Sent?',.T.},{'Resgistro Enviado?',.T.},{'¿Resgistro Enviado?',.T.},{'Register Sent?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'08',.T.},{'NV9_DTENVI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Envio',.T.},{'Fch. Envio',.T.},{'Deliv Date',.T.},{'Data envio informação',.T.},{'Fecha envio informacion',.T.},{'Data delivery date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NV9',.T.},{'09',.T.},{'NV9_CINTJU',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. Integra',.T.},{'Cod. Integra',.T.},{'Integr Code',.T.},{'Cód. Integração Jurídica',.T.},{'Cod. Integracion Juridica',.T.},{'Legal Integration Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVA',.T.},{'01',.T.},{'NVA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'FIlial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVA',.T.},{'02',.T.},{'NVA_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVA',M->NVA_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NVA","NVA_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVA',.T.},{'03',.T.},{'NVA_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Pesquisa',.T.},{'Cod.Busqueda',.T.},{'Search Code',.T.},{'Código Pesquisa',.T.},{'Codigo busqueda',.T.},{'Search Code',.T.},{'',.T.},{'Vazio() .OR. ExistCPO("NVG", M->NVA_CPESQ)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVGCPE',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVA',.T.},{'04',.T.},{'NVA_PESQ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Pesquisa',.T.},{'Busqueda',.T.},{'Search',.T.},{'Descricao da pesquisa',.T.},{'Descricpion de busqueda',.T.},{'Search Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('NVG', 1, XFILIAL('NVG') + NVA->NVA_CPESQ, 'NVG_DESC'), '')",.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NVG', 1, XFILIAL('NVG') + NVA->NVA_CPESQ, 'NVG_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVA',.T.},{'05',.T.},{'NVA_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo da Pesquisa',.T.},{'Tipo de Investig.',.T.},{'Search Type',.T.},{'',.T.},{'Pertence("1234")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVB',.T.},{'01',.T.},{'NVB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVB',.T.},{'02',.T.},{'NVB_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVB',M->NVB_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NVB","NVB_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVB',.T.},{'03',.T.},{'NVB_CPESQ',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo Pesq',.T.},{'Cod. Busq.',.T.},{'Search Code',.T.},{'Codigo da Pesquisa',.T.},{'Codigo de Busqueda',.T.},{'Search Code',.T.},{'',.T.},{"ExistCpo('NVA',M->NVB_CPESQ,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVB',.T.},{'04',.T.},{'NVB_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'',.T.},{"EXISTCPO( 'SX2',FwFldGet('NVB_TABELA'),1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SX2PAD',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVB',.T.},{'05',.T.},{'NVB_DTABEL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao da tabela',.T.},{'Descripcion de tabla',.T.},{'Table description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SX2' + DUPLAS  + ',1,NVB->NVB_TABELA,' + DUPLAS  + 'X2_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SX2",1,NVB->NVB_TABELA,"X2_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVC',.T.},{'01',.T.},{'NVC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVC',.T.},{'02',.T.},{'NVC_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVC',M->NVC_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NVC","NVC_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVC',.T.},{'03',.T.},{'NVC_CTABEL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Tabela',.T.},{'Cod Tabla',.T.},{'Table Cd',.T.},{'Codigo da Tabela',.T.},{'Codigo de Tabla',.T.},{'Table Code',.T.},{'',.T.},{"ExistCpo('NVB',M->NVC_CTABEL,3)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVC',.T.},{'04',.T.},{'NVC_VALOR',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'',.T.},{'JA116Vld().OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURRES',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVC',.T.},{'05',.T.},{'NVC_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA116INIP()',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVD',.T.},{'01',.T.},{'NVD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVD',.T.},{'02',.T.},{'NVD_CTIPOF',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Tipo Fu',.T.},{'Cod Tipo Fu',.T.},{'Fw.Tp.Cod.',.T.},{'Código Tipo Follow-up',.T.},{'Codigo Tipo Follow-up',.T.},{'Follow-up Tp.Code',.T.},{'',.T.},{"ExistCpo('NQS',M->NVD_CTIPOF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVD',.T.},{'03',.T.},{'NVD_CTFPAD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Mod Fw',.T.},{'Cod Mod Fw',.T.},{'Fw.Mod.Cod.',.T.},{'Código Modelo Follow-up',.T.},{'Codigo Modelo Follow-up',.T.},{'Follow-up Mod.Code',.T.},{'',.T.},{"ExistCpo('NRT',M->NVD_CTFPAD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRT',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVD',.T.},{'04',.T.},{'NVD_TIPOGF',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Gera Fw',.T.},{'Tipo Gen FW',.T.},{'Fw.Gen.Tp',.T.},{'Tipo Gera Follow-up',.T.},{'Tipo Genera Follow-up',.T.},{'Tp.Gen.Follow-up',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NRT',1,XFILIAL('NRT')+NVD->NVD_CTFPAD,'NRT_TIPOGF'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Automatico;2=Intervencao do Usuario',.T.},{'1=Automatico;2=Intervencion del Usuario',.T.},{'1=Automatic;2=User Confg.',.T.},{'',.T.},{'',.T.},{"Posicione('NRT',1,xFilial('NRT')+NVD->NVD_CTFPAD,'NRT_TIPOGF')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVD',.T.},{'05',.T.},{'NVD_DATAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Data',.T.},{'Tipo Fecha',.T.},{'Tp Date',.T.},{'Tipo Data',.T.},{'Tipo Fecha',.T.},{'Type of Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NRT',1,XFILIAL('NRT')+NVD->NVD_CTFPAD,'NRT_DATAT'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Retroativa;2=Futura',.T.},{'1=Retroactiva;2=Futura',.T.},{'1=Retroac.;2=Future',.T.},{'',.T.},{'',.T.},{"Posicione('NRT',1,xFilial('NRT')+NVD->NVD_CTFPAD,'NRT_DATAT')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVD',.T.},{'06',.T.},{'NVD_DTIPOF',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tipo Fu',.T.},{'Des Tipo Fu',.T.},{'Type Desc.',.T.},{'Descrição Tipo Follow-up',.T.},{'Descripc. Tipo Follow-up',.T.},{'Follow-up Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL(' + SIMPLES + 'NQS' + SIMPLES + ',' + SIMPLES + 'NQS_DESC' + SIMPLES + ',XFILIAL(' + SIMPLES + 'NQS' + SIMPLES + ')+NRT->NRT_CTIPOF,1,' + DUPLAS  + '' + DUPLAS  + ')  ,' + DUPLAS  + '' + DUPLAS  + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NQS',1,XFILIAL('NQS')+NRT->NRT_CTIPOF,'NQS_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'01',.T.},{'NVE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'02',.T.},{'NVE_CGRPCL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód grp cli',.T.},{'Cod grp cli',.T.},{'Cust.G.Code',.T.},{'Código grupo de clientes',.T.},{'Codigo grupo de clientes',.T.},{'Customer Group Code',.T.},{'',.T.},{'J070ValCpo().Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVEACY',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurIsOpera(3).And.J070When("NVE_CGRPCL")',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'03',.T.},{'NVE_DGRPCL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc grp cli',.T.},{'Desc grp cli',.T.},{'Cust.G.Desc',.T.},{'Descrição grupo cliente',.T.},{'Descrip. grupo cliente',.T.},{'Customer Group Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("ACY","ACY_DESCRI",XFILIAL("ACY")+NVE->NVE_CGRPCL,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("ACY","ACY_DESCRI",XFILIAL("ACY")+NVE->NVE_CGRPCL,1,"")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'04',.T.},{'NVE_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Customer cd',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer cd',.T.},{'@!',.T.},{'J070ValCpo().Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurIsOpera(3).And.J070When("NVE_CCLIEN")',.T.},{'',.T.},{'001',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'05',.T.},{'NVE_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store code',.T.},{'Loja do cliente',.T.},{'Tienda del cliente',.T.},{'Store code',.T.},{'@!',.T.},{'J070ValCpo().OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurIsOpera(3).And.J070When("NVE_LCLIEN")',.T.},{'',.T.},{'002',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'06',.T.},{'NVE_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome cliente',.T.},{'Nomb cliente',.T.},{'Cust. name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('SA1',1,XFILIAL('SA1')+M->NVE_CCLIEN+M->NVE_LCLIEN,'A1_NOME') ,'')",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('SA1',1,XFILIAL('SA1')+NVE->NVE_CCLIEN+NVE->NVE_LCLIEN,'A1_NOME')",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'07',.T.},{'NVE_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Núm caso',.T.},{'Nº caso',.T.},{'Case num.',.T.},{'Número do caso',.T.},{'Numero de caso',.T.},{'Number of the case',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurIsOpera(3) .And. J070VALNUM()',.T.},{'',.T.},{'036',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'08',.T.},{'NVE_TITULO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título',.T.},{'Titulo',.T.},{'Bill',.T.},{'Título do caso',.T.},{'Titulo de caso',.T.},{'Case bill',.T.},{'@XS150',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'09',.T.},{'NVE_CESCRI',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód escrit',.T.},{'Cod oficina',.T.},{'Office Code',.T.},{'Código do escritório',.T.},{'Codigo de oficina',.T.},{'Office Code',.T.},{'',.T.},{"Vazio().Or.(ExistCpo('NS7',M->NVE_CESCRI,1).AND.JAVLDCAMPO('NVEMASTER','NVE_CESCRI','NS7','NS7_EMITEF','1'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'10',.T.},{'NVE_DESCRI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome escrit',.T.},{'Nomb oficina',.T.},{'Office Name',.T.},{'Nome do escritório',.T.},{'Nombre de oficina',.T.},{'Office Name',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("NS7","NS7_NOME",XFILIAL("NS7")+NVE->NVE_CESCRI,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NS7","NS7_NOME",XFILIAL("NS7")+NVE->NVE_CESCRI,1,"")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'11',.T.},{'NVE_CAREAJ',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód área',.T.},{'Cod area',.T.},{'Area cd',.T.},{'Código da area juridica',.T.},{'Codigo de area juridica',.T.},{'Legal Area Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('NRB',M->NVE_CAREAJ,1).AND.(JAVLDCAMPO('NVEMASTER', 'NVE_CAREAJ', 'NRB', 'NRB_ATIVO', '1' )))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRB',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'12',.T.},{'NVE_DAREAJ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc área',.T.},{'Desc area',.T.},{'Area desc',.T.},{'Descrição da área',.T.},{'Descripc. de area',.T.},{'Area description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("NRB","NRB_DESC",XFILIAL("NRB")+NVE->NVE_CAREAJ,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NRB","NRB_DESC",xFilial("NRB")+NVE->NVE_CAREAJ,1,"")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'13',.T.},{'NVE_CSUBAR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód subárea',.T.},{'Cod subarea',.T.},{'Subarea Code',.T.},{'Código da subárea',.T.},{'Codigo de subarea',.T.},{'Subarea Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('NRL',M->NVE_CSUBAR,1).AND.(JURNRLV('NVEMASTER','NVE_CSUBAR','1','1',M->NVE_CAREAJ)))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRL1',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'14',.T.},{'NVE_DSUBAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc subárea',.T.},{'Desc subarea',.T.},{'Subarea Desc',.T.},{'Descrição da subárea',.T.},{'Descripc. de subarea',.T.},{'Subarea Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("NRL","NRL_DESC",xFilial("NRL")+NVE->NVE_CSUBAR,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NRL","NRL_DESC",xFilial("NRL")+NVE->NVE_CSUBAR,1,"")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'15',.T.},{'NVE_SIGLA1',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Revisor',.T.},{'Sig Revisor',.T.},{'ReviserAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Acronym of Reviser',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NVE_SIGLA1' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NVE_SIGLA1,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPART1,'RD0_SIGLA'),'')",.T.},{'RD0REV',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NVE->NVE_CPART1,'RD0_SIGLA')",.T.},{'073',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'16',.T.},{'NVE_CPART1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód revisor',.T.},{'Cod revisor',.T.},{'Reviewer Cd',.T.},{'Código do revisor',.T.},{'Codigo de revisor',.T.},{'Reviewer Code',.T.},{'',.T.},{"(ExistCpo('RD0',M->NVE_CPART1,1).AND.JURRD0('NVEMASTER','NVE_CPART1','3')).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0REV',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'17',.T.},{'NVE_DPART1',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome revisor',.T.},{'Nomb revisor',.T.},{'Reviewer Nm',.T.},{'Nome do revisor',.T.},{'Nombre del revisor',.T.},{'Reviewer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+NVE->NVE_CPART1,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NVE->NVE_CPART1)",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'18',.T.},{'NVE_SIGLA2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Solicit',.T.},{'Sig Solicit',.T.},{'RequstrAcrnm',.T.},{'Sigla do Solicitante',.T.},{'Sigla del Solicitante',.T.},{'Acronym of Requester',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NVE_SIGLA2' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NVE_SIGLA2,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPART2,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NVE->NVE_CPART2,'RD0_SIGLA')",.T.},{'073',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'19',.T.},{'NVE_CPART2',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód solicit',.T.},{'Cod solicit',.T.},{'Request.code',.T.},{'Código solicitante abert',.T.},{'Codigo solicitante pend.',.T.},{'Open.requester code',.T.},{'',.T.},{"(ExistCpo('RD0',M->NVE_CPART2,1).AND.JURRD0('NVEMASTER','NVE_CPART2','1')).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'20',.T.},{'NVE_DPART2',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome solicit',.T.},{'Nomb solicit',.T.},{'Request.Name',.T.},{'Nome solicitante abert',.T.},{'Nombre solicitante pend.',.T.},{'Open.requester name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+NVE->NVE_CPART2,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NVE->NVE_CPART2)",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'21',.T.},{'NVE_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação  do caso',.T.},{'Situacion del caso',.T.},{'Case Status',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Andamento;2=Encerrado',.T.},{'1=En ejecucion;2=Encerrado',.T.},{'1=Under development;2=Concluded',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'22',.T.},{'NVE_DTENTR',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt  entrada',.T.},{'Fch  entrada',.T.},{'Infl.Date',.T.},{'Data de entrada',.T.},{'Fecha de entrada',.T.},{'Inflow Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(INCLUI, DATE(), )',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Date()',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'23',.T.},{'NVE_DTENCE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Enc',.T.},{'Fch Fin',.T.},{'Cl Dt',.T.},{'Data de encerramento',.T.},{'Fecha de finalizacion',.T.},{'Conclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'24',.T.},{'NVE_DETENC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Det enc',.T.},{'Det cierre',.T.},{'Conc.Detl.',.T.},{'Detalhe encerramento',.T.},{'Detalle cierre',.T.},{'Conclusion Detail',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NVE_SITUAC' ) == '2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'25',.T.},{'NVE_SIGLA3',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig par ence',.T.},{'Sig par Cier',.T.},{'Cl part accr',.T.},{'Sigla part encerramento',.T.},{'Sigla part Cierre',.T.},{'Closing part accronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NVE_SIGLA3' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NVE_SIGLA3,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPART3,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NVE_SITUAC' ) == '2'",.T.},{"Posicione('RD0',1,xFilial('RD0')+NVE->NVE_CPART3,'RD0_SIGLA')",.T.},{'073',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'26',.T.},{'NVE_CPART3',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód par ence',.T.},{'Cod par cier',.T.},{'Clos.part.cd',.T.},{'Cód part encerramento',.T.},{'Cod part cierre',.T.},{'Closing part.code',.T.},{'',.T.},{"ExistCpo('RD0',M->NVE_CPART3,1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NVE_SITUAC' ) == '2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'27',.T.},{'NVE_DPART3',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome par enc',.T.},{'Nomb par cie',.T.},{'Clos.part.nm',.T.},{'Nome part encerramento',.T.},{'Nomb part cierre',.T.},{'Closing part.name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+NVE->NVE_CPART3,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NVE->NVE_CPART3)",.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'28',.T.},{'NVE_DTREAB',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt reabert',.T.},{'Fch. reapert',.T.},{'Reop.Date',.T.},{'Data reabertura',.T.},{'Fecha reapertura',.T.},{'Reopening date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'29',.T.},{'NVE_DETREA',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Det reab',.T.},{'Det reap.',.T.},{'Reop.Detail',.T.},{'Detalhe reabertura',.T.},{'Detalle reapertura',.T.},{'Reopening detail',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"!INCLUI.AND.NVE->NVE_SITUAC=='2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'30',.T.},{'NVE_SIGLA4',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig par reab',.T.},{'Sig par reap',.T.},{'Reop. Par Ac',.T.},{'Sigla part reabertura',.T.},{'Sigla part reapertura',.T.},{'Reopening Part Accronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NVE_SIGLA4' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NVE_SIGLA4,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPART4,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"!INCLUI.AND.NVE->NVE_SITUAC=='2'",.T.},{"Posicione('RD0',1,xFilial('RD0')+NVE->NVE_CPART4,'RD0_SIGLA')",.T.},{'073',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'31',.T.},{'NVE_CPART4',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód par reab',.T.},{'Cod par reap',.T.},{'Reop.part.cd',.T.},{'Cód part reabertura',.T.},{'Cod part reapertura',.T.},{'Reopening part. code',.T.},{'',.T.},{"ExistCpo('RD0',M->NVE_CPART4,1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"!INCLUI.AND.NVE->NVE_SITUAC=='2'.And.M->NVE_SITUAC=='1'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'32',.T.},{'NVE_DPART4',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome par rea',.T.},{'Nomb par rea',.T.},{'Reop.part.nm',.T.},{'Nome part reabertura',.T.},{'Nombre part reapertura',.T.},{'Reopening part. name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+NVE->NVE_CPART4,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NVE->NVE_CPART4)",.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'33',.T.},{'NVE_USUINC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usuário inc',.T.},{'Usuario inc',.T.},{'Incl.User',.T.},{'Usuário de Inclusão',.T.},{'Usuario de Inclusion',.T.},{'Inclusion User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'34',.T.},{'NVE_TPHORA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp vlr hora',.T.},{'Tp val hora',.T.},{'Hr.Val.Tp',.T.},{'Tipo de Valor Hora',.T.},{'Tipo de Valor Hora',.T.},{'Type of hour value',.T.},{'',.T.},{'Pertence("12").OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Fixo;2=Limite',.T.},{'1=Fijo;2=Limite',.T.},{'1=Fixed;2=Limit',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'35',.T.},{'NVE_VLHORA',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor hora',.T.},{'Valor hora',.T.},{'Hour Value',.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(M->NVE_TPHORA)',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'36',.T.},{'NVE_CTABH',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tab hon',.T.},{'Cod tab hon',.T.},{'Fee Tab. Cd.',.T.},{'Código tab honorários',.T.},{'Codigo tab honorarios',.T.},{'Fee table code',.T.},{'',.T.},{"ExistCpo('NRF',M->NVE_CTABH,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRF',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'37',.T.},{'NVE_DTABH',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des tab hon',.T.},{'Des tab hon',.T.},{'Fee Tab. Des',.T.},{'Descrição tab honorários',.T.},{'Descrip. tab honorarios',.T.},{'Fee table description',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("NRF","NRF_DESC",XFILIAL("NRF")+NVE->NVE_CTABH,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NRF","NRF_DESC",XFILIAL("NRF")+NVE->NVE_CTABH,1,"")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'38',.T.},{'NVE_CTABS',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód tab serv',.T.},{'Cod tab serv',.T.},{'Serv.Tab.Cd',.T.},{'Cód tabela serviços',.T.},{'Cod tabla servicios',.T.},{'Service table code',.T.},{'',.T.},{"ExistCpo('NRE',M->NVE_CTABS,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRE',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'39',.T.},{'NVE_DTABS',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Des tab serv',.T.},{'Des tab serv',.T.},{'Serv.Tab.Des',.T.},{'Descrição tabela serviços',.T.},{'Descrip. tabla servic.',.T.},{'Service Table Description',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("NRE","NRE_DESC",XFILIAL("NRE")+NVE->NVE_CTABS,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NRE","NRE_DESC",XFILIAL("NRE")+NVE->NVE_CTABS,1,"")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'40',.T.},{'NVE_DSPDIS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Discrim desp',.T.},{'Detallar gas',.T.},{'Disg. expens',.T.},{'Discriminar despesas',.T.},{'Detallar gastos',.T.},{'Distinguish expenses',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'41',.T.},{'NVE_TPERCD',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Perc Desc',.T.},{'Tp.Porc.Desc',.T.},{'Disc Perc Tp',.T.},{'Tipo do Perc de Desconto',.T.},{'Tipo de Porc.de Descuento',.T.},{'Discount Perc. Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Horas;2=Tabelado;3=Ambos',.T.},{'1=Horas;2=Controlado;3=Ambos',.T.},{'1=Hours;2=Fixed;3=Both',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'42',.T.},{'NVE_DESPAD',.T.},{'N',.T.},{12,.T.},{8,.T.},{'% Desc Lin.',.T.},{'Perc. Desc L',.T.},{'% Lin.Discou',.T.},{'Perc. de desconto Linear',.T.},{'Porcent. descuento lineal',.T.},{'Linear Discount Perc.',.T.},{'@E 999.99999999',.T.},{'M->NVE_DESPAD <= 100.00',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'43',.T.},{'NVE_CIDIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód idio lan',.T.},{'Cod idio',.T.},{'Language Cod',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language code',.T.},{'',.T.},{"ExistCpo('NR1',M->NVE_CIDIO,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'44',.T.},{'NVE_DIDIO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des idio lan',.T.},{'Des idio',.T.},{'Language Des',.T.},{'Descrição do Idioma',.T.},{'Descrip. del Idioma',.T.},{'Language description',.T.},{'@S10',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("NR1","NR1_DESC",XFILIAL("NR1")+NVE->NVE_CIDIO,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NR1","NR1_DESC",XFILIAL("NR1")+NVE->NVE_CIDIO,1,"")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'45',.T.},{'NVE_ENCHON',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Enc honor',.T.},{'Cierre honor',.T.},{'Fee Clos.',.T.},{'Encerramento honorários',.T.},{'Cierre honorarios',.T.},{'Fee closing',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'46',.T.},{'NVE_ENCDES',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Enc desp',.T.},{'Cierr. gast.',.T.},{'Exp. Clos.',.T.},{'Encerramento despesa',.T.},{'Cierre gastos',.T.},{'Expense closing',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'47',.T.},{'NVE_ENCTAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Enc Serv',.T.},{'Cierr Serv',.T.},{'Serv. Clos.',.T.},{'Encerramento serviços',.T.},{'Cierre Servicios',.T.},{'Service closing',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'48',.T.},{'NVE_EXITO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Êxito?',.T.},{'¿Exito?',.T.},{'Success',.T.},{'O caso possui êxito?',.T.},{'¿El caso tiene exito?',.T.},{'The case successed',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'49',.T.},{'NVE_VIRTUA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Virtual?',.T.},{'¿Virtual?',.T.},{'Virtual?',.T.},{'Virtual?',.T.},{'¿Virtual?',.T.},{'Virtual?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'50',.T.},{'NVE_LANTS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Perm Lanc TS',.T.},{'Perm Asto TS',.T.},{'Enab.TS Entr',.T.},{'Permite Lançamento TS',.T.},{'Permite Asiento TS',.T.},{'Enables TS Entry',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'51',.T.},{'NVE_LANDSP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Perm Lan Des',.T.},{'Perm Asto Ga',.T.},{'En.Exp.Entry',.T.},{'Permite Lanç. Despesa',.T.},{'Permite Asto. Gasto',.T.},{'Enables Expense Entry',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'52',.T.},{'NVE_LANTAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Perm Lan Tab',.T.},{'Perm Ast Est',.T.},{'En.List.Entr',.T.},{'Permite Lanç. Tabelado',.T.},{'Permite Asto. Estip.',.T.},{'Enables Entry Listed',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'53',.T.},{'NVE_LITIS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Litiscons.',.T.},{'Litiscons.',.T.},{'Joinder',.T.},{'Litisconsórcio?',.T.},{'¿Litisconsorcio?',.T.},{'Joinder of Parties?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'54',.T.},{'NVE_CCLINV',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cli Novo',.T.},{'Cod Cli Nuev',.T.},{'N.Cust.Code',.T.},{'Código Cliente Novo',.T.},{'Codigo Cliente Nuevo',.T.},{'New Custm.Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'55',.T.},{'NVE_CLJNV',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja Nov',.T.},{'Cod Tda. Nuv',.T.},{'N.Unit Code',.T.},{'Código Loja Novo',.T.},{'Cod. Tienda Nuevo',.T.},{'New Unit Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'56',.T.},{'NVE_CCASNV',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso Nov',.T.},{'Cod Caso Nue',.T.},{'N.case Code',.T.},{'Código do Caso Novo',.T.},{'Codigo de Caso Nuevo',.T.},{'New Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'57',.T.},{'NVE_OBSCAD',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observ cad',.T.},{'Observ archi',.T.},{'File Note',.T.},{'Observação de cadastro',.T.},{'Observacion de archivo',.T.},{'File Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'58',.T.},{'NVE_OBSFAT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observ fat',.T.},{'Observ fact',.T.},{'Inv.Note',.T.},{'Observação de faturamento',.T.},{'Observacion facturac.',.T.},{'Invoicing Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'59',.T.},{'NVE_REDFAT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Redação fat',.T.},{'Redac. fact.',.T.},{'Inv.Word.',.T.},{'Redação de faturamento',.T.},{'Redaccion facturacion',.T.},{'Invoice wording',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'60',.T.},{'NVE_OK',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Marca Ok',.T.},{'Marca Ok',.T.},{'Check OK',.T.},{'Marca Ok',.T.},{'Marca Ok',.T.},{'Check OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'61',.T.},{'NVE_CCLIAN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cli Ant.',.T.},{'Cod Cli Ant',.T.},{'Pr.Cust.Cd.',.T.},{'Código cliente anterior',.T.},{'Codigo cliente anterior',.T.},{'Prev.Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'62',.T.},{'NVE_CLOJAN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja Ant',.T.},{'Cod Tiend An',.T.},{'Prv.Unit Cd.',.T.},{'Loja do cliente anterior',.T.},{'Tienda del cliente anteri',.T.},{'Prev.Customer Unit',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'63',.T.},{'NVE_CCASAN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Núm caso Ant',.T.},{'Num caso ant',.T.},{'Prev case no',.T.},{'Número do caso anterior',.T.},{'Numero del caso anterior',.T.},{'Prev Case Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'64',.T.},{'NVE_COBRAV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrável?',.T.},{'¿Cobrable?',.T.},{'Collectable',.T.},{'Caso Cobrável?',.T.},{'¿Caso Cobrable?',.T.},{'Collectable Case?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=SÍ;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'65',.T.},{'NVE_PESO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vlr Peso',.T.},{'Val Peso',.T.},{'Wgt.Vl.',.T.},{'Valor Peso',.T.},{'Valor Peso',.T.},{'Weight Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'66',.T.},{'NVE_VTSFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'TS Faturado',.T.},{'TS Facturado',.T.},{'Inv. T.Sheet',.T.},{'Time Sheet faturado',.T.},{'Time Sheet facturado',.T.},{'Invoiced Time Sheet',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VFAT('NVE_VTSFAT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VFAT('NVE_VTSFAT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'67',.T.},{'NVE_VTSAFT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'TS a faturar',.T.},{'TS por fact.',.T.},{'Inv. T.Sheet',.T.},{'Time Sheet a faturar',.T.},{'Time Sheet facturado',.T.},{'Invoiced Time Sheet',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VAFT('NVE_VTSAFT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VAFT('NVE_VTSAFT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'68',.T.},{'NVE_VLTFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'LT Faturado',.T.},{'LT Facturado',.T.},{'Inv. Fx.Entr',.T.},{'Lanc tabelado faturado',.T.},{'Registro en tabla factur.',.T.},{'Invoiced fixed entry',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VFAT('NVE_VLTFAT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VFAT('NVE_VLTFAT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'69',.T.},{'NVE_VLTAFT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'LT a faturar',.T.},{'LT por factu',.T.},{'Bill. Fx.Ent',.T.},{'Lanc tabelado a faturar',.T.},{'Regis. en tabla por factu',.T.},{'Billable Fixed Entry',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VAFT('NVE_VLTAFT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VAFT('NVE_VLTAFT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'70',.T.},{'NVE_VFXFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'FX Faturado',.T.},{'FJ Facturado',.T.},{'Inv. Fixed',.T.},{'Fixo faturado',.T.},{'Fijo facturado',.T.},{'Invoiced Fixed',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VFAT('NVE_VFXFAT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VFAT('NVE_VFXFAT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'71',.T.},{'NVE_VFXAFT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'FX a fatura',.T.},{'FX p Factur.',.T.},{'Billable FX',.T.},{'Fixo a faturar',.T.},{'Fijo por facturar',.T.},{'Billable Fixed',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VAFT('NVE_VFXAFT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VAFT('NVE_VFXAFT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'72',.T.},{'NVE_HONFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Hon Faturado',.T.},{'Hon Facturad',.T.},{'Inv. Fees',.T.},{'Honorários faturados',.T.},{'Honorarios faturados',.T.},{'Invoiced Fees',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VFAT('NVE_HONFAT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VFAT('NVE_HONFAT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'73',.T.},{'NVE_HONAFT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Hon a fat.',.T.},{'Hon. por fac',.T.},{'Bill. Inv.',.T.},{'Honorários a faturar',.T.},{'Honorarios por faturar',.T.},{'Billable Fees',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VAFT('NVE_HONAFT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VAFT('NVE_HONAFT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'74',.T.},{'NVE_VDPFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'DP Faturada',.T.},{'Gastos Fact',.T.},{'Invoice Exp.',.T.},{'Despesas faturadas',.T.},{'Gastos facturados.',.T.},{'Invoiced expenses',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VFAT('NVE_VDPFAT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VFAT('NVE_VDPFAT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'75',.T.},{'NVE_VDPAFT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'DP a faturar',.T.},{'GS por factu',.T.},{'Bill. Expens',.T.},{'Despesas a faturar',.T.},{'Gastos por facturar.',.T.},{'Billable expenses',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J104VAFT('NVE_VDPAFT'),0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J104VAFT('NVE_VDPAFT')",.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'76',.T.},{'NVE_TITEBI',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo p/ Eb',.T.},{'Titulo p/ Eb',.T.},{'Note for Eb',.T.},{'Titulo p/ Ebilling',.T.},{'Titulo p/ Ebilling',.T.},{'Note for Ebilling',.T.},{'@XS150',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JAUSAEBILL(FWFLDGET("NVE_CCLIEN"),FWFLDGET("NVE_LCLIEN"))',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'77',.T.},{'NVE_REVISA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Revisado?',.T.},{'¿Revisado?',.T.},{'Reviewed?',.T.},{'Revisado?',.T.},{'¿Revisado?',.T.},{'Reviewed?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'78',.T.},{'NVE_DTREVI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Rev',.T.},{'Fecha Rev',.T.},{'Rev Dt',.T.},{'Data Revisado',.T.},{'Fecha Revisado',.T.},{'Revised Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'79',.T.},{'NVE_SGLREV',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Part R',.T.},{'Sigla Part R',.T.},{'R Part Acc',.T.},{'Sigla Part Revisado',.T.},{'Sigla Part Revisado',.T.},{'Reviewed Part Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NVE_SGLREV' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NVE_SGLREV,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPARTR,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'80',.T.},{'NVE_CPARTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part R',.T.},{'Cod Part R',.T.},{'RevPart Code',.T.},{'Cód Part Revisor',.T.},{'Cod Part Revisor',.T.},{'Rev Part Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'81',.T.},{'NVE_DPARTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part R',.T.},{'Nbr Part Rev',.T.},{'Rev Part Nam',.T.},{'Nome Participante Revisor',.T.},{'Nombre participante Revis',.T.},{'Rev Employee Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPARTR,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPARTR,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'82',.T.},{'NVE_OBSREV',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obs Rev',.T.},{'Obs Rev',.T.},{'Rev Notes',.T.},{'Observação ao Revisar',.T.},{'Observacion al revisar',.T.},{'Reviewer Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NVE_REVISA") == "1"',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'83',.T.},{'NVE_NBS',.T.},{'C',.T.},{9,.T.},{0,.T.},{'NBS',.T.},{'NBS',.T.},{'NBS',.T.},{'Codigo NBS',.T.},{'Codigo NBS',.T.},{'NBS Code',.T.},{'@R 9.9999.99.99',.T.},{"ExistCpo('EL0', M->NVE_NBS, 1) .OR. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'EL0',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'84',.T.},{'NVE_MODO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Modo',.T.},{'Modo',.T.},{'Mode',.T.},{'Modo de prestação',.T.},{'Modo de prestacion',.T.},{'Provision mode',.T.},{'',.T.},{'Vazio() .or. Pertence("1234")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Transfronteiriço; 2=Consumo no Exterior; 3=Presença Comercial no Exterior; 4=Movimento Temporário de Pessoas Físicas',.T.},{'1=Transfronterizo; 2=Consumo en el exterior; 3=Presencia comercial en el exterior; 4=Movimiento temporal de Personas Fisicas',.T.},{'1=Cross-border; 2=Consumption Abroad; 3=Commercial Presence Abroad; 4=Temporary Movement of Individuals',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'85',.T.},{'NVE_MATTER',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Assunt Ebill',.T.},{'Asunto Ebill',.T.},{'Ebill Subjec',.T.},{'Código Assunto E-billing',.T.},{'Codigo Asunto E-billing',.T.},{'E-billing Subject Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVE',.T.},{'86',.T.},{'NVE_CPGEBI',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cli Pag Ebil',.T.},{'Cli Pag Ebil',.T.},{'Ebil Pay Cus',.T.},{'Cliente Pagador Ebilling',.T.},{'Cliente Pagador Ebilling',.T.},{'Ebilling Pay Customer',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'01',.T.},{'NVF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'02',.T.},{'NVF_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Participação Caso',.T.},{'Codigo Participac. Caso',.T.},{'Case partic. cd',.T.},{'',.T.},{"EXISTCPO('NUK',FWFLDGET('NVE_CCLIEN')+FWFLDGET('NVE_LCLIEN')+FWFLDGET('NVE_NUMCAS')+FWFLDGET('NVF_COD'),3)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'03',.T.},{'NVF_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano mês inic',.T.},{'Ano mes inic',.T.},{'St Year-Mon',.T.},{'Ano mês inicio histórico',.T.},{'Ano mes inicio historial',.T.},{'History Start Year-Month',.T.},{'@R 9999-99',.T.},{'JHISTVMIni("NVF", "NVFDETAIL")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'04',.T.},{'NVF_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano mês fim',.T.},{'Ano mes fin',.T.},{'End Year-Mon',.T.},{'Ano mês fim do histórico',.T.},{'Ano mes fin do historial',.T.},{'History End Year-Month',.T.},{'@R 9999-99',.T.},{'JHISTVMFim("NVF")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'05',.T.},{'NVF_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Client Code',.T.},{'Código do cliente',.T.},{'Codigo de cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'06',.T.},{'NVF_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja cliente',.T.},{'Tienda clien',.T.},{'Client Store',.T.},{'Loja do cliente',.T.},{'Tienda de cliente',.T.},{'Client Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'07',.T.},{'NVF_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo de caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'08',.T.},{'NVF_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcptrAcrn',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Acronym of Participator',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NVF_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NVF_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVF->NVF_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NVF->NVF_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'09',.T.},{'NVF_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód part',.T.},{'Cod part',.T.},{'Employee Cd',.T.},{'Código do Participante',.T.},{'Codigo de Participante',.T.},{'Employee Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NVF_CPART,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'10',.T.},{'NVF_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome part',.T.},{'Nombre part',.T.},{'Employee Nam',.T.},{'Nome do Participante',.T.},{'Nombre de Participante',.T.},{'Employee Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NVF->NVF_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("RD0",1,xFilial("RD0")+NVF->NVF_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'11',.T.},{'NVF_CTIPO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód tipo ori',.T.},{'Cod tipo ori',.T.},{'Orig Tp Code',.T.},{'Código Tipo de Originação',.T.},{'Codigo Tipo de Originacio',.T.},{'Origin Type Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRI' + SIMPLES + ',M->NVF_CTIPO,1).AND.JA070VLDCP(' + DUPLAS  + 'NVFDETAIL' + DUPLAS  + ', ' + DUPLAS  + 'NVF_CTIPO' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRINUK',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'12',.T.},{'NVF_DTIPO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des tipo ori',.T.},{'Des tipo ori',.T.},{'Desc Ori Tp',.T.},{'Desc Tipo de Originação',.T.},{'Desc Tipo de Origen',.T.},{'Descr. of Origin Type',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRI' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRI' + DUPLAS  + ')+NVF->NVF_CTIPO,' + DUPLAS  + 'NRI_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRI",1,xFilial("NRI")+NVF->NVF_CTIPO,"NRI_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'13',.T.},{'NVF_PERC',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'Percentual Participação',.T.},{'Porcentaje Participac.',.T.},{'Interest Percentage',.T.},{'@E 9,999,999,999,999.99',.T.},{'FwFldGet("NVF_PERC") <=100.And.Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'14',.T.},{'NVF_DTINI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data inicial',.T.},{'Fcha inicial',.T.},{'Initial Date',.T.},{'Data inicial participação',.T.},{'Fecha inicial particip.',.T.},{'Participation initial dt',.T.},{'',.T.},{'JValidDts("NVF_DTINI", "NVF_DTFIN")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'15',.T.},{'NVF_DTFIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data final',.T.},{'Fecha final',.T.},{'Final Date',.T.},{'Data final participação',.T.},{'Fecha final particip.',.T.},{'Participation final dt',.T.},{'',.T.},{'JValidDts("NVF_DTINI", "NVF_DTFIN")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVF',.T.},{'16',.T.},{'NVF_MARCA',.T.},{'C',.T.},{14,.T.},{0,.T.},{'Marca',.T.},{'Marca',.T.},{'Brand',.T.},{'Marca',.T.},{'Marca',.T.},{'Brand',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )

/*
aAdd( aSX3, {{'NVG',.T.},{'01',.T.},{'NVG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'02',.T.},{'NVG_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVG',M->NVG_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NVG","NVG_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'03',.T.},{'NVG_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Pesquisa',.T.},{'Cod.Busqueda',.T.},{'Search Code',.T.},{'Código da Pesquisa',.T.},{'Codigo busqueda',.T.},{'Search Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(INCLUI, GETSXENUM("NVG", "NVG_CPESQ"), "")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'04',.T.},{'NVG_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'05',.T.},{'NVG_CCAMPO',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod. Campo',.T.},{'Cod. Campo',.T.},{'Field Code',.T.},{'Codigo do Campo',.T.},{'Codigo del Campo',.T.},{'Field Code',.T.},{'',.T.},{"ExistCpo('NVH',M->NVH_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'06',.T.},{'NVG_SUGEST',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Sugestao',.T.},{'Sugerencia',.T.},{'Suggestion',.T.},{'Sugestao dos Campos',.T.},{'Sugerencia de los Campos',.T.},{'Field Suggestion',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'07',.T.},{'NVG_VISIVE',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Cpo Visivel?',.T.},{'¿Cpo Visibl?',.T.},{'Visible Fld?',.T.},{'Campo Visivel?',.T.},{'¿Campo Visible?',.T.},{'Visible Field?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.T.',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'08',.T.},{'NVG_ENABLE',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Habilitado?',.T.},{'¿Habilitado?',.T.},{'Enabled?',.T.},{'Habilitado?',.T.},{'¿Habilitado?',.T.},{'Enabled?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.T.',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'09',.T.},{'NVG_TPPESQ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Pesq.',.T.},{'Tipo Invest.',.T.},{'Search Tp',.T.},{'Tipo de Pesquisa',.T.},{'Tipo de Investigacion',.T.},{'Type of Search',.T.},{'@!',.T.},{'Pertence("1234")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
*/
/*
aAdd( aSX3, {{'NVH',.T.},{'01',.T.},{'NVH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'02',.T.},{'NVH_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVH',M->NVH_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NVH","NVH_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'03',.T.},{'NVH_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'04',.T.},{'NVH_TABELA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Nome Tabela',.T.},{'Nombre Tabla',.T.},{'Table Name',.T.},{'Nome Tabela',.T.},{'Nombre Tabla',.T.},{'Table Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'05',.T.},{'NVH_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Nome Campo',.T.},{'Nombre Campo',.T.},{'Field Name',.T.},{'Nome Campo',.T.},{'Nome Campo',.T.},{'Field Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'06',.T.},{'NVH_WHERE',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Condicao',.T.},{'Condicion',.T.},{'Term',.T.},{'Condicao do Campo',.T.},{'Condicion de Campo',.T.},{'Field Term',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'07',.T.},{'NVH_PROPRI',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Proprietario',.T.},{'Proprietario',.T.},{'Owner',.T.},{'Campo Proprietario',.T.},{'Campo Proprietario',.T.},{'Owner Field',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'08',.T.},{'NVH_F3DIF',.T.},{'L',.T.},{1,.T.},{0,.T.},{'F3 Dif',.T.},{'F3 Dif',.T.},{'Distin. F3',.T.},{'F3 Diferenciado',.T.},{'F3 Diferenciado',.T.},{'Distinguished F3',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'09',.T.},{'NVH_F3CONS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'F3 Consulta',.T.},{'F3 Consulta',.T.},{'F3 Query',.T.},{'F3 Nome Consulta Padrao',.T.},{'F3 Nome Consulta Estandar',.T.},{'Standard Query Name F3',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'10',.T.},{'NVH_RETF3',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Retorno F3',.T.},{'Retorno F3',.T.},{'F3 Return',.T.},{'Retorno do F3',.T.},{'Retorno del F3',.T.},{'F3 Return',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'11',.T.},{'NVH_F3MULT',.T.},{'L',.T.},{1,.T.},{0,.T.},{'F3 múltiplo?',.T.},{'¿F3multiple?',.T.},{'Multiple F3',.T.},{'F3 com retorno múltiplo?',.T.},{'¿F3 con resp.multiple?',.T.},{'F3 with multiple return',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'12',.T.},{'NVH_TPPESQ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Pesq',.T.},{'Tipo Invest',.T.},{'Search Type',.T.},{'Tipo de Pesquisa',.T.},{'Tipo de Investigacion',.T.},{'Type of Search',.T.},{'@!',.T.},{"Pertence('1234')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
*/
aAdd( aSX3, {{'NVI',.T.},{'01',.T.},{'NVI_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVI',.T.},{'02',.T.},{'NVI_CCREDE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Corresp',.T.},{'Cod Corresp',.T.},{'Corresp Cd',.T.},{'Código do Correspondente',.T.},{'Codigo del Correspondien.',.T.},{'Correspondent Code',.T.},{'@!',.T.},{"VAZIO().OR.ExistCpo('SA2',M->NOVO1+RTRIM(M->NOVO2),!EMPTY(M->NOVO2))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVI',.T.},{'03',.T.},{'NVI_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Cd',.T.},{'Código Da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NOVO1+M->NOVO2)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVI',.T.},{'04',.T.},{'NVI_CAREA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Área',.T.},{'Cod Area',.T.},{'Legal Cd',.T.},{'Código Área Juridica',.T.},{'Codigo Area Juridica',.T.},{'Legal Area Code',.T.},{'',.T.},{"ExistCpo('NRB',M->NVI_CAREA,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRB',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVI',.T.},{'05',.T.},{'NVI_DAREA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Área',.T.},{'Desc Area',.T.},{'Area Desc',.T.},{'Descrição Área Jurídica',.T.},{'Descripcion Area Juridica',.T.},{'Legal Area Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRB' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRB' + DUPLAS  + ')+NVI->NVI_CAREA,' + DUPLAS  + 'NRB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRB",1,xFilial("NRB")+NVI->NVI_CAREA,"NRB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
/*
aAdd( aSX3, {{'NVJ',.T.},{'01',.T.},{'NVJ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVJ',.T.},{'02',.T.},{'NVJ_CASJUR',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Assunto',.T.},{'Cod Tema',.T.},{'Subject Code',.T.},{'Codigo Tipo de Assunto',.T.},{'Codigo Tipo de Tema',.T.},{'Subject Type Code',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NYB", M->NVJ_CASJUR) .AND. ExistChav("NVJ", M->NVJ_CASJUR + M->NVJ_CPESQ, 1))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVJ',.T.},{'03',.T.},{'NVJ_DASJUR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Assunto',.T.},{'Desc Asunto',.T.},{'Subj. Desc.',.T.},{'Descricao Tipo Assunto',.T.},{'Descripcion Tipo Asunto',.T.},{'Descr. of Subject Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ') + NVJ->NVJ_CASJUR, ' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NYB", 1, xFilial("NYB") + NVJ->NVJ_CASJUR, "NYB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVJ',.T.},{'04',.T.},{'NVJ_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Pesquisa',.T.},{'Cod.Busqueda',.T.},{'Search Code',.T.},{'Código Pesquisa',.T.},{'Codigo busqueda',.T.},{'Search Code',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NVG", M->NVJ_CPESQ))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVGCPE',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVJ',.T.},{'05',.T.},{'NVJ_PESQUI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Pesquisa',.T.},{'Busqueda',.T.},{'Search',.T.},{'Descrição Pesquisa',.T.},{'Descripcion Busqueda',.T.},{'Search Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('NVG', 1, XFILIAL('NVG') + NVJ->NVJ_CPESQ, 'NVG_DESC'), '')",.T.},{'NVGDES',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NVG', 1, XFILIAL('NVG') + NVJ->NVJ_CPESQ, 'NVG_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
*/
/*
aAdd( aSX3, {{'NVK',.T.},{'01',.T.},{'NVK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'02',.T.},{'NVK_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVK',M->NVK_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NVK","NVK_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'03',.T.},{'NVK_CUSER',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Usuário',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Código do Usuário',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'Vazio().Or. UsrExist(M->NVK_CUSER)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'USR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'04',.T.},{'NVK_DUSER',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Usuário',.T.},{'Desc Usuario',.T.},{'User Desc',.T.},{'Descrição Usuário',.T.},{'Descripcion Usuario',.T.},{'User Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,USRRETNAME(M->NVK_CUSER),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'UsrRetName(NVK->NVK_CUSER)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'05',.T.},{'NVK_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Pesquisa',.T.},{'Cod.Busqueda',.T.},{'Search Code',.T.},{'Código Pesquisa',.T.},{'Codigo busqueda',.T.},{'Search Code',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NVG", M->NVK_CPESQ, 1))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVGCPE',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'06',.T.},{'NVK_PESQ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Pesquisa',.T.},{'Investigacio',.T.},{'Search',.T.},{'Descricao da Pesquisa',.T.},{'Descripcion de la Invest',.T.},{'Search Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('NVG', 1, XFILIAL('NVG') + NVK->NVK_CPESQ, 'NVG_DESC'), '')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NVG', 1, XFILIAL('NVG') + NVK->NVK_CPESQ, 'NVG_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'07',.T.},{'NVK_CCORR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Corresp',.T.},{'Cód Corresp',.T.},{'Rel.Code',.T.},{'Código Correspondente',.T.},{'Cod.Correspondiente',.T.},{'Related Code',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NVK_CCORR,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA2NUQ',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'08',.T.},{'NVK_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Corresp',.T.},{'Tienda Corre',.T.},{'Rel.Unit',.T.},{'Loja Correspondente',.T.},{'TiendaCorrespondiente',.T.},{'Related Unit',.T.},{'@!',.T.},{"(ExistCpo('SA2',FWFldGet('NVK_CCORR')+FWFldGet('NVK_CLOJA')).AND.JurValSA2('NVK_CCORR','NVK_CLOJA')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'09',.T.},{'NVK_DCORR',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'Nome Correspondente',.T.},{'Nombre Correspondiente',.T.},{'Related Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SA2',1,xFilial('SA2')+NVK->NVK_CCORR+NVK-> NVK_CLOJA,'A2_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA2',1,xFilial('SA2')+NVK->NVK_CCORR+NVK-> NVK_CLOJA,'A2_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
*/
aAdd( aSX3, {{'NVL',.T.},{'01',.T.},{'NVL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVL',.T.},{'02',.T.},{'NVL_CODCON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod. Config',.T.},{'Cod. Config',.T.},{'ConfigCode',.T.},{'Código da Configuração',.T.},{'Código de Configuración',.T.},{'Code of Configuration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQY',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVL',.T.},{'03',.T.},{'NVL_CTIPOA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo Ass',.T.},{'Cód Tipo Asi',.T.},{'SubjTypeCode',.T.},{'Código do tipo de assunto',.T.},{'Código Tipo Asunto',.T.},{'Code of Subject Type',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NYB", M->NVL_CTIPOA) .AND. ExistChav("NVL", FwFldGet("NQY_COD") + M->NVL_CTIPOA, 1))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYBALL',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVL',.T.},{'04',.T.},{'NVL_DTIPOA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tipo A',.T.},{'Des.Tip.Asun',.T.},{'Type A Desc',.T.},{'Desc do Tipo de Assunto',.T.},{'Descr.Tipo de Asunto',.T.},{'Desc of Subject Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ') + NVL->NVL_CTIPOA, ' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NYB", 1, XFILIAL("NYB") + NVL->NVL_CTIPOA, "NYB_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVM',.T.},{'01',.T.},{'NVM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVM',.T.},{'02',.T.},{'NVM_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do Rateio Grupo',.T.},{'Codigo de Prorrateo Grupo',.T.},{'Group Apportion. Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVM',.T.},{'03',.T.},{'NVM_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mês Inic',.T.},{'Ano-Mes Inic',.T.},{'Ini.Yr-Month',.T.},{'Ano-mês inicial (yyyy-mm)',.T.},{'Ano-mes inicial (aaaa-mm)',.T.},{'Initial yr-month (yyyy-mm',.T.},{'@R 9999-99',.T.},{'JHISTVMIni("NVM")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVM',.T.},{'04',.T.},{'NVM_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mês Fim',.T.},{'Ano-Mes Fin',.T.},{'Fin.Yr-Month',.T.},{'Ano-mês final (yyyy-mm)',.T.},{'Ano-mes final (aaaa-mm)',.T.},{'Final yr-month (yyyy-mm)',.T.},{'@R 9999-99',.T.},{'JHISTVMFim("NVM")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(130) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NVM_AMINI"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVM',.T.},{'05',.T.},{'NVM_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Particip',.T.},{'Cod Particip',.T.},{'Employee Cod',.T.},{'Código do Participante',.T.},{'Codigo del Participante',.T.},{'Code of Employee',.T.},{'',.T.},{"Vazio() .Or. ExistCpo('RD0',M->NSS_CPART,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVM',.T.},{'06',.T.},{'NVM_CC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Centro Custo',.T.},{'Centro Costo',.T.},{'Cost Center',.T.},{'Centro de Custo',.T.},{'Centro de Costo',.T.},{'Cost Center',.T.},{'@!',.T.},{'Vazio().OR.(ExistCpo(' + SIMPLES + 'CTT' + SIMPLES + ',M->NVM_CC,1).AND.JAVLDCAMPO(' + DUPLAS  + 'NVMDETAIL' + DUPLAS  + ',' + SIMPLES + 'NVM_CC' + SIMPLES + ',' + SIMPLES + 'CTT' + SIMPLES + ',' + SIMPLES + 'CTT_BLOQ' + SIMPLES + ',' + SIMPLES + '2' + SIMPLES + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTT',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'004',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVM',.T.},{'07',.T.},{'NVM_DCC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Descrição CC',.T.},{'Descripc. CC',.T.},{'CC Descript.',.T.},{'Descrição Centro de Custo',.T.},{'Descripcion Centro Costo',.T.},{'Cost Center Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'CTT' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'CTT' + DUPLAS  + ')+NVM->NVM_CC,' + DUPLAS  + 'CTT_DESC01' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVM',.T.},{'08',.T.},{'NVM_PERC',.T.},{'N',.T.},{6,.T.},{2,.T.},{'Perc. Rateio',.T.},{'Porc. Prort.',.T.},{'Apport.Perc.',.T.},{'Perc. Rateio',.T.},{'Porc. Prorrateo',.T.},{'Apportionment Percentage',.T.},{'@E 999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'01',.T.},{'NVN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'02',.T.},{'NVN_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do Encaminhamento',.T.},{'Codigo de Encaminamiento',.T.},{'Referral Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'03',.T.},{'NVN_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód. Junção',.T.},{'Cod. Reunion',.T.},{'JunctionCode',.T.},{'Código Junção Contratos',.T.},{'Codigo Reunion Contratato',.T.},{'Contract Junction Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'04',.T.},{'NVN_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód.Contrato',.T.},{'Cod.Contrato',.T.},{'Contract Cd.',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{"ExistCpo('NT0')",.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'05',.T.},{'NVN_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Pré-Fat',.T.},{'Cod Fact Pre',.T.},{'Pre-Inv Code',.T.},{'Código da Pré-Fatura',.T.},{'Codigo de la factura prev',.T.},{'Pre-Invoicing Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'06',.T.},{'NVN_CFATAD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Fat Adic',.T.},{'Cod Fact Ad',.T.},{'Add.Inv.Code',.T.},{'Código Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'07',.T.},{'NVN_CLIPG',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Clie Pagador',.T.},{'Cli. Pagador',.T.},{'PayingCustmr',.T.},{'Cliente Pagador',.T.},{'Cliente Pagador',.T.},{'Paying Customer',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'08',.T.},{'NVN_LOJPG',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Pagador',.T.},{'Tda. Pagador',.T.},{'Payer Store',.T.},{'Loja Pagador',.T.},{'Tienda Pagador',.T.},{'Payer Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'09',.T.},{'NVN_CCONT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Contato',.T.},{'Cod. Contato',.T.},{'Contract Cd.',.T.},{'Código do Contato',.T.},{'Codigo del Contato',.T.},{'Contract Code',.T.},{'',.T.},{'J096VldCnt(Nil,.T.)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SU5NVN',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{"ExistCpo('SU5')",.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'10',.T.},{'NVN_DCONT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contato',.T.},{'Nombre Conta',.T.},{'Contact Name',.T.},{'Nome do Contato',.T.},{'Nombre del Contato',.T.},{'Contact Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SU5',1,XFILIAL('SU5')+NVN->NVN_CCONT,'U5_CONTAT'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SU5',1,xFilial('SU5')+NVN->NVN_CCONT,'U5_CONTAT')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVN',.T.},{'11',.T.},{'NVN_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Encaminhamen',.T.},{'Descripcion Encaminamient',.T.},{'Referral Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'Texto()',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVO',.T.},{'01',.T.},{'NVO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVO',.T.},{'02',.T.},{'NVO_CAJUR1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As Jur',.T.},{'Leg.Subj.Cd.',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NVO_CAJUR1,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVO',.T.},{'03',.T.},{'NVO_CAJUR2',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As Jur',.T.},{'Leg.Subj.Cd.',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NVO_CAJUR2,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVP',.T.},{'01',.T.},{'NVP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVP',.T.},{'02',.T.},{'NVP_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês inic',.T.},{'Ano-mes inic',.T.},{'Start Year-m',.T.},{'Ano-mês Inicial',.T.},{'Ano-mes Inicial',.T.},{'Start Year-month',.T.},{'@R 9999-99',.T.},{"JA028VLDCP('NVP_AMINI').AND.ExistChav('NVP', M->NVP_AMINI+M->NVP_AMFIM,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVP',.T.},{'03',.T.},{'NVP_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês fim',.T.},{'Ano-mes fin',.T.},{'End Year-mon',.T.},{'Ano-mês Final',.T.},{'Ano-mes Final',.T.},{'End Year-month',.T.},{'@R 9999-99',.T.},{"JA028VLDCP('NVP_AMFIM').AND.ExistChav('NVP', M->NVP_AMINI+M->NVP_AMFIM,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVP',.T.},{'04',.T.},{'NVP_CTABH',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tab hon',.T.},{'Cod tab hon',.T.},{'Fee Tb Code',.T.},{'Código Tab Honorários',.T.},{'Codigo Tab Honorarios',.T.},{'Fee Table Code',.T.},{'',.T.},{"(ExistCpo('NRF',M->NVP_CTABH,1).AND.(JAVLDCAMPO('NVPMASTER','NVP_CTABH','NRF','NRF_ATIVO','1'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRF',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVP',.T.},{'05',.T.},{'NVP_DTABH',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tab Hon',.T.},{'Desc Tab Hon',.T.},{'Fee Tab Desc',.T.},{'Desc Tab Honorários',.T.},{'Desc Tab Honorarios',.T.},{'Fee Table Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRF' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRF' + DUPLAS  + ')+NVP->NVP_CTABH,' + DUPLAS  + 'NRF_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRF",1,xFilial("NRF")+NVP->NVP_CTABH,"NRF_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVQ',.T.},{'01',.T.},{'NVQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVQ',.T.},{'02',.T.},{'NVQ_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVQ',M->NVQ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GetSxEnum('NVQ','NVQ_COD')",.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVQ',.T.},{'03',.T.},{'NVQ_ANOMES',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês',.T.},{'Ano-mes',.T.},{'Year-month',.T.},{'Ano-mês (aaaa-mm)',.T.},{'Ano-mes (aaaa-mm)',.T.},{'Year-month (yyyy-mm)',.T.},{'@R 9999-99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVQ',.T.},{'04',.T.},{'NVQ_MODULO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Módulo',.T.},{'Modulo',.T.},{'Module',.T.},{'Módulo',.T.},{'Modulo',.T.},{'Module',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVQ',.T.},{'05',.T.},{'NVQ_USER',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usuário inc',.T.},{'Usuario inc',.T.},{'Incl. user',.T.},{'Usuário inclusão',.T.},{'Usuario inclusion',.T.},{'Inclusion user',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVQ',.T.},{'06',.T.},{'NVQ_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data inc',.T.},{'Fecha inc',.T.},{'Inc date',.T.},{'Data de inclusão',.T.},{'Fecha de inclusion',.T.},{'Date of inclusion',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVQ',.T.},{'07',.T.},{'NVQ_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Situation',.T.},{'Situação',.T.},{'Situacion',.T.},{'Situation',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Aberto;2=Fechado',.T.},{'1=Abierto;2=Cerrado',.T.},{'1=Open; 2=Close',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVQ',.T.},{'08',.T.},{'NVQ_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'01',.T.},{'NVR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'02',.T.},{'NVR_PREFIX',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Prefixo',.T.},{'Prefijo',.T.},{'Prefix',.T.},{'Prefixo',.T.},{'Prefijo',.T.},{'Prefix',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'03',.T.},{'NVR_NUM',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Numero',.T.},{'Numero',.T.},{'Number',.T.},{'Numero',.T.},{'Numero',.T.},{'Number',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'018',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'04',.T.},{'NVR_PARCEL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Parcela',.T.},{'Cuota',.T.},{'Installment',.T.},{'Parcela',.T.},{'Cuota',.T.},{'Installment',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'011',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'05',.T.},{'NVR_TIPO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'06',.T.},{'NVR_FORNEC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Fornecedor',.T.},{'Proveedor',.T.},{'Supplier',.T.},{'Fornecedor',.T.},{'Proveedor',.T.},{'Supplier',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'FOR',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'07',.T.},{'NVR_LOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'08',.T.},{'NVR_PROCES',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Processo',.T.},{'Proceso',.T.},{'Process',.T.},{'Processo',.T.},{'Proceso',.T.},{'Process',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVR',.T.},{'09',.T.},{'NVR_GRPNAT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Grp.Natur.',.T.},{'Grp.Modalid.',.T.},{'Class Grp',.T.},{'Grp.Natur.',.T.},{'Grp. Modalid.',.T.},{'Class Group',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'01',.T.},{'NVS_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'02',.T.},{'NVS_SEQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Seq.Processo',.T.},{'Sec. Proceso',.T.},{'Process Seq.',.T.},{'Seq.Processo',.T.},{'Sec.Proceso',.T.},{'Process Sequence',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'03',.T.},{'NVS_VALOR',.T.},{'N',.T.},{17,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'@E 99,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'04',.T.},{'NVS_CLIENT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'@!',.T.},{'!Empty(Posicione("SA1",1,XfILIAL("SA1") +M->NVS_CLIENT,"A1_COD"))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'05',.T.},{'NVS_LOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'VAZIO().OR.ExistCpo("SA1",M->NVS_CLIENT+M->NVS_LOJA,1)',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'06',.T.},{'NVS_SOLICI',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Solic',.T.},{'Solic',.T.},{'Request',.T.},{'Solic',.T.},{'Solic',.T.},{'Request',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'07',.T.},{'NVS_PROCES',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Processo',.T.},{'Proceso',.T.},{'Process',.T.},{'Processo',.T.},{'Proceso',.T.},{'Process',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'08',.T.},{'NVS_GRPNAT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Grp. Natur.',.T.},{'Grp. Modalid',.T.},{'Class Grp',.T.},{'Grp. Natur.',.T.},{'Grp. Modalid.',.T.},{'Class Group',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'09',.T.},{'NVS_GRPCLI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Grp. Cliente',.T.},{'Grp. Cliente',.T.},{'Cust Grp',.T.},{'Grp.Cliente',.T.},{'Grp.Cliente',.T.},{'Customer Group',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'VAZIO().OR.ExistCpo("ACY",M->NVS_GRPCLI,1,,,.F.)',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'10',.T.},{'NVS_CASO',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Num Caso',.T.},{'Num Causa',.T.},{'Case No.',.T.},{'Num Caso',.T.},{'Num Caso',.T.},{'Case Number',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'VAZIO().OR.ExistCpo("NVE",M->NVS_CASO,,,,.F.)',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FA050WheJu("NVS_CASO")',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'11',.T.},{'NVS_SITPRO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sit.Processo',.T.},{'Sit.Proceso',.T.},{'Process Sit.',.T.},{'Sit.Processo',.T.},{'Sit.Proceso',.T.},{'Process Situation',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'FA050SITPRO()',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Em Andamento;2=Encerrado',.T.},{'1=En Ejecucion;2=Finalizado',.T.},{'1=Opened;2=Closed',.T.},{'',.T.},{'',.T.},{'FA050SITPRO()',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'12',.T.},{'NVS_CDDESP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Despesa',.T.},{'Gasto',.T.},{'Expense',.T.},{'Despesa',.T.},{'Gasto',.T.},{'Expense',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRH',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'VAZIO().OR.ExistCpo("NRH",M->NVS_CDDESP,,,,.F.)',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'13',.T.},{'NVS_TPDESP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp.Despesa',.T.},{'Tp.Gasto',.T.},{'Exp.Type',.T.},{'Tp.Despesa',.T.},{'Tp.Gasto',.T.},{'Expense Type',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'14',.T.},{'NVS_DTDESP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data da Desp',.T.},{'Fch Gasto',.T.},{'Exp.DAte',.T.},{'Data da Despesa',.T.},{'Fecha del Gasto',.T.},{'Date of Expense',.T.},{'@D',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'15',.T.},{'NVS_QTDADE',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Quantity',.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Quantity',.T.},{'@E 999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'16',.T.},{'NVS_COBRAR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cob.Cliente?',.T.},{'Cob.Cliente',.T.},{'Cust.Cover.',.T.},{'Cob.Cliente?',.T.},{'Cob.Cliente',.T.},{'Customer Cover.',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'17',.T.},{'NVS_HISTOR',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Historico',.T.},{'Historial',.T.},{'History',.T.},{'Historico',.T.},{'Historial',.T.},{'History',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'18',.T.},{'NVS_ESCRIT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Escritorio',.T.},{'Oficina',.T.},{'Office',.T.},{'Escritorio',.T.},{'Oficina',.T.},{'Office',.T.},{'@!',.T.},{'VAZIO().OR.ExistCpo("NS7",M->NVS_ESCRIT,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'19',.T.},{'NVS_NATUR',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Natureza',.T.},{'Modalidad',.T.},{'Class',.T.},{'Natureza',.T.},{'Modalidad',.T.},{'Class',.T.},{'@!',.T.},{'Vazio().or.(ExistCpo("SED",M->NVS_NATUR,1).And.FA050VLDJU())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SED',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'20',.T.},{'NVS_CCUSTO',.T.},{'C',.T.},{9,.T.},{0,.T.},{'C.Custo',.T.},{'C.Costo',.T.},{'Cost Center',.T.},{'C.Custo',.T.},{'C.Costo',.T.},{'C.Center',.T.},{'@!',.T.},{'VAZIO().OR.CTB105CC()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTT',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'21',.T.},{'NVS_PARTIC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod.Partic.',.T.},{'Cod.Partic.',.T.},{'Partic.Code',.T.},{'Cod.Partic.',.T.},{'Cod.Partic.',.T.},{'Partic.Code',.T.},{'@!',.T.},{'Vazio().or.Rd0CodigoVld()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVS',.T.},{'22',.T.},{'NVS_TABRAT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Rateio',.T.},{'Prorrateo',.T.},{'Proration',.T.},{'Rateio',.T.},{'Prorrateo',.T.},{'Proration',.T.},{'@!',.T.},{'VAZIO().OR.ExistCpo("NVT",M->NVS_TABRAT,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVT',.T.},{'01',.T.},{'NVT_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVT',.T.},{'02',.T.},{'NVT_TABRAT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Rateio',.T.},{'Prorrateo',.T.},{'Apportionmen',.T.},{'Rateio',.T.},{'Prorrateo',.T.},{'Apportionment',.T.},{'@!',.T.},{'ExistChav("NVT")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVU',.T.},{'01',.T.},{'NVU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVU',.T.},{'02',.T.},{'NVU_TABRAT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Rateio',.T.},{'Prorrateo',.T.},{'Proration',.T.},{'Rateio',.T.},{'Prorrateo',.T.},{'Proration',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVU',.T.},{'03',.T.},{'NVU_SEQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Sequencia',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'Sequencia',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVU',.T.},{'04',.T.},{'NVU_PERC',.T.},{'N',.T.},{11,.T.},{7,.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'@E 999,9999999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVU',.T.},{'05',.T.},{'NVU_CCUSTO',.T.},{'C',.T.},{9,.T.},{0,.T.},{'C.Custo',.T.},{'C.Costo',.T.},{'C.Center',.T.},{'C.Custo',.T.},{'C.Costo',.T.},{'C.Center',.T.},{'@!',.T.},{'VAZIO().OR.CTB105CC()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTT',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'004',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVU',.T.},{'06',.T.},{'NVU_PARTIC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod.Partic.',.T.},{'Cod.Partic.',.T.},{'Emp.Code',.T.},{'Cod.Partic.',.T.},{'Cod.Partic.',.T.},{'Employee Code',.T.},{'@!',.T.},{'Vazio().or.Rd0CodigoVld()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVU',.T.},{'07',.T.},{'NVU_ESCRIT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Escritorio',.T.},{'Oficina',.T.},{'Office',.T.},{'Escritorio',.T.},{'Oficina',.T.},{'Office',.T.},{'@!',.T.},{'VAZIO().OR.ExistCpo("NS7",M->NVU_ESCRIT,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'01',.T.},{'NVV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'02',.T.},{'NVV_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Set?',.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Set?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'03',.T.},{'NVV_COD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NVV", "NVV_COD")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'04',.T.},{'NVV_DTBASE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Base',.T.},{'Fch. Base',.T.},{'Base Date',.T.},{'Data Base',.T.},{'Fecha Base',.T.},{'Base Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(INCLUI,DATE(),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'05',.T.},{'NVV_CGRUPO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grp Cli',.T.},{'Cod Grp Cli',.T.},{'Cust Grp Cd',.T.},{'Código Grupo Clientes',.T.},{'Codigo Grupo Clientes',.T.},{'Customer Group Code',.T.},{'@X',.T.},{"Vazio().Or.(ExistCpo('ACY',M->NVV_CGRUPO,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'06',.T.},{'NVV_DGRUPO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Grupo',.T.},{'Desc Grupo',.T.},{'Group Desc.',.T.},{'Descrição Grupo Clientes',.T.},{'Descripcion Grupo Cliente',.T.},{'Customer Group Desc.',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, POSICIONE("ACY", 1, XFILIAL("ACY") + NVV->NVV_CGRUPO, "ACY_DESCRI"), "")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("ACY", 1, XFILIAL("ACY") + NVV->NVV_CGRUPO, "ACY_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'07',.T.},{'NVV_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd.',.T.},{'Código Cliente',.T.},{'Codigo Cliente',.T.},{'Customer Code',.T.},{'@X',.T.},{"Vazio().Or.ExistCpo('SA1',M->NVV_CCLIEN,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'08',.T.},{'NVV_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Loja',.T.},{'Codigo Tiend',.T.},{'Store Code',.T.},{'Código Loja',.T.},{'Codigo Tienda',.T.},{'Store Code',.T.},{'@X',.T.},{"Vazio().Or.(ExistCpo('SA1',M->NVV_CCLIEN+M->NVV_CLOJA,1).And.J033ValCpo())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'09',.T.},{'NVV_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Cust. Name',.T.},{'Nome Cliente',.T.},{'Nombre Cliente',.T.},{'Customer Name',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NVV->NVV_CCLIEN+NVV->NVV_CLOJA,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NVV->NVV_CCLIEN+NVV->NVV_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'10',.T.},{'NVV_PARC',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Parcela',.T.},{'Cuota',.T.},{'Installment',.T.},{'Número Parcela',.T.},{'Numero Cuota',.T.},{'Installment Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'11',.T.},{'NVV_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrat',.T.},{'Contract Cd.',.T.},{'Código Contrato',.T.},{'Codigo Contrato',.T.},{'Contract Code',.T.},{'@X',.T.},{'Vazio().Or.J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0NVV',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J033When()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'12',.T.},{'NVV_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Contrato',.T.},{'Descripcion Contrato',.T.},{'Contract Description',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NT0",1,XFILIAL("NT0")+NVV->NVV_CCONTR,"NT0_NOME"), "")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NT0",1,XFILIAL("NT0")+NVV->NVV_CCONTR,"NT0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'13',.T.},{'NVV_TRATS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Transf TS',.T.},{'Transf TS',.T.},{'Transf. TS',.T.},{'Transferir Time Sheet',.T.},{'Transferir Time Sheet',.T.},{'Transfers Time Sheet',.T.},{'@X',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'14',.T.},{'NVV_DTINIH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ini TS',.T.},{'Fch Ini TS',.T.},{'TS Star Dt',.T.},{'Data Inicial Time-Sheet',.T.},{'Fch inicial Time-Sheet',.T.},{'Time-Sheet Start Date',.T.},{'',.T.},{'JValidDts("NVV_DTINIH", "NVV_DTFIMH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'15',.T.},{'NVV_DTFIMH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Fim TS',.T.},{'Fch.Final TS',.T.},{'TS End Dt',.T.},{'Data Final Time-Sheet',.T.},{'Fecha Final Time-Sheet',.T.},{'Time-Sheet End Date',.T.},{'',.T.},{'JValidDts("NVV_DTINIH", "NVV_DTFIMH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'16',.T.},{'NVV_CMOE1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda TS',.T.},{'Moneda TS',.T.},{'TS Currency',.T.},{'Moeda Time-Sheet',.T.},{'Moneda Time-Sheet',.T.},{'Time-Sheet Currency',.T.},{'@X',.T.},{"Vazio().Or.(ExistCpo('CTO',M->NVV_CMOE1,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'17',.T.},{'NVV_DMOE1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moed TS',.T.},{'Desc Mone TS',.T.},{'TS Cur. Desc',.T.},{'Desc Moeda Time-Sheet',.T.},{'Desc Moneda Time-Sheet',.T.},{'Time-Sheet Currency Desc.',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NVV->NVV_CMOE1,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NVV->NVV_CMOE1,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'18',.T.},{'NVV_VALORH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor TS',.T.},{'Valor TS',.T.},{'TS Value',.T.},{'Valor Time-Sheet',.T.},{'Valor Time-Sheet',.T.},{'Time Sheet Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo() .And. J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'19',.T.},{'NVV_TRALT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Transf LT',.T.},{'Transf LT',.T.},{'Transf. TE',.T.},{'Transferir Lancamento Tab',.T.},{'Transferir Asiento Tab',.T.},{'Transfers Tb Entry',.T.},{'@X',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'20',.T.},{'NVV_DTINIT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ini Tabe',.T.},{'Fc Ini Cont',.T.},{'Fixed St D',.T.},{'Data Inicial de Tabelado',.T.},{'Fecha Inicial de Cont',.T.},{'Fixed Start Date',.T.},{'',.T.},{'JValidDts("NVV_DTINIT", "NVV_DTFIMT")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'21',.T.},{'NVV_DTFIMT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Fim Tabe',.T.},{'Fc Fin Cont',.T.},{'Fixed End Dt',.T.},{'Data Final de Tabelado',.T.},{'Fecha Final de Cont',.T.},{'Fixed End Date',.T.},{'',.T.},{'JValidDts("NVV_DTINIT", "NVV_DTFIMT")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'22',.T.},{'NVV_CMOE4',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda Tab',.T.},{'Moneda Cont',.T.},{'Fixed Curren',.T.},{'Moeda Tabelados',.T.},{'Moneda Controlados',.T.},{'Fixed Currency',.T.},{'',.T.},{"Vazio().Or.(ExistCpo('CTO',M->NVV_CMOE4,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'23',.T.},{'NVV_DMOE4',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda T',.T.},{'Des Moneda T',.T.},{'F. Cur. Desc',.T.},{'Desc Moeda Tabelados',.T.},{'Desc Moneda Establecidos',.T.},{'Fixed Currency Descr.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NVV->NVV_CMOE4,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NVV->NVV_CMOE4,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'24',.T.},{'NVV_VALORT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Tabe',.T.},{'Valor Contrl',.T.},{'Fixed Value',.T.},{'Valor Tabelados',.T.},{'Valor Controlados',.T.},{'Fixed Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo() .And. J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'25',.T.},{'NVV_DSPCAS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cob Des Caso',.T.},{'Cob Gast Cas',.T.},{'Ch. Case Exp',.T.},{'Cobrar Despesa Caso',.T.},{'Cobrar Gasto Caso',.T.},{'Charges Case Expense',.T.},{'@X',.T.},{'Pertence("12").And.J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'26',.T.},{'NVV_TRADSP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Transf Desp',.T.},{'Transf Gast',.T.},{'Transf. Exp.',.T.},{'Transferir Despesas',.T.},{'Transferir Gastos',.T.},{'Transfers Expenses',.T.},{'@X',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"M->NVV_DSPCAS == '2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'27',.T.},{'NVV_DTINID',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ini Desp',.T.},{'Fch Ini Gast',.T.},{'St. Exp. Dt.',.T.},{'Data Inicial Despesas',.T.},{'Fecha Inicial Gastos',.T.},{'Start Expense Date',.T.},{'',.T.},{'JValidDts("NVV_DTINID", "NVV_DTFIMD")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'28',.T.},{'NVV_DTFIMD',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Fim Desp',.T.},{'Fch Fin Gast',.T.},{'End Exp. Dt.',.T.},{'Data Final Despesas',.T.},{'Fecha Final Gastos',.T.},{'End Expense Date',.T.},{'',.T.},{'JValidDts("NVV_DTINID", "NVV_DTFIMD")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'29',.T.},{'NVV_CMOE2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda Desp',.T.},{'Moneda Gast',.T.},{'Exp. Curren.',.T.},{'Moeda Despesas',.T.},{'Moneda Gastos',.T.},{'Expense Currency',.T.},{'@X',.T.},{"Vazio().Or.(ExistCpo('CTO',M->NVV_CMOE2,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NVV_DSPCAS == '2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'30',.T.},{'NVV_DMOE2',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda D',.T.},{'Dsc Moneda G',.T.},{'Exp Cur Desc',.T.},{'Descrição Moeda Despesas',.T.},{'Descripcion Moneda Gastos',.T.},{'Expense Currency Desc.',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NVV->NVV_CMOE2,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NVV_DSPCAS == '2'",.T.},{'GetAdvFVal(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NVV->NVV_CMOE2,1)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'31',.T.},{'NVV_VALORD',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gastos',.T.},{'Exp. Value',.T.},{'Valor Despesas',.T.},{'Valor Gastos',.T.},{'Expense Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo() .And. J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NVV_DSPCAS == '2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'32',.T.},{'NVV_SIGLA1',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Revisor',.T.},{'Sig Revisor',.T.},{'ReviserAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Acronym of Reviser',.T.},{'',.T.},{'Vazio().Or.J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVV->NVV_CPART1,'RD0_SIGLA'),'')",.T.},{'RD0REV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NVV->NVV_CPART1,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'33',.T.},{'NVV_CPART1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Rev Fat',.T.},{'Cod Rev Fact',.T.},{'Inv.Rev.Code',.T.},{'Cód Revisor Faturamento',.T.},{'Cod Revisor Facturacion',.T.},{'Invoicing Reviewer Cd',.T.},{'@X',.T.},{'Vazio().Or.J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0REV',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'34',.T.},{'NVV_DPART1',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Revisor',.T.},{'Nombre Revis',.T.},{'Rev. Name',.T.},{'Nome Revisor Faturamento',.T.},{'Nombre Revisor Facturacio',.T.},{'Invoicing Reviewer Name',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NVV->NVV_CPART1,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,XFILIAL("RD0")+NVV->NVV_CPART1,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'35',.T.},{'NVV_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit',.T.},{'Cod Oficina',.T.},{'Firm Code',.T.},{'Codigo Escritório',.T.},{'Codigo Oficina',.T.},{'Firm Code',.T.},{'@X',.T.},{"Vazio().Or.(ExistCpo('NS7',M->NVV_CESCR,1).AND.JAVLDCAMPO('NVVMASTERCAB','NVV_CESCR','NS7','NS7_EMITEF','1'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'36',.T.},{'NVV_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Escrit',.T.},{'Nombre Ofici',.T.},{'Firm Name',.T.},{'Nome Escritório',.T.},{'Nombre Oficina',.T.},{'Firm Name',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NVV->NVV_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NS7",1,XFILIAL("NS7")+NVV->NVV_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'37',.T.},{'NVV_CMOE3',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda PreFat',.T.},{'Moneda Prefa',.T.},{'PFInv Curren',.T.},{'Moeda da Pré-Fatura',.T.},{'Moneda de Prefactura',.T.},{'Pro Forma Inv Currency',.T.},{'@X',.T.},{"Vazio().Or.(ExistCpo('CTO',M->NVV_CMOE3,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'38',.T.},{'NVV_DMOE3',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moe Pre',.T.},{'Desc Mon Pre',.T.},{'PFI Cur Desc',.T.},{'Descrição Moeda da Pre',.T.},{'Descrip. Moneda Prev',.T.},{'PF Inv Currency Desc',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NVV->NVV_CMOE3,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GetAdvFVal(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NVV->NVV_CMOE3,1)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'39',.T.},{'NVV_CIDIO1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cd Idi Rel',.T.},{'Cd Idi Inf',.T.},{'Rep Lang Cd',.T.},{'Código Idioma Relatório',.T.},{'Codigo Idioma Informe',.T.},{'Report Language Code',.T.},{'@X',.T.},{"Vazio().Or.(ExistCpo('NR1',M->NVV_CIDIO1,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'40',.T.},{'NVV_DIDIO1',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idio Rel',.T.},{'Des Idio Inf',.T.},{'Rep Lang Des',.T.},{'Desc Idioma Relatório',.T.},{'Desc Idioma Informe',.T.},{'Report Language Desc.',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NR1",1,XFILIAL("NR1")+NVV->NVV_CIDIO1,"NR1_DESC"), "")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR1",1,XFILIAL("NR1")+NVV->NVV_CIDIO1,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'41',.T.},{'NVV_CTPFAT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo Fat',.T.},{'Cod Tipo Fac',.T.},{'Inv Tp Code',.T.},{'Código Tipo Fatura',.T.},{'Codigo Tipo Factura',.T.},{'Invoice Type Code',.T.},{'@X',.T.},{"Vazio().Or.(ExistCpo('NR9',M->NVV_CTPFAT,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR9',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'42',.T.},{'NVV_DTPFAT',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Tipo Fat',.T.},{'Desc.Tp.Fact',.T.},{'InvTypeDescr',.T.},{'Descrição Tipo Fatura',.T.},{'Descripcion Tipo Factura',.T.},{'Inv. Type Description',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NR9",1,XFILIAL("NR9")+NVV->NVV_CTPFAT,"NR9_DESC"), "")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR9",1,XFILIAL("NR9")+NVV->NVV_CTPFAT,"NR9_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'43',.T.},{'NVV_TPRAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Rateio em:',.T.},{'Prorrat. el:',.T.},{'Apportmt in:',.T.},{'Tipo de Rateio',.T.},{'Tipo de prorrateo',.T.},{'Apportionment Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Valor;2=Percentual',.T.},{'1=Valor;2=Porcentaje',.T.},{'1=Value; 2=Percentage',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'44',.T.},{'NVV_SALDOH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Saldo TS',.T.},{'Saldo TS',.T.},{'TS Balance',.T.},{'Saldo Time-Sheet',.T.},{'Saldo Time-Sheet',.T.},{'Time-Sheet Balance',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(! INCLUI, JA33SALD('NVV_SALDOH'), 0)",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'45',.T.},{'NVV_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Pré Fatura',.T.},{'Fact.Previa',.T.},{'Pro Forma In',.T.},{'Código Pré Fatura',.T.},{'Codigo Factura Previa',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'46',.T.},{'NVV_SALDOT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Saldo Tab',.T.},{'Saldo Cont',.T.},{'Fixed Bal.',.T.},{'Saldo Tabelados',.T.},{'Saldo Controlados',.T.},{'Fixed Balance',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(! INCLUI, JA33SALD('NVV_SALDOT'), 0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'47',.T.},{'NVV_SALDOD',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Saldo Desp',.T.},{'Saldo Gast',.T.},{'Exp. Balance',.T.},{'Saldo Despesa',.T.},{'Saldo Gasto',.T.},{'Expense Balance',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(! INCLUI, JA33SALD('NVV_SALDOD'), 0)",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'48',.T.},{'NVV_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Concluido',.T.},{'1=Pendiente;2=Concluido',.T.},{'1=Pending; 2=Finished',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'49',.T.},{'NVV_DTAEMI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Máx Dt Emi',.T.},{'Max Fch Emi',.T.},{'Max Issue Dt',.T.},{'Máxima Data Emissão',.T.},{'Maxima Fecha Emision',.T.},{'Maximum Issue Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J203MDIAEM(NVV->NVV_CCLIEN,NVV->NVV_CLOJA,NVV->NVV_CCONTR),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J203MDIAEM(NVV->NVV_CCLIEN,NVV->NVV_CLOJA,NVV->NVV_CCONTR)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'50',.T.},{'NVV_DESREL',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Desc Relat',.T.},{'Desc Informe',.T.},{'Rep. Desc.',.T.},{'Descrição Relatório',.T.},{'Descripcion Informe',.T.},{'Report Description',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'51',.T.},{'NVV_DESCRT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Desc Carta',.T.},{'Desc Carta',.T.},{'Letter Desc.',.T.},{'Descrição Carta',.T.},{'Descripcion Carta',.T.},{'Letter Description',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVV',.T.},{'52',.T.},{'NVV_OK',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Selects OK',.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Selects OK',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'01',.T.},{'NVW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'02',.T.},{'NVW_CODFAD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Fatu Adic',.T.},{'Fact. Adic',.T.},{'Add Inv',.T.},{'Código Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'03',.T.},{'NVW_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Cust Cd',.T.},{'Código Cliente',.T.},{'Codigo Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'Vazio().Or.J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J033When()',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'04',.T.},{'NVW_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Cd',.T.},{'Código Loja',.T.},{'Codigo Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'Vazio().Or.J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J033When()',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'05',.T.},{'NVW_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Customer Nam',.T.},{'Nome Cliente',.T.},{'Nombre Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NVW->NVW_CCLIEN+NVW->NVW_CLOJA,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NVW->NVW_CCLIEN+NVW->NVW_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'06',.T.},{'NVW_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod Causa',.T.},{'Case Cd',.T.},{'Código Caso',.T.},{'Codigo Causa',.T.},{'Case Code',.T.},{'',.T.},{'Vazio().Or.J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVENVV',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J033When()',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'07',.T.},{'NVW_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Caso',.T.},{'Desc Causa',.T.},{'Case Desc',.T.},{'Descrição Caso',.T.},{'Descripcion Causa',.T.},{'Case Description',.T.},{'@S70',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(! INCLUI, J033INICPO('NVW_DCASO'), '')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'08',.T.},{'NVW_VALORH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor de TS',.T.},{'Valor de TS',.T.},{'TS Value',.T.},{'Valor de Time-Sheet',.T.},{'Valor de Time-Sheet',.T.},{'Time-Sheet Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo() .And. J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'09',.T.},{'NVW_VALORT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Tabe',.T.},{'Valor Estip',.T.},{'Fix Value',.T.},{'Valor Tabelado',.T.},{'Valor Estipulado',.T.},{'Fixed Table Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo() .And. J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVW',.T.},{'10',.T.},{'NVW_VALORD',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Desp',.T.},{'Exp Vl',.T.},{'Valor de Despesas',.T.},{'Valor de Gastos',.T.},{'Expenses Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo() .And. J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'01',.T.},{'NVX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'02',.T.},{'NVX_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'@!',.T.},{"EXISTCHAV('NVX',M->NVX_TABELA+M->NVX_FUNCAO).AND.EXISTCPO( 'SX2',M->NVX_TABELA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'03',.T.},{'NVX_DESC',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SX2' + DUPLAS  + ',1,NVX->NVX_TABELA,' + DUPLAS  + 'X2_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX2",1,NVX->NVX_TABELA,"X2_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'04',.T.},{'NVX_FUNCAO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Função',.T.},{'Funcion',.T.},{'Function',.T.},{'Nome da Função',.T.},{'Nombre de la Funcion',.T.},{'Function Name',.T.},{'@!',.T.},{"If(!FindFunction(M->NVX_FUNCAO),JurMsgErro('Funcao Nao Existe'),.T.)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'05',.T.},{'NVX_INIFIM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Outros Campo',.T.},{'Otros Campo',.T.},{'Other Fields',.T.},{'Outros Campos',.T.},{'Otros Campos',.T.},{'Other Fields',.T.},{'@!',.T.},{"Pertence( '12' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Inicio;2=Final',.T.},{'1=Inicio;2=Final',.T.},{'1=Start; 2=End',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'06',.T.},{'NVX_OUTROS',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Grp.Out',.T.},{'Nom.Grp.o.ca',.T.},{'Oth Grp Name',.T.},{'Nome Grupos p/outros camp',.T.},{'Nombre Grup. p/otros camp',.T.},{'Other Field Group Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'DADOS GERAIS'",.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'07',.T.},{'NVX_OUTENG',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Out. Ingles',.T.},{'Ot. Ingles',.T.},{'Eng. Oth.',.T.},{'Nome Grp p/outros cpo Ing',.T.},{'Nombre Grp p/otros cpo In',.T.},{'Eng Other Fld Group Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'08',.T.},{'NVX_OUTSPA',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Out. Espanh.',.T.},{'Ot. Espan.',.T.},{'Spa. Oth.',.T.},{'Nome Grp p/outros cpo Esp',.T.},{'Nombre Grp p/otros cpo Es',.T.},{'Spa Other Fld Group Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'09',.T.},{'NVX_TIPOUT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Outros',.T.},{'Tipo Otros',.T.},{'Other Type',.T.},{'Tipo para Outros campos',.T.},{'Tipo para Otros campos',.T.},{'Type for Other Fields',.T.},{'@!',.T.},{"Vazio().or.Pertence( '12' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Agrupamento;2=Separador',.T.},{'1=Agrupacion;2=Separador',.T.},{'1=Grouping; 2=Separator',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVX',.T.},{'10',.T.},{'NVX_PROPRI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Proprietário',.T.},{'Proprietario',.T.},{'Owner',.T.},{'Proprietário',.T.},{'Propietario',.T.},{'Owner',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'01',.T.},{'NVY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System  Branch',.T.},{'',.T.},{'J202RTKT("NVY")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'02',.T.},{'NVY_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Check',.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Check',.T.},{'',.T.},{'J202RTKT("NVY")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.F.',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NVY_CPREFT"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'03',.T.},{'NVY_OK',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Marca Ok',.T.},{'Marca Ok',.T.},{'Check OK',.T.},{'Marca Ok',.T.},{'Marca Ok',.T.},{'Check OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'04',.T.},{'NVY_COD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequence Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NVY","NVY_COD")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'05',.T.},{'NVY_CGRUPO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grupo',.T.},{'Cod Grupo',.T.},{'Group Code',.T.},{'Código do Grupo Clientes',.T.},{'Codigo del Grupo Clientes',.T.},{'Costumer Group Code',.T.},{'',.T.},{'JA049VALC()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY2',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'06',.T.},{'NVY_DGRUPO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Grupo',.T.},{'Desc Grupo',.T.},{'Grp.Desc.',.T.},{'Descricao Grupo Clientes',.T.},{'Descripcion Grupo Clien',.T.},{'Customer Group Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, POSICIONE("ACY", 1, XFILIAL("ACY") + NVY->NVY_CGRUPO, "ACY_DESCRI"), "")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'POSICIONE("ACY", 1, XFILIAL("ACY") + NVY->NVY_CGRUPO, "ACY_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'07',.T.},{'NVY_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Custm.Code',.T.},{'Codigo do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'JA049VALC()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'08',.T.},{'NVY_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Unit Code',.T.},{'Codigo da Loja',.T.},{'Codigo de la Tienda',.T.},{'Unit Code',.T.},{'@!',.T.},{'JA049VALC().AND.JA049VLD("NVY_CLOJA")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'09',.T.},{'NVY_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Custm.Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("SA1",1,XFILIAL("SA1")+NVY->NVY_CCLIEN+NVY->NVY_CLOJA,"A1_NOME"), "")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'Posicione("SA1",1,xFilial("SA1")+NVY->NVY_CCLIEN+NVY->NVY_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'10',.T.},{'NVY_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod. Causa',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo de la Causa',.T.},{'Case Code',.T.},{'',.T.},{'VAZIO().OR.(JA049VALC().AND.JA049VLD("NVY_CCASO").AND.JA049VLCLI("NVY_CCASO"))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVENVY',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA49VLCLI().AND.JA049WHEN()',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'11',.T.},{'NVY_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Titulo do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NVE' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NVE' + DUPLAS  + ')+NVY->NVY_CCLIEN+NVY->NVY_CLOJA+NVY->NVY_CCASO,' + DUPLAS  + 'NVE_TITULO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'JA049DESC("NVY_DCASO")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'12',.T.},{'NVY_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data da Despesa',.T.},{'Fecha del gasto',.T.},{'Expense Date',.T.},{'',.T.},{'J049VlDDP().And.JurVldPart("NVY_DATA")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHFIN().AND.JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'13',.T.},{'NVY_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Solicit',.T.},{'Sig Solicit',.T.},{'RequstrAcrnm',.T.},{'Sigla do Solicitante',.T.},{'Sigla del Solicitante',.T.},{'Acronym of Requester',.T.},{'',.T.},{'Vazio().OR.JurVldPart("NVY_SIGLA")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVY->NVY_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NVY->NVY_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'14',.T.},{'NVY_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Solicita',.T.},{'Cod Solicita',.T.},{'Req.Code',.T.},{'Codigo do Solicitante',.T.},{'Codigo del Solicitante',.T.},{'Request Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'15',.T.},{'NVY_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Solicitante',.T.},{'Solicitante',.T.},{'Requester',.T.},{'Nome do Solicitante',.T.},{'Nombre del solicitante',.T.},{'Requester Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, POSICIONE("RD0", 1, XFILIAL("RD0") + NVY->NVY_CPART, "RD0_NOME"), "")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'16',.T.},{'NVY_CTPDSP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Tp Desp',.T.},{'Cod Tp Gast',.T.},{'Exp.Tp.Code',.T.},{'Codigo do Tipo de Despesa',.T.},{'Codigo del Tipo de Gasto',.T.},{'Type of Expense Code',.T.},{'',.T.},{'JA049VALC()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'037',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'17',.T.},{'NVY_DTPDSP',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tp Desp',.T.},{'Desc Tp Gast',.T.},{'Exp.Tp.Desc.',.T.},{'Descricao Tipo da Despesa',.T.},{'Descripcion Tipo de Gasto',.T.},{'Type of Expense Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA49FilDes(.T.),"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'JA49FilDes(.T.)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'18',.T.},{'NVY_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda',.T.},{'Moneda',.T.},{'Currency',.T.},{'Moeda da Despesa',.T.},{'Moneda del gasto',.T.},{'Expense Currency',.T.},{'',.T.},{"(ExistCpo('CTO',FWFLDGET('NVY_CMOEDA'),1).AND.(JAVLDCAMPO('NVYMASTER', 'NVY_CMOEDA','CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHFIN().AND.JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'19',.T.},{'NVY_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Curr.Desc.',.T.},{'Descricao da Moeda',.T.},{'Descripcion de la moneda',.T.},{'Currency Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NVY->NVY_CMOEDA,' + DUPLAS  + 'CTO_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'20',.T.},{'NVY_VALOR',.T.},{'N',.T.},{9,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor da Despesa',.T.},{'Valor del gasto',.T.},{'Expense Value',.T.},{'@E 999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHFIN().AND.JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'21',.T.},{'NVY_QTD',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Quantity',.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Quantity',.T.},{'@E 999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'22',.T.},{'NVY_DESCRI',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'0',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'23',.T.},{'NVY_COBRAR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrar?',.T.},{'¿Cobrar?',.T.},{'Collect',.T.},{'Cobrar?',.T.},{'¿Cobrar?',.T.},{'Collect',.T.},{'',.T.},{'JA49VLDCB()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'24',.T.},{'NVY_OBSCOB',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Obs Nao Cob',.T.},{'Obs No Cob',.T.},{'Not C.Note',.T.},{'Observacao Nao Cobravel',.T.},{'Observacion No Cobrable',.T.},{'Not Collectable Note',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NVY_COBRAR") == "2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'25',.T.},{'NVY_USRNCB',.T.},{'C',.T.},{15,.T.},{0,.T.},{'User N Cob',.T.},{'User N Cob',.T.},{'N Cob User',.T.},{'Usuario marcou desp N Cob',.T.},{'Usuario marco gast N Cob',.T.},{'User selected disp N Cob',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'26',.T.},{'NVY_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'27',.T.},{'NVY_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao da Despesa',.T.},{'Situacion del Gasto',.T.},{'Expense Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Concluido',.T.},{'1=Pendiente;2=Concluido',.T.},{'1=Pending;2=Concluded',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'28',.T.},{'NVY_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-Fat',.T.},{'Cod Fact.Pre',.T.},{'Pre Inv.Code',.T.},{'Codigo da Pre-Fatura',.T.},{'Codigo de la Factura Prev',.T.},{'Pre Inv.Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'29',.T.},{'NVY_CRAT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Rateio',.T.},{'Cod Prorrate',.T.},{'Pror.Code',.T.},{'Codigo Rateio',.T.},{'Codigo Prorrateo',.T.},{'Proration Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'30',.T.},{'NVY_CDETRT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Item Rat',.T.},{'Cod Item Pro',.T.},{'Pror.Item Cd',.T.},{'Codigo do Item do Rateio',.T.},{'Codigo del Item del Prorr',.T.},{'Proration Item Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'31',.T.},{'NVY_DESDIV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Dividida?',.T.},{'¿Dividido?',.T.},{'Split?',.T.},{'Despesa Dividida?',.T.},{'¿Gasto dividido?',.T.},{'Split debt?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'32',.T.},{'NVY_CODPAI',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pai Desp',.T.},{'Cod Prin. GA',.T.},{'Exp.Main Cd',.T.},{'Codigo Pai da Despesa',.T.},{'Codigo Principal del Gast',.T.},{'Expense Main Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'33',.T.},{'NVY_ANOMES',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mes',.T.},{'Ano-Mes',.T.},{'Yer-Mth',.T.},{'Ano-Mes da data da desp',.T.},{'Ano-Mes da data da desp',.T.},{'Yer-Mth of desp.date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA049WHEN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'34',.T.},{'NVY_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quot. 1',.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'35',.T.},{'NVY_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quot. 2',.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'36',.T.},{'NVY_TPCOB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrável?',.T.},{'¿Cobrable?',.T.},{'Collectable?',.T.},{'Tipo Despesa Cobravel?',.T.},{'Tipo Gasto Cobrab',.T.},{'Collectable Expense Type?',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NRH",1,xFilial("NRH")+NVY->NVY_CTPDSP,"NRH_COBRAR"),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Cobravel;2=Nao cobravel',.T.},{'1=Cobrable;2=No cobrable',.T.},{'1=Collectable;2=Not Collectable',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVY',.T.},{'37',.T.},{'NVY_DURTEL',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Tempo Liga',.T.},{'Tiempo Llama',.T.},{'Turn-On Time',.T.},{'Tempo da Ligação em Seg',.T.},{'Tiempo de Llamada en Seg',.T.},{'Turn-On Time in Seconds',.T.},{'@E 9,999,999,999,999,999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'01',.T.},{'NVZ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'02',.T.},{'NVZ_CDESP',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód. Despesa',.T.},{'Cod. Gasto',.T.},{'Expense Cd',.T.},{'Código da Despesa',.T.},{'Codigo del gasto',.T.},{'Expense Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'03',.T.},{'NVZ_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação de Faturamento',.T.},{'Situacion de Fcaturacion',.T.},{'Invoicing Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Conferencia;2=Faturado;3=WO;4=Temporaria',.T.},{'1=Verificacion;2=Facturado;3=WO;4=Temporal',.T.},{'1=Conference;2=Invoiced;3=WO;4=Temporary',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'04',.T.},{'NVZ_PRECNF',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Pré-Fat',.T.},{'Cod Fact Pre',.T.},{'Pre-Inv Cd',.T.},{'Código da Pré-Fatura Conf',.T.},{'Cod de Factura Prev Verif',.T.},{'Conf Pre-Inv Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'05',.T.},{'NVZ_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Fatura',.T.},{'Cod Factura',.T.},{'Invoice Code',.T.},{'Código da Fatura',.T.},{'Codigo de la Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'06',.T.},{'NVZ_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit',.T.},{'Cod Oficina',.T.},{'Office Code',.T.},{'Código do Escritorio',.T.},{'Codigo de la Oficina',.T.},{'Office Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'07',.T.},{'NVZ_CWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód WO',.T.},{'Cod WO',.T.},{'WO Code',.T.},{'Código do WO',.T.},{'Codigo del WO',.T.},{'WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'08',.T.},{'NVZ_CANC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cancelada?',.T.},{'¿Anulada?',.T.},{'Cancelled',.T.},{'Cancelada?',.T.},{'¿Anulada?',.T.},{'Cancelled',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'09',.T.},{'NVZ_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Usuario',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Código do Usuario',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'10',.T.},{'NVZ_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Cotação 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'11',.T.},{'NVZ_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'Cotação 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'12',.T.},{'NVZ_DTDESP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Desp',.T.},{'Fecha Gastos',.T.},{'Exp.Date',.T.},{'Data da despesa',.T.},{'Fecha del gasto',.T.},{'Expense Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'13',.T.},{'NVZ_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'14',.T.},{'NVZ_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Costumer Cd',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Costumer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'15',.T.},{'NVZ_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Cust.Name',.T.},{'Nome do Cliente',.T.},{'Nombre del cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANVZDESC(' + DUPLAS  + 'NVZ_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANVZDESC("NVZ_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'16',.T.},{'NVZ_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod. Causa',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo de la Causa',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'17',.T.},{'NVZ_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título caso',.T.},{'Título caso',.T.},{'Case Title',.T.},{'Título do caso',.T.},{'Título del caso',.T.},{'Case Title',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANVZDESC(' + DUPLAS  + 'NVZ_DCASO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANVZDESC("NVZ_DCASO")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'18',.T.},{'NVZ_CTPDSP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Tipo Des',.T.},{'Cod Tipo Gas',.T.},{'Exp Type Cd',.T.},{'Código Tipo de Despesa',.T.},{'Codigo Tipo de Gasto',.T.},{'Expense Type Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'19',.T.},{'NVZ_DTPDSP',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tp Desp',.T.},{'Desc Tp Gast',.T.},{'Exp.Tp.Desc.',.T.},{'Descrição Tipo Despesa',.T.},{'Descripcion Tipo Gasto',.T.},{'Expense Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANVZDESC(' + DUPLAS  + 'NVZ_DTPDSP' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANVZDESC("NVZ_DTPDSP")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'20',.T.},{'NVZ_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd',.T.},{'Código da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'21',.T.},{'NVZ_DMOEDA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Símb Moeda',.T.},{'Simb Moneda',.T.},{'Currency Sym',.T.},{'Símbolo da moeda',.T.},{'Simbolo de la moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANVZDESC(' + DUPLAS  + 'NVZ_DMOEDA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANVZDESC("NVZ_DMOEDA")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVZ',.T.},{'22',.T.},{'NVZ_VALORD',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'Exp.Value',.T.},{'Valor da Despesa',.T.},{'Valor del Gasto',.T.},{'Expense Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1] /*+x[nPosCpo][1] */ < y[nPosArq][1]+y[nPosOrd][1] /*+y[nPosCpo][1]*/ } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				" por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq][1] $ cAlias )
		cAlias += aSX3[nI][nPosArq][1] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq][1] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo][1], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq][1] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq][1]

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
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )

			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		AutoGrLog( "Criado campo " + aSX3[nI][nPosCpo][1] )

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" + ;
					AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF + ;
					"   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF )
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			If aSX3[nI][nJ][2]
				If  aEstrut[nJ][2] > 0 .AND. ;
					PadR( StrTran( AllToChar( SX3->( FieldGet( aEstrut[nJ][2] ) ) ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1]                     ), " ", "" ), 250 ) .AND. ;
					( AllTrim( aEstrut[nJ][1] ) <>  'X3_RELACAO' .OR. ( AllTrim( aEstrut[nJ][1] ) == 'X3_RELACAO' .AND. Empty( SX3->( FieldGet( aEstrut[nJ][2] ) ) ) ) ) .AND. ;
					( AllTrim( aEstrut[nJ][1] ) <>  'X3_WHEN'    .OR. ( AllTrim( aEstrut[nJ][1] ) == 'X3_WHEN'    .AND. Empty( SX3->( FieldGet( aEstrut[nJ][2] ) ) ) ) ) .AND. ;
					!AllTrim( aEstrut[nJ][1] ) == "X3_ORDEM"

					AutoGrLog( "Alterado campo " + aSX3[nI][nPosCpo][1] + CRLF + ;
					"   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF + ;
					"            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF )

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
					MsUnLock()
				EndIf
			EndIf
		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SIX" + CRLF )

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

aAdd( aSIX, {'NV0','1','NV0_FILIAL+NV0_CCLIEN+NV0_CLOJA+NV0_CCASO+NV0_CPART+NV0_AMINI+NV0_AMFIM','Cód cliente + Cód loja + Cód caso + Cód particip + Ano-Mês Ini + Ano-M','Cod Cliente + Cod tienda + Cod caso + Cod particip + Ano-Mes Ini + Ano','Client Code + Store Code + Case Code + Employee Cd + St Year-Mon + End','S','','','S'} )
aAdd( aSIX, {'NV0','2','NV0_FILIAL+NV0_CCLIEN+NV0_CLOJA+NV0_CCASO','Cód cliente + Cód loja + Cód caso','Cod Cliente + Cod tienda + Cod caso','Client Code + Store Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NV0','3','NV0_FILIAL+NV0_CCLIEN+NV0_CLOJA+NV0_CCASO+NV0_COD','Cód cliente + Cód loja + Cód caso + Código','Cod Cliente + Cod tienda + Cod caso + Codigo','Client Code + Store Code + Case Code + Code','S','','','N'} )
aAdd( aSIX, {'NV0','4','NV0_FILIAL+NV0_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NV1','1','NV1_FILIAL+NV1_CCLIEN+NV1_CLOJA+NV1_CCASO+NV1_CCAT','Cód cliente + Cód loja + Cód caso + Cód categ','Cod cliente + Cod tienda + Cod caso + Cod categ','Custom.Code + Store Code + Case Code + Categ.Code','S','','','S'} )
aAdd( aSIX, {'NV1','2','NV1_FILIAL+NV1_CCLIEN+NV1_CLOJA+NV1_CCASO','Cód cliente + Cód loja + Cód caso','Cod cliente + Cod tienda + Cod caso','Custom.Code + Store Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NV1','3','NV1_FILIAL+NV1_CCLIEN+NV1_CLOJA+NV1_CCASO+NV1_COD','Cód cliente + Cód loja + Cód caso + Código','Cod cliente + Cod tienda + Cod caso + Codigo','Custom.Code + Store Code + Case Code + Code','S','','','N'} )
aAdd( aSIX, {'NV2','1','NV2_FILIAL+NV2_CCLIEN+NV2_CLOJA+NV2_CPART+NV2_CCASO','Cód cliente + Cód loja + Cód part + Cód caso','Cod cliente + Cod tienda + Cod part + Cod caso','Client Code + Store Code + Part. Code + Case Code','S','','','S'} )
aAdd( aSIX, {'NV2','2','NV2_FILIAL+NV2_CCLIEN+NV2_CLOJA+NV2_CCASO','Cód cliente + Cód loja + Cód caso','Cod cliente + Cod tienda + Cod caso','Client Code + Store Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NV2','3','NV2_FILIAL+NV2_CCLIEN+NV2_CLOJA+NV2_CCASO+NV2_COD','Cód cliente + Cód loja + Cód caso + código','Cod cliente + Cod tienda + Cod caso + codigo','Client Code + Store Code + Case Code + Code','S','','','N'} )
aAdd( aSIX, {'NV3','1','NV3_FILIAL+NV3_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NV3','2','NV3_FILIAL+NV3_CAJURI+NV3_CODLAN+NV3_TIPOL+NV3_TIPOM+NV3_LA','Cod Ass Jur + Cod Movim + Tipo Lan + Tipo Mov + Contabiliza?','Cod As Jur + Cod Movim + Tipo Asto + Tipo Mov + Contabiliza','L. Mat. Code + Trans Code + Entry Type + Trans Type + Account?','S','','','N'} )
aAdd( aSIX, {'NV3','3','NV3_FILIAL+DTOS(NV3_DATA)+NV3_CAJURI+NV3_CODLAN','Data Movim + Cod Ass Jur + Cod Movim','Fecha Mov + Cod As Jur + Cod Movim','Trans. Date + L. Mat. Code + Trans Code','S','','','N'} )
aAdd( aSIX, {'NV3','4','NV3_FILIAL+NV3_PEDIDO','Ped. Compra','Ped. Compra','Purchase Ord','S','','','S'} )
aAdd( aSIX, {'NV3','5','NV3_FILIAL+NV3_CAJURI+NV3_CODLAN+NV3_TIPOM+NV3_TIPOL','Cod Ass Jur + Cod Movim + Tipo Mov + Tipo Lan','Cod As Jur + Cod Movim + Tipo Mov + Tipo Asto','L. Mat. Code + Trans Code + Trans Type + Entry Type','S','','','S'} )
aAdd( aSIX, {'NV4','1','NV4_FILIAL+NV4_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NV4','2','NV4_FILIAL+NV4_CCLIEN+NV4_CLOJA+NV4_CCASO+NV4_CPREFT','Cod Cliente + Cod Loja + Cod Caso + Cod Pre-Fat','Cod.Cliente + Cod.Tienda + Cod Caso + Cod Fact-Pre','Cust.Code + Unit Code + Case Cod. + Pre Inv.Code','S','','','N'} )
aAdd( aSIX, {'NV4','3','NV4_FILIAL+NV4_CCASO','Cod Caso','Cod Caso','Case Cod.','S','','','S'} )
aAdd( aSIX, {'NV4','4','NV4_FILIAL+NV4_CGRUPO+NV4_CCLIEN+NV4_CLOJA','Cod Grupo + Cod Cliente + Cod Loja','Cod Grupo + Cod.Cliente + Cod.Tienda','Grp.Code + Cust.Code + Unit Code','S','','','S'} )
aAdd( aSIX, {'NV4','5','NV4_FILIAL+NV4_CPREFT','Cod Pre-Fat','Cod Fact-Pre','Pre Inv.Code','S','','','N'} )
aAdd( aSIX, {'NV4','6','NV4_FILIAL+NV4_CLOTE','Codigo Lote','Codigo Lote','Lot Code','S','','','N'} )
aAdd( aSIX, {'NV5','1','NV5_FILIAL+NV5_CPART+NV5_TIPO+NV5_VALOR','Cod Part + Tipo Pref + Valor Pref','Cod Part + Tipo Pref + Valor Pref','Part. Code + Pref. Type + Pref. Value','S','','','S'} )
aAdd( aSIX, {'NV5','2','NV5_FILIAL+NV5_TIPO','Tipo Pref','Tipo Pref','Pref. Type','S','','','S'} )
aAdd( aSIX, {'NV5','3','NV5_FILIAL+NV5_VALOR','Valor Pref','Valor Pref','Pref. Value','S','','','S'} )
aAdd( aSIX, {'NV6','1','NV6_FILIAL+NV6_CCLIEN+NV6_LOJA+NV6_ROTINA','Cód. Cliente + Loja + Rotina','Cod. Cliente + Tienda + Rutina','Costumer Cd + Store + Routine','S','','','S'} )
aAdd( aSIX, {'NV6','2','NV6_FILIAL+NV6_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NV7','1','NV7_FILIAL+NV7_CODIGO','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NV7','2','NV7_FILIAL+NV7_CINTJU','Cód. Int Jur','Cod. Int Jur','Legal Int Cd','S','','','N'} )
aAdd( aSIX, {'NV8','1','NV8_FILIAL+NV8_CADBAS+NV8_CAMPO','Cód Cadastro + Campo','Cod Archivo + Campo','File Code + Field','S','','','N'} )
aAdd( aSIX, {'NV9','1','NV9_FILIAL+NV9_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NV9','2','NV9_FILIAL+NV9_ROTINA','Rotina','Rutina','Routine','S','','','N'} )
aAdd( aSIX, {'NVA','1','NVA_FILIAL+NVA_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NVA','2','NVA_FILIAL+NVA_CPESQ+NVA_TIPO','Cód Pesquisa + Tipo','Cod.Busqueda + Tipo','Search Code + Type','S','','','N'} )
aAdd( aSIX, {'NVB','1','NVB_FILIAL+NVB_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NVB','2','NVB_FILIAL+NVB_TABELA','Tabela','Tabla','Table','S','','','N'} )
aAdd( aSIX, {'NVB','3','NVB_FILIAL+NVB_CPESQ','Codigo Pesq','Cod. Busq.','Search Code','S','','','N'} )
aAdd( aSIX, {'NVC','1','NVC_FILIAL+NVC_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NVD','1','NVD_FILIAL+NVD_CTIPOF+NVD_CTFPAD','Cód Tipo Fu + Cód Mod Fw','Cod Tipo Fu + Cod Mod Fw','Fw.Tp.Cod. + Fw.Mod.Cod.','S','','','S'} )
aAdd( aSIX, {'NVD','2','NVD_FILIAL+NVD_CTIPOF','Cód Tipo Fu','Cod Tipo Fu','Fw.Tp.Cod.','S','','','N'} )
aAdd( aSIX, {'NVE','1','NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS+NVE_SITUAC','Cód cliente + Cód loja + Núm caso + Situação','Cod cliente + Cod tienda + Nº caso + Situacion','Customer cd + Store code + Case num. + Status','S','','','S'} )
aAdd( aSIX, {'NVE','2','NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS+NVE_TITULO','Cód cliente + Cód loja + Núm caso + Título','Cod cliente + Cod tienda + Nº caso + Titulo','Customer cd + Store code + Case num. + Bill','S','','','S'} )
aAdd( aSIX, {'NVE','3','NVE_FILIAL+NVE_NUMCAS+NVE_SITUAC','Núm caso + Situação','Nº caso + Situacion','Case num. + Status','S','','','S'} )
aAdd( aSIX, {'NVE','4','NVE_FILIAL+NVE_TITULO','Título','Titulo','Bill','S','','','S'} )
aAdd( aSIX, {'NVE','5','NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS+NVE_ENCHON','Cód cliente + Cód loja + Núm caso + Enc honor','Cod cliente + Cod tienda + Nº caso + Cierre honor','Customer cd + Store code + Case num. + Fee Clos.','S','','','N'} )
aAdd( aSIX, {'NVE','6','NVE_FILIAL+NVE_CCASNV+NVE_CCLINV+NVE_CLJNV','Cód Caso Nov + Cód Cli Novo + Cód Loja Nov','Cod Caso Nue + Cod Cli Nuev + Cod Tda. Nuv','N.case Code + N.Cust.Code + N.Unit Code','S','','','S'} )
aAdd( aSIX, {'NVE','7','NVE_FILIAL+NVE_CGRPCL+NVE_CCLIEN+NVE_LCLIEN','Cód grp cli + Cód cliente + Cód loja','Cod grp cli + Cod cliente + Cod tienda','Cust.G.Code + Customer cd + Store code','S','','','S'} )
aAdd( aSIX, {'NVF','1','NVF_FILIAL+NVF_CCLIEN+NVF_CLOJA+NVF_NUMCAS+NVF_CPART+NVF_CTIPO+NVF_AMINI','Cód cliente + Loja cliente + Cód caso + Cód part + Cód tipo ori + Ano','Cod cliente + Tienda clien + Cod caso + Cod part + Cod tipo ori + Ano','Client Code + Client Store + Case Code + Employee Cd + Orig Tp Code +','S','','','S'} )
aAdd( aSIX, {'NVF','2','NVF_FILIAL+NVF_CCLIEN+NVF_CLOJA+NVF_NUMCAS+NVF_COD','Cód cliente + Loja cliente + Cód caso + Código','Cod cliente + Tienda clien + Cod caso + Codigo','Client Code + Client Store + Case Code + Code','S','','','S'} )
/*
aAdd( aSIX, {'NVG','1','NVG_FILIAL+NVG_CPESQ+NVG_CCAMPO','Cód Pesquisa + Cod. Campo','Cod.Busqueda + Cod. Campo','Search Code + Field Code','S','','','N'} )
aAdd( aSIX, {'NVG','2','NVG_FILIAL+NVG_COD+NVG_CPESQ+NVG_CCAMPO','Codigo + Cód Pesquisa + Cod. Campo','Codigo + Cod.Busqueda + Cod. Campo','Code + Search Code + Field Code','S','','','N'} )
aAdd( aSIX, {'NVG','3','NVG_FILIAL+NVG_COD+NVG_DESC+NVG_CCAMPO','Codigo + Descricao + Cod. Campo','Codigo + Descripcion + Cod. Campo','Code + Description + Field Code','S','','','N'} )
aAdd( aSIX, {'NVG','4','NVG_FILIAL+NVG_CPESQ+NVG_COD','Cód Pesquisa + Codigo','Cod.Busqueda + Codigo','Search Code + Code','S','','','N'} )
aAdd( aSIX, {'NVG','5','NVG_FILIAL+NVG_DESC','Descricao','Descripcion','Description','S','','','N'} )
aAdd( aSIX, {'NVH','1','NVH_FILIAL+NVH_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NVH','2','NVH_FILIAL+NVH_DESC+NVH_TPPESQ','Descricao + Tipo Pesq','Descripcion + Tipo Invest','Description + Search Type','S','','','N'} )
aAdd( aSIX, {'NVH','3','NVH_FILIAL+NVH_CAMPO+NVH_TPPESQ','Nome Campo + Tipo Pesq','Nombre Campo + Tipo Invest','Field Name + Search Type','S','','','S'} )
*/
aAdd( aSIX, {'NVI','1','NVI_FILIAL+NVI_CAREA','Cód Área','Cod Area','Legal Cd','S','','','S'} )
/*
aAdd( aSIX, {'NVJ','1','NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ','Cod Assunto + Cód Pesquisa','Cod Tema + Cod.Busqueda','Subject Code + Search Code','S','','','S'} )
aAdd( aSIX, {'NVJ','2','NVJ_FILIAL+NVJ_CPESQ','Cód Pesquisa','Cod.Busqueda','Search Code','S','','','S'} )
aAdd( aSIX, {'NVK','1','NVK_FILIAL+NVK_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NVK','2','NVK_FILIAL+NVK_CUSER+NVK_CPESQ','Cód Usuário + Cód Pesquisa','Cod Usuario + Cod.Busqueda','User Code + Search Code','S','','','S'} )
aAdd( aSIX, {'NVK','3','NVK_FILIAL+NVK_CPESQ','Cód Pesquisa','Cod.Busqueda','Search Code','S','','','S'} )
aAdd( aSIX, {'NVK','4','NVK_FILIAL+NVK_CCORR+NVK_CLOJA','Cód Corresp + Loja Corresp','Cód Corresp + Tienda Corre','Rel.Code + Rel.Unit','S','','','S'} )
*/
aAdd( aSIX, {'NVL','1','NVL_FILIAL+NVL_CODCON+NVL_CTIPOA','Cod. Config + Cód Tipo Ass','Cod. Config + Cód Tipo Asi','ConfigCode + SubjTypeCode','S','','','N'} )
aAdd( aSIX, {'NVM','1','NVM_FILIAL+NVM_CPART+NVM_AMINI+NVM_CC','Cód Particip + Ano-Mês Inic + Centro Custo','Cod Particip + Ano-Mes Inic + Centro Costo','Employee Cod + Ini.Yr-Month + Cost Center','S','','','S'} )
aAdd( aSIX, {'NVN','1','NVN_FILIAL+NVN_CCONTR','Cód.Contrato','Cod.Contrato','Contract Cd.','S','','NVNCONTRAT','N'} )
aAdd( aSIX, {'NVN','2','NVN_FILIAL+NVN_COD+NVN_CCONTR','Código + Cód.Contrato','Codigo + Cod.Contrato','Code + Contract Cd.','S','','','N'} )
aAdd( aSIX, {'NVN','3','NVN_FILIAL+NVN_COD+NVN_CCONTR+NVN_CCONT','Código + Cód.Contrato + NVN_CCO','Codigo + Cod.Contrato + NVN_CCO','Code + Contract Cd. + NVN_CCO','S','','','N'} )
aAdd( aSIX, {'NVN','4','NVN_FILIAL+NVN_CJCONT+NVN_CLIPG+NVN_LOJPG','Cód. Junção + Clie Pagador + Loja Pagador','Cod. Reunion + Cli. Pagador + Tda. Pagador','JunctionCode + PayingCustmr + Payer Store','S','','','S'} )
aAdd( aSIX, {'NVN','5','NVN_FILIAL+NVN_CCONTR+NVN_CLIPG+NVN_LOJPG','Cód.Contrato + Clie Pagador + Loja Pagador','Cod.Contrato + Cli. Pagador + Tda. Pagador','Contract Cd. + PayingCustmr + Payer Store','S','','','S'} )
aAdd( aSIX, {'NVN','6','NVN_FILIAL+NVN_CFATAD+NVN_CLIPG+NVN_LOJPG','Cód Fat Adic + Clie Pagador + Loja Pagador','Cod Fact Ad + Cli. Pagador + Tda. Pagador','Add.Inv.Code + PayingCustmr + Payer Store','S','','','N'} )
aAdd( aSIX, {'NVN','7','NVN_FILIAL+NVN_CPREFT+NVN_CLIPG+NVN_LOJPG','Cód Pré-Fat + Clie Pagador + Loja Pagador','Cod Fact Pre + Cli. Pagador + Tda. Pagador','Pre-Inv Code + PayingCustmr + Payer Store','S','','','S'} )
aAdd( aSIX, {'NVO','1','NVO_FILIAL+NVO_CAJUR1+NVO_CAJUR2','Cod Ass Jur + Cod Ass Jur','Cod As Jur + Cod As Jur','Leg.Subj.Cd. + Leg.Subj.Cd.','S','','','S'} )
aAdd( aSIX, {'NVP','1','NVP_FILIAL+NVP_AMINI+NVP_AMFIM+NVP_CTABH','Ano-mês inic + Ano-mês fim + Cód tab hon','Ano-mes inic + Ano-mes fin + Cod tab hon','Start Year-m + End Year-mon + Fee Tb Code','S','','','S'} )
aAdd( aSIX, {'NVQ','1','NVQ_FILIAL+NVQ_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NVQ','2','NVQ_FILIAL+NVQ_ANOMES+NVQ_MODULO','Ano-mês + Módulo','Ano-mes + Modulo','Year-month + Module','S','','','S'} )
aAdd( aSIX, {'NVQ','3','NVQ_FILIAL+NVQ_MODULO+NVQ_ANOMES','Módulo + Ano-mês','Modulo + Ano-mes','Module + Year-month','S','','','S'} )
aAdd( aSIX, {'NVR','1','NVR_FILIAL+NVR_PREFIX+NVR_NUM+NVR_PARCEL+NVR_TIPO+NVR_FORNEC+NVR_LOJA','Prefixo + Numero + Parcela + Tipo + Fornecedor + Loja','Prefijo + Numero + Cuota + Tipo + Proveedor + Tienda','Prefix + Number + Installment + Type + Supplier + Store','S','','','S'} )
aAdd( aSIX, {'NVR','2','NVR_FILIAL+NVR_PROCES','Processo','Proceso','Process','S','','','S'} )
aAdd( aSIX, {'NVS','1','NVS_FILIAL','Filial','Sucursal','Branch','S','','','S'} )
aAdd( aSIX, {'NVT','1','NVT_FILIAL+NVT_TABRAT','Rateio','Prorrateo','Apportionmen','S','','','S'} )
aAdd( aSIX, {'NVU','1','NVU_FILIAL+NVU_TABRAT+NVU_SEQ','Rateio + Sequencia','Prorrateo + Secuencia','Proration + Sequence','S','','','S'} )
aAdd( aSIX, {'NVV','1','NVV_FILIAL+NVV_COD+NVV_PARC','Código + Parcela','Codigo + Cuota','Code + Installment','S','','','S'} )
aAdd( aSIX, {'NVV','2','NVV_FILIAL+NVV_CCLIEN+NVV_CLOJA+NVV_PARC','Cód Cliente + Código Loja + Parcela','Cod Cliente + Codigo Tiend + Cuota','Customer Cd. + Store Code + Installment','S','','','S'} )
aAdd( aSIX, {'NVV','3','NVV_FILIAL+NVV_CGRUPO+NVV_CCLIEN+NVV_CLOJA','Cód Grp Cli + Cód Cliente + Código Loja','Cod Grp Cli + Cod Cliente + Codigo Tiend','Cust Grp Cd + Customer Cd. + Store Code','S','','','S'} )
aAdd( aSIX, {'NVV','4','NVV_FILIAL+NVV_CPREFT','Pré Fatura','Fact.Previa','Pro Forma In','S','','','N'} )
aAdd( aSIX, {'NVW','1','NVW_FILIAL+NVW_CODFAD+NVW_CCLIEN+NVW_CLOJA+NVW_CCASO','Fatu Adic + Cód Cliente + Cód Loja + Cód Caso','Fact. Adic + Cod Cliente + Cod Tienda + Cod Causa','Add Inv + Cust Cd + Store Cd + Case Cd','S','','','S'} )
aAdd( aSIX, {'NVX','1','NVX_FILIAL+NVX_TABELA+NVX_FUNCAO','Tabela + Função','Tabla + Funcion','Table + Function','S','','','S'} )
aAdd( aSIX, {'NVY','1','NVY_FILIAL+NVY_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NVY','2','NVY_FILIAL+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO+NVY_CPREFT','Cod Cliente + Cod Loja + Cód Caso + Cod Pre-Fat','Cod Cliente + Cod Tienda + Cod. Causa + Cod Fact.Pre','Custm.Code + Unit Code + Case Code + Pre Inv.Code','S','','','N'} )
aAdd( aSIX, {'NVY','3','NVY_FILIAL+NVY_CODPAI+NVY_COD','Cod Pai Desp + Codigo','Cod Prin. GA + Codigo','Exp.Main Cd + Code','S','','','N'} )
aAdd( aSIX, {'NVY','4','NVY_FILIAL+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO+DTOS(NVY_DATA)+NVY_CTPDSP+NVY_COBRAR+NVY_SITUAC','Cod Cliente + Cod Loja + Cód Caso + Data + Cod Tp Desp + Cobrar? + Sit','Cod Cliente + Cod Tienda + Cod. Causa + Fecha + Cod Tp Gast + ¿Cobrar?','Custm.Code + Unit Code + Case Code + Date + Exp.Tp.Code + Collect + St','S','','','S'} )
aAdd( aSIX, {'NVY','5','NVY_FILIAL+NVY_CPREFT+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO+NVY_COBRAR+NVY_SITUAC','Cod Pre-Fat + Cod Cliente + Cod Loja + Cód Caso + Cobrar? + Situacao','Cod Fact.Pre + Cod Cliente + Cod Tienda + Cod. Causa + ¿Cobrar? + Situ','Pre Inv.Code + Custm.Code + Unit Code + Case Code + Collect + Status','S','','','S'} )
aAdd( aSIX, {'NVY','6','NVY_FILIAL+NVY_CCASO','Cód Caso','Cod. Causa','Case Code','S','','','S'} )
aAdd( aSIX, {'NVY','7','NVY_FILIAL+NVY_CGRUPO+NVY_CCLIEN+NVY_CLOJA','Cód Grupo + Cod Cliente + Cod Loja','Cod Grupo + Cod Cliente + Cod Tienda','Group Code + Custm.Code + Unit Code','S','','','S'} )
aAdd( aSIX, {'NVZ','1','NVZ_FILIAL+NVZ_CDESP+NVZ_SITUAC+NVZ_PRECNF+NVZ_CFATUR+NVZ_CESCR+NVZ_CWO','Cód. Despesa + Situação + Cód Pré-Fat + Cód Fatura + Cód Escrit + Cód','Cod. Gasto + Situacion + Cod Fact Pre + Cod Factura + Cod Oficina + Co','Expense Cd + Status + Pre-Inv Cd + Invoice Code + Office Code + WO Cod','S','','','N'} )
aAdd( aSIX, {'NVZ','2','NVZ_FILIAL+NVZ_CDESP','Cód. Despesa','Cod. Gasto','Expense Cd','S','','','N'} )
aAdd( aSIX, {'NVZ','3','NVZ_FILIAL+NVZ_CDESP+NVZ_SITUAC','Cód. Despesa + Situação','Cod. Gasto + Situacion','Expense Cd + Status','S','','','N'} )
aAdd( aSIX, {'NVZ','4','NVZ_FILIAL+NVZ_SITUAC+NVZ_PRECNF','Situação + Cód Pré-Fat','Situacion + Cod Fact Pre','Status + Pre-Inv Cd','S','','','N'} )
aAdd( aSIX, {'NVZ','5','NVZ_FILIAL+NVZ_SITUAC+NVZ_CFATUR+NVZ_CESCR','Situação + Cód Fatura + Cód Escrit','Situacion + Cod Factura + Cod Oficina','Status + Invoice Code + Office Code','S','','','N'} )
aAdd( aSIX, {'NVZ','6','NVZ_FILIAL+NVZ_SITUAC+NVZ_CWO','Situação + Cód WO','Situacion + Cod WO','Status + WO Code','S','','','N'} )
aAdd( aSIX, {'NVZ','7','NVZ_FILIAL+NVZ_SITUAC+NVZ_CODUSR+NVZ_CANC+NVZ_CDESP','Situação + Cód Usuario + Cancelada? + Cód. Despesa','Situacion + Cod Usuario + ¿Anulada? + Cod. Gasto','Status + User Code + Cancelled + Expense Cd','S','','','N'} )
aAdd( aSIX, {'NVZ','8','NVZ_FILIAL+NVZ_CWO','Cód WO','Cod WO','WO Code','S','','','N'} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		AutoGrLog( "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			AutoGrLog( "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
			lDelInd := .T. // Se for alteração precisa apagar o indice do banco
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

	oProcess:IncRegua2( "Atualizando índices..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7()
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

AutoGrLog( "Ínicio da Atualização" + " SX7" + CRLF )

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

aAdd( aSX7, {'NV0_CCAT','001','NRN->NRN_DESC','NV0_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NV0_CCAT','S',''} )
aAdd( aSX7, {'NV0_CPART','001','RD0->RD0_NOME','NV0_DPART','P','S','RD0',1,'xFilial("RD0")+M->NV0_CPART','S',''} )
aAdd( aSX7, {'NV0_CPART','002',"JURA070VL0('NV0')",'NV0_VALOR1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV0_CPART','003','J70GATDCAT("NV0")','NV0_DCAT1','p','N','',0,'','S',''} )
aAdd( aSX7, {'NV0_EXCCAT','001','J70VLRAJUST("NV0")','NV0_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV0_REGRA','001','J70VLRAJUST("NV0")','NV0_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV0_REGRA','002','0','NV0_CCAT','P','N','',0,'','S','M->NV0_REGRA <> "4"'} )
aAdd( aSX7, {'NV0_REGRA','003','""','NV0_DCAT','P','N','',0,'','S','M->NV0_REGRA <> "4"'} )
aAdd( aSX7, {'NV0_SIGLA','001','""','NV0_DPART','P','N','',0,'','S','EMPTY(M->NV0_SIGLA)'} )
aAdd( aSX7, {'NV0_SIGLA','002','RD0->RD0_CODIGO','NV0_CPART','P','S','RD0',9,'xFilial("RD0")+M->NV0_SIGLA','S','!EMPTY(M->NV0_SIGLA)'} )
aAdd( aSX7, {'NV0_SIGLA','003','RD0->RD0_NOME','NV0_DPART','P','S','RD0',9,'xFilial("RD0")+M->NV0_SIGLA','S','!EMPTY(M->NV0_SIGLA)'} )
aAdd( aSX7, {'NV0_SIGLA','004','""','NV0_DCAT1','P','N','',0,'','S','EMPTY(M->NV0_SIGLA)'} )
aAdd( aSX7, {'NV0_SIGLA','005','""','NV0_VALOR1','P','N','',0,'','S','EMPTY(M->NV0_SIGLA)'} )
aAdd( aSX7, {'NV0_VALOR2','001','J70VLRAJUST("NV0")','NV0_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV1_CCAT','001','NRN->NRN_DESC','NV1_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NV1_CCAT','S',''} )
aAdd( aSX7, {'NV1_CCAT','002',"JURA070VL0('NV1')",'NV1_VALOR1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV1_REGRA','001','J70AtuCateg(,"NV2"), J70VLRAJUST("NV1")','NV1_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV1_VALOR2','001','J70AtuCateg(,"NV2"), J70VLRAJUST("NV1")','NV1_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV2_CCAT','001','NRN->NRN_DESC','NV2_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NV2_CCAT','S',''} )
aAdd( aSX7, {'NV2_CCAT','002','J70VLRAJUST("NV2")','NV2_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV2_CPART','001','RD0->RD0_NOME','NV2_DPART','P','S','RD0',1,'xFilial("RD0")+M->NV2_CPART','S',''} )
aAdd( aSX7, {'NV2_CPART','002',"JURA070VL0('NV2')",'NV2_VALOR1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV2_CPART','003','J70GATDCAT("NV2")','NV2_DCAT1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV2_REGRA','001','J70VLRAJUST("NV2")','NV2_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV2_REGRA','002','0','NV2_CCAT','P','N','',0,'','S','M->NV2_REGRA <> "4"'} )
aAdd( aSX7, {'NV2_REGRA','003','""','NV2_DCAT','P','N','',0,'','S','M->NV2_REGRA <> "4"'} )
aAdd( aSX7, {'NV2_SIGLA','001','""','NV2_DPART','P','N','',0,'','S','EMPTY(M->NV2_SIGLA)'} )
aAdd( aSX7, {'NV2_SIGLA','002','RD0->RD0_CODIGO','NV2_CPART','P','S','RD0',9,'xFilial("RD0")+M->NV2_SIGLA','S','!EMPTY(M->NV2_SIGLA)'} )
aAdd( aSX7, {'NV2_SIGLA','003','RD0->RD0_NOME','NV2_DPART','P','S','RD0',9,'xFilial("RD0")+M->NV2_SIGLA','S','!EMPTY(M->NV2_SIGLA)'} )
aAdd( aSX7, {'NV2_SIGLA','004','""','NV2_DCAT1','P','N','',0,'','S','EMPTY(M->NV2_SIGLA)'} )
aAdd( aSX7, {'NV2_SIGLA','005','""','NV2_VALOR1','P','N','',0,'','S','EMPTY(M->NV2_SIGLA)'} )
aAdd( aSX7, {'NV2_SIGLA','006',"JURA070VL0('NV2')",'NV2_VALOR1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV2_SIGLA','007','J70GATDCAT("NV2")','NV2_DCAT1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV2_VALOR2','001','J70VLRAJUST("NV2")','NV2_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CCLIEN','001','""','NV4_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CCLIEN','002','""','NV4_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CGRUPO','001','""','NV4_CCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CGRUPO','002','""','NV4_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CGRUPO','003','""','NV4_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CGRUPO','004','""','NV4_CCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CGRUPO','005','""','NV4_DCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CMOED','001','CTO->CTO_SIMB','NV4_DMOED','P','S','CTO',1,'XFILIAL("CTO")+M->NV4_CMOED','S',''} )
aAdd( aSX7, {'NV4_CMOEH','001','CTO->CTO_SIMB','NV4_DMOEH','P','S','CTO',1,'XFILIAL("CTO")+M->NV4_CMOEH','S',''} )
aAdd( aSX7, {'NV4_CONC','001','JA027Gat()','NV4_DTCONC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_CPART','001','RD0->RD0_NOME','NV4_DPART','P','S','RD0',1,'xFilial("RD0")+M->NV4_CPART','S',''} )
aAdd( aSX7, {'NV4_DTLANC','001','JA027ATLAM()','NV4_ANOMES','P','N','',0,'','S',''} )
aAdd( aSX7, {'NV4_SIGLA','001','""','NV4_DPART','P','N','',0,'','S','EMPTY(M->NV4_SIGLA)'} )
aAdd( aSX7, {'NV4_SIGLA','002','RD0->RD0_CODIGO','NV4_CPART','P','S','RD0',9,'xFilial("RD0")+M->NV4_SIGLA','S','!EMPTY(M->NV4_SIGLA)'} )
aAdd( aSX7, {'NV4_SIGLA','003','RD0->RD0_NOME','NV4_DPART','P','S','RD0',9,'xFilial("RD0")+M->NV4_SIGLA','S',''} )
aAdd( aSX7, {'NV5_CPART','001','RD0->RD0_NOME','NV5_DPART','P','S','RD0',1,"xFilial('RD0')+M->NV5_CPART",'S',''} )
aAdd( aSX7, {'NVA_CPESQ','001','NVG->NVG_TPPESQ','NVA_TIPO','P','S','NVG',1,"xFilial('NVG') + M->NVA_CPESQ",'S',''} )
aAdd( aSX7, {'NVA_CPESQ','002','NVG->NVG_DESC','NVA_PESQ','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVB_TABELA','001',"InfoSX2( M->NVB_TABELA, 'X2_NOME' )",'NVB_DTABEL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVC_VALOR','001','JA116GatD()','NVC_DESC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVD_CTFPAD','001','NRT->NRT_TIPOGF','NVD_TIPOGF','P','S','NRT',1,"xFilial('NRT')+M->NVD_CTFPAD",'S',''} )
aAdd( aSX7, {'NVD_CTFPAD','002','NRT->NRT_DATAT','NVD_DATAT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVD_CTFPAD','003','GETADVFVAL(' + SIMPLES + 'NQS' + SIMPLES + ',' + SIMPLES + 'NQS_DESC' + SIMPLES + ',XFILIAL(' + SIMPLES + 'NQS' + SIMPLES + ')+NRT->NRT_CTIPOF,1,' + DUPLAS  + '' + DUPLAS  + ')','NVD_DTIPOF','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_CAREAJ','001','NRB->NRB_DESC','NVE_DAREAJ','P','S','NRB',1,'xFilial("NRB")+M->NVE_CAREAJ','S',''} )
aAdd( aSX7, {'NVE_CAREAJ','002',"Space(TamSx3('NVE_CSUBAR')[1])",'NVE_CSUBAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_CAREAJ','003',"Space(TamSx3('NVE_DSUBAR')[1])",'NVE_DSUBAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_CCLIEN','001',"Space(TamSx3('NVE_LCLIEN')[1])",'NVE_LCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_CCLIEN','002',"Space(TamSx3('NVE_DCLIEN')[1])",'NVE_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_CCLIEN','003',"Space(TamSx3('NVE_NUMCAS')[1])",'NVE_NUMCAS','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_CCLIEN','004','SA1->A1_NOME','NVE_DCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NVE_CCLIEN','S',''} )
aAdd( aSX7, {'NVE_CESCRI','001','NS7->NS7_NOME','NVE_DESCRI','P','S','NS7',1,'xFilial("NS7")+M->NVE_CESCRI','S',''} )
aAdd( aSX7, {'NVE_CGRPCL','001','ACY->ACY_DESCRI','NVE_DGRPCL','P','S','ACY',1,'xFilial("ACY")+M->NVE_CGRPCL','S',''} )
aAdd( aSX7, {'NVE_CIDIO','001','NR1->NR1_DESC','NVE_DIDIO','P','S','NR1',1,'xFilial("NR1")+M->NVE_CIDIO','S',''} )
aAdd( aSX7, {'NVE_CPART1','001','RD0->RD0_NOME','NVE_DPART1','P','S','RD0',1,'xFilial("RD0")+M->NVE_CPART1','S',''} )
aAdd( aSX7, {'NVE_CPART1','002','RD0->RD0_SIGLA','NVE_SIGLA1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_CPART2','001','RD0->RD0_NOME','NVE_DPART2','P','S','RD0',1,'xFilial("RD0")+M->NVE_CPART2','S',''} )
aAdd( aSX7, {'NVE_CPART3','001','RD0->RD0_NOME','NVE_DPART3','P','S','RD0',1,'XFILIAL("RD0")+M->NVE_CPART3','S',''} )
aAdd( aSX7, {'NVE_CPART4','001','RD0->RD0_NOME','NVE_DPART4','P','S','RD0',1,'XFILIAL("RD0")+M->NVE_CPART4','S',''} )
aAdd( aSX7, {'NVE_CSUBAR','001','NRL->NRL_DESC','NVE_DSUBAR','P','S','NRL',1,'xFilial("NRL")+M->NVE_CSUBAR','S',''} )
aAdd( aSX7, {'NVE_CTABH','001','NRF->NRF_DESC','NVE_DTABH','P','S','NRF',1,'xFilial("NRF")+M->NVE_CTABH','S',''} )
aAdd( aSX7, {'NVE_CTABS','001','NRE->NRE_DESC','NVE_DTABS','P','S','NRE',1,'xFilial("NRE")+M->NVE_CTABS','S',''} )
aAdd( aSX7, {'NVE_LCLIEN','001','JA070NUMER()','NVE_NUMCAS','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_LCLIEN','002','JA070SUGES()','NVE_CTABH','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_LCLIEN','003','SA1->A1_NOME','NVE_DCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NVE_CCLIEN+M->NVE_LCLIEN','S',''} )
aAdd( aSX7, {'NVE_SIGLA1','001','""','NVE_DPART1','P','N','',0,'xFilial("RD0")+M->NVE_SIGLA1','S','EMPTY(M->NVE_SIGLA1)'} )
aAdd( aSX7, {'NVE_SIGLA1','002','RD0->RD0_CODIGO','NVE_CPART1','P','S','RD0',9,'xFilial("RD0")+M->NVE_SIGLA1','S','!EMPTY(M->NVE_SIGLA1)'} )
aAdd( aSX7, {'NVE_SIGLA1','003','RD0->RD0_NOME','NVE_DPART1','P','S','RD0',9,'xFilial("RD0")+M->NVE_SIGLA1','S','!EMPTY(M->NVE_SIGLA1)'} )
aAdd( aSX7, {'NVE_SIGLA2','001','""','NVE_DPART2','P','N','',0,'','S','EMPTY(M->NVE_SIGLA2)'} )
aAdd( aSX7, {'NVE_SIGLA2','002','RD0->RD0_CODIGO','NVE_CPART2','P','S','RD0',9,'xFilial("RD0")+M->NVE_SIGLA2','S','!EMPTY(M->NVE_SIGLA2)'} )
aAdd( aSX7, {'NVE_SIGLA2','003','RD0->RD0_NOME','NVE_DPART2','P','S','RD0',9,'xFilial("RD0")+M->NVE_SIGLA2','S','!EMPTY(M->NVE_SIGLA2)'} )
aAdd( aSX7, {'NVE_SIGLA3','001','""','NVE_DPART3','P','N','',0,'','S','EMPTY(M->NVE_SIGLA3)'} )
aAdd( aSX7, {'NVE_SIGLA3','002','RD0->RD0_CODIGO','NVE_CPART3','P','S','RD0',9,'xFilial("RD0")+M->NVE_SIGLA3','S','!EMPTY(M->NVE_SIGLA3)'} )
aAdd( aSX7, {'NVE_SIGLA3','003','xFilial("RD0")+M->NVE_SIGLA3','NVE_DPART3','P','S','RD0',9,'xFilial("RD0")+M->NVE_SIGLA3','S','!EMPTY(M->NVE_SIGLA3)'} )
aAdd( aSX7, {'NVE_SIGLA4','001','""','NVE_DPART4','P','N','',0,'','S','EMPTY(M->NVE_SIGLA4)'} )
aAdd( aSX7, {'NVE_SIGLA4','002','RD0->RD0_CODIGO','NVE_CPART4','P','S','RD0',9,'xFilial("RD0")+M->NVE_SIGLA4','S','!EMPTY(M->NVE_SIGLA4)'} )
aAdd( aSX7, {'NVE_SIGLA4','003','RD0->RD0_NOME','NVE_DPART4','P','S','RD0',9,'xFilial("RD0")+M->NVE_SIGLA4','S','!EMPTY(M->NVE_SIGLA4)'} )
aAdd( aSX7, {'NVE_SITUAC','001','JA070DTENC()','NVE_DTENCE','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_SITUAC','002','JA070DTREAB()','NVE_DTREAB','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_SITUAC','003','IF(M->NVE_SITUAC == ' + SIMPLES + '1' + SIMPLES + ',' + DUPLAS  + '' + DUPLAS  + ', NVE->NVE_DETENC)','NVE_DETENC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_SITUAC','004','IIF(M->NVE_SITUAC==' + SIMPLES + '1' + SIMPLES + ',' + DUPLAS  + '' + DUPLAS  + ', NVE->NVE_CPART3)','NVE_CPART3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_SITUAC','005','IIF(M->NVE_SITUAC == ' + SIMPLES + '2' + SIMPLES + ',' + DUPLAS  + '' + DUPLAS  + ', NVE->NVE_DETREA)','NVE_DETREA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_SITUAC','006','IIF(M->NVE_SITUAC == ' + SIMPLES + '2' + SIMPLES + ',' + DUPLAS  + '' + DUPLAS  + ', NVE->NVE_CPART4)','NVE_CPART4','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVE_SITUAC','007','""','NVE_DPART3','P','N','',0,'','S',"M->NVE_SITUAC == '1'"} )
aAdd( aSX7, {'NVE_SITUAC','008','""','NVE_DPART4','P','N','',0,'','S',"M->NVE_SITUAC == '2'"} )
aAdd( aSX7, {'NVE_SITUAC','009','""','NVE_SIGLA3','P','N','',0,'','S',"M->NVE_SITUAC == '1'"} )
aAdd( aSX7, {'NVE_SITUAC','010','""','NVE_SIGLA4','P','N','',0,'','S',"M->NVE_SITUAC == '2'"} )
aAdd( aSX7, {'NVE_TPERCD','001','""','NVE_DESPAD','P','N','',0,'','S','EMPTY(M->NVE_TPERCD)'} )
aAdd( aSX7, {'NVE_TPHORA','001','""','NVE_VLHORA','P','N','',0,'','S','EMPTY(M->NVE_TPHORA)'} )
aAdd( aSX7, {'NVF_CPART','001','RD0->RD0_NOME','NVF_DPART','P','S','RD0',1,'xFilial("RD0")+M->NVF_CPART','S',''} )
aAdd( aSX7, {'NVF_CTIPO','001','NRI->NRI_DESC','NVF_DTIPO','P','S','NRI',1,'xFilial("NRI")+M->NVF_CTIPO','S',''} )
aAdd( aSX7, {'NVF_SIGLA','001','""','NVF_DPART','P','N','',0,'','S','EMPTY(M->NVF_SIGLA)'} )
aAdd( aSX7, {'NVF_SIGLA','002','RD0->RD0_CODIGO','NVF_CPART','P','S','RD0',9,'xFilial("RD0")+M->NVF_SIGLA','S','!EMPTY(M->NVF_SIGLA)'} )
aAdd( aSX7, {'NVF_SIGLA','003','RD0->RD0_NOME','NVF_DPART','P','S','RD0',9,'xFilial("RD0")+M->NVF_SIGLA','S','!EMPTY(M->NVF_SIGLA)'} )
aAdd( aSX7, {'NVI_CAREA','001','NRB->NRB_DESC','NVI_DAREA','P','S','NRB',1,"xFilial('NRB')+M->NVI_CAREA",'S',''} )
/*
aAdd( aSX7, {'NVJ_CASJUR','001','NYB->NYB_DESC','NVJ_DASJUR','P','S','NYB',1,'xFilial("NVG") + M->NVJ_CASJUR','S',''} )
aAdd( aSX7, {'NVJ_CASJUR','002','""','NVJ_DASJUR','P','N','',0,'EMPTY(NVJ_CASJUR)','S','EMPTY(NVJ_CASJUR)'} )
aAdd( aSX7, {'NVJ_CPESQ','001','NVG->NVG_DESC','NVJ_PESQUI','P','S','NVG',1,'xFilial("NVG") + M->NVJ_CPESQ','S',''} )
aAdd( aSX7, {'NVK_CCORR','001','SA2->A2_NOME','NVK_DCORR','P','S','SA2',1,"xFilial('SA2')+FWFLDGET(' NVK_CCORR')+Alltrim(FWFLDGET(' NVK_CLOJA'))",'S',''} )
aAdd( aSX7, {'NVK_CLOJA','001','SA2->A2_NOME','NVK_DCORR','P','S','SA2',1,"xFilial('SA2')+FWFLDGET(' NVK_CCORR')+Alltrim(FWFLDGET(' NVK_CLOJA'))",'S',''} )
aAdd( aSX7, {'NVK_CPESQ','001','NVG->NVG_DESC','NVK_PESQ','P','S','NVG',1,'xFilial("NVG") + M->NVK_CPESQ','S',''} )
aAdd( aSX7, {'NVK_CUSER','001','USRRETNAME(M->NVK_CUSER)','NVK_DUSER','P','N','',0,'','S',''} )
*/

aAdd( aSX7, {'NVL_CTIPOA','001','NYB->NYB_DESC','NVL_DTIPOA','P','S','NYB',1,'XFILIAL("NYB") + M->NVL_CTIPOA','S',''} )
aAdd( aSX7, {'NVM_CC','001','CTT->CTT_DESC01','NVM_DCC','P','S','CTT',1,'xFilial("CTT")+M->NVM_CC','S','!EMPTY(NVM_CC)'} )
aAdd( aSX7, {'NVM_CC','002','NSS->NSS_COD','NVM_COD','P','S','NSS',1,'xFilial(' + SIMPLES + 'NSS' + SIMPLES + ')+FwFldGet(' + DUPLAS  + 'RD0_CODIGO' + DUPLAS  + ')+M->NVM_CC','S',''} )
aAdd( aSX7, {'NVN_CCONT','001','SU5->U5_CONTAT','NVN_DCONT','P','S','SU5',1,"xFilial('SU5')+FwFldGet('NVN_CCONT')",'S',''} )
aAdd( aSX7, {'NVP_CTABH','001','NRF->NRF_DESC','NVP_DTABH','P','S','NRF',1,'xFilial("NRF")+M->NVP_CTABH','S',''} )
aAdd( aSX7, {'NVV_CCLIEN','001','""','NVV_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CCLIEN','002','""','NVV_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CCLIEN','003','""','NVV_PARC','P','N','',0,'','S','EMPTY(M->NVV_CCLIEN)'} )
aAdd( aSX7, {'NVV_CCLIEN','004','""','NVV_CCONTR','P','N','',0,'','S','EMPTY(M->NVV_CCLIEN)'} )
aAdd( aSX7, {'NVV_CCLIEN','005','""','NVV_DCONTR','P','N','',0,'','S','EMPTY(M->NVV_CCLIEN)'} )
aAdd( aSX7, {'NVV_CCONTR','001','NT0->NT0_NOME','NVV_DCONTR','P','S','NT0',1,'xFilial("NT0")+M->NVV_CCONTR','S',''} )
aAdd( aSX7, {'NVV_CCONTR','002','NT0->NT0_CESCR','NVV_CESCR','P','S','NT0',1,'xFilial("NT0")+M->NVV_CCONTR','S',''} )
aAdd( aSX7, {'NVV_CCONTR','003','NS7->NS7_NOME','NVV_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NVV_CESCR','S',''} )
aAdd( aSX7, {'NVV_CCONTR','004','NT0->NT0_CMOE','NVV_CMOE3','P','S','NT0',1,'xFilial("NT0")+M->NVV_CCONTR','S',''} )
aAdd( aSX7, {'NVV_CCONTR','005','CTO->CTO_SIMB','NVV_DMOE3','P','S','CTO',1,'xFilial("CTO")+M->NVV_CMOE3','S',''} )
aAdd( aSX7, {'NVV_CCONTR','006','NT0->NT0_CIDIO','NVV_CIDIO1','P','S','NT0',1,'xFilial("NT0")+M->NVV_CCONTR','S',''} )
aAdd( aSX7, {'NVV_CCONTR','007','NR1->NR1_DESC','NVV_DESCR','P','S','NR1',1,'xFilial("NR1")+M->NVV_CIDIO1','S',''} )
aAdd( aSX7, {'NVV_CCONTR','008','RD0->RD0_SIGLA','NVV_SIGLA1','P','S','RD0',1,'xFilial("RD0")+POSICIONE("NT0", 1, xFilial("NT0")+M->NVV_CCONTR,"NT0_CPART1")','S',''} )
aAdd( aSX7, {'NVV_CCONTR','009','RD0->RD0_CODIGO','NVV_CPART1','P','S','RD0',9,'xFilial("RD0")+M->NVV_SIGLA1','S','J033VldPar()'} )
aAdd( aSX7, {'NVV_CCONTR','010','RD0->RD0_NOME','NVV_DPART1','P','S','RD0',1,'xFilial("RD0")+M->NVV_CPART1','S',''} )
aAdd( aSX7, {'NVV_CESCR','001','NS7->NS7_NOME','NVV_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NVV_CESCR','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','001','ACY->ACY_DESCRI','NVV_DGRUPO','P','S','ACY',1,'xFilial("ACY")+M->NVV_CGRUPO','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','002','""','NVV_CCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','003','""','NVV_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','004','""','NVV_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','005','""','NVV_PARC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','006','""','NVV_CCONTR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','007','""','NVV_DCONTR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','008','""','NVV_CESCR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','009','""','NVV_DESCR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','010','""','NVV_CMOE3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','011','""','NVV_DMOE3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','012','""','NVV_SIGLA1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','013','""','NVV_DPART1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','014','""','NVV_CIDIO1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CGRUPO','015','""','NVV_DIDIO1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CIDIO1','001','NR1->NR1_DESC','NVV_DIDIO1','P','S','NR1',1,'xFilial("NR1")+M->NVV_CIDIO1','S',''} )
aAdd( aSX7, {'NVV_CLOJA','001','SA1->A1_NOME','NVV_DCLIEN','P','S','SA1',1,'xFilial(' + DUPLAS  + 'SA1' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NVV_CCLIEN' + SIMPLES + ')+FWFLDGET(' + SIMPLES + 'NVV_CLOJA' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NVV_CLOJA','002','J033PrxPar(M->NVV_CCLIEN, M->NVV_CLOJA)','NVV_PARC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','003','""','NVV_CCONTR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','004','""','NVV_DGRUPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','005','""','NVV_CESCR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','006','""','NVV_DESCR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','007','""','NVV_CMOE3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','008','""','NVV_DMOE3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','009','""','NVV_SIGLA1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','010','""','NVV_DPART1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','011','""','NVV_CIDIO1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CLOJA','012','""','NVV_DIDIO1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVV_CMOE1','001','CTO->CTO_SIMB','NVV_DMOE1','P','S','CTO',1,'xFilial("CTO")+M->NVV_CMOE1','S',''} )
aAdd( aSX7, {'NVV_CMOE2','001','CTO->CTO_SIMB','NVV_DMOE2','P','S','CTO',1,'xFilial("CTO")+M->NVV_CMOE2','S',''} )
aAdd( aSX7, {'NVV_CMOE3','001','CTO->CTO_SIMB','NVV_DMOE3','P','S','CTO',1,'xFilial("CTO")+M->NVV_CMOE3','S',''} )
aAdd( aSX7, {'NVV_CMOE4','001','CTO->CTO_SIMB','NVV_DMOE4','P','S','CTO',1,'xFilial("CTO")+M->NVV_CMOE4','S',''} )
aAdd( aSX7, {'NVV_CTPFAT','001','NR9->NR9_DESC','NVV_DTPFAT','P','S','NR9',1,'xFilial("NR9")+M->NVV_CTPFAT','S',''} )
aAdd( aSX7, {'NVV_CTPFAT','002','NR9->NR9_DESC','NVV_DESREL','P','S','NR9',1,'xFilial("NR9")+M->NVV_CTPFAT','S','EMPTY(M->NVV_DESREL)'} )
aAdd( aSX7, {'NVV_CTPFAT','003','NR9->NR9_DESC','NVV_DESCRT','P','S','NR9',1,'xFilial("NR9")+M->NVV_CTPFAT','S','EMPTY(M->NVV_DESRET)'} )
aAdd( aSX7, {'NVV_DSPCAS','001','""','NVV_CMOE2','P','N','',0,'','S',"M->NVV_DSPCAS=='1'"} )
aAdd( aSX7, {'NVV_DSPCAS','002','""','NVV_DMOE2','P','N','',0,'','S',"M->NVV_DSPCAS=='1'"} )
aAdd( aSX7, {'NVV_DSPCAS','003','0','NVV_VALORD','P','N','',0,'','S',"M->NVV_DSPCAS=='1'"} )
aAdd( aSX7, {'NVV_SIGLA1','001','""','NVV_DPART1','P','N','',0,'','S','EMPTY(M->NVV_SIGLA1)'} )
aAdd( aSX7, {'NVV_SIGLA1','002','RD0->RD0_CODIGO','NVV_CPART1','P','S','RD0',9,'xFilial("RD0")+M->NVV_SIGLA1','S','!EMPTY(M->NVV_SIGLA1)'} )
aAdd( aSX7, {'NVV_SIGLA1','003','RD0->RD0_NOME','NVV_DPART1','P','S','RD0',9,'xFilial("RD0")+M->NVV_SIGLA1','S','!EMPTY(M->NVV_SIGLA1)'} )
aAdd( aSX7, {'NVW_CCASO','001','NVE->NVE_TITULO','NVW_DCASO','P','S','NVE',1,'xFilial(' + DUPLAS  + 'NVE' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NVW_CCLIEN' + SIMPLES + ')+FWFLDGET(' + SIMPLES + 'NVW_CLOJA' + SIMPLES + ')+FWFLDGET(' + SIMPLES + 'NVW_CCASO' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NVW_CCLIEN','001','""','NVW_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVW_CCLIEN','002','""','NVW_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVW_CCLIEN','003','""','NVW_CCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVW_CCLIEN','004','""','NVW_DCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVW_CLOJA','001','SA1->A1_NOME','NVW_DCLIEN','P','S','SA1',1,'xFilial(' + DUPLAS  + 'SA1' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NVW_CCLIEN' + SIMPLES + ')+FWFLDGET(' + SIMPLES + 'NVW_CLOJA' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NVX_TABELA','001',"InfoSX2( M->NVX_TABELA, 'X2_NOME' )",'NVX_DESC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CCASO','001','JA49VLNVE("NVY_CCASO")','NVY_DCASO','P','n','',0,'','S',''} )
aAdd( aSX7, {'NVY_CCASO','002','JA49CasNam()','NVY_DCLIEN','P','N','',0,'','S','!EMPTY(M->NVY_CCASO)'} )
aAdd( aSX7, {'NVY_CCASO','003','JA49CasGrp()','NVY_CCASO','P','N','',0,'','S','!EMPTY(M->NVY_CCASO)'} )
aAdd( aSX7, {'NVY_CCLIEN','001','""','NVY_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CCLIEN','002','""','NVY_DCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CCLIEN','003','JA49VLSA1("NVY_CCLIEN")','NVY_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CGRUPO','001','JA49VLSA1("NVY_CGRUPO")','NVY_DGRUPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CGRUPO','002','""','NVY_CCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CGRUPO','003','""','NVY_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CGRUPO','004','""','NVY_CCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CGRUPO','005','""','NVY_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CGRUPO','006','""','NVY_DCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CLOJA','001','JA49VLSA1("NVY_CLOJA")','NVY_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CMOEDA','001','CTO->CTO_DESC','NVY_DMOEDA','P','S','CTO',1,'xFilial("CTO")+M->NVY_CMOEDA','S',''} )
aAdd( aSX7, {'NVY_COBRAR','001','""','NVY_OBSCOB','P','n','',0,'','S','M->NVY_COBRAR == "2"'} )
aAdd( aSX7, {'NVY_CPART','001','JA49CPART()','NVY_DPART','P','n','',0,'','S',''} )
aAdd( aSX7, {'NVY_CTPDSP','001','JA49CTPDSP()','NVY_DTPDSP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_CTPDSP','002','NRH->NRH_COBRAR','NVY_TPCOB','P','S','NRH',1,'xFilial("NRH")+M->NVY_CTPDSP','S',''} )
aAdd( aSX7, {'NVY_CTPDSP','003','NVY_DTPDSP','NVY_DESCRI','P','N','',0,'','S','EMPTY(FWFLDGET("NVY_DESCRI"))'} )
aAdd( aSX7, {'NVY_CTPDSP','004','JA49cobrar(.F.)','NVY_COBRAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_DATA','001','JA049AM()','NVY_ANOMES','P','N','',0,'','S',''} )
aAdd( aSX7, {'NVY_SIGLA','001','""','NVY_DPART','P','N','',0,'','S','EMPTY(M->NVY_SIGLA)'} )
aAdd( aSX7, {'NVY_SIGLA','002','RD0->RD0_CODIGO','NVY_CPART','P','S','RD0',9,'xFilial("RD0")+M->NVY_SIGLA','S','!EMPTY(M->NVY_SIGLA)'} )
aAdd( aSX7, {'NVY_SIGLA','003','RD0->RD0_NOME','NVY_DPART','P','S','RD0',9,'xFilial("RD0")+M->NVY_SIGLA','S','!EMPTY(M->NVY_SIGLA)'} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			AutoGrLog( "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] )
		EndIf

		RecLock( "SX7", .T. )
		For nJ := 1 To Len( aSX7[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		If SX3->( dbSeek( SX7->X7_CAMPO ) )
			RecLock( "SX3", .F. )
			SX3->X3_TRIGGER := "S"
			MsUnLock()
		EndIf

	EndIf
	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

RestArea( aAreaSX3 )

AutoGrLog( CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Pastas

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA()
Local aEstrut   := {}
Local aSXA      := {}
Local nI        := 0
Local nJ        := 0
Local lAlterou  := .F.

AutoGrLog( "Ínicio da Atualização" + " SXA" + CRLF )

aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", ;
             "XA_DESCENG", "XA_PROPRI" , "XA_AGRUP"  , "XA_TIPO"     }

aAdd( aSXA, {'NVE','1','Detalhes','Detalles','Details','S','',''} )
aAdd( aSXA, {'NVE','2','Situação','Situacion','Status','S','',''} )
aAdd( aSXA, {'NVE','3','Faturamento','Facturacion','Invoicing','S','',''} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( "SXA" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )

		If SXA->XA_AGRUP == aSXA[nI][7]
			
			RecLock( "SXA", .F. )
			For nJ := 1 To Len( aSXA[nI] )
				If FieldPos( aEstrut[nJ] ) > 0 .AND. Alltrim(AllToChar(SXA->( FieldGet( nJ ) ))) <> Alltrim(AllToChar(aSXA[nI][nJ])) 
					FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
					lAlterou := .T.
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
		EndIf

		If lAlterou
			AutoGrLog( "Foi alterada a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] )
		EndIf

	Else
	
		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
				lAlterou := .T.
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	                      
		If lAlterou
			AutoGrLog( "Foi incluída a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] )
		EndIf
	
	EndIf

	oProcess:IncRegua2( "Atualizando Arquivos (SXA)..." )
	lAlterou  := .F.

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF )

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

aAdd( aSXB, {'ACY','1','01','DB','Grupos de Clientes','Grupos de Clientes','Customer Groups','ACY'} )
aAdd( aSXB, {'ACY','2','01','01','Grupo','Grupo','Group','01'} )
aAdd( aSXB, {'ACY','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'ACY','4','01','01','Grupo','Grupo','Group','ACY_GRPVEN'} )
aAdd( aSXB, {'ACY','4','01','02','Descricao','Descripcion','Description','ACY_DESCRI'} )
aAdd( aSXB, {'ACY','5','01','','','','','ACY->ACY_GRPVEN'} )
aAdd( aSXB, {'ACY2','1','01','DB','GRUPO DE CLIENTES 2','GRUPO DE CLIENTES 2','CUSTOMER GROUP2','ACY'} )
aAdd( aSXB, {'ACY2','2','01','02','Descricao','Descripcion','Decription',''} )
aAdd( aSXB, {'ACY2','2','02','01','Codigo + Loja','Codigo + Tienda','Code + Store',''} )
aAdd( aSXB, {'ACY2','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'ACY2','4','01','01','Descricao','Descripcion','Description','ACY_DESCRI'} )
aAdd( aSXB, {'ACY2','4','01','02','Grupo','Grupo','Group','ACY_GRPVEN'} )
aAdd( aSXB, {'ACY2','4','02','03','Descricao','Descripcion','Description','ACY_DESCRI'} )
aAdd( aSXB, {'ACY2','4','02','04','Grupo','Grupo','Group','ACY_GRPVEN'} )
aAdd( aSXB, {'ACY2','5','01','','','','','ACY->ACY_GRPVEN'} )
aAdd( aSXB, {'CTT','1','01','DB','Centro Custo','Centro Costo','Cost Center','CTT'} )
aAdd( aSXB, {'CTT','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'CTT','2','02','04','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'CTT','2','03','03','Cod. Reduzido','Cod. Reducido','Reduced Code',''} )
aAdd( aSXB, {'CTT','3','01','01','Cadastra Novo','Registra Nuevo','Add New','#CtbA030Inc'} )
aAdd( aSXB, {'CTT','4','01','01','Codigo','Codigo','Code','CTT_CUSTO'} )
aAdd( aSXB, {'CTT','4','01','02','Descricao','Descripcion','Description','CTT_DESC01'} )
aAdd( aSXB, {'CTT','4','02','01','Descricao','Descripcion','Description','CTT_DESC01'} )
aAdd( aSXB, {'CTT','4','02','02','Codigo','Codigo','Code','CTT_CUSTO'} )
aAdd( aSXB, {'CTT','4','03','01','Cod. Reduzido','Cod. Reducido','Reduced Code','CTT_RES'} )
aAdd( aSXB, {'CTT','4','03','02','Descricao','Descripcion','Description','CTT_DESC01'} )
aAdd( aSXB, {'CTT','5','01','','','','','CTT->CTT_CUSTO'} )
aAdd( aSXB, {'EL0','1','01','DB','Nomenclatura brasile','Nomenclatura brasile','Brazilian Nomenclat.','EL0'} )
aAdd( aSXB, {'EL0','2','01','01','Código NBS','Codigo NBS','NBS Code',''} )
aAdd( aSXB, {'EL0','4','01','01','Descrição','Descripcion','Description','EL0_DESC'} )
aAdd( aSXB, {'EL0','5','01','','','','','EL0_COD'} )
aAdd( aSXB, {'FOR','1','01','DB','Fornecedor','Proveedor','Supplier','SA2'} )
aAdd( aSXB, {'FOR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'FOR','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'FOR','2','03','03','CNPJ','CNPJ','CNPJ',''} )
aAdd( aSXB, {'FOR','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'FOR','4','01','01','Codigo','Codigo','Code','A2_COD'} )
aAdd( aSXB, {'FOR','4','01','02','Loja','Tienda','Unit','A2_LOJA'} )
aAdd( aSXB, {'FOR','4','01','03','Nome','Nombre','Name','SUBSTR(A2_NOME,1,30)'} )
aAdd( aSXB, {'FOR','4','02','01','Codigo','Codigo','Code','A2_COD'} )
aAdd( aSXB, {'FOR','4','02','02','Loja','Tienda','Unit','A2_LOJA'} )
aAdd( aSXB, {'FOR','4','02','03','Nome','Nombre','Name','SUBSTR(A2_NOME,1,30)'} )
aAdd( aSXB, {'FOR','4','03','01','CNPJ','CNPJ','CNPJ','A2_CGC'} )
aAdd( aSXB, {'FOR','4','03','02','Nome','Nombre','Name','SUBSTR(A2_NOME,1,30)'} )
aAdd( aSXB, {'FOR','5','01','','','','','SA2->A2_COD'} )
aAdd( aSXB, {'FOR','5','02','','','','','SA2->A2_LOJA'} )
aAdd( aSXB, {'JURCTO','1','01','DB','Moedas do Jurídico','Monedas del Juridico','Currencies of Legal','CTO'} )
aAdd( aSXB, {'JURCTO','2','01','01','Moeda','Moneda','Currency',''} )
aAdd( aSXB, {'JURCTO','4','01','01','Moeda','Moneda','Currency','CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','4','01','02','Simbolo','Simbolo','Symbol','CTO_SIMB'} )
aAdd( aSXB, {'JURCTO','4','01','03','Descricao','Descripcion','Description','CTO_DESC'} )
aAdd( aSXB, {'JURCTO','5','01','','','','','CTO->CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','6','01','','','','',"CTO->CTO_BLOQ == '2'"} )
aAdd( aSXB, {'JURNVE','1','01','DB','Consulta Caso','Consulta caso','Case Query','NVE'} )
aAdd( aSXB, {'JURNVE','2','01','01','Cód Cliente+cód Loja','Cod.Cliente+Cod.Tien','Client Cd + Store Cd',''} )
aAdd( aSXB, {'JURNVE','2','02','03','Núm Caso','No.Caso','Case No.',''} )
aAdd( aSXB, {'JURNVE','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'JURNVE','4','01','01','Cód cliente','Cod.Cliente','Client Cd','NVE_CCLIEN'} )
aAdd( aSXB, {'JURNVE','4','01','02','Cód loja','Cod.Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'JURNVE','4','01','03','Núm caso','No.Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'JURNVE','4','01','04','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'JURNVE','4','02','05','Cód cliente','Cod. Cliente','Client Cd','NVE_CCLIEN'} )
aAdd( aSXB, {'JURNVE','4','02','06','Cód loja','Cod.Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'JURNVE','4','02','07','Núm caso','No. Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'JURNVE','4','02','08','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'JURNVE','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'JURNVE','6','01','','','','','@#JURNVE()'} )
aAdd( aSXB, {'JURRES','1','01','RE','Campos de restrição','Campos de restricc.','Restriction Fields','NVC'} )
aAdd( aSXB, {'JURRES','2','01','01','','','','JA116F3EXP(FwFldGet("NVB_TABELA"))'} )
aAdd( aSXB, {'JURRES','5','01','','','','','JA116F3RET()'} )
aAdd( aSXB, {'JUSX3J','1','01','RE','Campos do Sistema','Campos del Sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3J','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + '' + DUPLAS  + '+JA113Filt()+' + DUPLAS  + '' + SIMPLES + ' .AND. ' + SIMPLES + 'COD' + SIMPLES + ' $ Upper(X3_CAMPO)' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3J','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'NQY','1','01','DB','Conf Relatório','Verif Informe','Repor Check','NQY'} )
aAdd( aSXB, {'NQY','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NQY','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQY','4','01','01','Cód Config','Cod Config','Config Cd','NQY_COD'} )
aAdd( aSXB, {'NQY','4','01','02','Desc Config','Desc Config','Config Desc','NQY_DESC'} )
aAdd( aSXB, {'NQY','5','01','','','','','NQY->NQY_COD'} )
aAdd( aSXB, {'NR1','1','01','DB','Idioma de Faturament','Idioma de Facturac.','Invoicing Language','NR1'} )
aAdd( aSXB, {'NR1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NR1','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NR1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NR1','4','01','01','Codigo','Codigo','Code','NR1_COD'} )
aAdd( aSXB, {'NR1','4','01','02','Descricao','Descripcion','Description','NR1_DESC'} )
aAdd( aSXB, {'NR1','4','02','03','Codigo','Codigo','Code','NR1_COD'} )
aAdd( aSXB, {'NR1','4','02','04','Descricao','Descripcion','Description','NR1_DESC'} )
aAdd( aSXB, {'NR1','5','01','','','','','NR1->NR1_COD'} )
aAdd( aSXB, {'NR9','1','01','DB','Tipo de Fatura','Tipo de factura','Invoice Type','NR9'} )
aAdd( aSXB, {'NR9','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NR9','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NR9','4','01','01','Codigo','Codigo','Code','NR9_COD'} )
aAdd( aSXB, {'NR9','4','01','02','Descricao','Descripcion','Description','NR9_DESC'} )
aAdd( aSXB, {'NR9','4','01','03','Exito','Exito','Success','NR9_EXITO'} )
aAdd( aSXB, {'NR9','4','02','04','Codigo','Codigo','Code','NR9_COD'} )
aAdd( aSXB, {'NR9','4','02','05','Descricao','Descripcion','Description','NR9_DESC'} )
aAdd( aSXB, {'NR9','4','02','06','Exito','Exito','Success','NR9_EXITO'} )
aAdd( aSXB, {'NR9','5','01','','','','','NR9->NR9_COD'} )
aAdd( aSXB, {'NRB','1','01','DB','Área jurídica','Area juridica','Legal Area','NRB'} )
aAdd( aSXB, {'NRB','1','01','DB','Área jurídica','Area juridica','Legal Area','NRB'} )
aAdd( aSXB, {'NRB','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRB','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRB','4','01','01','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRB','4','01','02','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRB','4','02','03','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRB','4','02','04','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRB','5','01','','','','','NRB->NRB_COD'} )
aAdd( aSXB, {'NRB','6','01','','','','','NRB->NRB_ATIVO=="1"'} )
aAdd( aSXB, {'NRB','6','01','','','','','NRB->NRB_ATIVO=="1"'} )
aAdd( aSXB, {'NRD','1','01','DB','Servicos Tabelados','Servicio Estipulado','Fixed Services','NRD'} )
aAdd( aSXB, {'NRD','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRD','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRD','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRD','4','01','01','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD','4','01','02','Cod Tipo','Cod Tipo','Type Code','NRD_CTIPO'} )
aAdd( aSXB, {'NRD','4','01','03','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD','4','02','04','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD','4','02','05','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD','4','02','06','Cod Tipo','Cod tipo','Type Code','NRD_CTIPO'} )
aAdd( aSXB, {'NRD','5','01','','','','','NRD->NRD_COD'} )
aAdd( aSXB, {'NRD','6','01','','','','','NRD->NRD_ATIVO=="1"'} )
aAdd( aSXB, {'NRE','1','01','DB','Tabela de Servicos','Tabla de Servicios','Service Table','NRE'} )
aAdd( aSXB, {'NRE','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRE','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRE','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRE','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRE','4','01','01','Cod tipo','Cod tipo','Type Code','NRE_COD'} )
aAdd( aSXB, {'NRE','4','01','02','Desc Tabela','Desc Tabla','Table Desc.','NRE_DESC'} )
aAdd( aSXB, {'NRE','4','02','01','Cod tipo','Cod tipo','Type Code','NRE_COD'} )
aAdd( aSXB, {'NRE','4','02','02','Desc Tabela','Desc Tabla','Table Description','NRE_DESC'} )
aAdd( aSXB, {'NRE','4','02','03','Cod tipo','Cod tipo','Type Code','NRE_COD'} )
aAdd( aSXB, {'NRE','4','02','04','Desc Tabela','Desc Tabla','Table Desc.','NRE_DESC'} )
aAdd( aSXB, {'NRE','5','01','','','','','NRE->NRE_COD'} )
aAdd( aSXB, {'NRF','1','01','DB','Tabela de Honorarios','Tabla de honorarios','Fee Table','NRF'} )
aAdd( aSXB, {'NRF','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRF','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRF','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRF','4','01','01','Código','Codigo','Code','NRF_COD'} )
aAdd( aSXB, {'NRF','4','01','02','Descrição','Descripcion','Description','NRF_DESC'} )
aAdd( aSXB, {'NRF','4','02','03','Código','Codigo','Code','NRF_COD'} )
aAdd( aSXB, {'NRF','4','02','04','Descrição','Descripcion','Description','NRF_DESC'} )
aAdd( aSXB, {'NRF','5','01','','','','','NRF->NRF_COD'} )
aAdd( aSXB, {'NRF','6','01','','','','',"NRF->NRF_ATIVO =='1'"} )
aAdd( aSXB, {'NRH','1','01','DB','Tipo de despesas','Tipo de gastos','Expense Type','NRH'} )
aAdd( aSXB, {'NRH','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRH','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRH','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRH','4','01','01','Codigo','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRH','4','01','02','Descricao','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRH','4','02','03','Descricao','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRH','4','02','04','Codigo','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRH','5','01','','','','','NRH->NRH_COD'} )
aAdd( aSXB, {'NRH','6','01','','','','','NRH->NRH_ATIVO=="1"'} )
aAdd( aSXB, {'NRH','9','01','AC','','','','JURA044'} )
aAdd( aSXB, {'NRINUK','1','01','DB','Originação Caso','Origen Caso','Case Origin','NRI'} )
aAdd( aSXB, {'NRINUK','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRINUK','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRINUK','4','01','01','Código','Codigo','Code','NRI_COD'} )
aAdd( aSXB, {'NRINUK','4','01','02','Descrição','Descripcion','Description','NRI_DESC'} )
aAdd( aSXB, {'NRINUK','4','02','03','Código','Codigo','Code','NRI_COD'} )
aAdd( aSXB, {'NRINUK','4','02','04','Descrição','Descripcion','Description','NRI_DESC'} )
aAdd( aSXB, {'NRINUK','5','01','','','','','NRI->NRI_COD'} )
aAdd( aSXB, {'NRINUK','6','01','','','','','NRI->NRI_ATIVO=="1".AND.(NRI->NRI_TIPO=="2".OR.NRI->NRI_TIPO=="3")'} )
aAdd( aSXB, {'NRL1','1','01','RE','Subáreas Jurídicas','Subareas Juridicas','Legal Subareas','NRL'} )
aAdd( aSXB, {'NRL1','2','01','01','','','',"JURNRLF3('1', '1')"} )
aAdd( aSXB, {'NRL1','5','01','','','','','NRL->NRL_COD'} )
aAdd( aSXB, {'NRN','1','01','DB','Categ participantes','Categ participantes','Professional Categ.','NRN'} )
aAdd( aSXB, {'NRN','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRN','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRN','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRN','4','01','01','Codigo','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRN','4','01','02','Descricao','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRN','4','02','03','Codigo','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRN','4','02','04','Descricao','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRN','5','01','','','','','NRN->NRN_COD'} )
aAdd( aSXB, {'NRN','6','01','','','','','NRN->NRN_ATIVO=="1"'} )
aAdd( aSXB, {'NRT','1','01','DB','Modelo Follow-up','Modelo Follow-up','Follow-up Model','NRT'} )
aAdd( aSXB, {'NRT','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRT','4','01','01','Código','Codigo','Code','NRT_COD'} )
aAdd( aSXB, {'NRT','4','01','02','Tipo gera Fw','Tipo genera Fw','Type generate Fw','NRT_TIPOGF'} )
aAdd( aSXB, {'NRT','4','01','03','Des Tipo Fu','Des Tipo Fu','Des Type Fu','Posicione("NQS",1,xFilial("NQS")+NRT->NRT_CTIPOF,"NQS_DESC")'} )
aAdd( aSXB, {'NRT','4','01','04','Data Tipo','Fecha Tipo','Type Date','NRT_DATAT'} )
aAdd( aSXB, {'NRT','5','01','','','','','NRT->NRT_COD'} )
aAdd( aSXB, {'NS7','1','01','DB','Escritório','Oficina','Office','NS7'} )
aAdd( aSXB, {'NS7','2','01','01','Cod Escrit.','Cod. oficina','Office Code',''} )
aAdd( aSXB, {'NS7','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'NS7','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NS7','4','01','01','Cod Escrit.','Cod. oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7','4','01','02','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7','4','02','03','Cod Escrit.','Cod. oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7','4','02','04','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7','5','01','','','','','NS7->NS7_COD'} )
aAdd( aSXB, {'NS7','6','01','','','','',"NS7_EMITEF='1'"} )
aAdd( aSXB, {'NT0','1','01','DB','Contratos do Faturam','Contratos de Fact','Invoicing Contracts','NT0'} )
aAdd( aSXB, {'NT0','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NT0','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NT0','4','01','01','Codigo','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NT0','4','01','02','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'NT0','4','01','03','Cód honor','Cod honor','Fee code','NT0_CTPHON'} )
aAdd( aSXB, {'NT0','4','01','04','Desc Honor','Desc Honor','Fee desc','POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")'} )
aAdd( aSXB, {'NT0','4','02','05','Codigo','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NT0','4','02','06','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'NT0','4','02','07','Cód honor','Cod honor','Fee Code','NT0_CTPHON'} )
aAdd( aSXB, {'NT0','4','02','08','Desc Honor','Desc Honor','Fee Des','POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")'} )
aAdd( aSXB, {'NT0','5','01','','','','','NT0->NT0_COD'} )
aAdd( aSXB, {'NT0NVV','1','01','DB','Filtra Grp/Clien/Loj','Filtra Grp/Clien/Tie','Filter Grp/Cust/Stor','NT0'} )
aAdd( aSXB, {'NT0NVV','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NT0NVV','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NT0NVV','4','01','01','Código','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NT0NVV','4','01','02','Nome','Nombre','Name','NT0_NOME'} )
aAdd( aSXB, {'NT0NVV','4','01','03','Cód Grp Cli','Cod Grp Cli','Cust Grp Cd','NT0_CGRPCL'} )
aAdd( aSXB, {'NT0NVV','4','01','04','Cl Principal','Cl Principal','Main Cust','NT0_CCLIEN'} )
aAdd( aSXB, {'NT0NVV','4','01','05','Cód Loja','Cod. Tienda','Store Code','NT0_CLOJA'} )
aAdd( aSXB, {'NT0NVV','4','02','06','Codigo','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NT0NVV','4','02','07','Nome','Nombre','Name','NT0_NOME'} )
aAdd( aSXB, {'NT0NVV','4','02','08','Cód Grp Cli','Cod Grp Cli','Cust Grp Cd','NT0_CGRPCL'} )
aAdd( aSXB, {'NT0NVV','4','02','09','Cl Principal','Cl Principal','Main Cust','NT0_CCLIEN'} )
aAdd( aSXB, {'NT0NVV','4','02','10','Cód Loja','Cod Tienda','Store Code','NT0_CLOJA'} )
aAdd( aSXB, {'NT0NVV','5','01','','','','','NT0->NT0_COD'} )
aAdd( aSXB, {'NT0NVV','6','01','','','','','@#JA033F3NT0()'} )
aAdd( aSXB, {'NV4NUE','1','01','RE','Lanc Tab Time Sheet','Asto ConTime Sheet','Time Sheet Tab Entry','NV4'} )
aAdd( aSXB, {'NV4NUE','2','01','01','','','','JA144F3NV4()'} )
aAdd( aSXB, {'NV4NUE','5','01','','','','','NV4->NV4_COD'} )
aAdd( aSXB, {'NV6','1','01','DB','Integração Jurídica','Integracion Juridica','Legal Integration','NV6'} )
aAdd( aSXB, {'NV6','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NV6','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NV6','4','01','01','Código','Codigo','Code','NV6_COD'} )
aAdd( aSXB, {'NV6','4','01','02','Rotina','Rutina','Routine','NV6_ROTINA'} )
aAdd( aSXB, {'NV6','5','01','','','','','NV6->NV6_COD'} )
aAdd( aSXB, {'NVE','1','01','DB','Caso','Caso','Case','NVE'} )
aAdd( aSXB, {'NVE','2','01','01','Cód Cliente+Cód Loja','Cód Cliente+Cód Tien','Customer Cd+Store Cd',''} )
aAdd( aSXB, {'NVE','4','01','01','Cód cliente','Cod cliente','Customer cd','NVE_CCLIEN'} )
aAdd( aSXB, {'NVE','4','01','02','Cód loja','Cod Tienda','Store cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVE','4','01','03','Núm caso','Num caso','Case nr','NVE_NUMCAS'} )
aAdd( aSXB, {'NVE','4','01','04','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVE','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVE001','1','01','RE','Casos da Pré-Revisão','Casos de Rev Previa','Pre-Review Cases','NVE'} )
aAdd( aSXB, {'NVE001','2','01','01','','','','JA207NVE01()'} )
aAdd( aSXB, {'NVE001','5','01','','','','','NVE->NVE_CCLIEN'} )
aAdd( aSXB, {'NVE001','5','02','','','','','NVE->NVE_LCLIEN'} )
aAdd( aSXB, {'NVE001','5','03','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVEACY','1','01','DB','Grupo','Grupo','Group','ACY'} )
aAdd( aSXB, {'NVEACY','2','01','01','Grupo','Grupo','Group',''} )
aAdd( aSXB, {'NVEACY','4','01','01','Grupo','Grupo','Group','ACY_GRPVEN'} )
aAdd( aSXB, {'NVEACY','4','01','02','Descrição','Descripcion','Description','ACY_DESCRI'} )
aAdd( aSXB, {'NVEACY','5','01','','','','','ACY->ACY_GRPVEN'} )
aAdd( aSXB, {'NVEACY','6','01','','','','','J070F3GRUPO()'} )
aAdd( aSXB, {'NVEDES','1','01','DB','Caso Consulta Lote D','Caso Consulta Lote D','D Lot Query Case','NVE'} )
aAdd( aSXB, {'NVEDES','2','01','04','Titulo','Titulo','Bill',''} )
aAdd( aSXB, {'NVEDES','2','02','03','Caso','Caso','Case',''} )
aAdd( aSXB, {'NVEDES','4','01','01','Num caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEDES','4','01','02','Titulo','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEDES','4','01','03','Cod cliente','Cod cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEDES','4','01','04','Cod loja','Cod Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEDES','4','02','05','Num Caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEDES','4','02','06','Titulo','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEDES','4','02','07','Cod cliente','Cod cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEDES','4','02','08','Cod loja','Cod Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEDES','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVEDES','6','01','','','','','@#JA144Lote("2")'} )
aAdd( aSXB, {'NVEFOL','1','01','DB','Caso No Processo','Caso en Proceso','Process No.Case','NVE'} )
aAdd( aSXB, {'NVEFOL','2','01','01','Cod Cliente+cod Loja','Cod Cliente+cod Tien','Customer Cd+Store Cd',''} )
aAdd( aSXB, {'NVEFOL','2','02','03','Num Caso','Num Caso','Customer Cd+Store Cd',''} )
aAdd( aSXB, {'NVEFOL','4','01','01','Núm caso','Num Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEFOL','4','01','02','Título','Titulo','Ttle','NVE_TITULO'} )
aAdd( aSXB, {'NVEFOL','4','01','03','Cod cliente','Cod cliente','Customer Cd.','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEFOL','4','01','04','Cod loja','Cod tienda','Store Cd.','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEFOL','4','02','05','Num caso','Num caso','Case NUmber','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEFOL','4','02','06','Titulo','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVEFOL','4','02','07','Cod cliente','Cod cliente','Customer Cd.','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEFOL','4','02','08','Cod loja','Cod tienda','Store Cd.','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEFOL','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVEFOL','6','01','','','','','@#JURA162NVE()'} )
aAdd( aSXB, {'NVENSZ','1','01','DB','Caso no Processo','Caso en el proceso','Case in Process','NVE'} )
aAdd( aSXB, {'NVENSZ','2','01','01','Cod Cliente+cod Loja','Cod Cliente+cod Tien','Client Cd + Store Cd',''} )
aAdd( aSXB, {'NVENSZ','2','02','04','Título','Titulo','Bill',''} )
aAdd( aSXB, {'NVENSZ','2','03','03','Num Caso','Num Caso','Case No.',''} )
aAdd( aSXB, {'NVENSZ','4','01','01','Núm caso','Num caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENSZ','4','01','02','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVENSZ','4','01','03','Cód cliente','Cod Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENSZ','4','01','04','Cód loja','Cod.Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENSZ','4','02','05','Num caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENSZ','4','02','06','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVENSZ','4','02','07','Cod cliente','Cod cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENSZ','4','02','08','Cod loja','Cod Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENSZ','4','03','09','Num caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENSZ','4','03','10','Titulo','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVENSZ','4','03','11','Cod Cliente','Cod cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENSZ','4','03','12','Cod Loja','Cod Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENSZ','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENSZ','6','01','','','','','@#JA95NVENSZ()'} )
aAdd( aSXB, {'NVENUE','1','01','DB','Caso Time-Sheet','Caso Time-Sheet','Time-sheet case','NVE'} )
aAdd( aSXB, {'NVENUE','2','01','01','Cod Cliente+cod Loja','Cod.Cliente+Cod.Tien','Customer+Store Code',''} )
aAdd( aSXB, {'NVENUE','2','02','03','Núm Caso','Num.Caso','Case Number',''} )
aAdd( aSXB, {'NVENUE','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NVENUE','4','01','01','Cód cliente','Cod.Cliente','Client Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENUE','4','01','02','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENUE','4','01','03','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENUE','4','01','04','Título','Titulo','Document','NVE_TITULO'} )
aAdd( aSXB, {'NVENUE','4','02','05','Cód cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENUE','4','02','06','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENUE','4','02','07','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENUE','4','02','08','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENUE','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENUE','6','01','','','','','@#JA144NVE("NUEMASTER","NUE_CGRPCL","NUE_CCLIEN","NUE_CLOJA")'} )
aAdd( aSXB, {'NVENUT','1','01','RE','Casos','Casos','Cases','NVE'} )
aAdd( aSXB, {'NVENUT','2','01','01','','','','J096NVENUT()'} )
aAdd( aSXB, {'NVENUT','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENV4','1','01','DB','Caso Fatura Tabela','Caso Factura Tabla','Invoice Case Table','NVE'} )
aAdd( aSXB, {'NVENV4','2','01','01','Cod Cliente+cod Loja','Cod.Cliente+Cod.Tien','Customer+Store Code',''} )
aAdd( aSXB, {'NVENV4','2','02','03','Num Caso','Num.Caso','Case Number',''} )
aAdd( aSXB, {'NVENV4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NVENV4','4','01','01','Cód cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENV4','4','01','02','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENV4','4','01','03','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENV4','4','01','04','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENV4','4','02','05','Cod cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENV4','4','02','06','Cod loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENV4','4','02','07','Num caso','Num.Caso','Case number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENV4','4','02','08','Titulo','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENV4','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENV4','6','01','','','','','@#J027FCas4()'} )
aAdd( aSXB, {'NVENVV','1','01','DB','Caso Fatura Adic','Caso factura adic','Add Invoice Case','NVE'} )
aAdd( aSXB, {'NVENVV','2','01','01','Cod Cliente+cod Loja','Cod.Cliente+Cod.Tien','Customer+Store Code',''} )
aAdd( aSXB, {'NVENVV','2','02','03','Num Caso','Num.Caso','Case Number',''} )
aAdd( aSXB, {'NVENVV','2','03','04','Titulo','Titulo','Title',''} )
aAdd( aSXB, {'NVENVV','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NVENVV','4','01','01','Cód cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENVV','4','01','02','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENVV','4','01','03','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENVV','4','01','04','Titulo','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENVV','4','02','05','Cód cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENVV','4','02','06','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENVV','4','02','07','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENVV','4','02','08','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENVV','4','03','09','Cód cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENVV','4','03','10','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENVV','4','03','11','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENVV','4','03','12','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENVV','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENVV','6','01','','','','','@#J033FCASW()'} )
aAdd( aSXB, {'NVENVY','1','01','DB','Consulta Casos/Despe','Consulta Casos/Desp','Case/Exp. Query','NVE'} )
aAdd( aSXB, {'NVENVY','2','01','01','Cod Cliente+cod Loja','Cod.Cliente+Cod.Tien','Client Cd.+Store Cd.',''} )
aAdd( aSXB, {'NVENVY','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NVENVY','4','01','01','Cód cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENVY','4','01','02','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENVY','4','01','03','Núm caso','No.Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENVY','4','01','04','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENVY','4','01','05','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVENVY','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENVY','6','01','','','','','@#JA049NVE("NVYMASTER","NVY_CGRUPO","NVY_CCLIEN","NVY_CLOJA","NVE_LANDSP")'} )
aAdd( aSXB, {'NVENWF','1','01','DB','Caso Adiantamento','Caso anticipo','Advance Case','NVE'} )
aAdd( aSXB, {'NVENWF','2','01','01','Cód Cliente+Cód Loja','Cod.Cliente+Cod.Tien','Customer+Store Code',''} )
aAdd( aSXB, {'NVENWF','2','02','03','Núm caso','Num.Caso','Case Number',''} )
aAdd( aSXB, {'NVENWF','2','03','04','Título','Titulo','Title',''} )
aAdd( aSXB, {'NVENWF','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NVENWF','4','01','01','Cód cliente','Cod.cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENWF','4','01','02','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENWF','4','01','03','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENWF','4','01','04','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENWF','4','02','05','Cód cliente','Cod.Cliente','Custoemr Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENWF','4','02','06','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENWF','4','02','07','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENWF','4','02','08','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENWF','4','03','09','Cód cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENWF','4','03','10','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENWF','4','03','11','Núm caso','Num. Caso','Case number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENWF','4','03','12','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENWF','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENWF','6','01','','','','','@#J069FCasF()'} )
aAdd( aSXB, {'NVENX0','1','01','DB','Filtra Caso','Filtra Caso','Filter Case','NVE'} )
aAdd( aSXB, {'NVENX0','2','01','01','Cod Cliente+cod Loja','Cod Cliente+cod Tda','Customer Cd+Store Cd',''} )
aAdd( aSXB, {'NVENX0','2','02','03','Núm caso','Num caso','Case Nr',''} )
aAdd( aSXB, {'NVENX0','2','03','04','Título','Titulo','Title',''} )
aAdd( aSXB, {'NVENX0','4','01','01','Cód grp cli','Cod Grp Cli','Cust Grp Code','NVE_CGRPCL'} )
aAdd( aSXB, {'NVENX0','4','01','02','Cód cliente','Cod Cliente','Customer Cdoe','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENX0','4','01','03','Cód loja','Cod Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENX0','4','01','04','Núm caso','Num caso','Case Nr','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENX0','4','01','05','Situação','Situacion','Status','NVE_SITUAC'} )
aAdd( aSXB, {'NVENX0','4','01','06','Titulo','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENX0','4','02','07','Cód grp cli','Cod Grp Cli','Cust grp code','NVE_CGRPCL'} )
aAdd( aSXB, {'NVENX0','4','02','08','Cód cliente','Cod Cliente','Customer code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENX0','4','02','09','Cód loja','Cod Tienda','Store code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENX0','4','02','10','Núm caso','Num caso','Case Nr','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENX0','4','02','11','Situação','Situacion','Status','NVE_SITUAC'} )
aAdd( aSXB, {'NVENX0','4','02','12','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENX0','4','03','13','Cód grp cli','Cod Grp Cli','Cust Grp Code','NVE_CGRPCL'} )
aAdd( aSXB, {'NVENX0','4','03','14','Cód cliente','Cod Cliente','Customer Cd','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENX0','4','03','15','Cód loja','Cod Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENX0','4','03','16','Núm caso','Num caso','Case Nr','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENX0','4','03','17','Situação','Situacion','Status','NVE_SITUAC'} )
aAdd( aSXB, {'NVENX0','4','03','18','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENX0','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENX0','6','01','','','','','@#JA202F3("2")'} )
aAdd( aSXB, {'NVEORI','1','01','DB','Caso Consulta Lote O','Caso Consulta Lote O','O Lot Query Case','NVE'} )
aAdd( aSXB, {'NVEORI','2','01','01','Cód cli + cód loja','Cod cli + cod tienda','Client Cd + Store Cd',''} )
aAdd( aSXB, {'NVEORI','2','02','03','Núm Caso','Num Caso','Case No.',''} )
aAdd( aSXB, {'NVEORI','2','03','04','Título','Titulo','Bill',''} )
aAdd( aSXB, {'NVEORI','4','01','01','Cód Cliente','Cod Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEORI','4','01','02','Cód Loja','Cod.Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEORI','4','01','03','Núm Caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEORI','4','01','04','Situação','Situacion','Status','NVE_SITUAC'} )
aAdd( aSXB, {'NVEORI','4','01','05','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEORI','4','02','06','Cód Cliente','Cod Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEORI','4','02','07','Cód Loja','Cod.Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEORI','4','02','08','Núm Caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEORI','4','02','09','Situação','Situacion','Status','NVE_SITUAC'} )
aAdd( aSXB, {'NVEORI','4','02','10','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEORI','4','03','11','Cód Cliente','Cod Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEORI','4','03','12','Cód Loja','Cod.Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEORI','4','03','13','Núm Caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEORI','4','03','14','Situação','Situacion','Status','NVE_SITUAC'} )
aAdd( aSXB, {'NVEORI','4','03','15','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEORI','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVEORI','6','01','','','','','@#JA144Lote("1")'} )
aAdd( aSXB, {'NVEPES','1','01','DB','Caso do Processo','Caso del Proceso','Process Case','NVE'} )
aAdd( aSXB, {'NVEPES','2','01','01','Cod Cliente+cod Loja','Cod.Cliente+Cod.Tien','Client Cd.+Store Cd.',''} )
aAdd( aSXB, {'NVEPES','2','02','04','Titulo','Titulo','Title',''} )
aAdd( aSXB, {'NVEPES','2','03','03','Num Caso','No.Caso','Case Number',''} )
aAdd( aSXB, {'NVEPES','4','01','01','Núm caso','No.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEPES','4','01','02','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVEPES','4','01','03','Cód Cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEPES','4','01','04','Loja','Tienda','Store','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEPES','4','02','05','Núm Caso','No.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEPES','4','02','06','Titulo','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVEPES','4','02','07','Cód Cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEPES','4','02','08','Loja','Tienda','Store','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEPES','4','03','09','Núm Caso','No. Caso','Case Number','NVE_NUMCASO'} )
aAdd( aSXB, {'NVEPES','4','03','10','Titulo','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVEPES','4','03','11','Cód Cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEPES','4','03','12','Loja','Tienda','Store','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEPES','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVEPES','6','01','','','','','@#JU095CAS()'} )
aAdd( aSXB, {'NVEPRE','1','01','DB','Caso por Cliente','Caso por Cliente','Case per customer','NVE'} )
aAdd( aSXB, {'NVEPRE','2','01','01','Cod Cliente+cod Loja','Cod Cliente+cod tda.','Cust. cd + store cd',''} )
aAdd( aSXB, {'NVEPRE','4','01','01','Cód grp cli','Cod grp cli','Cust Group code','NVE_CGRPCL'} )
aAdd( aSXB, {'NVEPRE','4','01','02','Cód Cliente','Cod Cliente','Customer code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEPRE','4','01','03','Cód Loja','Cod Tda','Store code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEPRE','4','01','04','Núm Caso','Num Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEPRE','4','01','05','Titulo','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEPRE','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVEPRE','6','01','','','','','@#JA201F3("2")'} )
aAdd( aSXB, {'NVEXML','1','01','DB','Caso','Caso','Case','NVE'} )
aAdd( aSXB, {'NVEXML','2','01','03','Num Caso','Num Caso','Case No.',''} )
aAdd( aSXB, {'NVEXML','2','02','04','Título','Titulo','Bill',''} )
aAdd( aSXB, {'NVEXML','2','03','01','Cód Cliente+cód Loja','Cod Cliente+cod Tien','Client Cd + Store Cd',''} )
aAdd( aSXB, {'NVEXML','4','01','01','Núm caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEXML','4','01','02','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEXML','4','01','03','Cód cliente','Cod Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEXML','4','01','04','Cód loja','Cod.Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEXML','4','02','05','Num Caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEXML','4','02','06','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEXML','4','02','07','Cod cliente','Cod cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEXML','4','02','08','Cod loja','Cod Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEXML','4','03','09','Num caso','Num Caso','Case No.','NVE_NUMCAS'} )
aAdd( aSXB, {'NVEXML','4','03','10','Titulo','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVEXML','4','03','11','Cod cliente','Cod cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVEXML','4','03','12','Cod loja','Cod Tienda','Store Cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVEXML','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVEXML','6','01','','','','','@#JU020CAS()'} )
aAdd( aSXB, {'NVGCPE','1','01','RE','Codigo Pesquisa','Codigo busqueda','Search Code','NVG'} )
aAdd( aSXB, {'NVGCPE','2','01','01','','','','JUR163F3CP()'} )
aAdd( aSXB, {'NVGCPE','5','01','','','','','NVG->NVG_CPESQ'} )
aAdd( aSXB, {'NVGDES','1','01','RE','Descricao Pesquisa','Descripcion busqueda','Search Description','NVG'} )
aAdd( aSXB, {'NVGDES','2','01','01','','','','JUR163F3PESQ()'} )
aAdd( aSXB, {'NVGDES','5','01','','','','','NVG->NVG_DESC'} )
aAdd( aSXB, {'NYBALL','1','01','DB','Tipos Assunt Jurídic','Tipos asunt.jurid.','Legal Subject Types','NYB'} )
aAdd( aSXB, {'NYBALL','2','01','01','Código','Código','Code',''} )
aAdd( aSXB, {'NYBALL','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NYBALL','4','01','01','Código','Codigo','Code','NYB_COD'} )
aAdd( aSXB, {'NYBALL','4','01','02','Descrição','Descripcion','Description','NYB_DESC'} )
aAdd( aSXB, {'NYBALL','4','02','03','Código','Codigo','Code','NYB_COD'} )
aAdd( aSXB, {'NYBALL','4','02','04','Descrição','Descripcion','Description','NYB_DESC'} )
aAdd( aSXB, {'NYBALL','5','01','','','','','NYB->NYB_COD'} )
aAdd( aSXB, {'RD0','1','01','DB','Cad. Particip.','Arch. Particip.','Particip. Record','RD0'} )
aAdd( aSXB, {'RD0','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'RD0','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'RD0','3','01','01','Cadastra Novo','Registra Nuevo','New Record','01#Apda020Inc#Apda020Vis("RD0",RD0->(RECNO()))'} )
aAdd( aSXB, {'RD0','4','01','01','Codigo Participante','Codigo Participante','Participant Codee','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0','4','01','02','Nome do Participante','Nombre Participante','Participant Name','RD0->RD0_NOME'} )
aAdd( aSXB, {'RD0','4','02','03','Nome do Participante','Nombre Participante','Participant Name','RD0->RD0_NOME'} )
aAdd( aSXB, {'RD0','4','02','04','Codigo Participante','Codigo Participante','Participant Code','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0','5','01','','','','','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0ATV','1','01','RE','Participantes Ativos','Participantes Activ','Active  Participants','RD0'} )
aAdd( aSXB, {'RD0ATV','2','01','01','','','',"JURF3RD0AT('1')"} )
aAdd( aSXB, {'RD0ATV','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'RD0REV','1','01','RE','Revisores / Sócios','Revisores / Socios','Reviewers / Partners','RD0'} )
aAdd( aSXB, {'RD0REV','2','01','01','','','',"JURF3RD0AT('3')"} )
aAdd( aSXB, {'RD0REV','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'SA1','1','01','DB','Cliente','Cliente','Customer','SA1'} )
aAdd( aSXB, {'SA1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'SA1','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'SA1','2','03','03','CNPJ/CPF','RCPJ/RFC','CNPJ/CPF',''} )
aAdd( aSXB, {'SA1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SA1','4','01','01','Codigo','Codigo','Code','A1_COD'} )
aAdd( aSXB, {'SA1','4','01','02','Loja','Tienda','Store','A1_LOJA'} )
aAdd( aSXB, {'SA1','4','01','03','Nome','Nombre','Name','A1_NOME'} )
aAdd( aSXB, {'SA1','4','02','04','Codigo','Codigo','Code','A1_COD'} )
aAdd( aSXB, {'SA1','4','02','05','Loja','Tienda','Store','A1_LOJA'} )
aAdd( aSXB, {'SA1','4','02','06','Nome','Nombre','Name','A1_NOME'} )
aAdd( aSXB, {'SA1','4','03','07','CNPJ/CPF','RCPJ/RFC','CNPJ/CPF','A1_CGC'} )
aAdd( aSXB, {'SA1','4','03','08','Nome','Nombre','Name','A1_NOME'} )
aAdd( aSXB, {'SA1','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA1NUH','1','01','RE','Clientes','Clientes','Clients','SA1'} )
aAdd( aSXB, {'SA1NUH','2','01','01','','','','JURSA1PFL()'} )
aAdd( aSXB, {'SA1NUH','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1NUH','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA2NUQ','1','01','DB','Correspondente','Correspondiente','Related','SA2'} )
aAdd( aSXB, {'SA2NUQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'SA2NUQ','2','02','02','Razao Social','Razon social','Company Name',''} )
aAdd( aSXB, {'SA2NUQ','4','01','01','Codigo','Codigo','Code','A2_COD'} )
aAdd( aSXB, {'SA2NUQ','4','01','02','Loja','Tienda','Unit','A2_LOJA'} )
aAdd( aSXB, {'SA2NUQ','4','01','03','Razao Social','Razon social','Company Name','A2_NOME'} )
aAdd( aSXB, {'SA2NUQ','4','02','04','Codigo','Codigo','Code','A2_COD'} )
aAdd( aSXB, {'SA2NUQ','4','02','05','Loja','Tienda','Unit','A2_LOJA'} )
aAdd( aSXB, {'SA2NUQ','4','02','06','Razao Social','Razon social','Company Name','A2_NOME'} )
aAdd( aSXB, {'SA2NUQ','5','01','','','','','SA2->A2_COD'} )
aAdd( aSXB, {'SA2NUQ','5','02','','','','','SA2->A2_LOJA'} )
aAdd( aSXB, {'SA2NUQ','6','01','','','','','@#JA95SA2NUQ()'} )
aAdd( aSXB, {'SED','1','01','DB','Natureza','Modalidad','Class','SED'} )
aAdd( aSXB, {'SED','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SED','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SED','4','01','01','Código','Codigo','Code','ED_CODIGO'} )
aAdd( aSXB, {'SED','4','01','02','Descrição','Descripcion','Description','ED_DESCRIC'} )
aAdd( aSXB, {'SED','5','01','','','','','SED->ED_CODIGO'} )
aAdd( aSXB, {'SED','6','01','','','','','SED->ED_TIPO $ " /2"'} )
aAdd( aSXB, {'SU5NVN','1','01','RE','Contatos','Contactos','Contacts','SU5'} )
aAdd( aSXB, {'SU5NVN','2','01','01','','','','JURF3CONT(' + DUPLAS  + 'SA1' + DUPLAS  + ', JURGetPag( ), ' + DUPLAS  + 'SU5.U5_ATIVO=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ' )'} )
aAdd( aSXB, {'SU5NVN','5','01','','','','','SU5->U5_CODCONT'} )
aAdd( aSXB, {'SX2PAD','1','01','DB','Tabelas do Sistema','Tablas del Sistema','System Table','SX2'} )
aAdd( aSXB, {'SX2PAD','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SX2PAD','4','01','01','Chave','Clave','Key','X2_CHAVE'} )
aAdd( aSXB, {'SX2PAD','4','01','02','Descrição Portugues','Descrip.en Port.','Portug.Description','X2_NOME'} )
aAdd( aSXB, {'SX2PAD','5','01','','','','','SX2->X2_CHAVE'} )
aAdd( aSXB, {'USR','1','01','US','Usuários','Usuarios','Users',''} )
aAdd( aSXB, {'USR','5','01','','','','','ID'} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				AutoGrLog( "Foi incluída a consulta padrão " + aSXB[nI][1] )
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

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					RecLock( "SXB", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					dbCommit()
					MsUnLock()

					If !( aSXB[nI][1] $ cAlias )
						cAlias += aSXB[nI][1] + "/"
						AutoGrLog( "Foi alterada a consulta padrão " + aSXB[nI][1] )
					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9()
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

AutoGrLog( "Ínicio da Atualização" + " SX9" + CRLF )

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

aAdd( aSX9, {'NV4','001','NW4','NV4_COD','NW4_CLTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NV6','001','NV7','NV6_COD','NV7_CINTJU','S','1','N','','S','S'} )
aAdd( aSX9, {'NVA','001','NVB','NVA_COD','NVB_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVB','001','NVC','NVB_COD','NVC_CTABEL','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','001','NWN','NVE_NUMCAS','NWN_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','002','SEU','NVE_NUMCAS','EU_CASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','003','NUE','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NUE_CCLIEN+NUE_CLOJA+NUE_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','004','NV4','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NV4_CCLIEN+NV4_CLOJA+NV4_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','005','NVW','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NVW_CCLIEN+NVW_CLOJA+NVW_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','006','NWF','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NWF_CCLIEN+NWF_CLOJA+NWF_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','007','NWZ','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NWZ_CCLIEN+NWZ_CLOJA+NWZ_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','008','NVY','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NVY_CCLIEN+NVY_CLOJA+NVY_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','009','NUT','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NUT_CCLIEN+NUT_CLOJA+NUT_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','010','FJ4','NVE_NUMCAS','FJ4_CASO','S','N','N','','S','S'} )
aAdd( aSX9, {'NVE','011','NT7','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NT7_CCLIEN+NT7_CLOJA+NT7_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','012','NSZ','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NSZ_CCLIEN+NSZ_LCLIEN+NSZ_NUMCAS','S','1','N','','S','S'} )
/*
aAdd( aSX9, {'NVG','001','NYE','NVG_CPESQ','NYE_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','002','NVK','NVG_CPESQ','NVK_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','003','NVJ','NVG_CPESQ','NVJ_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','004','NVA','NVG_CPESQ','NVA_CPESQ','S','1','N','','S','S'} )
*/
aAdd( aSX9, {'NVK','001','NWO','NVK_COD','NWO_CCONF','S','1','N','','S','S'} )
aAdd( aSX9, {'NVK','002','NWP','NVK_COD','NWP_CCONF','S','1','N','','S','S'} )
aAdd( aSX9, {'NVY','001','NVZ','NVY_COD','NVZ_CDESP','S','1','N','','S','S'} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX9 ) )

dbSelectArea( "SX9" )
dbSetOrder( 2 )

For nI := 1 To Len( aSX9 )

	If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek ) + PadR( aSX9[nI][1], nTamSeek ) ) )

		If !( aSX9[nI][1]+aSX9[nI][3] $ cAlias )
			cAlias += aSX9[nI][1]+aSX9[nI][3] + "/"
		EndIf

		RecLock( "SX9", .T. )
		For nJ := 1 To Len( aSX9[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		AutoGrLog( "Foi incluído o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] )

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF )


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNV0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Excecao da Tabela Honorarios por' )
aAdd( aHlpPor, 'Participante' )

PutHelp( "PNV0_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Cliente' )

PutHelp( "PNV0_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da loja do cliene' )

PutHelp( "PNV0_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do caso' )

PutHelp( "PNV0_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-Mes Inicial' )

PutHelp( "PNV0_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-Mes Final' )

PutHelp( "PNV0_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNV0_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do participante' )

PutHelp( "PNV0_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante' )

PutHelp( "PNV0_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo e descricao da categoria original' )
aAdd( aHlpPor, 'do participante' )

PutHelp( "PNV0_DCAT1 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_DCAT1" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor original do participante' )

PutHelp( "PNV0_VALOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_VALOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a excecao do Categoria sera' )
aAdd( aHlpPor, 'considerada e acumulada com a excecao do' )
aAdd( aHlpPor, 'participante. (S - Sim / N - Nao)' )

PutHelp( "PNV0_EXCCAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_EXCCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Regra para o desconto/acrescimo (P -' )
aAdd( aHlpPor, 'Porcentagem / V - Valor / C - Categoria)' )

PutHelp( "PNV0_REGRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_REGRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da categoria ajustada para o' )
aAdd( aHlpPor, 'participante' )

PutHelp( "PNV0_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da categoria ajustada para o' )
aAdd( aHlpPor, 'participante' )

PutHelp( "PNV0_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do desconto/acrescimo. sera' )
aAdd( aHlpPor, 'utilizado, caso a regra seja por "Valor"' )

PutHelp( "PNV0_VALOR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_VALOR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor ajustado conforme a regra:' )
aAdd( aHlpPor, 'Adiciona o Percentual informado ao valor' )
aAdd( aHlpPor, 'do participante, Soma o valor informado' )
aAdd( aHlpPor, 'ao valor do participante, Utilizar o' )
aAdd( aHlpPor, 'valor original da categoria' )

PutHelp( "PNV0_VALOR3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV0_VALOR3" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNV1_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da excecao Tab Honorarios -' )
aAdd( aHlpPor, 'Categoria' )

PutHelp( "PNV1_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do cliente' )

PutHelp( "PNV1_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da loja do cliente' )

PutHelp( "PNV1_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do caso' )

PutHelp( "PNV1_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da categoria' )

PutHelp( "PNV1_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da categoria' )

PutHelp( "PNV1_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor original da categoria' )

PutHelp( "PNV1_VALOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_VALOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Regra para o desconto/acrescimo (1 -' )
aAdd( aHlpPor, 'Porcentagem / 2 - Valor / 3 - Fixo)' )

PutHelp( "PNV1_REGRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_REGRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor para ajustar conforme a regra' )

PutHelp( "PNV1_VALOR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_VALOR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor ajustado para a categoria conforme' )
aAdd( aHlpPor, 'a regra: Adiciona o Percentual informado' )
aAdd( aHlpPor, 'ao valor da categoria, Soma o valor' )
aAdd( aHlpPor, 'informado ao valor da categoria, ou' )
aAdd( aHlpPor, 'utiliza somente o valor Fixo' )

PutHelp( "PNV1_VALOR3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV1_VALOR3" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNV2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'codigo da Excecao Tab Honorario -' )
aAdd( aHlpPor, 'Participante' )

PutHelp( "PNV2_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do cliente' )

PutHelp( "PNV2_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da loja do cliente' )

PutHelp( "PNV2_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do caso' )

PutHelp( "PNV2_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNV2_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do profissional' )

PutHelp( "PNV2_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do profissional' )

PutHelp( "PNV2_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo e descricao da categoria original' )
aAdd( aHlpPor, 'do participante' )

PutHelp( "PNV2_DCAT1 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_DCAT1" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor original da categoria' )

PutHelp( "PNV2_VALOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_VALOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a excecao do categoria sera' )
aAdd( aHlpPor, 'considerada e acumulada com a excecao do' )
aAdd( aHlpPor, 'participante' )

PutHelp( "PNV2_EXCCAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_EXCCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Regra para o desconto/acrescimo (P -' )
aAdd( aHlpPor, 'Porcentagem / 1 - Valor / 2 - Categoria' )
aAdd( aHlpPor, '/ 3 - Fixo)' )

PutHelp( "PNV2_REGRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_REGRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Cod. da categoria ajustada' )

PutHelp( "PNV2_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da categoria ajustada' )

PutHelp( "PNV2_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor para ajustar conforme a regra' )

PutHelp( "PNV2_VALOR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_VALOR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Ajustado conforme a regra:' )
aAdd( aHlpPor, 'Adiciona o Percentual informado ao valor' )
aAdd( aHlpPor, 'do participante, Soma o valor informado' )
aAdd( aHlpPor, 'ao valor do participante,     Utilizar o' )
aAdd( aHlpPor, 'valor original da categoria' )

PutHelp( "PNV2_VALOR3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV2_VALOR3" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNV3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do histórico' )

PutHelp( "PNV3_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Assunto Juridico' )

PutHelp( "PNV3_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do lançamento' )

PutHelp( "PNV3_CODLAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_CODLAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da movimentação' )

PutHelp( "PNV3_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Valor' )

PutHelp( "PNV3_DATAVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_DATAVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor' )

PutHelp( "PNV3_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Movimentação' )
aAdd( aHlpPor, '(1=Valor;2=Correção;3=Juros)' )

PutHelp( "PNV3_TIPOM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_TIPOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de lançamento' )
aAdd( aHlpPor, '(1=Provisão;2=Garantia;3=Despesa)' )

PutHelp( "PNV3_TIPOL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_TIPOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de operação do lançamento' )
aAdd( aHlpPor, '(3=Incluir; 4=Alteração; 5=Exclusão)' )

PutHelp( "PNV3_OPERA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_OPERA" )

aHlpPor := {}
aAdd( aHlpPor, 'Pedido de Compra' )

PutHelp( "PNV3_PEDIDO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_PEDIDO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da Ultima Contabilização' )

PutHelp( "PNV3_DATAUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_DATAUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Valor foi contabilizado' )

PutHelp( "PNV3_LA    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_LA" )

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo do Titulo' )

PutHelp( "PNV3_PREFIX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_PREFIX" )

aHlpPor := {}
aAdd( aHlpPor, 'Numero do Titulo' )

PutHelp( "PNV3_NUM   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_NUM" )

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do Título' )

PutHelp( "PNV3_PARC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_PARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Titulo' )

PutHelp( "PNV3_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Fornecedor' )

PutHelp( "PNV3_FORNEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_FORNEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Fornecedor' )

PutHelp( "PNV3_LOJA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_LOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Grupo de Aprovação' )

PutHelp( "PNV3_GRPAPR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV3_GRPAPR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNV4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Marcar ?' )

PutHelp( "PNV4_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Desccrição de Codigo' )

PutHelp( "PNV4_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Grupo' )

PutHelp( "PNV4_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Grupo Clientes' )

PutHelp( "PNV4_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cliente' )

PutHelp( "PNV4_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Da Loja' )

PutHelp( "PNV4_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNV4_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Caso' )

PutHelp( "PNV4_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Caso' )

PutHelp( "PNV4_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data de Lancamento' )

PutHelp( "PNV4_DTLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DTLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Concluido?' )

PutHelp( "PNV4_CONC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CONC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Conclusao' )

PutHelp( "PNV4_DTCONC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DTCONC" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNV4_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do participante do lançamento' )

PutHelp( "PNV4_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante do lançamento' )

PutHelp( "PNV4_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Tipo Servico' )

PutHelp( "PNV4_CTPSRV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CTPSRV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Tipo Servico' )

PutHelp( "PNV4_DTPSRV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DTPSRV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Quantidade de Servicos' )

PutHelp( "PNV4_QUANT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_QUANT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Da Moeda' )

PutHelp( "PNV4_CMOEH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CMOEH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Da Moeda' )

PutHelp( "PNV4_DMOEH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DMOEH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Honorarios Faturar' )

PutHelp( "PNV4_VLHFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_VLHFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'dESCRIÇÃO DEValor Honorarios Tab Serv' )

PutHelp( "PNV4_VLHTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_VLHTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Da Moeda Taxa' )

PutHelp( "PNV4_CMOED ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CMOED" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Moeda Taxa' )

PutHelp( "PNV4_DMOED ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DMOED" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Taxa Faturar' )

PutHelp( "PNV4_VLDFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_VLDFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Taxa Tab Serv' )

PutHelp( "PNV4_VLDTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_VLDTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cobrar?' )

PutHelp( "PNV4_COBRAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_COBRAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Gerar Contas a Pagar?' )

PutHelp( "PNV4_FINANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_FINANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Lancamento' )

PutHelp( "PNV4_DESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao' )

PutHelp( "PNV4_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Pre-Fatura' )

PutHelp( "PNV4_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data de Inclusao' )

PutHelp( "PNV4_DTINC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_DTINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Hora Da Inclusao' )

PutHelp( "PNV4_HRINC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_HRINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Ano-Mes' )

PutHelp( "PNV4_ANOMES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_ANOMES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 1' )

PutHelp( "PNV4_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 2' )

PutHelp( "PNV4_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Lote' )

PutHelp( "PNV4_CLOTE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_CLOTE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Marca OK' )

PutHelp( "PNV4_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV4_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNV5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNV5_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV5_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Participante' )

PutHelp( "PNV5_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV5_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Participante' )

PutHelp( "PNV5_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV5_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo Da Preferencia' )

PutHelp( "PNV5_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV5_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Da Preferencia' )

PutHelp( "PNV5_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV5_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNV6_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV6_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Integração' )

PutHelp( "PNV6_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV6_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cliente' )

PutHelp( "PNV6_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV6_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Sistema' )

PutHelp( "PNV6_LOJA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV6_LOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Rotina Jurídica' )

PutHelp( "PNV6_ROTINA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV6_ROTINA" )

aHlpPor := {}
aAdd( aHlpPor, 'URL Web Service' )

PutHelp( "PNV6_WSURL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV6_WSURL" )

aHlpPor := {}
aAdd( aHlpPor, 'Serviço ativo' )

PutHelp( "PNV6_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV6_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNV7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código' )

PutHelp( "PNV7_CODIGO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV7_CODIGO" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód. Integracao Jurídica' )

PutHelp( "PNV7_CINTJU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV7_CINTJU" )

aHlpPor := {}
aAdd( aHlpPor, 'Tabela' )

PutHelp( "PNV7_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV7_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'Cadastro Básico' )

PutHelp( "PNV7_CADBAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV7_CADBAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

PutHelp( "PNV8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cadastro' )

PutHelp( "PNV8_CADBAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV8_CADBAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo Referenciado' )

PutHelp( "PNV8_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV8_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Origem' )

PutHelp( "PNV8_VLRORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV8_VLRORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Destino' )

PutHelp( "PNV8_DESTIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV8_DESTIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNV9_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Chave primária.' )

PutHelp( "PNV9_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Rotina.' )

PutHelp( "PNV9_ROTINA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_ROTINA" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de movimentação 3 - Inclusão, 4 -' )
aAdd( aHlpPor, 'Alteração, 5- Exclusão' )

PutHelp( "PNV9_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Chave do registro a ser enviado.' )

PutHelp( "PNV9_CHAVE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_CHAVE" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód do tipo de assunto jurídico.' )

PutHelp( "PNV9_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Resgistro Enviado?' )

PutHelp( "PNV9_FLAGEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_FLAGEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Data do Envio da informações' )

PutHelp( "PNV9_DTENVI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_DTENVI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da integração jurídica.' )

PutHelp( "PNV9_CINTJU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NV9_CINTJU" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNVA_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVA_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial' )

PutHelp( "PNVA_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVA_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da pesquisa' )

PutHelp( "PNVA_PESQ  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVA_PESQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo da pesquisa, para campos de' )
aAdd( aHlpPor, 'processo, follow-up ou garantia' )

PutHelp( "PNVA_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVA_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'FIlial do Sistema' )

PutHelp( "PNVB_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVB_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial' )

PutHelp( "PNVB_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVB_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da pesquisa' )

PutHelp( "PNVB_CPESQ ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVB_CPESQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Tabela que terá restrição' )

PutHelp( "PNVB_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVB_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tabela' )

PutHelp( "PNVB_DTABEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVB_DTABEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNVC_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVC_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial' )

PutHelp( "PNVC_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVC_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da tabela que terá a restrição' )

PutHelp( "PNVC_CTABEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVC_CTABEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor que terá restrição' )

PutHelp( "PNVC_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVC_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do valor da restrição' )

PutHelp( "PNVC_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVC_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNVD_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVD_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Tipo Follow-up' )

PutHelp( "PNVD_CTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVD_CTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Modelo Follow-up' )

PutHelp( "PNVD_CTFPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVD_CTFPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo Gera Follow-up' )

PutHelp( "PNVD_TIPOGF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVD_TIPOGF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo Data' )

PutHelp( "PNVD_DATAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVD_DATAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Tipo Follow-up' )

PutHelp( "PNVD_DTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVD_DTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNVE_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo grupo de clientes' )

PutHelp( "PNVE_CGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao grupo cliente' )

PutHelp( "PNVE_DGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do cliente' )

PutHelp( "PNVE_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do cliente' )

PutHelp( "PNVE_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do cliente' )

PutHelp( "PNVE_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Numero do caso' )

PutHelp( "PNVE_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Titulo do caso' )

PutHelp( "PNVE_TITULO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_TITULO" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do escritorio' )

PutHelp( "PNVE_CESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do escritorio' )

PutHelp( "PNVE_DESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da area juridica' )

PutHelp( "PNVE_CAREAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CAREAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da area juridica' )

PutHelp( "PNVE_DAREAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DAREAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da subarea juridica' )

PutHelp( "PNVE_CSUBAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CSUBAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da subarea juridica' )

PutHelp( "PNVE_DSUBAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DSUBAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'revisor através da sigla.' )

PutHelp( "PNVE_SIGLA1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_SIGLA1" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do revisor de faturamento' )

PutHelp( "PNVE_CPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do revisor de faturamento' )

PutHelp( "PNVE_DPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'solicitante através da sigla.' )

PutHelp( "PNVE_SIGLA2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_SIGLA2" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do solicitante de abertura' )

PutHelp( "PNVE_CPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do solicitante de abertura' )

PutHelp( "PNVE_DPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Situacao (em andamento/encerrado)' )

PutHelp( "PNVE_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de entrada' )

PutHelp( "PNVE_DTENTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DTENTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de encerramento' )

PutHelp( "PNVE_DTENCE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DTENCE" )

aHlpPor := {}
aAdd( aHlpPor, 'Detalhamento do encerramento' )

PutHelp( "PNVE_DETENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DETENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'encerramento através da sigla.' )

PutHelp( "PNVE_SIGLA3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_SIGLA3" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do participante que solicitou o' )
aAdd( aHlpPor, 'encerramento do caso' )

PutHelp( "PNVE_CPART3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CPART3" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante que solicitou o' )
aAdd( aHlpPor, 'encerramento do caso' )

PutHelp( "PNVE_DPART3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DPART3" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de reabertura do caso' )

PutHelp( "PNVE_DTREAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DTREAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Detalhamento da reabertura' )

PutHelp( "PNVE_DETREA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DETREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'reabertura através da sigla.' )

PutHelp( "PNVE_SIGLA4", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_SIGLA4" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do participante que solicitou a' )
aAdd( aHlpPor, 'reabertura do caso' )

PutHelp( "PNVE_CPART4", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CPART4" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante que solicitou a' )
aAdd( aHlpPor, 'reabertura do caso' )

PutHelp( "PNVE_DPART4", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DPART4" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuario de inclusao' )

PutHelp( "PNVE_USUINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_USUINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de valor hora' )

PutHelp( "PNVE_TPHORA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_TPHORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor hora' )

PutHelp( "PNVE_VLHORA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VLHORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da tabela de honorarios' )

PutHelp( "PNVE_CTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da tabela de honorarios' )

PutHelp( "PNVE_DTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da tabela de servicos' )

PutHelp( "PNVE_CTABS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CTABS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da tabela de servicos' )

PutHelp( "PNVE_DTABS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DTABS" )

aHlpPor := {}
aAdd( aHlpPor, 'Mostrar despesas discriminadas no' )
aAdd( aHlpPor, 'relatorio de faturamento' )

PutHelp( "PNVE_DSPDIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DSPDIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Percentual de Desconto' )

PutHelp( "PNVE_TPERCD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_TPERCD" )

aHlpPor := {}
aAdd( aHlpPor, 'Percercentual de desconto Linear.' )

PutHelp( "PNVE_DESPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DESPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do idioma dos lancamentos' )

PutHelp( "PNVE_CIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do idioma dos lancamentos' )

PutHelp( "PNVE_DIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Encerramento de cobranca de hora, fixo,' )
aAdd( aHlpPor, 'exito e adicional?' )

PutHelp( "PNVE_ENCHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_ENCHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Encerramento de cobranca de despesas e' )
aAdd( aHlpPor, 'adicional?' )

PutHelp( "PNVE_ENCDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_ENCDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Encerramento de cobranca de servicos' )
aAdd( aHlpPor, 'tabelados?' )

PutHelp( "PNVE_ENCTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_ENCTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se exite situacao a cconsiderar' )
aAdd( aHlpPor, 'para cobranca de exito no caso.' )

PutHelp( "PNVE_EXITO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_EXITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Virtual?' )

PutHelp( "PNVE_VIRTUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VIRTUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o caso ira permitir' )
aAdd( aHlpPor, 'lancamentos de Time Sheet' )

PutHelp( "PNVE_LANTS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_LANTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o caso ira permitir lancamento' )
aAdd( aHlpPor, 'de despesas' )

PutHelp( "PNVE_LANDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_LANDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o caso ira permitir' )
aAdd( aHlpPor, 'lancamentos de tabelado' )

PutHelp( "PNVE_LANTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_LANTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Litisconsorcio?' )

PutHelp( "PNVE_LITIS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_LITIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Cliente Novo - Quando o Caso' )
aAdd( aHlpPor, 'foi remanejado' )

PutHelp( "PNVE_CCLINV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CCLINV" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Loja Novo - Quando o caso foi' )
aAdd( aHlpPor, 'remanejado' )

PutHelp( "PNVE_CLJNV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CLJNV" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Caso Novo - Quando o caso foi' )
aAdd( aHlpPor, 'remanejado' )

PutHelp( "PNVE_CCASNV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CCASNV" )

aHlpPor := {}
aAdd( aHlpPor, 'Observacao de cadastro' )

PutHelp( "PNVE_OBSCAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_OBSCAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Observacao de faturamento' )

PutHelp( "PNVE_OBSFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_OBSFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Redacao de faturamento' )

PutHelp( "PNVE_REDFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_REDFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Marca Ok' )

PutHelp( "PNVE_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Código cliente anterior' )

PutHelp( "PNVE_CCLIAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CCLIAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do cliente anterior' )

PutHelp( "PNVE_CLOJAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CLOJAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Número do caso anterior' )

PutHelp( "PNVE_CCASAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CCASAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo para determinar se o caso é' )
aAdd( aHlpPor, 'cobrável ou não.' )

PutHelp( "PNVE_COBRAV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_COBRAV" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Peso a ser utilizado na gravação' )
aAdd( aHlpPor, 'de valores de faturamento por caso na' )
aAdd( aHlpPor, 'emissão da fatura' )

PutHelp( "PNVE_PESO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_PESO" )

aHlpPor := {}
aAdd( aHlpPor, 'Time Sheet faturado por caso.' )

PutHelp( "PNVE_VTSFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VTSFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Time Sheet a faturar por caso.' )

PutHelp( "PNVE_VTSAFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VTSAFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Lanc tabelado faturado por caso.' )

PutHelp( "PNVE_VLTFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VLTFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Lanc tabelado a faturar por caso.' )

PutHelp( "PNVE_VLTAFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VLTAFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Fixo faturado por caso.' )

PutHelp( "PNVE_VFXFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VFXFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Fixo a faturar por caso.' )

PutHelp( "PNVE_VFXAFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VFXAFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Honorários faturados por caso.' )

PutHelp( "PNVE_HONFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_HONFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Honorários a faturar por caso.' )

PutHelp( "PNVE_HONAFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_HONAFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Despesas faturadas por caso.' )

PutHelp( "PNVE_VDPFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VDPFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Despesas a faturar por caso.' )

PutHelp( "PNVE_VDPAFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_VDPAFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Titulo do caso para o EBilling' )

PutHelp( "PNVE_TITEBI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_TITEBI" )

aHlpPor := {}
aAdd( aHlpPor, 'Revisado?' )

PutHelp( "PNVE_REVISA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_REVISA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Revisado' )

PutHelp( "PNVE_DTREVI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DTREVI" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla Part Revisado' )

PutHelp( "PNVE_SGLREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_SGLREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód Part Revisor' )

PutHelp( "PNVE_CPARTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CPARTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome Participante Revisor' )

PutHelp( "PNVE_DPARTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_DPARTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação ao Revisar' )

PutHelp( "PNVE_OBSREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_OBSREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Nomenclatura Brasileira de Ser' )
aAdd( aHlpPor, 'viços, utilizada pelo governo brasileiro' )
aAdd( aHlpPor, 'para classificação fiscal de serviços.' )
aAdd( aHlpPor, 'Deve estar previamente cadastrada no' )
aAdd( aHlpPor, 'cadastro de NBS.' )

PutHelp( "PNVE_NBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_NBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Deve ser escolhido um dos quatro modos' )
aAdd( aHlpPor, 'de prestação, segundo a localização do' )
aAdd( aHlpPor, 'prestador e do consumidor do serviço,' )
aAdd( aHlpPor, 'sendo os Modos de Prestação conforme o' )
aAdd( aHlpPor, 'Acordo Geral sobre o Comércio de' )
aAdd( aHlpPor, 'Serviços (GATS), definido pela' )
aAdd( aHlpPor, 'Organização Mundial do Comércio (OMC) e' )
aAdd( aHlpPor, 'internalizado ao ordenamento jurídico' )
aAdd( aHlpPor, 'brasileiro pelo Decreto nº 1.355/94.' )

PutHelp( "PNVE_MODO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_MODO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Assunto E-billing' )

PutHelp( "PNVE_MATTER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_MATTER" )

aHlpPor := {}
aAdd( aHlpPor, 'Cliente Pagador Ebilling' )

PutHelp( "PNVE_CPGEBI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVE_CPGEBI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNVF_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da participacao no caso' )

PutHelp( "PNVF_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano mes de inicio do historico' )

PutHelp( "PNVF_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano mes de termino do historico' )

PutHelp( "PNVF_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do cliente' )

PutHelp( "PNVF_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do cliente' )

PutHelp( "PNVF_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do caso' )

PutHelp( "PNVF_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNVF_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do participante' )

PutHelp( "PNVF_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante' )

PutHelp( "PNVF_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Tipo de originacao' )

PutHelp( "PNVF_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do tipo de originacao' )

PutHelp( "PNVF_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de participacao do' )
aAdd( aHlpPor, 'participante no caso' )

PutHelp( "PNVF_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data inicial da participacao do' )
aAdd( aHlpPor, 'participante no caso' )

PutHelp( "PNVF_DTINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_DTINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data final da participacao do' )
aAdd( aHlpPor, 'participante no caso' )

PutHelp( "PNVF_DTFIN ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_DTFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Marca' )

PutHelp( "PNVF_MARCA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVF_MARCA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

/*
PutHelp( "PNVG_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVG_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNVG_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVG_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao' )

PutHelp( "PNVG_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVG_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do Codigo do Campo' )

PutHelp( "PNVG_CCAMPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVG_CCAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Sugestao dos Campos' )

PutHelp( "PNVG_SUGEST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVG_SUGEST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Campo Visivel?' )

PutHelp( "PNVG_VISIVE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVG_VISIVE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Habilitado' )

PutHelp( "PNVG_ENABLE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVG_ENABLE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Pesquisa' )

PutHelp( "PNVG_TPPESQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVG_TPPESQ" )
*/

/*
aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNVH_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNVH_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNVH_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome Tabela' )

PutHelp( "PNVH_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome Campo' )

PutHelp( "PNVH_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Condição do Campo' )

PutHelp( "PNVH_WHERE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_WHERE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Campo Proprietario' )

PutHelp( "PNVH_PROPRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_PROPRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do F3 Diferenciado' )

PutHelp( "PNVH_F3DIF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_F3DIF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do F3 Nome Consulta Padrao' )

PutHelp( "PNVH_F3CONS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_F3CONS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Retorno do F3' )

PutHelp( "PNVH_RETF3 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_RETF3" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Pesquisa' )

PutHelp( "PNVH_TPPESQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVH_TPPESQ" )
*/

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNVI_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVI_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Correspondente' )

PutHelp( "PNVI_CCREDE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVI_CCREDE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Loja' )

PutHelp( "PNVI_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVI_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Área Jurídica' )

PutHelp( "PNVI_CAREA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVI_CAREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Área Jurídica' )

PutHelp( "PNVI_DAREA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVI_DAREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial' )

/*
PutHelp( "PNVJ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVJ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código do Tipo de Assunto' )
aAdd( aHlpPor, 'Jurídico' )

PutHelp( "PNVJ_CASJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVJ_CASJUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de Descricao Tipo Assunto' )
aAdd( aHlpPor, 'Jurídico.' )

PutHelp( "PNVJ_DASJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVJ_DASJUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da pesquisa' )

PutHelp( "PNVJ_PESQUI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVJ_PESQUI" )
*/

/*
aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNVK_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNVK_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Usuario' )

PutHelp( "PNVK_CUSER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_CUSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Usuario' )

PutHelp( "PNVK_DUSER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_DUSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Pesquisa' )

PutHelp( "PNVK_PESQ  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_PESQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do correspondente da restrição' )

PutHelp( "PNVK_CCORR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_CCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Correspondente da restrição' )

PutHelp( "PNVK_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do correspondente da restrição' )

PutHelp( "PNVK_DCORR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_DCORR" )
*/

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema.' )

PutHelp( "PNVL_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVL_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código da configuração.' )

PutHelp( "PNVL_CODCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVL_CODCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código do assunto juridico.' )

PutHelp( "PNVL_CTIPOA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVL_CTIPOA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de descrição do assunto jurídico.' )

PutHelp( "PNVL_DTIPOA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVL_DTIPOA" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNVM_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVM_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mes inicial' )

PutHelp( "PNVM_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVM_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mes final' )

PutHelp( "PNVM_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVM_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Participante' )

PutHelp( "PNVM_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVM_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Centro de Custo' )

PutHelp( "PNVM_CC    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVM_CC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Centro de Custo' )

PutHelp( "PNVM_DCC   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVM_DCC" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual do rateio' )

PutHelp( "PNVM_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVM_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNVN_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Encaminhamento' )

PutHelp( "PNVN_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Junção Contratos' )

PutHelp( "PNVN_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Contrato' )

PutHelp( "PNVN_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da fatura adicional' )

PutHelp( "PNVN_CFATAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_CFATAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Cliente Pagador' )

PutHelp( "PNVN_CLIPG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_CLIPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja Pagador' )

PutHelp( "PNVN_LOJPG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_LOJPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Contato' )

PutHelp( "PNVN_CCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_CCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de DCONT' )

PutHelp( "PNVN_DCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_DCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição do Encaminhamen' )

PutHelp( "PNVN_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVN_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNVO_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVO_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Assunto Juridico' )

PutHelp( "PNVO_CAJUR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVO_CAJUR1" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do Codigo Assunto Juridico' )

PutHelp( "PNVO_CAJUR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVO_CAJUR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNVP_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVP_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mês Inicial' )

PutHelp( "PNVP_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVP_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mês Final' )

PutHelp( "PNVP_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVP_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Tabela de Honorários' )

PutHelp( "PNVP_CTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVP_CTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tabela de honorários' )

PutHelp( "PNVP_DTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVP_DTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNVQ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVQ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código' )

PutHelp( "PNVQ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVQ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mês (aaaa-mm)' )

PutHelp( "PNVQ_ANOMES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVQ_ANOMES" )

aHlpPor := {}
aAdd( aHlpPor, 'Módulo' )

PutHelp( "PNVQ_MODULO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVQ_MODULO" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuário inclusão' )

PutHelp( "PNVQ_USER  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVQ_USER" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de inclusão' )

PutHelp( "PNVQ_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVQ_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Situação' )

PutHelp( "PNVQ_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVQ_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação' )

PutHelp( "PNVQ_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVQ_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empre-sa usuária do sistema.' )

PutHelp( "PNVR_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVR_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo que permite ao  usuário' )
aAdd( aHlpPor, 'identifi-car um conjunto de títulos que' )
aAdd( aHlpPor, 'pertençama um mesmo grupo ou filial. Uma' )
aAdd( aHlpPor, 'vez  in-formado o prefixo este faz' )
aAdd( aHlpPor, 'parte  inte-grante da chave de acesso ao' )
aAdd( aHlpPor, 'título.' )

PutHelp( "PNVR_PREFIX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVR_PREFIX" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo que identifica o número do título.' )

PutHelp( "PNVR_NUM   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVR_NUM" )

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do título. O  sistema  permite' )
aAdd( aHlpPor, 'ocontrole de cada  um dos' )
aAdd( aHlpPor, 'desdobramentosde um título.' )

PutHelp( "PNVR_PARCEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVR_PARCEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do título. Relacionado a tabela' )
aAdd( aHlpPor, 'deparametrização (para maiores' )
aAdd( aHlpPor, 'informaçöesvide opção Validação). Faz' )
aAdd( aHlpPor, 'parte da cha-ve de acesso.' )

PutHelp( "PNVR_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVR_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Fornecedor.' )

PutHelp( "PNVR_FORNEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVR_FORNEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código  interno do processo de amarração' )
aAdd( aHlpPor, 'entre Título Financeiro x Dados' )
aAdd( aHlpPor, 'Jurídicos' )

PutHelp( "PNVR_PROCES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVR_PROCES" )

aHlpPor := {}
aAdd( aHlpPor, 'Grupo Jurídico da Natureza Financeira' )

PutHelp( "PNVR_GRPNAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVR_GRPNAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empre-sa usuária do sistema.' )

PutHelp( "PNVS_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Sequência do detalhe do processo de' )
aAdd( aHlpPor, 'amarração entre Título Financeiro x' )
aAdd( aHlpPor, 'dados Jurídicos' )

PutHelp( "PNVS_SEQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_SEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor' )

PutHelp( "PNVS_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente.' )

PutHelp( "PNVS_CLIENT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_CLIENT" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo  que  identifica cada um das' )
aAdd( aHlpPor, 'lojasdo cliente.' )

PutHelp( "PNVS_LOJA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_LOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Solicitante da Operação' )

PutHelp( "PNVS_SOLICI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_SOLICI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código interno do processo de amarração' )
aAdd( aHlpPor, 'entre Título Financeiro x Dados' )
aAdd( aHlpPor, 'Jurídicos' )

PutHelp( "PNVS_PROCES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_PROCES" )

aHlpPor := {}
aAdd( aHlpPor, 'Grupo Jurídico da Natureza Financeira' )

PutHelp( "PNVS_GRPNAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_GRPNAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do grupo de clientes,' )

PutHelp( "PNVS_GRPCLI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_GRPCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Numero do caso' )

PutHelp( "PNVS_CASO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_CASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Demonstra o Status do Processo' )
aAdd( aHlpPor, '(Encerrado ou Em Andamento)' )

PutHelp( "PNVS_SITPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_SITPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de Despesa' )

PutHelp( "PNVS_CDDESP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_CDDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Define se a despesa é cobrável do' )
aAdd( aHlpPor, 'cliente ou não' )

PutHelp( "PNVS_TPDESP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_TPDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da realização da despesa' )

PutHelp( "PNVS_DTDESP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_DTDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade' )

PutHelp( "PNVS_QTDADE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_QTDADE" )

aHlpPor := {}
aAdd( aHlpPor, 'Despesa deve ser cobrada do cliente ou' )
aAdd( aHlpPor, 'não' )

PutHelp( "PNVS_COBRAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_COBRAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Histórico da operação' )

PutHelp( "PNVS_HISTOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_HISTOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Escritorio' )

PutHelp( "PNVS_ESCRIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_ESCRIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da natureza. O sistema permite' )
aAdd( aHlpPor, 'ocontrole sumarizado de diferentes' )
aAdd( aHlpPor, 'gruposde  despesas  ou  receitas, deste' )
aAdd( aHlpPor, 'modo épossível analisar o perfil do' )
aAdd( aHlpPor, 'financeirosegundo sua natureza.' )

PutHelp( "PNVS_NATUR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_NATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Especifica qual o Código do Centro de' )
aAdd( aHlpPor, 'Custo. O tamanho de um Centro de Custo' )
aAdd( aHlpPor, 'poderá variar entre 9 e 20 caracteres. O' )
aAdd( aHlpPor, 'tamanho padrão é de 9 caracteres. Para' )
aAdd( aHlpPor, 'alterar esse tamanho utilize o' )
aAdd( aHlpPor, 'Configurador.' )

PutHelp( "PNVS_CCUSTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_CCUSTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Participante' )

PutHelp( "PNVS_PARTIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_PARTIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Rateio Juridico' )

PutHelp( "PNVS_TABRAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVS_TABRAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empre-sa usuária do sistema.' )

PutHelp( "PNVT_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVT_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Rateio Juridico' )

PutHelp( "PNVT_TABRAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVT_TABRAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empre-sa usuária do sistema.' )

PutHelp( "PNVU_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVU_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Rateio Juridico' )

PutHelp( "PNVU_TABRAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVU_TABRAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Item de Seqüência do rateio' )

PutHelp( "PNVU_SEQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVU_SEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual do item do rateio' )

PutHelp( "PNVU_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVU_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Especifica qual o Código do Centro de' )
aAdd( aHlpPor, 'Custo. O tamanho de um Centro de Custo' )
aAdd( aHlpPor, 'poderá variar entre 9 e 20 caracteres. O' )
aAdd( aHlpPor, 'tamanho padrão é de 9 caracteres. Para' )
aAdd( aHlpPor, 'alterar esse tamanho utilize o' )
aAdd( aHlpPor, 'Configurador.' )

PutHelp( "PNVU_CCUSTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVU_CCUSTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Participante' )

PutHelp( "PNVU_PARTIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVU_PARTIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório' )

PutHelp( "PNVU_ESCRIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVU_ESCRIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNVV_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Marcar ?' )

PutHelp( "PNVV_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Fatura Adicional' )

PutHelp( "PNVV_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Data considerada para filtrar as Fat.' )
aAdd( aHlpPor, 'Adicionais na emissão de Pré e Fatura' )

PutHelp( "PNVV_DTBASE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTBASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Grupo Clientes' )

PutHelp( "PNVV_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Grupo Clientes' )

PutHelp( "PNVV_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Cliente' )

PutHelp( "PNVV_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Loja' )

PutHelp( "PNVV_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Cliente' )

PutHelp( "PNVV_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Número Parcela' )

PutHelp( "PNVV_PARC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_PARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Contrato' )

PutHelp( "PNVV_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Contrato' )

PutHelp( "PNVV_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Transferir Time Sheet' )

PutHelp( "PNVV_TRATS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_TRATS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Inicial Honorários' )

PutHelp( "PNVV_DTINIH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTINIH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Final Honorários' )

PutHelp( "PNVV_DTFIMH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTFIMH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Moeda Honorários' )

PutHelp( "PNVV_CMOE1 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CMOE1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Moeda Honorarios' )

PutHelp( "PNVV_DMOE1 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DMOE1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Honorários' )

PutHelp( "PNVV_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Transferir Lancamento Tab' )

PutHelp( "PNVV_TRALT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_TRALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Inicial de Tabelado' )

PutHelp( "PNVV_DTINIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTINIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Final de Tabelado' )

PutHelp( "PNVV_DTFIMT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTFIMT" )

aHlpPor := {}
aAdd( aHlpPor, 'Moeda Tabelados' )

PutHelp( "PNVV_CMOE4 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CMOE4" )

aHlpPor := {}
aAdd( aHlpPor, 'Desc Moeda Tabelados' )

PutHelp( "PNVV_DMOE4 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DMOE4" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Tabelados' )

PutHelp( "PNVV_VALORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_VALORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cobrar Despesa Caso' )

PutHelp( "PNVV_DSPCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DSPCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Transferir Despesas' )

PutHelp( "PNVV_TRADSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_TRADSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Inicial Despesas' )

PutHelp( "PNVV_DTINID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTINID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Final Despesas' )

PutHelp( "PNVV_DTFIMD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTFIMD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Moeda Despesas' )

PutHelp( "PNVV_CMOE2 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CMOE2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Moeda Despesas' )

PutHelp( "PNVV_DMOE2 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DMOE2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Despesas' )

PutHelp( "PNVV_VALORD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_VALORD" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do revisor' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNVV_SIGLA1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_SIGLA1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Revisor Faturamento' )

PutHelp( "PNVV_CPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Revisor Faturamento' )

PutHelp( "PNVV_DPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Escritório' )

PutHelp( "PNVV_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Escritório' )

PutHelp( "PNVV_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Moeda da Pré-Fatura' )

PutHelp( "PNVV_CMOE3 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CMOE3" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Moeda da Pré-Fatura' )

PutHelp( "PNVV_DMOE3 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DMOE3" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Idioma Relatório' )

PutHelp( "PNVV_CIDIO1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CIDIO1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Idioma Relatório' )

PutHelp( "PNVV_DIDIO1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DIDIO1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Tipo Fatura' )

PutHelp( "PNVV_CTPFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CTPFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de fatura' )

PutHelp( "PNVV_DTPFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTPFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo Rateio' )

PutHelp( "PNVV_TPRAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_TPRAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Saldo Honorário' )

PutHelp( "PNVV_SALDOH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_SALDOH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Pré Fatura' )

PutHelp( "PNVV_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Saldo Tabelados' )

PutHelp( "PNVV_SALDOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_SALDOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Saldo Despesa' )

PutHelp( "PNVV_SALDOD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_SALDOD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situação' )

PutHelp( "PNVV_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Máxima Data Emissão' )

PutHelp( "PNVV_DTAEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DTAEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Relatório' )

PutHelp( "PNVV_DESREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DESREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Carta' )

PutHelp( "PNVV_DESCRT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_DESCRT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Marca OK' )

PutHelp( "PNVV_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVV_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNVW_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Fatura Adicional' )

PutHelp( "PNVW_CODFAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_CODFAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Cliente' )

PutHelp( "PNVW_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Loja' )

PutHelp( "PNVW_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Cliente' )

PutHelp( "PNVW_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Caso' )

PutHelp( "PNVW_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Caso' )

PutHelp( "PNVW_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Honorários' )

PutHelp( "PNVW_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Tabelado' )

PutHelp( "PNVW_VALORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_VALORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor de Despesas' )

PutHelp( "PNVW_VALORD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVW_VALORD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro do' )
aAdd( aHlpPor, 'Agrupamento' )

PutHelp( "PNVX_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Tabela a que se referem os agrupamentos' )

PutHelp( "PNVX_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'DESCRIÇÃO' )

PutHelp( "PNVX_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Funcao a que se refere o agrupamento. Se' )
aAdd( aHlpPor, 'não for informada será usada a' )
aAdd( aHlpPor, 'configuração feita apenas para a tabela.' )

PutHelp( "PNVX_FUNCAO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_FUNCAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Se definido como INICIO os campo não' )
aAdd( aHlpPor, 'relacionados a agrupamento nenhum' )
aAdd( aHlpPor, 'aparecerão antes do agrupamentos' )
aAdd( aHlpPor, 'cadastrados, se definido FINAL, serão' )
aAdd( aHlpPor, 'aparecerão depois.' )

PutHelp( "PNVX_INIFIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_INIFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Campos que nao estao em nenhum' )
aAdd( aHlpPor, 'agrupamento serao colocados em um unico' )
aAdd( aHlpPor, 'grupo com a descrição definida neste' )
aAdd( aHlpPor, 'campo' )

PutHelp( "PNVX_OUTROS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_OUTROS" )

aHlpPor := {}
aAdd( aHlpPor, 'Campos que nao estao em nenhum' )
aAdd( aHlpPor, 'agrupamento serao colocados em um unico' )
aAdd( aHlpPor, 'grupo com a descrição definida neste' )
aAdd( aHlpPor, 'campo' )

PutHelp( "PNVX_OUTENG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_OUTENG" )

aHlpPor := {}
aAdd( aHlpPor, 'Campos que nao estao em nenhum' )
aAdd( aHlpPor, 'agrupamento serao colocados em um unico' )
aAdd( aHlpPor, 'grupo com a descrição definida neste' )
aAdd( aHlpPor, 'campo' )

PutHelp( "PNVX_OUTSPA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_OUTSPA" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de separador a ser utilizado para' )
aAdd( aHlpPor, 'os outros campos' )

PutHelp( "PNVX_TIPOUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_TIPOUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo PROPRI de Cadastro do' )
aAdd( aHlpPor, 'Agrupamento' )

PutHelp( "PNVX_PROPRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVX_PROPRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNVY_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Marcar ?' )

PutHelp( "PNVY_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Marca Ok' )

PutHelp( "PNVY_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Sequencial' )

PutHelp( "PNVY_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Grupo Clientes' )

PutHelp( "PNVY_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Grupo Clientes' )

PutHelp( "PNVY_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cliente' )

PutHelp( "PNVY_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Loja' )

PutHelp( "PNVY_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNVY_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Caso' )

PutHelp( "PNVY_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do Caso' )

PutHelp( "PNVY_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Moeda da Despesa' )

PutHelp( "PNVY_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'solicitante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNVY_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Solicitante' )

PutHelp( "PNVY_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Participante' )

PutHelp( "PNVY_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Tipo de Despesa' )

PutHelp( "PNVY_CTPDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CTPDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Tipo da Despesa' )

PutHelp( "PNVY_DTPDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DTPDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Moeda da Despesa' )

PutHelp( "PNVY_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao da Moeda' )

PutHelp( "PNVY_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor da Despesa' )

PutHelp( "PNVY_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Quantidade' )

PutHelp( "PNVY_QTD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_QTD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao' )

PutHelp( "PNVY_DESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cobrar?' )

PutHelp( "PNVY_COBRAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_COBRAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observacao Nao Cobravel' )

PutHelp( "PNVY_OBSCOB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_OBSCOB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuario marcou desp N Cob' )

PutHelp( "PNVY_USRNCB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_USRNCB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observacao' )

PutHelp( "PNVY_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao da Despesa' )

PutHelp( "PNVY_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Pre-Fatura' )

PutHelp( "PNVY_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Rateio' )

PutHelp( "PNVY_CRAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CRAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Item do Rateio' )

PutHelp( "PNVY_CDETRT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CDETRT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Despesa Dividida?' )

PutHelp( "PNVY_DESDIV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_DESDIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Pai da Despesa' )

PutHelp( "PNVY_CODPAI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_CODPAI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Ano-Mes da data da desp' )

PutHelp( "PNVY_ANOMES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_ANOMES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 1' )

PutHelp( "PNVY_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 2' )

PutHelp( "PNVY_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo Despesa Cobravel?' )

PutHelp( "PNVY_TPCOB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVY_TPCOB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNVZ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Despesa' )

PutHelp( "PNVZ_CDESP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao de Faturamento' )

PutHelp( "PNVZ_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Pre-Fatura Conf' )

PutHelp( "PNVZ_PRECNF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_PRECNF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Fatura' )

PutHelp( "PNVZ_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Escritorio' )

PutHelp( "PNVZ_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do WO' )

PutHelp( "PNVZ_CWO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cancelada?' )

PutHelp( "PNVZ_CANC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Usuario' )

PutHelp( "PNVZ_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 1' )

PutHelp( "PNVZ_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 2' )

PutHelp( "PNVZ_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricão de' )

PutHelp( "PNVZ_DTDESP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_DTDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição de Cod Loja' )

PutHelp( "PNVZ_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNVZ_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNVZ_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Caso' )

PutHelp( "PNVZ_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do caso' )

PutHelp( "PNVZ_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Tipo de Despesa' )

PutHelp( "PNVZ_CTPDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CTPDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Tipo Despesa' )

PutHelp( "PNVZ_DTPDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_DTPDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Moeda' )

PutHelp( "PNVZ_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Simbolo da moeda' )

PutHelp( "PNVZ_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor da Despesa' )

PutHelp( "PNVZ_VALORD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVZ_VALORD" )

AutoGrLog( CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF )

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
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

oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"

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
Message "Inverter Seleção" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando máscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando máscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Seleção"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Seleção" Enable Of oDlg
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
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
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LeLog()
Local cRet  := ""
Local cFile := NomeAutoLog()
Local cAux  := ""

FT_FUSE( cFile )
FT_FGOTOP()

While !FT_FEOF()

	cAux := FT_FREADLN()

	If Len( cRet ) + Len( cAux ) < 1048000
		cRet += cAux + CRLF
	Else
		cRet += CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		cRet += "Tamanho de exibição maxima do LOG alcançado." + CRLF
		cRet += "LOG Completo no arquivo " + cFile + CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet


/////////////////////////////////////////////////////////////////////////////
